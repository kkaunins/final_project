"""Convert the classmate's dataset (DATA/dataset_raw) to the format of our gesture recorder (v2).

Input : <src>/<class>/<class>_<user>_<epoch_ms>_r<NNN>.csv
        header timestamp_us,btn,ax,ay,az,gx,gy,gz  (int16 counts)
Output: <out>/session_<user>/<class>/<class>_<NNN>.csv
        header time,seq,gx,gy,gz,ax,ay,az           (same as gesture_recorder.py RAW files)
        + <out>/manifest.csv  one row per input file (kept or skipped, and why)
        + <out>/meta.json     what was changed and why

What the source really contains (classmate, 17/12/2026):
  accel +-4 g (CTRL1_XL = 0x40), gyro +-250 dps (CTRL2_G = 0x40), 104 Hz ODR, no filtering except the
  IMU's own anti-aliasing (accel LPF1 52 Hz, gyro LPF 33 Hz). Timestamps are synthetic (9615 us); the real
  rate was ~102 Hz. Clips were cut by hand. btn is unused.
  His address counter (Addr_ctrl.vhd) was not reset, so the six columns are ROTATED BY ONE position:
      file column : ax  ay  az  gx  gy  gz
      true signal : gz  ax  ay  az  gx  gy
  Checked here: every recording that has a still moment (1032 of 1990) has gravity in the file's
  ay, az, gx columns; no file clearly fits a different rotation. The v1 converter only swapped ax and gx,
  which puts the right signals in each sensor but in the order (z, x, y) -> renamed *_BAD_axgx_swap.

Fixes applied:
  * column rotation undone (--shift, default 1); each file's quietest 0.3 s is checked and a file whose
    still part clearly contradicts the rotation is skipped.
  * gyro rescaled from +-250 dps to +-500 dps (our board, CTRL.vhd: CTRL2_G = 0x44): value // 2 with
    rounding. Disable with --keep-gyro-scale.
  * rows that do not have 8 integer fields are dropped; recordings shorter than --min-samples are skipped.
  * single-sample jumps of exactly a multiple of 256 (byte-swap glitches) are counted in the manifest
    (not changed).
  * time = (timestamp_us - first) / 1e6 s; seq = 0..N-1 (synthetic).
The source files are only read, never modified.

    python convert_classmate_dataset.py
    python convert_classmate_dataset.py --src ../dataset_raw --out ../dataset_converted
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
TRUE_ORDER = ["ax", "ay", "az", "gx", "gy", "gz"]        # IMU signals in the order of the file's 6 columns, unshifted
NAME_RE = re.compile(r"^([a-z]+)_([A-Za-z]+)_(\d+)_r(\d+)\.csv$")
G_COUNTS = 8192                                          # 1 g at +-4 g
QUIET_N, QUIET_SD = 31, 400                              # 0.3 s window, max std [counts] to count as still
FIT_OK, FIT_BAD = 1500, 3000                             # gravity-fit error [counts]


def read_rows(path):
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


def gravity_fit(six, shift):
    """Error of 'shift' on the quietest 0.3 s: | |accel| - 1 g | + |gyro|. None if the file never rests."""
    from numpy.lib.stride_tricks import sliding_window_view
    w = sliding_window_view(six.astype(float), QUIET_N, axis=0)           # (n, 6, QUIET_N)
    sd = w.std(-1).max(-1)
    i = int(sd.argmin())
    if sd[i] >= QUIET_SD:
        return None, None
    m = w[i].mean(-1)
    err = [abs(np.linalg.norm(np.roll(m, -k)[:3]) - G_COUNTS) + np.linalg.norm(np.roll(m, -k)[3:]) for k in range(6)]
    return err[shift], int(np.argmin(err))


def unshift(six, shift):
    """File columns (ax..gz as labelled) -> true ax, ay, az, gx, gy, gz."""
    return np.roll(six, -shift, axis=1)


def glitches(six):
    d = np.diff(six, axis=0)
    spike = (d[:-1] != 0) & (d[:-1] % 256 == 0) & (d[:-1] == -d[1:])
    return int(spike.sum())


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--src", type=Path, default=ROOT / "DATA" / "dataset_raw")
    ap.add_argument("--out", type=Path, default=ROOT / "DATA" / "dataset_converted")
    ap.add_argument("--shift", type=int, default=1, help="column rotation of the source (default 1)")
    ap.add_argument("--keep-gyro-scale", action="store_true", help="do not rescale the gyro to +-500 dps")
    ap.add_argument("--min-samples", type=int, default=104, help="skip shorter recordings (default 104 = 1 s)")
    ap.add_argument("--force", action="store_true", help="write into an existing, non-empty output folder")
    args = ap.parse_args()

    files = sorted(args.src.glob("*/*.csv"))
    if not files:
        raise SystemExit(f"No CSV files in {args.src}")
    if args.out.exists() and any(args.out.iterdir()) and not args.force:
        raise SystemExit(f"{args.out} is not empty. Use --force to overwrite.")

    parsed = []
    for f in files:
        m = NAME_RE.match(f.name)
        if not m or m.group(1) != f.parent.name:
            raise SystemExit(f"Unexpected file name or folder: {f}")
        parsed.append((m.group(2).lower(), m.group(1), int(m.group(3)), int(m.group(4)), f))
    parsed.sort()

    manifest, counters, idle_g = [], {}, []
    n_still = n_fit = 0
    for user, cls, epoch, rep, f in parsed:
        a, bad = read_rows(f)
        row = dict(source=f.relative_to(args.src).as_posix(), user=user, label=cls, epoch_ms=epoch, rep=rep,
                   samples=len(a), dropped_rows=len(bad), still_check="", glitches_256="", output="", status="")
        if len(a) < args.min_samples:
            row["status"] = f"skipped: {len(a)} samples < {args.min_samples}"
            manifest.append(row); continue
        six = a[:, 2:8]
        row["glitches_256"] = glitches(six)
        err, best = gravity_fit(six, args.shift)
        if err is None:
            row["still_check"] = "no still part"
        else:
            n_still += 1
            if err < FIT_OK:
                n_fit += 1
                row["still_check"] = f"fits shift {args.shift} ({err:.0f})"
            else:
                row["still_check"] = f"weak fit ({err:.0f}, best shift {best})"
            if err > FIT_BAD and best != args.shift:
                row["status"] = f"skipped: still part fits shift {best}, not {args.shift}"
                manifest.append(row); continue
        imu6 = unshift(six, args.shift)                                       # ax ay az gx gy gz
        if not args.keep_gyro_scale:
            g = imu6[:, 3:]
            imu6[:, 3:] = np.where(g >= 0, (g + 1) // 2, -((-g + 1) // 2))  # round half away from zero
        t = (a[:, 0] - a[0, 0]) / 1e6
        if np.any(np.diff(t) <= 0):
            row["status"] = "skipped: timestamps not increasing"
            manifest.append(row); continue
        imu = imu6[:, [3, 4, 5, 0, 1, 2]]                                     # gx gy gz ax ay az

        key = (user, cls)
        counters[key] = counters.get(key, 0) + 1
        out = args.out / f"session_{user}" / cls / f"{cls}_{counters[key]:03d}.csv"
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(OUT_HEADER)
            for k in range(len(t)):
                w.writerow([f"{t[k]:.6f}", k & 0xFFFF, *imu[k].tolist()])
        gm = float(np.linalg.norm(imu[:, 3:6], axis=1).mean()) / G_COUNTS
        if cls == "idle":
            idle_g.append(gm)
        row.update(output=out.relative_to(args.out).as_posix(), mean_accel_g=round(gm, 3),
                   status="ok" + (f", {len(bad)} malformed row(s) dropped" if bad else ""))
        manifest.append(row)

    fields = ["source", "user", "label", "epoch_ms", "rep", "samples", "dropped_rows", "still_check",
              "glitches_256", "mean_accel_g", "output", "status"]
    with (args.out / "manifest.csv").open("w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=fields)
        w.writeheader()
        w.writerows(manifest)

    kept = [r for r in manifest if r["status"].startswith("ok")]
    users = sorted({r["user"] for r in manifest})
    labels = sorted({r["label"] for r in manifest})
    counts = {u: {c: sum(r["user"] == u and r["label"] == c for r in kept) for c in labels} for u in users}
    meta = {
        "converter": "v2 (column rotation fixed, gyro rescaled)",
        "source": str(args.src), "source_format": SRC_HEADER, "output_format": OUT_HEADER,
        "column_shift": args.shift,
        "file_column_to_true_signal": {SRC_HEADER[2 + i]: TRUE_ORDER[(i - args.shift) % 6] for i in range(6)},
        "units": "int16 counts; accel +-4 g (8192 counts/g); gyro "
                 + ("+-250 dps as recorded" if args.keep_gyro_scale else "rescaled to +-500 dps (= our board)"),
        "sampling": "104 Hz ODR, timestamps synthetic (9615 us); real rate ~102 Hz",
        "filtering": "none except the IMU anti-aliasing (accel LPF1 52 Hz, gyro LPF 33 Hz)",
        "still_check": {"files_with_still_part": n_still, "fit_the_shift": n_fit},
        "files_in": len(manifest), "files_kept": len(kept), "files_skipped": len(manifest) - len(kept),
        "rows_dropped": sum(r["dropped_rows"] for r in manifest),
        "glitches_256_total": int(sum(r["glitches_256"] or 0 for r in manifest)),
        "kept_per_user_and_label": counts,
    }
    if idle_g:
        meta["idle_mean_accel_g"] = {"min": round(min(idle_g), 3), "median": round(float(np.median(idle_g)), 3),
                                     "max": round(max(idle_g), 3)}
    (args.out / "meta.json").write_text(json.dumps(meta, indent=2))

    print(f"{len(kept)}/{len(manifest)} recordings written to {args.out}")
    for r in manifest:
        if not r["status"].startswith("ok"):
            print(f"  {r['source']}: {r['status']}")
    print("still check:", meta["still_check"], " byte-swap glitches:", meta["glitches_256_total"])
    print("kept per user/label:", json.dumps(counts))
    if idle_g:
        print("idle |accel| [g] min/median/max:", meta["idle_mean_accel_g"])


if __name__ == "__main__":
    main()
