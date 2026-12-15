"""Check the IIR filter running in the PL against the bit-exact Python model.

The firmware (hello_world.c) sends, for every sample, a RAW packet (type 0) and the PL-FILTERED
packet (type 1) with the same seq. This script collects them, runs iir_design.filter_fixed()
on the raw values and compares the result with what the FPGA computed.

Use it next to iir_design.py (it needs iir_output/design.json from the SAME run that was
built into the bitstream):

    python verify_hw_filter.py --port COM6 --seconds 30
    python verify_hw_filter.py --port COM6 --seconds 30 --from-reset
    python verify_hw_filter.py --file iir_output/capture.bin      # replay a saved capture

--from-reset: start this script FIRST, then press the PL reset (button) while it is
capturing, so the stream begins with the filter's first sample (seq 1). The check is then
bit exact (0 differences). Without it, the capture starts at an unknown point in the stream;
the first --skip samples are ignored and +-1 count is tolerated, because the FPGA filter
state and the model's start state differ until the transient has died out.
"""

import argparse
import json
import struct
import time
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

from iir_design import CHANNELS, filter_fixed

HERE = Path(__file__).parent
SYNC = b"\xA5\x5A"
PACKET_LEN = 22
PKT_RAW, PKT_FILTERED = 0, 1


def extract_packets(buf):
    """Pop all valid packets from bytearray buf. Returns [(type, seq, ts, [6 x int16])]."""
    out = []
    while True:
        i = buf.find(SYNC)
        if i < 0:
            del buf[:max(0, len(buf) - 1)]
            return out
        del buf[:i]
        if len(buf) < PACKET_LEN:
            return out
        pkt = bytes(buf[:PACKET_LEN])
        if (sum(pkt[2:21]) & 0xFF) != pkt[21] or pkt[2] not in (PKT_RAW, PKT_FILTERED):
            del buf[:1]
            continue
        seq, ts = struct.unpack_from("<HI", pkt, 3)
        out.append((pkt[2], seq, ts, list(struct.unpack_from("<6h", pkt, 9))))
        del buf[:PACKET_LEN]


def pair_packets(packets):
    """Match each raw packet with the filtered packet of the same seq.
    Returns (pairs, unpaired_count); pairs = [(seq, ts, raw6, filt6)] in arrival order.
    The stale all-zero packet the firmware can send right after a PL reset is ignored."""
    pairs, last_raw, unpaired = [], None, 0
    for typ, seq, ts, vals in packets:
        if ts == 0 and not any(vals):
            continue
        if typ == PKT_RAW:
            unpaired += last_raw is not None
            last_raw = (seq, ts, vals)
        elif last_raw is not None and last_raw[0] == seq:
            pairs.append((seq, ts, last_raw[2], vals))
            last_raw = None
        else:
            unpaired += 1
    unpaired += last_raw is not None
    return pairs, unpaired


def split_segments(pairs):
    """Split at sequence gaps (lost packets). Returns (segments, lost_samples)."""
    segments, lost, prev = [], 0, None
    for p in pairs:
        if prev is None or p[0] != (prev + 1) & 0xFFFF:
            if prev is not None:
                lost += (p[0] - prev - 1) & 0xFFFF
            segments.append([])
        segments[-1].append(p)
        prev = p[0]
    return segments, lost


def analyse(pairs, q, from_reset=False, skip=100, tol=None):
    segments, lost = split_segments(pairs)
    exact_start = from_reset and segments and segments[0][0][0] == 1
    if from_reset and not exact_start:
        print("WARNING: capture does not begin at seq 1, so it did not start at a PL reset. "
              "Falling back to the tolerant comparison.")
    if tol is None:
        tol = 0 if exact_start else 1
    compared, diffs, details = 0, [], []
    for n, seg in enumerate(segments):
        x = np.array([s[2] for s in seg], dtype=np.int64)
        hw = np.array([s[3] for s in seg], dtype=np.int64)
        model, _ = filter_fixed(x, q)
        k = 0 if (n == 0 and exact_start) else min(skip, len(seg))
        d = hw[k:] - model[k:]
        diffs.append(d)
        compared += len(d)
        details.append((x, hw, model, k))
    d = np.vstack(diffs) if diffs else np.zeros((0, 6), dtype=np.int64)
    max_abs = np.abs(d).max(axis=0) if len(d) else np.zeros(6, dtype=np.int64)
    bad = int(np.count_nonzero(np.abs(d).max(axis=1) > tol)) if len(d) else 0
    ok = compared > 0 and bad == 0
    return dict(ok=ok, tol=tol, exact_start=bool(exact_start), compared=compared,
                segments=len(segments), lost=lost, max_abs=max_abs, bad=bad,
                exact_frac=float(np.mean(d == 0)) if len(d) else 0.0, details=details)


def capture_serial(port, baud, seconds):
    import serial
    buf, data = bytearray(), bytearray()
    with serial.Serial(port, baud, timeout=0.2) as ser:
        ser.reset_input_buffer()
        end = time.time() + seconds
        print(f"Capturing {seconds:.0f} s from {port}"
              + (" - press the PL reset button now" if args.from_reset else ""))
        while time.time() < end:
            chunk = ser.read(max(1, ser.in_waiting))
            data += chunk
    return bytes(data)


def make_plot(res, path):
    x, hw, model, k = max(res["details"], key=lambda d: len(d[0]))
    t = np.arange(len(x))
    fig, ax = plt.subplots(6, 1, figsize=(10, 12), sharex=True)
    for i, a in enumerate(ax):
        a.plot(t, x[:, i], linewidth=0.7, label="raw (PL passthrough)")
        a.plot(t, hw[:, i], linewidth=1.3, label="filtered by FPGA")
        a.plot(t[k:], model[k:, i], "--", linewidth=1.0, label="Python model")
        a.set_ylabel(CHANNELS[i])
        a.grid()
    ax[0].legend(loc="upper right")
    ax[0].set_title("Board check: FPGA IIR output vs bit-exact Python model")
    ax[-1].set_xlabel("Sample")
    fig.tight_layout()
    fig.savefig(path, dpi=150)


def main():
    global args
    ap = argparse.ArgumentParser()
    src = ap.add_mutually_exclusive_group(required=True)
    src.add_argument("--port", help="serial port, e.g. COM6")
    src.add_argument("--file", type=Path, help="replay a saved capture instead of the board")
    ap.add_argument("--baud", type=int, default=115200)
    ap.add_argument("--seconds", type=float, default=30.0)
    ap.add_argument("--from-reset", action="store_true")
    ap.add_argument("--skip", type=int, default=100, help="start-up samples to ignore (default 100)")
    ap.add_argument("--tol", type=int, default=None, help="allowed |difference| in counts")
    ap.add_argument("--design", type=Path, default=HERE / "iir_output" / "design.json")
    args = ap.parse_args()

    design = json.loads(args.design.read_text())
    q = design["coefficients"]
    out = args.design.parent
    print(f"Design: order {design['order']}, fc {design['fc']} Hz, coefficients {q}")

    if args.file:
        data = args.file.read_bytes()
    else:
        data = capture_serial(args.port, args.baud, args.seconds)
        (out / "capture.bin").write_bytes(data)
        print(f"Saved raw capture to {out / 'capture.bin'}")

    packets = extract_packets(bytearray(data))
    pairs, unpaired = pair_packets(packets)
    print(f"{len(packets)} packets -> {len(pairs)} raw/filtered pairs, {unpaired} unpaired")
    if not pairs:
        raise SystemExit("No raw+filtered pairs found. Is SEND_FILTERED = 1 in vitis .c file and the "
                         "new bitstream loaded?")

    res = analyse(pairs, q, args.from_reset, args.skip, args.tol)
    print(f"Segments: {res['segments']}, samples lost to sequence gaps: {res['lost']}")
    print(f"Compared {res['compared']} samples per channel "
          f"({'bit-exact from reset' if res['exact_start'] else f'after skipping {args.skip}'})")
    print("Max |FPGA - model| per channel", CHANNELS, ":", res["max_abs"].tolist())
    print(f"Identical values: {100 * res['exact_frac']:.2f} %, "
          f"samples above tolerance {res['tol']}: {res['bad']}")
    if res["compared"]:
        make_plot(res, out / "hw_check.png")
        print(f"Plot saved to {out / 'hw_check.png'}")
    print("RESULT:", "PASS" if res["ok"] else "FAIL")
    raise SystemExit(0 if res["ok"] else 1)


if __name__ == "__main__":
    main()
