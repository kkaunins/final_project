"""Report numbers for the FIR and IIR filters, computed with identical methods.

Uses the integer coefficients that are in the bitstream (the VHDL packages in
recording_build/record.srcs) and the bit-exact fixed-point models of iir_filter.vhd
and fir_filter.vhd. Data: every train/val recording listed in gesture_data/split.json
(test recordings are never opened).

    python analyze_filters.py            # writes into this folder
"""
import csv
import json
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy import signal

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SRC = ROOT / "recording_build" / "record.srcs" / "sources_1" / "imports" / "course project sources"
IIR_PKG = SRC / "iir_output" / "iir_coeffs_pkg.vhd"
FIR_PKG = SRC / "karlis" / "fir_coeffs_pkg.vhd"
DATA = ROOT / "github repo" / "code" / "gesture_data"

CHANNELS = ["gx", "gy", "gz", "ax", "ay", "az"]
GROUPS = {"gyro": slice(0, 3), "accel": slice(3, 6)}
FS_NOMINAL = 104.0
PASS_EDGE, FC, STOP_EDGE = 8.0, 12.0, 25.0
CLK_HZ = 250_000
# iir_filter.vhd
IIR_SIG_W, IIR_SIG_FRAC, IIR_COEF_W, IIR_ACC_W = 25, 8, 18, 48


# ------------------------------------------------------------------ coefficients from VHDL
def read_iir_pkg(path):
    t = re.sub(r"--.*", "", path.read_text())
    frac = int(re.search(r"COEF_FRAC\s*:\s*natural\s*:=\s*(\d+)", t).group(1))
    rows = [[int(v) for v in r.split(",")] for r in re.findall(r"\(\s*(-?\d+(?:\s*,\s*-?\d+){4})\s*\)", t)]
    return np.array(rows, dtype=np.int64), frac


def read_fir_pkg(path):
    t = re.sub(r"--.*", "", path.read_text())
    get = lambda n: int(re.search(rf"{n}\s*:\s*\w+\s*:=\s*(\d+)", t).group(1))
    taps = [int(v) for v in re.search(r"COEFS\s*:\s*\w+\s*:=\s*\(([^)]*)\)", t).group(1).split(",")]
    return np.array(taps, dtype=np.int64), get("COEF_FRAC"), get("ACC_W"), get("COEF_W")


IIR_Q, IIR_FRAC = read_iir_pkg(IIR_PKG)
FIR_Q, FIR_FRAC, FIR_ACC_W, FIR_COEF_W = read_fir_pkg(FIR_PKG)
IIR_SOS = np.array([[b0, b1, b2, 1 << IIR_FRAC, -na1, -na2] for b0, b1, b2, na1, na2 in IIR_Q]) / (1 << IIR_FRAC)
FIR_H = FIR_Q / (1 << FIR_FRAC)


# ------------------------------------------------------------------ bit-exact models
def iir_fixed(x):
    hi, lo = (1 << (IIR_SIG_W - 1)) - 1, -(1 << (IIR_SIG_W - 1))
    out = np.zeros_like(x)
    peak, clips = 0, 0
    for ch in range(x.shape[1]):
        x0 = int(x[0, ch]) << IIR_SIG_FRAC
        state = [[x0] * 4 for _ in IIR_Q]
        for n in range(x.shape[0]):
            cur = int(x[n, ch]) << IIR_SIG_FRAC
            for (b0, b1, b2, na1, na2), s in zip(IIR_Q.tolist(), state):
                acc = b0 * cur + b1 * s[0] + b2 * s[1] + na1 * s[2] + na2 * s[3]
                y = (acc + (1 << (IIR_FRAC - 1))) >> IIR_FRAC
                peak = max(peak, abs(y))
                clips += not (lo <= y <= hi)
                y = min(hi, max(lo, y))
                s[:] = [cur, s[0], y, s[2]]
                cur = y
            o = (cur + (1 << (IIR_SIG_FRAC - 1))) >> IIR_SIG_FRAC
            clips += not (-32768 <= o <= 32767)
            out[n, ch] = min(32767, max(-32768, o))
    return out, peak / (1 << IIR_SIG_FRAC), clips


def fir_fixed(x):
    hist = np.tile(x[0], (len(FIR_Q), 1)).astype(np.int64)
    y = np.empty_like(x)
    peak, clips = 0, 0
    for k, s in enumerate(x):
        hist[1:] = hist[:-1].copy()
        hist[0] = s
        acc = FIR_Q @ hist
        peak = max(peak, int(np.abs(acc).max()))
        r = (acc + (1 << (FIR_FRAC - 1))) >> FIR_FRAC
        clips += int(np.sum((r < -32768) | (r > 32767)))
        y[k] = np.clip(r, -32768, 32767)
    return y, peak, clips


def iir_float(x, sos):
    zi = signal.sosfilt_zi(sos)[:, :, None] * x[0][None, None, :]
    return signal.sosfilt(sos, x.astype(float), axis=0, zi=zi)[0]


def fir_float(x, h):
    p = np.pad(x.astype(float), ((len(h) - 1, 0), (0, 0)), mode="edge")
    return signal.lfilter(h, [1.0], p, axis=0)[len(h) - 1:]


# ------------------------------------------------------------------ data
def load(path):
    d = np.atleast_1d(np.genfromtxt(path, delimiter=",", names=True))
    seq = d["seq"].astype(np.int64) if "seq" in d.dtype.names else np.arange(len(d))
    return d["time"].astype(float), seq, np.column_stack([d[c] for c in CHANNELS]).astype(np.int64)


def recordings():
    split = json.loads((DATA / "split.json").read_text(encoding="utf-8-sig"))
    recs, n_test = [], 0
    for name, part in sorted(split.items()):
        if part == "test":
            n_test += 1
            continue
        p = DATA / name
        if p.exists():
            recs.append((name, part, *load(p)))
    return recs, n_test


# ------------------------------------------------------------------ helpers
db = lambda v: 20 * np.log10(np.maximum(np.abs(v), 1e-12))


def freq_at_gain(f, g_db, target):
    i = np.argmax(g_db <= target)
    return float(np.interp(target, [g_db[i], g_db[i - 1]], [f[i], f[i - 1]]))


def measured_delay(x, y, fs, max_lag=20):
    """Lag (samples) maximising the cross-correlation of the detrended signals, parabolic refinement."""
    x = x - x.mean()
    y = y - y.mean()
    lags = np.arange(0, max_lag + 1)
    c = np.array([np.dot(x[: len(x) - L], y[L:]) for L in lags])
    k = int(np.argmax(c))
    if 0 < k < max_lag:
        a, b, d = c[k - 1], c[k], c[k + 1]
        k = k + 0.5 * (a - d) / (a - 2 * b + d)
    return float(k)


def step_metrics(b, a, n=400):
    s = signal.lfilter(b, a, np.ones(n))
    over = 100 * (s.max() - 1)
    out = np.where(np.abs(s - 1) > 0.02)[0]
    settle = int(out[-1] + 1) if len(out) else 0
    rise = int(np.argmax(s >= 0.9)) - int(np.argmax(s >= 0.1))
    return dict(overshoot_pct=round(float(over), 2), settling_2pct_samples=settle, rise_10_90_samples=rise), s


def main():
    recs, n_test = recordings()
    fs = 1 / np.median(np.concatenate([np.diff(t) for _, _, t, _, _ in recs]))
    facts = {"fs_measured_Hz": round(float(fs), 3), "fs_nominal_odr_Hz": FS_NOMINAL,
             "recordings_used": len(recs), "test_recordings_not_opened": n_test,
             "classes_in_used_recordings": sorted({Path(r[0]).stem.split("_")[0] for r in recs})}

    # ---------------- frequency domain (fixed-point coefficients)
    f = np.linspace(0, fs / 2, 4096)
    _, h_fir = signal.freqz(FIR_H, worN=f, fs=fs)
    _, h_iir = signal.sosfreqz(IIR_SOS, worN=f, fs=fs)
    b_iir, a_iir = signal.sos2tf(IIR_SOS)
    _, gd_iir = signal.group_delay((b_iir, a_iir), w=f, fs=fs)
    gd_fir = np.full_like(f, (len(FIR_Q) - 1) / 2)
    pts = [1, 2, 5, 8, 10, 12, 15, 20, 25, 30, 40, 50]
    for name, h, gd in (("FIR", h_fir, gd_fir), ("IIR", h_iir, gd_iir)):
        g = db(h)
        pb = f <= PASS_EDGE
        sb = f >= STOP_EDGE
        facts[name] = {
            "gain_dB_at_Hz": {p: round(float(np.interp(p, f, g)), 2) for p in pts if p < fs / 2},
            "f_-3dB_Hz": round(freq_at_gain(f, g, -3.0103), 2),
            "passband_0_8Hz_max_dev_dB": round(float(np.abs(g[pb]).max()), 3),
            "stopband_25Hz_to_nyq_min_atten_dB": round(float(-g[sb].max()), 1),
            "dc_gain": float(np.abs(h[0])),
            "group_delay_samples_0.5_8Hz": [round(float(gd[(f >= .5) & (f <= 8)].min()), 2),
                                             round(float(gd[(f >= .5) & (f <= 8)].max()), 2)],
            "group_delay_ms_mean_0.5_8Hz": round(float(1000 * gd[(f >= .5) & (f <= 8)].mean() / fs), 1),
        }

    # FIR specifics
    facts["FIR"].update({
        "type": "linear-phase low-pass, Hamming window (scipy firwin), half-power at 12 Hz",
        "taps": int(len(FIR_Q)), "order": int(len(FIR_Q) - 1), "symmetric": bool(np.array_equal(FIR_Q, FIR_Q[::-1])),
        "coef_format": f"signed {FIR_COEF_W} bit, Q{FIR_COEF_W - FIR_FRAC}.{FIR_FRAC}",
        "coefficients_int": FIR_Q.tolist(),
        "coefficients_float": [round(v, 6) for v in FIR_H.tolist()],
        "sum_coefficients_int": int(FIR_Q.sum()),
        "sum_abs_coefficients_int": int(np.abs(FIR_Q).sum()),
        "acc_bound_worstcase": int(32768 * np.abs(FIR_Q).sum() + (1 << (FIR_FRAC - 1))),
        "acc_bits_needed": 1 + int(32768 * np.abs(FIR_Q).sum() + (1 << (FIR_FRAC - 1))).bit_length(),
        "acc_bits_used_ACC_W": FIR_ACC_W,
        "data_format": "int16 in, product 16x18 -> 34 bit, accumulator ACC_W, round half up, >>16, saturate to int16",
        "group_delay_samples_exact": (len(FIR_Q) - 1) / 2,
        "group_delay_ms_exact": round(1000 * (len(FIR_Q) - 1) / 2 / fs, 1),
        "state_bits": 6 * len(FIR_Q) * 16,
        "pl_latency_clocks": 1 + 6 * (len(FIR_Q) + 1) + 1,
        "pl_latency_us_at_250kHz": (1 + 6 * (len(FIR_Q) + 1) + 1) * 1e6 / CLK_HZ,
        "mults_per_sample": 6 * len(FIR_Q),
        "stable": "always (no feedback)",
        "init": "all 15 history registers filled with the first sample after reset (no start-up step)",
    })

    # IIR specifics: poles, quantization, internal range
    one = 1 << IIR_FRAC
    poles_q = np.concatenate([np.roots([1, -na1 / one, -na2 / one]) for *_, na1, na2 in IIR_Q])
    z, p_float, k = signal.butter(4, FC, fs=fs, output="zpk")
    imp = np.zeros(4000)
    imp[0] = 1
    l1 = [float(np.abs(signal.sosfilt(IIR_SOS[: s + 1], imp)).sum()) for s in range(len(IIR_SOS))]
    y_imp = signal.sosfilt(IIR_SOS, imp)
    decay_1pct = int(np.where(np.abs(y_imp) > 0.01 * np.abs(y_imp).max())[0][-1] + 1)
    decay_lsb = int(np.where(np.abs(32768 * y_imp) > 0.5)[0][-1] + 1)  # full-scale impulse below 0.5 LSB
    sos_float = signal.butter(4, FC, fs=fs, output="sos")
    facts["IIR"].update({
        "type": "Butterworth low-pass, order 4, 2 cascaded biquads, direct form I",
        "order": 4, "sections": int(len(IIR_Q)),
        "coef_format": f"signed {IIR_COEF_W} bit, Q{IIR_COEF_W - IIR_FRAC}.{IIR_FRAC}",
        "coefficients_int_[b0,b1,b2,-a1,-a2]": IIR_Q.tolist(),
        "coefficients_float_sos": [[round(v, 8) for v in r] for r in sos_float.tolist()],
        "coefficients_quantized_sos": [[round(v, 8) for v in r] for r in IIR_SOS.tolist()],
        "dc_gain_exact_per_section": [bool(r[0] + r[1] + r[2] == one - r[3] - r[4]) for r in IIR_Q.tolist()],
        "pole_radius_float": sorted(round(float(abs(v)), 5) for v in p_float),
        "pole_radius_quantized": sorted(round(float(abs(v)), 5) for v in poles_q),
        "pole_angle_Hz_quantized": sorted(round(float(abs(np.angle(v)) * fs / (2 * np.pi)), 3) for v in poles_q),
        "max_pole_radius": round(float(np.abs(poles_q).max()), 5),
        "stable": bool(np.abs(poles_q).max() < 1),
        "max_freq_resp_diff_float_vs_quant_dB_0_25Hz": round(float(np.abs(db(signal.sosfreqz(sos_float, worN=f, fs=fs)[1]) - db(h_iir))[f <= 25].max()), 4),
        "internal_format": f"signed {IIR_SIG_W} bit, Q{IIR_SIG_W - IIR_SIG_FRAC}.{IIR_SIG_FRAC} (int16 << 8)",
        "accumulator_bits": IIR_ACC_W,
        "worst_case_section_output_L1_bound_counts": [round(32768 * v) for v in l1],
        "internal_register_limit_counts": 2 ** (IIR_SIG_W - 1 - IIR_SIG_FRAC),
        "overflow_possible": bool(32768 * max(l1) >= 2 ** (IIR_SIG_W - 1 - IIR_SIG_FRAC)),
        "impulse_response_below_1pct_after_samples": decay_1pct,
        "impulse_response_below_half_LSB_after_samples": decay_lsb,
        "state_bits": 6 * len(IIR_Q) * 4 * IIR_SIG_W,
        "pl_latency_clocks": 1 + 6 * len(IIR_Q) * 6 + 1,
        "pl_latency_us_at_250kHz": (1 + 6 * len(IIR_Q) * 6 + 1) * 1e6 / CLK_HZ,
        "mults_per_sample": 6 * len(IIR_Q) * 5,
        "init": "x1,x2,y1,y2 of every section set to the first sample after reset (steady state, no gravity step)",
    })
    for name, (b, a) in (("FIR", (FIR_H, [1.0])), ("IIR", (b_iir, a_iir))):
        facts[name]["step_response"], _ = step_metrics(b, a)

    # ---------------- on data
    rows = []
    worst = {"FIR": dict(max_abs_fixed_vs_float_counts=0.0, clipped=0, peak_internal=0),
             "IIR": dict(max_abs_fixed_vs_float_counts=0.0, clipped=0, peak_internal=0.0)}
    example = None
    for name, part, t, seq, x in recs:
        y_fir, pk_f, cl_f = fir_fixed(x)
        y_iir, pk_i, cl_i = iir_fixed(x)
        worst["FIR"]["max_abs_fixed_vs_float_counts"] = max(worst["FIR"]["max_abs_fixed_vs_float_counts"], float(np.abs(y_fir - fir_float(x, FIR_H)).max()))
        worst["IIR"]["max_abs_fixed_vs_float_counts"] = max(worst["IIR"]["max_abs_fixed_vs_float_counts"], float(np.abs(y_iir - iir_float(x, IIR_SOS)).max()))
        worst["FIR"]["clipped"] += cl_f
        worst["IIR"]["clipped"] += cl_i
        worst["FIR"]["peak_internal"] = max(worst["FIR"]["peak_internal"], pk_f)
        worst["IIR"]["peak_internal"] = max(worst["IIR"]["peak_internal"], pk_i)
        nps = min(256, len(x))
        fr, px = signal.welch(x, fs, nperseg=nps, nfft=512, detrend="constant", axis=0)
        label = Path(name).stem.split("_")[0]
        if example is None and part == "val" and label != "idle":
            example = (name, t, x, y_fir, y_iir)
        for filt, y, lag in (("FIR", y_fir, 7), ("IIR", y_iir, None)):
            _, py = signal.welch(y, fs, nperseg=nps, nfft=512, detrend="constant", axis=0)
            for grp, sl in GROUPS.items():
                hb, pb = fr >= STOP_EDGE, fr <= PASS_EDGE
                att = 10 * np.log10(px[hb, sl].sum() / max(py[hb, sl].sum(), 1e-30))
                pchg = 10 * np.log10(py[pb, sl].sum() / max(px[pb, sl].sum(), 1e-30))
                dly = np.median([measured_delay(x[:, c].astype(float), y[:, c].astype(float), fs) for c in range(sl.start, sl.stop)])
                L = int(round(dly))
                d = y[L:, sl] - x[: len(x) - L, sl]
                nrmse = 100 * np.sqrt((d.astype(float) ** 2).mean()) / max(float(x[:, sl].std(0).mean()), 1.0)
                rows.append(dict(recording=name, split=part, label=label, filter=filt, sensor=grp,
                                 atten_above_25Hz_dB=round(att, 2), power_change_below_8Hz_dB=round(pchg, 3),
                                 measured_delay_samples=round(dly, 2), measured_delay_ms=round(1000 * dly / fs, 1),
                                 delay_aligned_nrmse_pct=round(nrmse, 2)))
    for k_ in ("FIR", "IIR"):
        facts[k_]["fixed_point_on_data"] = worst[k_]
        for grp in GROUPS:
            sub = [r for r in rows if r["filter"] == k_ and r["sensor"] == grp and r["label"] != "idle"]
            facts[k_][f"data_{grp}_median"] = {m: round(float(np.median([r[m] for r in sub])), 2) for m in
                                               ("atten_above_25Hz_dB", "power_change_below_8Hz_dB",
                                                "measured_delay_ms", "delay_aligned_nrmse_pct")}
    facts["FIR"]["fixed_point_on_data"]["acc_peak_bits"] = int(1 + int(worst["FIR"]["peak_internal"]).bit_length())

    with (HERE / "filter_metrics_per_recording.csv").open("w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    (HERE / "filter_facts.json").write_text(json.dumps(facts, indent=2))

    # ---------------- figures
    fig, ax = plt.subplots(2, 1, figsize=(8, 6.5), sharex=True)
    ax[0].plot(f, db(h_fir), label=f"FIR {len(FIR_Q)} taps")
    ax[0].plot(f, db(h_iir), label="IIR Butterworth 4th order")
    ax[0].axvspan(0, PASS_EDGE, color="g", alpha=.08, label="passband 0-8 Hz")
    ax[0].axvspan(STOP_EDGE, fs / 2, color="r", alpha=.08, label="stopband ≥25 Hz")
    ax[0].axvline(FC, color="k", ls=":", lw=1)
    ax[0].set(ylabel="Gain [dB]", ylim=(-80, 5), title=f"Fixed-point frequency response, fs = {fs:.2f} Hz")
    ax[1].plot(f, 1000 * gd_fir / fs, label="FIR")
    ax[1].plot(f, 1000 * gd_iir / fs, label="IIR")
    ax[1].set(xlabel="Frequency [Hz]", ylabel="Group delay [ms]", ylim=(0, 120))
    for a_ in ax:
        a_.grid(alpha=.4)
        a_.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(HERE / "fig_response_groupdelay.png", dpi=150)

    fig, ax = plt.subplots(figsize=(4.5, 4.5))
    th = np.linspace(0, 2 * np.pi, 400)
    ax.plot(np.cos(th), np.sin(th), "k", lw=.8)
    ax.plot(p_float.real, p_float.imag, "o", mfc="none", ms=9, label="poles float")
    ax.plot(poles_q.real, poles_q.imag, "x", ms=8, label="poles quantized")
    ax.plot([-1], [0], "s", mfc="none", label="zeros (4 at z=-1)")
    ax.set(aspect="equal", title="IIR pole-zero map", xlim=(-1.2, 1.2), ylim=(-1.2, 1.2))
    ax.grid(alpha=.4)
    ax.legend(fontsize=8, loc="lower left")
    fig.tight_layout()
    fig.savefig(HERE / "fig_iir_polezero.png", dpi=150)

    fig, ax = plt.subplots(figsize=(7, 3.5))
    n = np.arange(60)
    for name, (b, a) in (("FIR", (FIR_H, [1.0])), ("IIR", (b_iir, a_iir))):
        ax.plot(1000 * n / fs, signal.lfilter(b, a, np.ones(len(n))), drawstyle="steps-post", label=name)
    ax.set(xlabel="Time [ms]", ylabel="Step response", title="Step response (transient)")
    ax.grid(alpha=.4)
    ax.legend()
    fig.tight_layout()
    fig.savefig(HERE / "fig_step.png", dpi=150)

    if example:
        name, t, x, y_fir, y_iir = example
        fig, ax = plt.subplots(6, 1, figsize=(10, 11), sharex=True)
        for i, a_ in enumerate(ax):
            a_.plot(t, x[:, i], lw=.7, color="0.6", label="raw")
            a_.plot(t, y_fir[:, i], lw=1.1, label="FIR (fixed)")
            a_.plot(t, y_iir[:, i], lw=1.1, label="IIR (fixed)")
            a_.set_ylabel(CHANNELS[i] + " [counts]")
            a_.grid(alpha=.4)
        ax[0].legend(ncol=3, fontsize=8)
        ax[0].set_title(f"Raw vs FIR vs IIR, validation recording {name}")
        ax[-1].set_xlabel("Time [s]")
        fig.tight_layout()
        fig.savefig(HERE / "fig_raw_fir_iir_traces.png", dpi=150)

    print(json.dumps(facts, indent=1))


if __name__ == "__main__":
    main()
