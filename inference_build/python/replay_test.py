"""Deterministic on-board test: send held-out windows to the board, compare with the Python reference.

    python replay_test.py                    # all test windows of every set (raw, IIR, FIR), ~20 min
    python replay_test.py --max 200          # first 200 windows per set
    python replay_test.py --sets iir

The board runs the full PS + PL inference path on each window (normalisation in the PS, CNN and SNN
accelerators in the PL, and the same networks in software on the ARM core) and returns logits,
scores, spike counts and timings. A window passes when the board's CNN logits, SNN scores and spike
counts are identical to python/models.py (results/replay_set.npz) and software == hardware on board.

Writes results/board_replay.json (summary) and results/board_replay_windows.csv (every window).
"""
import argparse
import csv
import json
import time

import numpy as np

import board_link as bl
import data

RES = data.IB / "results"


def frame(set_idx, wid, W):
    payload = W.astype("<i2").tobytes()
    assert len(payload) == data.WIN * 6 * 2
    return b"R" + bytes([set_idx, wid & 0xFF, (wid >> 8) & 0xFF]) + payload + bytes([sum(payload) & 0xFF])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default=bl.PORT)
    ap.add_argument("--max", type=int, default=0, help="windows per set (0 = all)")
    ap.add_argument("--sets", nargs="+", default=["raw", "iir", "fir"])
    args = ap.parse_args()

    z = np.load(RES / "replay_set.npz")
    sets = list(z["sets"])
    b = bl.Board(args.port)
    b.send(b"q")
    time.sleep(0.3)
    list(b.packets())
    info = b.info()
    if info is None:
        raise SystemExit("no answer from the board (is the inference firmware running? COM port free?)")
    cps = info["cps"]
    print(f"board ok, timer {cps} Hz")

    rows, summary = [], {"timer_hz": cps}
    for name in args.sets:
        si = sets.index(name)
        W, y = z[f"{name}_W"], z[f"{name}_y"]
        exp_c, exp_s = z[f"{name}_cnn_logits"], z[f"{name}_snn_scores"]
        exp_nin, exp_nh = z[f"{name}_snn_nin"], z[f"{name}_snn_nhid"]
        n = len(W) if args.max <= 0 else min(args.max, len(W))
        t0 = time.time()
        for i in range(n):
            wid = i & 0xFFFF
            r = None
            for attempt in range(3):
                b.send(frame(si, wid, W[i]))
                r = b.wait_for(lambda p: p["type"] in (bl.REPLAY, bl.ERROR) and p["id"] == wid, 5.0)
                if r is not None and r["type"] == bl.REPLAY:
                    break
                time.sleep(0.5)
                list(b.packets())
            if r is None or r["type"] != bl.REPLAY:
                rows.append(dict(set=name, i=i, label=int(y[i]), ok_cnn=0, ok_snn=0, error="no reply"))
                continue
            ok_c = r["cnn_logits"] == list(map(int, exp_c[i])) and r["cnn_cls"] == int(np.argmax(exp_c[i]))
            ok_s = (r["snn_scores"] == list(map(int, exp_s[i])) and r["snn_cls"] == int(np.argmax(exp_s[i]))
                    and r["n_in"] == int(exp_nin[i]) and r["n_hid"] == int(exp_nh[i]))
            rows.append(dict(set=name, i=i, label=int(y[i]), cnn_cls=r["cnn_cls"], snn_cls=r["snn_cls"],
                             ok_cnn=int(ok_c), ok_snn=int(ok_s), sw_eq_hw=r["flags"],
                             n_in=r["n_in"], n_hid=r["n_hid"],
                             **{k: r[k] for k in ("t_prep", "t_load_cnn", "t_cnn", "t_load_snn", "t_snn", "t_cnn_sw", "t_snn_sw")}))
            if (i + 1) % 50 == 0:
                print(f"  {name}: {i + 1}/{n} ({time.time() - t0:.0f} s)", flush=True)
        R = [r for r in rows if r["set"] == name and "t_cnn" in r]
        us = lambda k: float(np.mean([r[k] for r in R]) / cps * 1e6) if R else None
        summary[name] = dict(
            windows=n, replies=len(R),
            cnn_bit_exact=sum(r["ok_cnn"] for r in R), snn_bit_exact=sum(r["ok_snn"] for r in R),
            sw_equals_hw_both=sum(r["sw_eq_hw"] == 3 for r in R),
            cnn_acc=float(np.mean([r["cnn_cls"] == r["label"] for r in R])) if R else None,
            snn_acc=float(np.mean([r["snn_cls"] == r["label"] for r in R])) if R else None,
            mean_us=dict(prep=us("t_prep"), load_cnn=us("t_load_cnn"), cnn_pl=us("t_cnn"), load_snn=us("t_load_snn"),
                         snn_pl=us("t_snn"), cnn_arm=us("t_cnn_sw"), snn_arm=us("t_snn_sw")),
            snn_pl_us_min_max=[float(min(r["t_snn"] for r in R) / cps * 1e6), float(max(r["t_snn"] for r in R) / cps * 1e6)] if R else None,
            seconds=time.time() - t0)
        print(name, json.dumps(summary[name], indent=1), flush=True)

    b.send(b"v")
    b.close()
    (RES / "board_replay.json").write_text(json.dumps(summary, indent=1))
    keys = sorted({k for r in rows for k in r})
    with open(RES / "board_replay_windows.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=keys)
        w.writeheader()
        w.writerows(rows)
    print("written results/board_replay.json and board_replay_windows.csv")


if __name__ == "__main__":
    main()
