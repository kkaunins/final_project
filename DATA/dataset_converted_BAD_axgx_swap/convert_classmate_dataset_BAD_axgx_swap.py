"""Convert the classmate's dataset (DATA/dataset_raw) to the format of our gesture recorder.

Input : <src>/<class>/<class>_<user>_<epoch_ms>_r<NNN>.csv
        header timestamp_us,btn,ax,ay,az,gx,gy,gz  (int16 counts, 104 Hz synthetic timestamps)
Output: <out>/session_<user>/<class>/<class>_<NNN>.csv
        header time,seq,gx,gy,gz,ax,ay,az           (same as gesture_recorder.py RAW files)
        + <out>/manifest.csv  one row per input file (kept or skipped, and why)
        + <out>/meta.json     what was changed and why

Fixes applied:
  * ax and gx are swapped in the source header (checked on all idle files: only with the swap
    does the accelerometer read 1 g, 8000-8170 counts at +-4 g). Disable with --no-swap.
  * rows that do not have 8 integer fields are dropped (one file has a truncated last row).
  * recordings shorter than --min-samples are skipped (default 104 = 1 s).
  * time = (timestamp_us - first) / 1e6 s; seq = 0..N-1 (synthetic: the source has no sequence
    number, so dropped samples cannot be detected).
The source files are only read, never modified.

    python convert_classmate_dataset.py
    python convert_classmate_dataset.py --src ../../DATA/dataset_raw --out ../../DATA/dataset_converted
"""
import argparse
import csv
import json
import re
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]                                   # course_project
SRC_HEADER = ["timestamp_us", "btn", "ax", "ay", "az", "gx", "gy", "gz"]
OUT_HEADER = ["time", "seq", "gx", "gy", "gz", "ax", "ay", "az"]
NAME_RE = re.compile(r"^([a-z]+)_([A-Za-z]+)_(\d+)_r(\d+)\.csv$")
G_COUNTS = 8192                                          # 1 g at +-4 g (LSM6DSO, CTRL1_XL = 0x40)


def read_rows(path):
    """Integer rows with exactly 8 fields, and the line numbers of the rows that were dropped."""
    lines = path.read_text().splitlines()
    if [h.strip() for h in lines[0].split(",")] != SRC_HEADER:
        raise ValueError(f"unexpected header {lines[0]!r}")
    rows, bad = [], []
    for n, line in enumerate(lines[1:], start=2):
        parts = line.split(",")
        try:
            if len(parts) != len(SRC_HEADER):
                raise ValueError
            rows.append([int(p) for p in parts])
        except ValueError:
            bad.append(n)
    return np.array(rows, dtype=np.int64).reshape(-1, len(SRC_HEADER)), bad


def convert(a, swap):
    """Source columns -> (time_s, gx gy gz ax ay az)."""
    c = {h: a[:, i] for i, h in enumerate(SRC_HEADER)}
    if swap:
        c["ax"], c["gx"] = c["gx"], c["ax"]
    t = (c["timestamp_us"] - c["timestamp_us"][0]) / 1e6
    imu = np.column_stack([c[k] for k in ("gx", "gy", "gz", "ax", "ay", "az")])
    return t, imu


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--src", type=Path, default=ROOT / "DATA" / "dataset_raw")
    ap.add_argument("--out", type=Path, default=ROOT / "DATA" / "dataset_converted")
    ap.add_argument("--min-samples", type=int, default=104, help="skip shorter recordings (default 104 = 1 s)")
    ap.add_argument("--no-swap", action="store_true", help="keep the source ax/gx columns as labelled")
    ap.add_argument("--force", action="store_true", help="write into an existing, non-empty output folder")
    args = ap.parse_args()
    swap = not args.no_swap

    files = sorted(args.src.glob("*/*.csv"))
    if not files:
        raise SystemExit(f"No CSV files in {args.src}")
    if args.out.exists() and any(args.out.iterdir()) and not args.force:
        raise SystemExit(f"{args.out} is not empty. Use --force to overwrite.")

    # Number the kept recordings per user and class in time order (epoch in the file name).
    parsed = []
    for f in files:
        m = NAME_RE.match(f.name)
        if not m or m.group(1) != f.parent.name:
            raise SystemExit(f"Unexpected file name or folder: {f}")
        parsed.append((m.group(2).lower(), m.group(1), int(m.group(3)), int(m.group(4)), f))
    parsed.sort()

    manifest, counters = [], {}
    idle_g = []
    for user, cls, epoch, rep, f in parsed:
        a, bad = read_rows(f)
        row = dict(source=f.relative_to(args.src).as_posix(), user=user, label=cls, epoch_ms=epoch,
                   rep=rep, samples=len(a), dropped_rows=len(bad), output="", status="")
        if len(a) < args.min_samples:
            row["status"] = f"skipped: {len(a)} samples < {args.min_samples}"
            manifest.append(row)
            continue
        t, imu = convert(a, swap)
        dt = np.diff(t)
        if np.any(dt <= 0):
            row["status"] = "skipped: timestamps not increasing"
            manifest.append(row)
            continue
        if np.abs(imu).max() > 32767:
            row["status"] = "skipped: value outside int16"
            manifest.append(row)
            continue

        key = (user, cls)
        counters[key] = counters.get(key, 0) + 1
        out = args.out / f"session_{user}" / cls / f"{cls}_{counters[key]:03d}.csv"
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(OUT_HEADER)
            for k in range(len(t)):
                w.writerow([f"{t[k]:.6f}", k & 0xFFFF, *imu[k].tolist()])
        g = float(np.linalg.norm(imu[:, 3:6], axis=1).mean()) / G_COUNTS
        if cls == "idle":
            idle_g.append(g)
        row.update(output=out.relative_to(args.out).as_posix(), mean_accel_g=round(g, 3),
                   status="ok" + (f", {len(bad)} malformed row(s) dropped" if bad else ""))
        manifest.append(row)

    fields = ["source", "user", "label", "epoch_ms", "rep", "samples", "dropped_rows", "mean_accel_g", "output", "status"]
    with (args.out / "manifest.csv").open("w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=fields)
        w.writeheader()
        w.writerows(manifest)

    kept = [r for r in manifest if r["status"].startswith("ok")]
    users = sorted({r["user"] for r in manifest})
    labels = sorted({r["label"] for r in manifest})
    counts = {u: {c: sum(r["user"] == u and r["label"] == c for r in kept) for c in labels} for u in users}
    meta = {
        "source": str(args.src), "source_format": SRC_HEADER, "output_format": OUT_HEADER,
        "units": "int16 counts; accel +-4 g (8192 counts/g), gyro full scale unconfirmed",
        "sampling": "timestamps in the source are synthetic (exactly 9615 us = 104.00 Hz); "
                    "seq is synthetic 0..N-1, sample drops cannot be detected",
        "ax_gx_swapped": swap, "min_samples": args.min_samples,
        "note": "source signals are already low-pass filtered (little energy above 25 Hz); "
                "not equivalent to the RAW stream of our recording build",
        "files_in": len(manifest), "files_kept": len(kept),
        "files_skipped": len(manifest) - len(kept),
        "rows_dropped": sum(r["dropped_rows"] for r in manifest),
        "kept_per_user_and_label": counts,
    }
    if idle_g:
        meta["idle_mean_accel_g"] = {"min": round(min(idle_g), 3), "median": round(float(np.median(idle_g)), 3),
                                     "max": round(max(idle_g), 3)}
    (args.out / "meta.json").write_text(json.dumps(meta, indent=2))

    print(f"{len(kept)}/{len(manifest)} recordings written to {args.out}")
    for r in manifest:
        if not r["status"].startswith("ok") or r["dropped_rows"]:
            print(f"  {r['source']}: {r['status']}")
    print("kept per user/label:", json.dumps(counts))
    if idle_g:
        print("idle |accel| [g] min/median/max:", meta["idle_mean_accel_g"])


if __name__ == "__main__":
    main()
