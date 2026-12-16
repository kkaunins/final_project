"""Compare saved RAW, FPGA FIR and FPGA IIR recordings of the same gesture.

Put this script beside gesture_data, gesture_data_fir and gesture_data_iir.
Requires numpy, scipy and matplotlib. No board connection is used.

    python compare_filters.py
    python compare_filters.py --gesture square --no-show
    python compare_filters.py --session session_20261216_123456_000000
    python compare_filters.py --split val
    python compare_filters.py --file gesture_data/session_.../circle/circle_001.csv

The default includes all available trials except those labelled test. A split
file, if present, maps session/gesture/filename.csv to train, val or test.
Unassigned trials are reported separately. Use --split test only once the
design, metrics and selection criteria have been fixed.

Outputs are written under filter_comparison. The input files stay unchanged.
    per_recording.csv   one row per trial, sensor and filter
    per_axis.csv        six axes, each using its sensor's estimated delay
    summary.csv         medians and 25th/75th percentiles within each class
    skipped.csv         incomplete or invalid triplets and reasons
    comparison.png      newest valid motion example, or idle if only idle exists

Positive attenuation = 10*log10(RAW power / filtered power) in the high band.
Positive delay = filtered lags RAW. This measures waveform delay, not PL runtime.
NRMSE = 100*RMSE / RMS of band-limited RAW. RAW is a noisy reference, so this
is a relative change metric. Blank fields are undefined or inapplicable.
"""

import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path

import numpy as np
from scipy import signal
from scipy.interpolate import CubicSpline


# 1. Configuration and recording selection ----------------------------------
HERE = Path(__file__).resolve().parent
FOLDERS = {"RAW": "gesture_data", "FIR": "gesture_data_fir", "IIR": "gesture_data_iir"}
CHANNELS = ("gx", "gy", "gz", "ax", "ay", "az")
SENSORS = {"gyro": slice(0, 3), "accel": slice(3, 6)}

# Analysis bands follow the design scripts. Check the choice against your
# training spectra and idle trials before interpreting attenuation as noise.
MOTION_HZ = (0.5, 8.0)       # band used for delay, RMSE and shape correlation
NOISE_FROM_HZ = 25.0         # stopband start, upper limit is the measured Nyquist
MAX_LAG_S = 0.15             # search both directions to reveal unexpected leads
EDGE_S = 0.25                # common margin for alignment and edge effects
MAX_STEP_DEVIATION = 0.10    # relative timing tolerance for uniform-sampling analysis


def options():
    parser = argparse.ArgumentParser(description="Compare measured FIR and IIR outputs offline.")
    parser.add_argument("--root", type=Path, default=HERE, help="Parent of the three CSV folders")
    parser.add_argument("--file", type=Path, help="Select one CSV from any of the three folders")
    parser.add_argument("--session", help="Session folder name")
    parser.add_argument("--gesture", help="Gesture folder, e.g. circle, square or idle")
    parser.add_argument("--split", choices=("train", "val", "test", "unassigned"))
    parser.add_argument("--split-file", type=Path, help="Default is gesture_data/split.json")
    parser.add_argument("--out", type=Path, help="Override output directory for this run")
    parser.add_argument("--no-show", action="store_true", help="Save the plot without opening it")
    args = parser.parse_args()
    args.root = args.root.resolve()
    return args


def selected_trials(args, roots):
    """Use one relative path for all three streams. Never match by filename alone."""
    manifest = args.split_file or roots["RAW"] / "split.json"
    split = {}
    if args.split_file or manifest.is_file():
        labels = json.loads(manifest.read_text(encoding="utf-8-sig"))
        if not isinstance(labels, dict):
            raise ValueError("Expected a mapping from relative CSV paths to split names.")
        for name, part in labels.items():
            if part not in ("train", "val", "test"):
                raise ValueError(f"Unknown split {part!r} in {manifest}")
            split[Path(name.replace('\\', '/'))] = part
        print(f"Using {manifest}")
    elif args.split in ("train", "val", "test"):
        raise ValueError(f"Missing split file {manifest}. Supply --split-file if stored elsewhere.")
    else:
        print("No split file. Results are exploratory and labelled unassigned.")

    if args.file:
        path = args.file.resolve()
        rel = next((path.relative_to(root) for root in roots.values() if root in path.parents), None)
        if rel is None or rel.suffix.lower() != ".csv" or len(rel.parts) != 3:
            raise ValueError("--file must point to a session/gesture/trial.csv in a recorder folder.")
        candidates = [rel]
    else:
        # A union also finds recordings for which one of the files is missing.
        candidates = sorted({p.relative_to(root) for root in roots.values()
                             for p in root.glob("*/*/*.csv")})
    for rel in candidates:
        session, gesture, _ = rel.parts
        part = split.get(rel, "unassigned")
        if args.session and session != args.session:
            continue
        if args.gesture and gesture.lower() != args.gesture.lower():
            continue
        if args.split and part != args.split:
            continue
        if not args.split and part == "test":
            if args.file:
                raise ValueError("The chosen file belongs to the test set. Use --split test explicitly.")
            continue
        yield rel, part


# 2. Read and validate a matched trial ----------------------------------------
def read_csv(path):
    data = np.genfromtxt(path, delimiter=",", names=True, ndmin=1, encoding="utf-8-sig")
    if not len(data) or not {"time", "seq", *CHANNELS}.issubset(data.dtype.names or ()):
        raise ValueError(f"{path} needs time, seq and six sensor channels.")
    t, seq = data["time"], data["seq"]
    x = np.column_stack([data[ch] for ch in CHANNELS]).astype(float)
    if not np.all(np.isfinite(t)) or np.any(np.diff(t) <= 0):
        raise ValueError(f"Invalid timestamps in {path}")
    if not np.all((seq >= 0) & (seq <= 65535) & (seq == np.rint(seq))):
        raise ValueError(f"Invalid sequence numbers in {path}")
    if not np.all((x >= -32768) & (x <= 32767) & (x == np.rint(x))):
        raise ValueError(f"Expected signed 16-bit sensor counts in {path}")
    return t, seq.astype(np.int64), x


def read_trial(roots, rel):
    missing = [key for key, root in roots.items() if not (root / rel).is_file()]
    if missing:
        raise ValueError("Missing " + ", ".join(missing))
    t, seq, raw = read_csv(roots["RAW"] / rel)
    streams = {"RAW": raw}
    for name in ("FIR", "IIR"):
        other_t, other_seq, x = read_csv(roots[name] / rel)
        if not np.array_equal(seq, other_seq) or not np.array_equal(t, other_t):
            raise ValueError(f"{name} time or sequence differs from RAW")
        streams[name] = x
    if np.any(np.diff(seq) % 65536 != 1):
        raise ValueError("Repeated or missing sample. Sequence wrap is allowed.")
    if len(t) < 3 or t[-1] - t[0] < 2 / MOTION_HZ[0]:
        raise ValueError(f"Need {2 / MOTION_HZ[0]:g} s for two cycles at {MOTION_HZ[0]:g} Hz")
    fs = (len(t) - 1) / (t[-1] - t[0])
    if fs / 2 <= NOISE_FROM_HZ:
        raise ValueError("Nyquist frequency is too low for the noise band.")
    if np.max(np.abs(np.diff(t) * fs - 1)) > MAX_STEP_DEVIATION:
        raise ValueError("Sampling intervals vary too much for the uniform-time analysis.")
    return t - t[0], fs, streams


# 3. Noise-band power --------------------------------------------------------
def spectrum(x, fs):
    """Welch PSD in counts squared per Hz, kept separate for all six axes."""
    f, p = signal.welch(x, fs=fs, axis=0, window="hann", detrend="constant",
                        nperseg=min(256, len(x)), nfft=512, scaling="density")
    df = f[1] - f[0]
    high = p[f >= NOISE_FROM_HZ].sum(axis=0) * df
    total = p[f > 0].sum(axis=0) * df
    return f, p, high, total


def power_metrics(raw_psd, filtered_psd, columns):
    # Sum powers across axes within one sensor before converting to dB.
    raw = raw_psd[2][columns].sum()
    out = filtered_psd[2][columns].sum()
    total = raw_psd[3][columns].sum()
    # A perfectly flat, quantized signal has no measurable band power.
    # Leave an undefined ratio blank instead of choosing an arbitrary floor.
    return dict(raw_high_power=raw, filtered_high_power=out,
                raw_high_pct=100 * raw / total if total > 0 else np.nan,
                attenuation_db=10 * np.log10(raw / out) if min(raw, out) > 0 else np.nan)


# 4. Delay, distortion and waveform similarity -------------------------------
def motion_band(x, fs):
    """Isolate the same motion band on all three traces for measurement only."""
    sos = signal.butter(3, MOTION_HZ, btype="bandpass", fs=fs, output="sos")
    # Zero-phase analysis introduces no additional relative lag. These data
    # never go into the training set or the causal hardware pipeline.
    return signal.sosfiltfilt(sos, x, axis=0, padtype="even", padlen=round(fs))


def correlation(x, y):
    """Pearson correlation with each axis centred independently."""
    a = x - x.mean(axis=0)
    b = y - y.mean(axis=0)
    den = np.linalg.norm(a) * np.linalg.norm(b)
    return float(np.sum(a * b) / den) if den > 1e-12 else np.nan


def align(x, y, fs):
    """One lag for an XYZ triad preserves relative timing between its axes."""
    limit = max(1, round(MAX_LAG_S * fs))
    margin = max(limit + 2, round(EDGE_S * fs))
    idx = np.arange(margin, len(x) - margin)
    ref = x[idx]
    # Positive lag means that the recorded filtered signal follows RAW.
    # Every candidate uses the same RAW interval and number of samples.
    lags = np.arange(-limit, limit + 1)
    scores = np.array([correlation(ref, y[idx + k]) for k in lags])
    if not np.isfinite(scores).all() or np.ptp(scores) < 1e-10:
        return None, "insufficient variation"
    peak = int(np.argmax(scores))
    if peak == 0 or peak == len(scores) - 1:
        return None, "peak at lag search boundary"
    # Fit a parabola around the nearest sample. An IIR delay can be fractional.
    left, middle, right = scores[peak-1:peak+2]
    curvature = left - 2 * middle + right
    offset = 0.5 * (left - right) / curvature if curvature < -1e-12 else 0.0
    delay = float(lags[peak] + offset)
    shifted = CubicSpline(np.arange(len(y)), y, axis=0)(idx + delay)
    return (delay, ref, shifted), "ok" if middle >= 0.5 else "weak correlation"


def motion_metrics(aligned, columns, fs):
    if aligned is None:
        return dict(delay_samples=np.nan, delay_ms=np.nan, rmse_counts=np.nan,
                    nrmse_pct=np.nan, shape_r=np.nan)
    lag, ref, shifted = aligned
    x, y = ref[:, columns], shifted[:, columns]
    rmse = np.sqrt(np.mean((x - y)**2))
    rms = np.sqrt(np.mean(x**2))
    return dict(delay_samples=lag, delay_ms=1000 * lag / fs, rmse_counts=rmse,
                nrmse_pct=100 * rmse / rms if rms > 1e-10 else np.nan,
                shape_r=correlation(x, y))


# 5. Per-trial measurements and class summaries ------------------------------
def measure(rel, part, t, fs, streams):
    session, gesture, filename = rel.parts
    idle = gesture.lower() == "idle"
    psd = {k: spectrum(x, fs) for k, x in streams.items()}
    if not idle:
        band = {k: motion_band(x, fs) for k, x in streams.items()}
    trials, axes = [], []
    for sensor, sl in SENSORS.items():
        for name in ("FIR", "IIR"):
            if idle:
                # There is no deliberate gesture whose delay we can estimate.
                aligned, note = None, "idle"
            else:
                aligned, note = align(band["RAW"][:, sl], band[name][:, sl], fs)
            info = dict(split=part, session=session, gesture=gesture, file=filename,
                        sensor=sensor, filter=name, samples=len(t), fs_hz=fs, note=note,
                        motion_low_hz=MOTION_HZ[0], motion_high_hz=MOTION_HZ[1],
                        high_band_start_hz=NOISE_FROM_HZ, nyquist_hz=fs / 2)
            power = power_metrics(psd["RAW"], psd[name], sl)
            motion = motion_metrics(aligned, slice(None), fs)
            trials.append({**info, **power, **motion})
            for j, ch in enumerate(CHANNELS[sl]):
                power = power_metrics(psd["RAW"], psd[name], sl.start + j)
                motion = motion_metrics(aligned, j, fs)
                axes.append(dict(**info, axis=ch, **power,
                                 sensor_delay_ms=motion["delay_ms"],
                                 rmse_counts=motion["rmse_counts"],
                                 nrmse_pct=motion["nrmse_pct"], shape_r=motion["shape_r"]))
    return trials, axes, psd


def summarise(rows):
    """Weight each recording equally. Never pool gyro and acceleration counts."""
    groups = defaultdict(list)
    keys = ("split", "gesture", "sensor", "filter")
    for row in rows:
        groups[tuple(row[k] for k in keys)].append(row)
    table = []
    for group, records in sorted(groups.items()):
        summary = dict(zip(keys, group))
        summary["trials"] = len(records)
        summary["power_trials"] = sum(np.isfinite(r["attenuation_db"]) for r in records)
        summary["motion_trials"] = sum(np.isfinite(r["delay_ms"]) for r in records)
        summary["weak_peaks"] = sum(r["note"] == "weak correlation" for r in records)
        for key in ("raw_high_pct", "attenuation_db", "delay_ms", "rmse_counts",
                    "nrmse_pct", "shape_r"):
            values = [r[key] for r in records if np.isfinite(r[key])]
            stats = np.percentile(values, [50, 25, 75]) if values else [np.nan] * 3
            for label, value in zip(("median", "p25", "p75"), stats):
                summary[f"{key}_{label}"] = value
        table.append(summary)
    return table


def save_table(path, rows):
    def cell(value):
        if isinstance(value, (float, np.floating)):
            return f"{value:.9g}" if np.isfinite(value) else ""
        return value

    fields = list(rows[0]) if rows else ["recording", "reason"]
    with path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=fields)
        writer.writeheader()
        for row in rows:
            writer.writerow({key: cell(val) for key, val in row.items()})


def print_summary(table):
    print("\nMedians per recording. A dash means the metric is unavailable.")
    print(f"{'Split':<11} {'Gesture':<10} {'Sensor':<7} {'Path':<4} {'N':>4}"
          "   Drop dB  Lag ms   RMSE   NRMSE %   Shape r")
    for row in table:
        print(f"{row['split']:<11} {row['gesture']:<10} {row['sensor']:<7} "
              f"{row['filter']:<4} {row['trials']:>4}", end="")
        for key, width, digits in (("attenuation_db", 10, 2), ("delay_ms", 8, 2),
                                   ("rmse_counts", 7, 2), ("nrmse_pct", 10, 2), ("shape_r", 10, 4)):
            value = row[key + "_median"]
            print(f"{value:{width}.{digits}f}" if np.isfinite(value) else "-".rjust(width), end="")
        print()


# 6. Example plot with the original signal timing -----------------------------
def plot_example(rel, t, fs, streams, psd, out, show):
    import matplotlib.pyplot as plt
    if not show:
        plt.switch_backend("Agg")

    style = {"RAW": ("#8b99a4", 0.85), "FIR": ("#006887", 1.65), "IIR": ("#c45118", 1.2)}
    fig, grid = plt.subplots(4, 2, figsize=(12, 9), height_ratios=[1, 1, 1, 1.55])
    fig.subplots_adjust(left=.085, right=.965, bottom=.08, top=.825, hspace=.45, wspace=.23)
    fig.text(.085, .95, f"IMU filter comparison   /   {rel.name}", fontsize=17, weight="bold")
    fig.text(.085, .915, f"{rel.parts[0]}    |    {len(t)} samples    |    {fs:.2f} Hz"
             "    |    Original timing", fontsize=10, color="#465869")
    for col, (sensor, sl) in enumerate(SENSORS.items()):
        title = "Gyroscope" if sensor == "gyro" else "Accelerometer"
        grid[0, col].set_title(f"{title}  [counts]", pad=9, weight="bold", fontsize=11)
        for j, name in enumerate(CHANNELS[sl]):
            ax = grid[j, col]
            for key, (colour, width) in style.items():
                ax.plot(t, streams[key][:, sl.start + j], color=colour, lw=width, label=key)
            ax.set(xlim=(0, t[-1]), ylabel=name)
            if j < 2:
                ax.tick_params(labelbottom=False)
            else:
                ax.set_xlabel("Time [s]")
        ax = grid[3, col]
        for key, (colour, width) in style.items():
            freq, density = psd[key][:2]
            power = density[:, sl].sum(axis=1)
            ax.plot(freq, np.ma.masked_less_equal(power, 0), color=colour, lw=width)
        if any(np.any(p[1][:, sl] > 0) for p in psd.values()):
            ax.set_yscale("log")
        ax.axvspan(*MOTION_HZ, color="#cce9e2", alpha=.6, zorder=-1,
                   label=f"Motion {MOTION_HZ[0]:g}–{MOTION_HZ[1]:g} Hz")
        ax.axvspan(NOISE_FROM_HZ, fs / 2, color="#f4e3ba", alpha=.65, zorder=-1,
                   label=f"High band ≥ {NOISE_FROM_HZ:g} Hz")
        ax.set(xlim=(0, fs / 2), ylabel="XYZ PSD [counts²/Hz]", xlabel="Frequency [Hz]")
    for ax in grid.flat:
        ax.set_axisbelow(True)
        ax.grid(color="#e1e6eb", linewidth=.65)
        ax.spines[["right", "top"]].set_visible(False)
        ax.tick_params(labelsize=9)
    handles = list(grid[0, 0].lines) + list(grid[3, 0].patches)
    fig.legend(handles=handles, loc="upper right", bbox_to_anchor=(.975, .902),
               ncol=5, frameon=False, fontsize=10)
    fig.savefig(out / "comparison.png", dpi=165)
    if show:
        plt.show()
    plt.close(fig)


# 7. Run the offline comparison ----------------------------------------------
def main():
    args = options()
    roots = {k: args.root / folder for k, folder in FOLDERS.items()}
    for path in roots.values():
        if not path.is_dir():
            raise ValueError(f"Missing {path}. Put this script beside the three recorder folders.")
    out = args.out or args.root / "filter_comparison" / (args.split or "development")
    if any(root == out.resolve() or root in out.resolve().parents for root in roots.values()):
        raise ValueError("Choose an output folder outside the recorder folders.")
    records, per_axis, skipped = [], [], []
    example, best = None, None
    for rel, part in selected_trials(args, roots):
        try:
            t, fs, streams = read_trial(roots, rel)
            trials, axes, psd = measure(rel, part, t, fs, streams)
            # Prefer a motion example. Within that group, show the newest trial.
            rank = (rel.parent.name.lower() != "idle", (roots["RAW"] / rel).stat().st_mtime_ns)
        except (OSError, ValueError) as exc:
            skipped.append(dict(recording=rel.as_posix(), reason=str(exc)))
            continue
        records.extend(trials)
        per_axis.extend(axes)
        if best is None or rank > best:
            best, example = rank, (rel, t, fs, streams, psd)

    if not records and not skipped:
        raise ValueError("No matching recordings. Check the session, gesture and split selections.")
    out.mkdir(exist_ok=True, parents=True)
    save_table(out / "skipped.csv", skipped)
    if skipped:
        print(f"Skipped {len(skipped)} incomplete or invalid trials. See {out / 'skipped.csv'}")
    if not records:
        raise ValueError(f"No usable triplets. First issue: {skipped[0]['reason']}")
    table = summarise(records)
    save_table(out / "per_recording.csv", records)
    save_table(out / "per_axis.csv", per_axis)
    save_table(out / "summary.csv", table)
    print_summary(table)
    n = len(records) // (len(SENSORS) * (len(FOLDERS) - 1))
    flagged = sum(record["note"] not in ("ok", "idle") for record in records)
    if flagged:
        print(f"Review {flagged} uncertain delay estimates in the note column of per_recording.csv.")
    if any(record["split"] == "unassigned" for record in records):
        print("Unassigned trials have no split label. Check the split before using them for design.")
    print(f"\n{n} matched recordings. Results saved in {out}")
    print(f"Plot example {example[0]}")
    plot_example(*example, out, show=not args.no_show)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError) as exc:
        raise SystemExit(f"Cannot compare filters. {exc}") from exc
