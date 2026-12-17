"""Two compact figures sized for the 5-page report.
    python make_report_figures.py
fig_A_spectrum_response.png : training motion spectrum + FIR/IIR magnitude + group delay
fig_B_traces_zoom.png       : raw / FIR / IIR, two channels, zoom on one stroke of a validation square
"""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy import signal

import analyze_filters as af

plt.rcParams.update({"font.size": 8, "axes.titlesize": 9})
recs, _ = af.recordings()
fs = 1 / np.median(np.concatenate([np.diff(r[2]) for r in recs]))

# --- A: spectrum + response + delay
psd = []
for name, part, t, seq, x in recs:
    if part == "train" and "idle" not in name:
        f_psd, p = signal.welch(x, fs, nperseg=min(256, len(x)), nfft=512, detrend="constant", axis=0)
        psd.append(p)
psd = np.mean(psd, axis=0)
f = np.linspace(0, fs / 2, 2048)
_, h_fir = signal.freqz(af.FIR_H, worN=f, fs=fs)
_, h_iir = signal.sosfreqz(af.IIR_SOS, worN=f, fs=fs)
b, a = signal.sos2tf(af.IIR_SOS)
_, gd_iir = signal.group_delay((b, a), w=f, fs=fs)

fig, ax = plt.subplots(3, 1, figsize=(3.6, 5.2), sharex=True, gridspec_kw={"height_ratios": [1, 1.3, 0.8]})
ax[0].semilogy(f_psd, psd[:, :3].sum(1), label="gyro")
ax[0].semilogy(f_psd, psd[:, 3:].sum(1), label="accel")
ax[0].set(ylabel="PSD [counts$^2$/Hz]", title="(a) Training motion spectrum")
ax[1].plot(f, af.db(h_fir), label="FIR, 15 taps")
ax[1].plot(f, af.db(h_iir), label="IIR, Butterworth 4")
ax[1].axvspan(0, 8, color="g", alpha=.08)
ax[1].axvspan(25, fs / 2, color="r", alpha=.08)
ax[1].set(ylabel="Gain [dB]", ylim=(-80, 5), title="(b) Fixed-point response")
ax[2].plot(f, 1000 * 7 / fs * np.ones_like(f), label="FIR")
ax[2].plot(f, 1000 * gd_iir / fs, label="IIR")
ax[2].set(ylabel="Delay [ms]", xlabel="Frequency [Hz]", ylim=(0, 80), title="(c) Group delay")
for a_ in ax:
    a_.axvline(12, color="k", ls=":", lw=.8)
    a_.grid(alpha=.35)
    a_.legend(fontsize=7, loc="center right")
fig.tight_layout(pad=.4)
fig.savefig(af.HERE / "fig_A_spectrum_response.png", dpi=200)

# --- B: zoomed traces
name, part, t, seq, x = next(r for r in recs if r[0].endswith("square_003.csv"))
y_fir, y_iir = af.fir_fixed(x)[0], af.iir_fixed(x)[0]
sel = (t >= 1.8) & (t <= 2.7)
fig, ax = plt.subplots(2, 1, figsize=(3.6, 3.4), sharex=True)
for a_, ch, unit, k in ((ax[0], 2, "gz [counts]", 1), (ax[1], 5, "az [counts]", 1)):
    a_.plot(t[sel], x[sel, ch], color="0.6", lw=.8, label="raw")
    a_.plot(t[sel], y_fir[sel, ch], lw=1.2, label="FIR")
    a_.plot(t[sel], y_iir[sel, ch], lw=1.2, label="IIR")
    a_.set_ylabel(unit)
    a_.grid(alpha=.35)
ax[0].legend(ncol=3, fontsize=7)
ax[0].set_title(f"Raw vs FIR vs IIR (val. {Path(name).name})")
ax[1].set_xlabel("Time [s]")
fig.tight_layout(pad=.4)
fig.savefig(af.HERE / "fig_B_traces_zoom.png", dpi=200)
print("ok")
