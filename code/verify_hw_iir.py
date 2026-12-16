"""Verify the FPGA IIR with iir_design.filter_fixed in signed sensor counts.

Put this beside iir_design.py and use the design.json for the loaded bitstream.
With no options the newest file in gesture_data_iir is paired with the same
session, gesture and filename under gesture_data. CSV mode never opens UART.

    python verify_hw_iir.py
    python verify_hw_iir.py --all --no-show
    python verify_hw_iir.py --file gesture_data_iir/session_.../circle/circle_001.csv
    python verify_hw_iir.py --raw raw.csv --iir hardware.csv
    python verify_hw_iir.py --file iir_output/capture.bin
    python verify_hw_iir.py --port COM10 --seconds 30 --from-reset

Ordinary recordings start with unknown feedback state. The original verifier's
defaults are --skip 100 and --tol 1. Use --from-reset only when capturing the
first input after a real PL reset. It defaults to zero skip and zero tolerance.
"""

import argparse
import json
import struct
import time
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

from iir_design import CHANNELS, CLK_HZ, filter_fixed

HERE = Path(__file__).resolve().parent
RAW_DIR = HERE / "gesture_data"
IIR_DIR = HERE / "gesture_data_iir"
DESIGN = HERE / "iir_output" / "design.json"
SYNC = b"\xa5\x5a"
PACKET = struct.Struct("<2sBHI6hB")
RAW, IIR = 0, 1


def read_design(path):
    design = json.loads(path.read_text(encoding="utf-8-sig"))
    q = np.asarray(design["coefficients"])
    if (q.ndim != 2 or q.shape[1] != 5 or not len(q) or q.dtype.kind not in "iu"
            or np.any(q < -131072) or np.any(q > 131071)):
        raise ValueError(f"{path} must contain five signed 18-bit integers per IIR section.")
    print(f"Design {path}  ({len(q)} IIR sections)")
    return q.tolist()


def read_csv(path):
    data = np.genfromtxt(path, delimiter=",", names=True, ndmin=1, encoding="utf-8-sig")
    if not len(data) or not {"time", "seq", *CHANNELS}.issubset(data.dtype.names or ()):
        raise ValueError(f"{path} needs time, seq and six IMU channels.")
    time, seq = data["time"], data["seq"]
    counts = np.column_stack([data[ch] for ch in CHANNELS])
    if not np.isfinite(time).all() or np.any(np.diff(time) <= 0):
        raise ValueError(f"Non-increasing or invalid timestamps in {path}.")
    if not np.all((seq == np.rint(seq)) & (seq >= 0) & (seq <= 65535)):
        raise ValueError(f"Invalid sequence numbers in {path}.")
    if not np.all((counts == np.rint(counts)) & (counts >= -32768) & (counts <= 32767)):
        raise ValueError(f"{path} must contain signed 16-bit integer counts.")
    return time, seq.astype(np.int64), counts.astype(np.int64)


def read_pair(raw_path, iir_path):
    if raw_path.resolve() == iir_path.resolve():
        raise ValueError("Select distinct RAW and IIR files.")
    t, seq, raw = read_csv(raw_path)
    other_t, other_seq, hw = read_csv(iir_path)
    if len(t) != len(other_t):
        raise ValueError(f"Unequal row counts (RAW {len(t)}, IIR {len(other_t)}).")
    # The batch recorder copies the same timestamp and sequence to both files.
    mismatch = np.flatnonzero((seq != other_seq) | (t != other_t))
    if mismatch.size:
        raise ValueError(f"Sequence or time mismatch at CSV line {mismatch[0]+2}. Check the pair.")
    return t - t[0], seq, raw, hw


def capture(args, path):
    import serial
    data = bytearray()
    with serial.Serial(args.port, args.baud, timeout=0.2) as port:
        port.reset_input_buffer()
        print(f"Capturing {args.seconds:g} s on {args.port}.")
        if args.from_reset:
            print("Press the PL reset button now.")
        end = time.monotonic() + args.seconds
        while time.monotonic() < end:
            data.extend(port.read(port.in_waiting or 1))
    path.write_bytes(data)
    print(f"Saved capture to {path}")


def read_binary(path, from_reset):
    """Consume whole validated frames, including the newer type 2 FIR packets."""
    data = path.read_bytes()
    pos = bad = unpaired = 0
    pending = None
    rows = []
    while True:
        start = data.find(SYNC, pos)
        if start < 0 or start + PACKET.size > len(data):
            break
        frame = data[start:start + PACKET.size]
        if sum(frame[2:-1]) & 255 != frame[-1]:
            bad += 1
            pos = start + 1
            continue
        pos = start + PACKET.size
        _, kind, seq, ticks, *values, _ = PACKET.unpack(frame)
        if kind not in (RAW, IIR) or (seq == ticks == 0 and not any(values)):
            continue
        if kind == RAW:
            unpaired += pending is not None
            pending = seq, ticks, values
        elif pending is not None and pending[:2] == (seq, ticks):
            rows.append((seq, ticks, *pending[2], *values))
            pending = None
        else:
            unpaired += 1
    unpaired += pending is not None
    print(f"{len(rows)} RAW/IIR pairs, {bad} checksum errors, {unpaired} unpaired packets")
    if not rows:
        raise ValueError("No matching packets. Check SEND_RAW and SEND_IIR in Vitis.")
    a = np.asarray(rows, dtype=np.int64)
    # UART may already be streaming when the reset button is pressed.
    if from_reset:
        resets = np.flatnonzero((a[1:, 0] == 1) & (np.diff(a[:, 1]) < 0))
        if resets.size:
            a = a[resets[-1]+1:]
    dt = np.diff(a[:, 1]) % (1 << 32)
    if np.any((dt == 0) | (dt > (1 << 31))):
        raise ValueError("Timestamp discontinuity. Check for a reset during capture.")
    t = np.r_[0, np.cumsum(dt)] / CLK_HZ
    return t, a[:, 0], a[:, 2:8], a[:, 8:14]


def analyse(path, data, q, args):
    t, seq, raw, hw = data
    if args.from_reset and seq[0] != 1:
        raise ValueError("Reset check requires seq 1. For a normal recording omit --from-reset.")
    step = np.diff(seq) % 65536  # the counter wraps from 65535 to 0
    if np.any(step == 0):
        raise ValueError("Repeated sequence number.")
    gaps = np.flatnonzero(step != 1) + 1
    edges = np.r_[0, gaps, len(seq)]
    tol = args.tol if args.tol is not None else (0 if args.from_reset else 1)
    model = np.zeros_like(raw)
    valid = np.zeros(len(seq), dtype=bool)
    starts = []
    for start, stop in zip(edges[:-1], edges[1:]):
        # A gap loses feedback history. Restart the reference and allow it
        # to settle again. Neither stream is shifted to compensate group delay.
        model[start:stop], _ = filter_fixed(raw[start:stop], q)
        skip = 0 if args.from_reset and start == 0 else args.skip
        first = min(start + skip, stop)
        starts.append(first)
        valid[first:stop] = True

    error = np.abs(hw - model)
    bad = valid & np.any(error > tol, axis=1)
    n = int(valid.sum())
    if bad.any():
        status = "FAIL"
    elif not n or not np.any(np.abs(model[valid] - raw[valid]) > tol):
        status = "INCONCLUSIVE"
    elif len(gaps):
        status = "INCOMPLETE"
    else:
        status = "PASS"
    print(f"\n{path}  [{status}]")
    print(f"  {n}/{len(t)} samples per channel checked, {len(gaps)} gaps, "
          f"{bad.sum()} samples above tolerance ({tol} counts)")
    if n:
        peaks = error[valid].max(axis=0)
        print("  Maximum absolute error in counts  " +
              "  ".join(f"{ch}={v}" for ch, v in zip(CHANNELS, peaks)))
        print(f"  Exactly equal values  {100*np.mean(error[valid] == 0):.2f}%")
    if bad.any():
        i = np.flatnonzero(bad)[0]
        j = np.argmax(error[i])
        print(f"  First mismatch at t={t[i]:.6f} s, seq={seq[i]}, {CHANNELS[j]}  "
              f"FPGA={hw[i,j]}  Python={model[i,j]}")
    elif not n:
        print("  No continuous segment extends past the warm-up interval.")
    elif status == "INCONCLUSIVE":
        print("  RAW itself meets the tolerance. Try a gesture with more motion.")
    elif len(gaps):
        print("  Compared samples match within tolerance. The capture has missing data.")
    return dict(t=t, raw=raw, hw=hw, model=model, valid=valid, edges=edges, starts=starts,
                status=status, bad=int(bad.sum()), path=path, tol=tol)


def plot(result, output, show):
    """Show six traces and the largest absolute error across axes at each time."""
    t, raw, hw, model = (result[k] for k in ("t", "raw", "hw", "model"))
    valid, edges, path = result["valid"], result["edges"], result["path"]
    status = result["status"]
    colours = {"PASS": "#08765f", "FAIL": "#b82735",
               "INCOMPLETE": "#a65b00", "INCONCLUSIVE": "#a65b00"}
    fig, axes = plt.subplots(7, 1, figsize=(11, 9.5), sharex=True)
    fig.subplots_adjust(left=.095, right=.97, top=.855, bottom=.075, hspace=.23)
    fig.text(.095, .957, f"IIR verification  /  {path.name}", fontsize=16, weight="bold")
    fig.text(.97, .957, status, ha="right", fontsize=15, color=colours[status], weight="bold")
    fig.text(.095, .922, f"Tolerance ±{result['tol']}    |    {valid.sum()} of {len(t)} samples checked"
             f"    |    {result['bad']} above tolerance    |    {len(edges)-2} sequence gaps",
             fontsize=10, color="#364653")
    err = np.abs(hw-model).max(axis=1)
    for i, ax in enumerate(axes):
        ax.grid(color="#dce3e9", linewidth=.65)
        ax.set_axisbelow(True)
        ax.spines[["top", "right"]].set_visible(False)
        ax.tick_params(labelsize=9)
        ax.set_ylabel(CHANNELS[i] if i < 6 else "Max |error|", fontsize=10)
        # Plot segments individually. A connecting line across a lost packet
        # would suggest data were measured there.
        for start, first, stop in zip(edges[:-1], result["starts"], edges[1:]):
            if start < first:
                ax.axvspan(t[start], t[min(first, stop-1)], color="#f8eaca", zorder=-1)
            if i < 6:
                ax.plot(t[start:stop], raw[start:stop, i], color="#8997a4", lw=.85, label="RAW")
                ax.plot(t[start:stop], hw[start:stop, i], color="#096591", lw=1.9, label="FPGA IIR")
                ax.plot(t[first:stop], model[first:stop, i], "--", color="#ef8123", lw=1.15,
                        label="Python fixed-point IIR")
            else:
                ax.plot(t[first:stop], err[first:stop], color="#273f53", lw=1)
    bad = valid & (err > result["tol"])
    axes[-1].axhline(result["tol"], ls="--", lw=.9, color="#a65b00")
    axes[-1].scatter(t[bad], err[bad], s=15, color="#bc2638", zorder=3)
    peak = max(1, result["tol"], err[valid].max(initial=0))
    axes[-1].set_ylim(-.05 * peak, 1.15 * peak)
    axes[-1].set_xlabel("Time [s]")
    if len(t) > 1:
        axes[-1].set_xlim(0, t[-1])
    handles = list(axes[0].lines[:3]) + list(axes[0].patches[:1])
    fig.legend(handles, ["RAW", "FPGA IIR", "Python fixed-point IIR", "IIR warm-up"],
               loc="upper left", bbox_to_anchor=(.086, .91), ncol=4, frameon=False, fontsize=10)
    fig.text(.016, .49, "Signed sensor counts", rotation=90, va="center", color="#45515a")

    # Keep verification artefacts outside the recording trees.
    if path.suffix.lower() == ".csv":
        folder = output / "hw_check"
        if IIR_DIR in path.parents:
            folder = folder / path.relative_to(IIR_DIR).parent
        image = folder / f"{path.stem}_iir_check.png"
    else:
        image = output / "hw_check.png"
    image.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(image, dpi=155)
    print(f"Plot saved to {image}")
    if show:
        plt.show()
    plt.close(fig)


def recordings(args):
    if args.iir:
        if not args.file:
            raise ValueError("Pass both --raw raw.csv and --iir hardware.csv.")
        return [(args.file.resolve(), args.iir.resolve())]
    if args.file:
        p = args.file.resolve()
        for root in (RAW_DIR, IIR_DIR):
            if root in p.parents:
                rel = p.relative_to(root)
                return [(RAW_DIR / rel, IIR_DIR / rel)]
        raise ValueError("For files outside the recorder folders, use --raw and --iir together.")
    files = sorted(IIR_DIR.rglob("*.csv"), key=lambda p: p.stat().st_mtime_ns, reverse=True)
    if not files:
        raise ValueError(f"No FPGA IIR CSVs in {IIR_DIR}. Record a trial or use --raw and --iir.")
    return [(RAW_DIR / f.relative_to(IIR_DIR), f) for f in (files if args.all else files[:1])]


def main():
    ap = argparse.ArgumentParser(description="Check the FPGA IIR against iir_design.filter_fixed.")
    src = ap.add_mutually_exclusive_group()
    src.add_argument("--file", "--raw", type=Path, help="Trial CSV or binary UART capture")
    src.add_argument("--all", action="store_true", help="Check all IIR CSVs, plot the worst trial")
    src.add_argument("--port", help="Record UART data, e.g. COM10")
    ap.add_argument("--iir", type=Path, help="Explicit FPGA CSV paired with --raw")
    ap.add_argument("--design", type=Path, default=DESIGN)
    ap.add_argument("--baud", type=int, default=115200)
    ap.add_argument("--seconds", type=float, default=30)
    ap.add_argument("--from-reset", action="store_true", help="Begin at the first sample after PL reset")
    ap.add_argument("--skip", type=int, default=100, help="Warm-up samples when state is unknown")
    ap.add_argument("--tol", type=int, help="Allowed absolute error in counts (1, or 0 from reset)")
    ap.add_argument("--no-show", action="store_true", help="Save the plot without opening a window")
    args = ap.parse_args()
    if args.skip < 0 or (args.tol is not None and args.tol < 0):
        ap.error("--skip and --tol must be nonnegative.")
    if args.seconds <= 0 or not np.isfinite(args.seconds) or args.baud <= 0:
        ap.error("Duration and baud rate must be positive.")
    if args.iir and (not args.file or args.file.suffix.lower() != ".csv"):
        ap.error("Pass --raw raw.csv together with --iir hardware.csv.")
    if args.no_show:
        plt.switch_backend("Agg")
    q = read_design(args.design)
    output = args.design.resolve().parent
    if args.port:
        path = output / "capture.bin"
        capture(args, path)
        pairs = [(None, path)]
    elif args.file and args.file.suffix.lower() != ".csv":
        pairs = [(None, args.file.resolve())]
    else:
        pairs = recordings(args)

    example = None
    passes = failures = invalid = 0
    worst = (-1, -1)
    severity = {"PASS": 0, "INCOMPLETE": 1, "INCONCLUSIVE": 2, "FAIL": 3}
    for raw, path in pairs:
        try:
            data = read_pair(raw, path) if raw else read_binary(path, args.from_reset)
            result = analyse(path, data, q, args)
        except (OSError, ValueError) as exc:
            print(f"\n{path}  [INVALID]  {exc}")
            invalid += 1
            continue
        status = result["status"]
        passes += status == "PASS"
        failures += status == "FAIL"
        rank = (severity[status], result["bad"])
        if rank > worst:
            worst, example = rank, result
    if args.all:
        print(f"\n{len(pairs)} trials, {passes} passed, {failures} failed, "
              f"{invalid} invalid, {len(pairs)-passes-failures-invalid} unresolved")
    if example is not None:
        plot(example, output, not args.no_show)
    return 1 if failures else (0 if passes == len(pairs) else 2)


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, ValueError, KeyError, TypeError, ImportError) as exc:
        raise SystemExit(f"Cannot complete IIR verification. {exc}")


