"""Create extra training gestures from RAW, flat-on-table IMU recordings.

Put this script next to gesture_data/. Requires Python 3.9+ and NumPy.
Matplotlib is optional and used only with --plot.

    python augment_gestures.py --preview --plot
    python augment_gestures.py --file gesture_data/session_.../circle/circle_001.csv
    python augment_gestures.py                    # use gesture_data/split.json
    python augment_gestures.py --make-split       # first dataset, no split yet
    python augment_gestures.py --data gesture_data/Filter_session
    python augment_gestures.py --preview --plot --handheld
    python augment_gestures.py --session session_... --preview --plot

Without a split the default is a preview of the latest eligible recording.
Each run creates a separate folder. A full export contains the originals and
new TRAIN examples under gesture_data/, a split.json there, a source_split.json
for reuse on the originals, and a manifest.csv documenting each derivative.
Keep that split when comparing models. Regenerate FIR and IIR from each raw
trial with the same causal filters and state initialization as deployment.

Assumptions: board stays level, shape labels tolerate modest rotation and size
changes, and the subject is still for the first 0.20 s and briefly at the end.
With --handheld only synchronized shifts and sensor noise are used. This does
not simulate a change of grip or remove gravity. Start with real handheld data.
"""

import argparse
import csv
import hashlib
import json
import shutil
import tempfile
from collections import Counter, defaultdict
from datetime import datetime
from pathlib import Path

import numpy as np


# 1. Experiment settings. These are starting values, not measured optima.
HERE = Path(__file__).resolve().parent
DATA_DIR = HERE / "gesture_data"
OUTPUT_DIR = HERE / "gesture_data_augmented"
COPIES_PER_RECORDING = 4     # 1 real training trial + 4 synthetic trials
SEED = 42
MAX_ROTATION_DEG = 15.0      # fixed yaw offset for the whole recording
MAX_SIZE_PERCENT = 8.0       # vary XY drawing size at the same duration
MAX_SHIFT_S = 0.10           # move all channels together, only into quiet margins
NOISE_FRACTION = 0.25        # added noise std relative to measured rest noise
MAX_SPEED_PERCENT = 0.0      # optional, e.g. 5.0 for 0.95x to 1.05x on a level board
REST_S = 0.20
CHANNELS = ("gx", "gy", "gz", "ax", "ay", "az")
LABELS = ("circle", "square", "triangle", "stroke", "idle")


# 2. Read original IMU counts. Only the six sensor fields will be rewritten.
def load_trial(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        reader = csv.reader(f)
        header = next(reader, [])
        rows = [row for row in reader if row]
    required = {"time", "seq", *CHANNELS}
    if set(header) not in (required, required | {"ts_ticks"}) or len(set(header)) != len(header):
        raise ValueError(f"{path}: expected raw time,seq,[ts_ticks],gx,gy,gz,ax,ay,az")
    if len(rows) < 5 or any(len(row) != len(header) for row in rows):
        raise ValueError(f"{path}: incomplete CSV")
    columns = [header.index(c) for c in CHANNELS]
    data = np.asarray(rows, dtype=float)
    t = data[:, header.index("time")]
    seq = data[:, header.index("seq")]
    x = data[:, columns]
    if not np.isfinite(data).all() or np.any(np.diff(t) <= 0):
        raise ValueError(f"{path}: missing data or invalid timestamps")
    if (np.any(seq != np.rint(seq)) or np.any((seq < 0) | (seq > 65535))
            or np.any(np.diff(seq) % 65536 != 1)):
        raise ValueError(f"{path}: missing, repeated or invalid sequence numbers")
    if np.any(x != np.rint(x)) or np.any((x < -32768) | (x > 32767)):
        raise ValueError(f"{path}: expected signed 16-bit sensor counts")
    t = t - t[0]
    if (t[-1] < 2 * REST_S or np.count_nonzero(t < REST_S) < 3
            or np.count_nonzero(t > t[-1] - REST_S) < 3):
        raise ValueError(f"{path}: too short to estimate the resting baseline")
    return t, x, header, rows, columns


def save_trial(path, y, header, rows, columns):
    with path.open("x", encoding="utf-8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(header)
        for original, sample in zip(rows, y):
            row = original.copy()  # preserve time, seq and optional ts_ticks exactly
            for col, value in zip(columns, sample):
                row[col] = str(int(value))
            writer.writerow(row)


# 3. Tabletop transformations. Each row is [gx, gy, gz, ax, ay, az].
def rest_stats(t, x):
    start, end = x[t < REST_S], x[t > t[-1] - REST_S]
    baseline = np.median(start, axis=0)  # includes the stationary gravity reading
    # Median absolute deviation resists brief spikes. Use the quieter end per axis.
    def spread(samples):
        return 1.4826 * np.median(np.abs(samples - np.median(samples, axis=0)), axis=0)

    sigma = np.minimum(spread(start), spread(end))
    # Bounds are in recorder counts. Avoid amplifying a moving "rest" interval.
    return baseline, np.clip(sigma, 1, [5, 5, 5, 30, 30, 30])


def change_timing(t, x, baseline, sigma, rng, speed_percent):
    """Keep the original time grid. Never roll the gesture across a boundary."""
    dt = np.median(np.diff(t))
    if np.max(np.abs(np.diff(t) / dt - 1)) > 0.10:
        return x.copy(), 1.0, 0.0  # irregular clock, avoid sample-based shifts
    # Estimate the active interval and protect an extra 100 ms at both ends.
    threshold = np.maximum(6 * sigma, [16, 16, 16, 80, 80, 80])
    level = np.max(np.abs(x - baseline) / threshold, axis=1)
    # Allow occasional rest noise. Protect strong single spikes as well.
    sustained = np.convolve((level > 1).astype(int), np.ones(5), mode="same") >= 3
    moving = np.flatnonzero(sustained | (level > 3))
    if not moving.size:
        return x.copy(), 1.0, 0.0
    start, stop = t[moving[0]] - 0.10, t[moving[-1]] + 0.10
    if start <= 0 or stop >= t[-1]:
        return x.copy(), 1.0, 0.0  # uncertain boundary, leave timing alone

    center = (start + stop) / 2
    speed = 1 + rng.uniform(-speed_percent, speed_percent) / 100
    half = (stop - start) / (2 * speed)
    # Require the entire active interval to fit, even when slowing down.
    if center - half < 0 or center + half > t[-1]:
        speed, half = 1.0, (stop - start) / 2
    low = int(np.floor(min(MAX_SHIFT_S, max(0, center - half)) / dt))
    high = int(np.floor(min(MAX_SHIFT_S, max(0, t[-1] - center - half)) / dt))
    steps = int(rng.integers(-low, high + 1))
    if speed == 1.0:
        # Integer shifts preserve every measured count in the moving section.
        indices = np.clip(np.arange(len(t)) - steps, 0, len(t) - 1)
        return x[indices], speed, steps * dt

    # A shared time map keeps the six signals synchronized. Outside the trial,
    # np.interp holds the quiet endpoint. This is a small-speed-change model.
    source = center + speed * (t - center - steps * dt)
    y = np.column_stack([np.interp(source, t, channel) for channel in x.T])
    return y, speed, steps * dt


def augment(t, x, label, rng, speed_percent=MAX_SPEED_PERCENT, handheld=False):
    """Create one synthetic trial. Input x remains unchanged."""
    baseline, sigma = rest_stats(t, x)
    yaw, size, speed, shift = 0.0, 1.0, 1.0, 0.0
    y = x.copy()
    if label != "idle":
        allowed_speed = 0.0 if handheld else speed_percent
        y, speed, shift = change_timing(t, x, baseline, sigma, rng, allowed_speed)
    if label != "idle" and not handheld:
        yaw = rng.uniform(-MAX_ROTATION_DEG, MAX_ROTATION_DEG)
        size = 1 + rng.uniform(-MAX_SIZE_PERCENT, MAX_SIZE_PERCENT) / 100
        theta = np.deg2rad(yaw)
        c, s = np.cos(theta), np.sin(theta)
        rotation = np.array([[c, -s], [s, c]])

        # Subtract the resting offsets before rotation and scaling. For a level
        # sensor, gravity stays fixed. Changing size affects only XY translation.
        motion = y - baseline
        motion[:, :2] = motion[:, :2] @ rotation.T
        motion[:, 3:5] = motion[:, 3:5] @ rotation.T
        motion[:, :3] *= speed
        motion[:, 3:5] *= size * speed**2
        y = baseline + motion  # az retains its original gravity component

    noise_sd = NOISE_FRACTION * sigma
    y = np.rint(y + rng.normal(0.0, noise_sd, size=y.shape))
    clipped = int(np.count_nonzero((y > 32767) | (y < -32768)))
    params = [round(yaw, 5), round(size, 6), round(shift, 6), round(speed, 6),
              *np.round(noise_sd, 5), clipped]
    return np.clip(y, -32768, 32767).astype(np.int16), params


# 4. Select whole recordings before creating any variants.
def label_of(path):
    folder = path.parent.name.lower()
    return folder if folder in LABELS else path.stem.split("_")[0].lower()


def new_split(paths, seed):
    """Optional exploratory 70/15/15 split by trial, stratified by gesture."""
    groups = defaultdict(list)
    for path in paths:
        groups[label_of(path)].append(path)
    rng = np.random.default_rng(seed)
    labels = {}
    for gesture, group in sorted(groups.items()):
        rng.shuffle(group)
        hold = max(1, round(0.15 * len(group))) if len(group) >= 3 else 0
        if not hold:
            print(f"Warning: {gesture} has <3 trials, training only. Record more for evaluation.")
        for i, path in enumerate(group):
            labels[path] = "val" if i < hold else "test" if i < 2 * hold else "train"
    return labels


def select(args):
    root = args.data.resolve()
    if args.file:
        source = args.file.resolve()
        if not source.is_file():
            raise ValueError(f"No such recording: {source}")
        if (source.parent / "split.json").is_file() and source.parent.name.lower() not in LABELS:
            root = source.parent
        elif not source.is_relative_to(root):
            # Also allow a standalone circle_001.csv or a flat Filter_session.
            nested = source.parent.name.lower() in LABELS and len(source.parents) >= 3
            root = source.parents[2] if nested else source.parent
        paths = [source.relative_to(root)]
    else:
        # Current layout and the earlier flat, square-only Filter_session.
        paths = sorted(p.relative_to(root) for p in root.glob("*/*/*.csv")
                       if p.parent.name.lower() in LABELS)
        if not paths:
            paths = sorted(Path(p.name) for p in root.glob("*.csv") if label_of(p) in LABELS)
    if args.session:
        paths = [p for p in paths if len(p.parts) == 3 and p.parts[0] == args.session]
    if not paths:
        raise ValueError(f"No matching recordings under {root}. Check --data and --session.")
    if any("__aug" in p.stem for p in paths):
        raise ValueError("Choose original RAW recordings, not a previous augmented export.")
    for p in paths:
        folders = {part.lower() for part in (root / p).parts}
        if label_of(p) not in LABELS or folders.intersection({"gesture_data_fir", "gesture_data_iir"}):
            raise ValueError(f"Expected a labelled raw gesture CSV: {root / p}")

    manifest = args.split_file or root / "split.json"
    if args.split_file and not manifest.is_file():
        raise ValueError(f"Missing split file: {manifest}")
    existing = manifest.is_file()
    if args.make_split and (args.file or args.preview):
        raise ValueError("Use --make-split for a dataset, not a single-file preview.")
    labels = {}
    if existing:
        source_split = json.loads(manifest.read_text(encoding="utf-8-sig"))
        if not isinstance(source_split, dict):
            raise ValueError(f"Expected a JSON mapping from relative paths to train/val/test: {manifest}")
        for key, part in source_split.items():
            path = Path(key.replace("\\", "/"))
            if part not in ("train", "val", "test") or path in labels:
                raise ValueError(f"Check split entry {key!r} in {manifest}")
            labels[path] = part
    if args.make_split:
        if existing and (not args.session or any(p in labels for p in paths)):
            raise ValueError("An existing split covers the dataset. Omit --make-split.")
        labels = new_split(paths, args.seed)
        print("Created a per-recording split. People and sessions may overlap. Reuse source_split.json.")
    elif not existing:
        print("No split yet. Preview only. Use --make-split to export a first dataset.")

    if args.file or args.preview or (not existing and not args.make_split):
        # A preview never labels a trial as training or samples known val/test trials.
        eligible = [p for p in paths if labels.get(p) not in ("val", "test")]
        if not eligible:
            raise ValueError("No preview available. Validation and test recordings are protected.")
        path = max(eligible, key=lambda p: (root / p).stat().st_mtime_ns)
        return root, {path: "preview"}

    selected = {p: labels[p] for p in paths if p in labels}
    if len(paths) != len(selected):
        print(f"Skipped {len(paths) - len(selected)} unassigned recording(s). Check your split file.")
    if "train" not in selected.values():
        raise ValueError("No matching training recordings. Check --split-file or use --preview.")
    return root, selected


# 5. Export a separate dataset. The original source folders are read-only.
def write_json(path, mapping):
    table = {p.as_posix(): v for p, v in mapping.items()}
    path.write_text(json.dumps(table, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def export(args, root, selected, dest):
    raw = dest / "gesture_data"
    raw.mkdir(parents=True)
    split = dict(selected)
    example, clipped_total = None, 0
    with (dest / "manifest.csv").open("x", encoding="utf-8", newline="") as f:
        writer = csv.writer(f)
        mode = "handheld" if args.handheld else "tabletop"
        writer.writerow(["source", "variant", "label", "split", "mode", "seed", "yaw_deg",
                         "size_scale", "shift_s", "speed_scale",
                         *["noise_sd_" + c for c in CHANNELS], "clipped_values"])
        for rel, part in selected.items():
            src, dst = root / rel, raw / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dst)
            if part in ("val", "test"):
                continue  # byte-for-byte copies only
            t, x, header, rows, columns = load_trial(src)
            gesture = label_of(rel)
            for i in range(1, args.copies + 1):
                name = rel.with_name(f"{rel.stem}__aug{i:02d}.csv")
                # Stable per-file seed, independent of file discovery order.
                key = f"{args.seed}|{name.as_posix()}".encode("utf-8")
                seed = int.from_bytes(hashlib.blake2b(key, digest_size=8).digest(), "little")
                rng = np.random.default_rng(seed)
                y, params = augment(t, x, gesture, rng, args.speed_percent, args.handheld)
                save_trial(raw / name, y, header, rows, columns)
                split[name] = part
                writer.writerow([rel.as_posix(), name.as_posix(), gesture, part, mode, seed, *params])
                clipped_total += params[-1]
                if example is None or (example[0] == "idle" and gesture != "idle"):
                    example = (gesture, rel, t, x, y)
    if "preview" not in selected.values():
        write_json(dest / "source_split.json", selected)
        write_json(raw / "split.json", split)
    if clipped_total:
        print(f"Warning: {clipped_total} values clipped to int16. Check manifest.csv.")
    print("Original trials:", dict(Counter(selected.values())))
    print("Additional synthetic trials:", len(split) - len(selected))
    print("Example:", example[1])
    return example


def plot_example(gesture, rel, t, x, y):
    import matplotlib.pyplot as plt

    fig, axes = plt.subplots(3, 2, sharex=True, figsize=(11, 7), constrained_layout=True)
    fig.suptitle(f"{gesture.capitalize()} | {rel.name} | signed IMU counts")
    for j, ax in enumerate(axes.T.flat):
        ax.plot(t, x[:, j], lw=1.1, label="Original")
        ax.plot(t, y[:, j], lw=1, alpha=0.8, label="Augmented 01")
        ax.set_ylabel(CHANNELS[j])
        ax.grid(alpha=0.2)
    axes[0, 0].legend()
    fig.supxlabel("Time (s)")
    plt.show()


def main():
    parser = argparse.ArgumentParser(description="Augment raw tabletop IMU recordings offline.")
    parser.add_argument("--data", type=Path, default=DATA_DIR, help="RAW gesture_data folder")
    parser.add_argument("--out", type=Path, default=OUTPUT_DIR, help="Parent for separate runs")
    parser.add_argument("--session", help="Limit selection to one session folder name")
    parser.add_argument("--file", type=Path, help="Preview a single RAW CSV")
    parser.add_argument("--preview", action="store_true", help="Preview the newest eligible trial")
    parser.add_argument("--plot", action="store_true", help="Overlay one example, requires matplotlib")
    parser.add_argument("--handheld", action="store_true", help="Use only shifts and noise")
    parser.add_argument("--split-file", type=Path, help="Existing path-to-split JSON")
    parser.add_argument("--make-split", action="store_true", help="First run only, per-class trial split")
    parser.add_argument("--copies", type=int, default=COPIES_PER_RECORDING)
    parser.add_argument("--seed", type=int, default=SEED)
    parser.add_argument("--speed-percent", type=float, default=MAX_SPEED_PERCENT,
                        help="Experimental tabletop speed perturbation, 0 to 10, default off")
    args = parser.parse_args()
    if args.handheld and args.speed_percent:
        parser.error("Speed changes assume a level sensor. Omit --speed-percent with --handheld.")
    if args.copies < 1 or args.seed < 0 or not 0 <= args.speed_percent <= 10:
        parser.error("Use --copies >= 1, --seed >= 0 and --speed-percent between 0 and 10.")
    try:
        root, selected = select(args)
        out = args.out.resolve()
        if out.is_relative_to(root) and not args.file:
            raise ValueError("Choose an output folder outside the source dataset.")
        out.mkdir(parents=True, exist_ok=True)
        mode = "preview" if "preview" in selected.values() else "dataset"
        final = out / (mode + "_" + datetime.now().strftime("%Y%m%d_%H%M%S_%f"))
        # Publish only a complete run. A bad CSV cannot leave a partial dataset.
        with tempfile.TemporaryDirectory(dir=out) as temp:
            stage = Path(temp) / "run"
            example = export(args, root, selected, stage)
            stage.rename(final)
        print("Saved:", final)
    except (OSError, ValueError, csv.Error) as exc:
        parser.error(str(exc))
    if args.plot:
        try:
            plot_example(*example)
        except ImportError:
            print("Plot unavailable. Install matplotlib to use --plot.")


if __name__ == "__main__":
    main()

