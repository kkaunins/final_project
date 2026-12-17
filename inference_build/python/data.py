"""Dataset, filters, split, normalisation and windows. Shared by training, export and replay.

Everything that the hardware also does is integer and bit-exact here:
  * FIR / IIR : models of rtl/fir_filter.vhd and rtl/iir_filter.vhd (coefficients read from the VHDL packages)
  * normalise : q = clip(((x - mean_c) * mult_c + 2^15) >> 16, -128, 127)   (same formula in firmware/inference.c)
"""
import json
import re
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
IB = HERE.parent                                   # inference_build
ROOT = IB.parent                                   # course_project
DATASET = ROOT / "DATA" / "dataset_converted"
OUR_BOARD = ROOT / "DATA" / "small_square_dataset_Ale"
CACHE = IB / "results" / "cache"

CHANNELS = ["gx", "gy", "gz", "ax", "ay", "az"]
CLASSES = ["circle", "idle", "square", "stroke", "triangle"]
CONDITIONS = ["raw", "fir", "iir"]
FS = 104.0
WIN = 256                 # samples per window (2.46 s)
STRIDE = 32               # val/test window stride
TRAIN_STRIDE = 8          # denser windows for training (more shifted views of each gesture)
TEST_USER = "igor"
VAL_FRAC = 0.15
NORM_SIGMAS = 32          # int8 units per standard deviation (+-127 = +-4 sigma)
SEED = 1234


# ------------------------------------------------------------------ filters (bit-exact)
def _read_iir():
    t = re.sub(r"--.*", "", (IB / "rtl" / "iir_coeffs_pkg.vhd").read_text())
    frac = int(re.search(r"COEF_FRAC\s*:\s*natural\s*:=\s*(\d+)", t).group(1))
    rows = [[int(v) for v in r.split(",")] for r in re.findall(r"\(\s*(-?\d+(?:\s*,\s*-?\d+){4})\s*\)", t)]
    return rows, frac


def _read_fir():
    t = re.sub(r"--.*", "", (IB / "rtl" / "fir_coeffs_pkg.vhd").read_text())
    frac = int(re.search(r"COEF_FRAC\s*:\s*\w+\s*:=\s*(\d+)", t).group(1))
    taps = [int(v) for v in re.search(r"COEFS\s*:\s*\w+\s*:=\s*\(([^)]*)\)", t).group(1).split(",")]
    return np.array(taps, dtype=np.int64), frac


IIR_Q, IIR_FRAC = _read_iir()
FIR_Q, FIR_FRAC = _read_fir()
SIG_W, SIG_FRAC = 25, 8


def iir_fixed(x):
    hi, lo = (1 << (SIG_W - 1)) - 1, -(1 << (SIG_W - 1))
    out = np.zeros_like(x)
    rnd = 1 << (IIR_FRAC - 1)
    for ch in range(x.shape[1]):
        x0 = int(x[0, ch]) << SIG_FRAC
        st = [[x0] * 4 for _ in IIR_Q]
        col = x[:, ch].tolist()
        o = out[:, ch]
        for n, v in enumerate(col):
            cur = v << SIG_FRAC
            for (b0, b1, b2, na1, na2), s in zip(IIR_Q, st):
                y = (b0 * cur + b1 * s[0] + b2 * s[1] + na1 * s[2] + na2 * s[3] + rnd) >> IIR_FRAC
                y = hi if y > hi else lo if y < lo else y
                s[0], s[1], s[2], s[3] = cur, s[0], y, s[2]
                cur = y
            r = (cur + (1 << (SIG_FRAC - 1))) >> SIG_FRAC
            o[n] = 32767 if r > 32767 else -32768 if r < -32768 else r
    return out


def fir_fixed(x):
    n = len(FIR_Q)
    pad = np.vstack([np.repeat(x[:1], n - 1, axis=0), x]).astype(np.int64)
    acc = np.zeros(x.shape, dtype=np.int64)
    for k, c in enumerate(FIR_Q):              # tap 0 multiplies the newest sample
        acc += int(c) * pad[n - 1 - k: n - 1 - k + len(x)]
    r = (acc + (1 << (FIR_FRAC - 1))) >> FIR_FRAC
    return np.clip(r, -32768, 32767)


def apply_filter(x, cond):
    if cond == "raw":
        return x.astype(np.int64)
    return fir_fixed(x) if cond == "fir" else iir_fixed(x)


# ------------------------------------------------------------------ loading and split
def load_csv(path):
    d = np.genfromtxt(path, delimiter=",", names=True)
    return np.column_stack([d[c] for c in CHANNELS]).astype(np.int64)


def load_recordings():
    recs = []
    for f in sorted(DATASET.glob("session_*/*/*.csv")):
        user = f.parent.parent.name.removeprefix("session_")
        recs.append(dict(user=user, label=CLASSES.index(f.parent.name), path=f.relative_to(DATASET).as_posix(),
                         x=load_csv(f)))
    return recs


USERS = ["blanka", "chris", "igor", "john"]


def split_recordings(recs, test_user=None):
    """test = test_user; val = VAL_FRAC of each other user's recordings per class; rest train."""
    test_user = test_user or TEST_USER
    rng = np.random.default_rng(SEED)
    split = {}
    for r in recs:
        if r["user"] == test_user:
            split[r["path"]] = "test"
    groups = {}
    for r in recs:
        if r["user"] != test_user:
            groups.setdefault((r["user"], r["label"]), []).append(r["path"])
    for paths in groups.values():
        paths = sorted(paths)
        rng.shuffle(paths)
        nv = max(1, round(VAL_FRAC * len(paths)))
        for i, p in enumerate(paths):
            split[p] = "val" if i < nv else "train"
    return split


# ------------------------------------------------------------------ normalisation (integer)
# Per window: subtract the window mean of every channel (removes gravity / how the board is held),
# then one scale for the three gyro axes and one for the three accel axes (keeps 3-D rotations valid).
def window_mean(w):
    """w int [..., WIN, 6] -> rounded mean [..., 6]  ( (sum + WIN/2) >> log2(WIN) )."""
    return (w.astype(np.int64).sum(-2) + WIN // 2) >> int(np.log2(WIN))


def fit_norm(train_windows):
    w = train_windows.astype(np.int64)
    d = (w - window_mean(w)[..., None, :]).astype(np.float64)
    std_g = float(np.sqrt((d[..., :3] ** 2).mean()))
    std_a = float(np.sqrt((d[..., 3:] ** 2).mean()))
    mult = [int(round(NORM_SIGMAS / s * 65536)) for s in (std_g, std_a)]
    return dict(mult=[mult[0]] * 3 + [mult[1]] * 3, std_gyro=round(std_g, 2), std_accel=round(std_a, 2),
                sigmas=NORM_SIGMAS, win=WIN)


def normalise(w, norm):
    """Exact integer normalisation of windows w int [..., WIN, 6] -> int8 (same as firmware)."""
    w = w.astype(np.int64)
    k = np.array(norm["mult"], dtype=np.int64)
    q = ((w - window_mean(w)[..., None, :]) * k + (1 << 15)) >> 16
    return np.clip(q, -128, 127).astype(np.int8)


# ------------------------------------------------------------------ windows
def windows(q, win=WIN, stride=STRIDE):
    """Pad short recordings with the first/last sample (hand at rest), then slide."""
    if len(q) < win:
        pre = (win - len(q)) // 2
        q = np.vstack([np.repeat(q[:1], pre, 0), q, np.repeat(q[-1:], win - len(q) - pre, 0)])
    starts = list(range(0, len(q) - win + 1, stride))
    if starts[-1] != len(q) - win:
        starts.append(len(q) - win)
    return np.stack([q[s:s + win] for s in starts])          # [n, win, 6] int8


def build(cond, recs=None, split=None, verbose=True, test_user=None):
    """Return dict of split -> (W [n, win, 6] int16 filtered windows, y [n], rec_id [n]) plus norm params.
    Normalise with normalise(W, norm). Cached per condition and test user."""
    test_user = test_user or TEST_USER
    CACHE.mkdir(parents=True, exist_ok=True)
    cf = CACHE / f"{cond}_{test_user}.npz"
    if cf.exists():
        z = np.load(cf, allow_pickle=True)
        return {k: (z[f"{k}_X"], z[f"{k}_y"], z[f"{k}_r"]) for k in ("train", "val", "test")}, json.loads(str(z["norm"]))
    recs = recs or load_recordings()
    split = split or split_recordings(recs, test_user)
    filt = [apply_filter(r["x"], cond) for r in recs]
    out = {}
    for part in ("train", "val", "test"):
        X, y, rid = [], [], []
        for i, (f, r) in enumerate(zip(filt, recs)):
            if split[r["path"]] != part:
                continue
            w = windows(f, stride=TRAIN_STRIDE if part == "train" else STRIDE)
            X.append(w); y += [r["label"]] * len(w); rid += [i] * len(w)
        out[part] = (np.concatenate(X).astype(np.int16), np.array(y), np.array(rid))
    norm = fit_norm(out["train"][0])
    np.savez_compressed(cf, norm=json.dumps(norm), **{f"{k}_{s}": v for k, t in out.items() for s, v in zip("Xyr", t)})
    if verbose:
        print(cond, {k: len(v[1]) for k, v in out.items()}, "norm", norm)
    return out, norm


def save_split():
    recs = load_recordings()
    split = split_recordings(recs)
    (IB / "results").mkdir(exist_ok=True)
    (IB / "results" / "split.json").write_text(json.dumps(split, indent=1, sort_keys=True))
    return recs, split


if __name__ == "__main__":
    recs, split = save_split()
    n = {s: sum(v == s for v in split.values()) for s in ("train", "val", "test")}
    print("recordings", len(recs), n)
    for c in CONDITIONS:
        build(c, recs, split)
