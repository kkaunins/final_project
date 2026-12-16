"""Design a linear-phase FIR low-pass filter for the square recordings.

Run from the code folder:
    python fir_design.py --data ./gesture_data/Filter_session
Use --taps to select an odd length from 7 to 41, or omit it for automatic selection.
Use --no-show to save the two figures without opening them.
"""
import argparse
import csv
import json
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from scipy import optimize, signal

HERE = Path(__file__).resolve().parent
CHANNELS = ("gx", "gy", "gz", "ax", "ay", "az")
GROUPS = {"gyro": slice(0, 3), "accel": slice(3, 6)}
CUTOFF_HZ = 12.0                    # half-power frequency
FRAC = 16                           # signed 18-bit coefficients
SCALE = 1 << FRAC
PASS, STOP = 8.0, 25.0              # Hz, passband and stopband edges
MAX_PASS_DB, MIN_STOP_DB = 1., 30.  # FIR design targets


def load_data(folder):
    """Use only the session's listed training and validation rows."""
    split = json.loads((folder / "split.json").read_text(encoding="utf-8-sig"))
    groups = {"train": {}, "val": {}}
    for name, part in sorted(split.items()):
        if part == "test":
            continue
        if part not in groups or Path(name).name != name or not name.startswith("square_"):
            raise ValueError("Use the square-only Filter_session folder and its local split.json.")
        table = np.genfromtxt(folder / name, names=True, delimiter=",", ndmin=1)
        if not {"time", "seq", *CHANNELS}.issubset(table.dtype.names or ()):
            raise ValueError(f"{name} needs time, seq and six raw channels.")
        t, seq = table["time"], table["seq"]
        x = np.column_stack([table[c] for c in CHANNELS])
        if len(t) < 3 or not np.isfinite(t).all() or np.any(np.diff(t) <= 0):
            raise ValueError(f"Bad timestamps in {name}")
        if np.any(np.diff(seq) % 65536 != 1):
            raise ValueError(f"Sequence gap in {name}. Inspect that recording before filtering.")
        if not np.all((x == np.rint(x)) & (x >= -32768) & (x <= 32767)):
            raise ValueError(f"{name} must contain signed 16-bit raw counts.")
        groups[part][name] = (t - t[0], x.astype(np.int64))
    if not groups["train"] or not groups["val"]:
        raise ValueError("Need training and validation recordings in the supplied session split.")
    return groups["train"], groups["val"], list(split.values()).count("test")


def training_spectrum(train, fs, fc):
    # Welch on each recording separately. No jumps from joining recordings.
    spectra = []
    for _, x in train.values():
        f, p = signal.welch(x, fs=fs, window="hann", nperseg=min(256, len(x)),
                            nfft=512, axis=0, detrend="constant")
        spectra.append(p)
    psd = np.mean(spectra, axis=0)
    stats = {}
    for sensor, sl in GROUPS.items():
        p = psd[:, sl].sum(axis=1)
        if p.sum() == 0:
            raise ValueError(f"No {sensor} power. Check the sensor recordings.")
        c = np.cumsum(p) / p.sum()
        f95, f99 = f[np.searchsorted(c, [.95, .99])]
        stats[sensor] = dict(f95_Hz=f95, f99_Hz=f99,
                             percent_at_or_below_fc=100 * p[f <= fc].sum() / p.sum(),
                             percent_above_25=100 * p[f >= STOP].sum() / p.sum())
        print(f"{sensor:5}: f95 {f95:.2f} Hz, f99 {f99:.2f} Hz, "
              f"{stats[sensor]['percent_at_or_below_fc']:.2f}% up to {fc:g} Hz")
    return f, psd, stats


def design_fir(n, fs, fc):
    """Design an odd-length, symmetric Hamming FIR with half-power frequency fc."""
    # firwin's cutoff parameter is a half-amplitude point for a long filter.
    # Solve for the argument that actually gives |H(fc)| = 1/sqrt(2).
    def taps(edge):
        return signal.firwin(n, edge, window="hamming", fs=fs)

    def error(edge):
        response = signal.freqz(taps(edge), worN=[fc], fs=fs)[1]
        return abs(response[0]) - 1 / np.sqrt(2)

    edge = optimize.brentq(error, .01, fs / 2 - .01)
    h = taps(edge)

    # Quantize
    q = np.rint(h * SCALE).astype(np.int64)
    q[n // 2] += SCALE - q.sum()  # preserve symmetry and exactly unity DC gain
    if not np.array_equal(q, q[::-1]) or np.any((q < -131072) | (q > 131071)):
        raise ValueError("Check coefficient symmetry and signed 18-bit range.")
    return h, q, edge


def db(magnitude):
    return 20 * np.log10(np.maximum(np.abs(magnitude), 1e-12))


def candidate(n, fs, fc):
    h, q, edge = design_fir(n, fs, fc)
    grid = np.r_[np.linspace(0, PASS, 2049), fc, np.linspace(STOP, fs / 2, 8193)]
    gain = db(signal.freqz(q / SCALE, worN=grid, fs=fs)[1])
    p = float(np.max(np.abs(gain[grid <= PASS])))
    s = float(-np.max(gain[grid >= STOP]))
    return dict(taps=n, delay_ms=1000 * (n // 2) / fs, pass_max_abs_db=p,
                gain_at_fc_db=float(gain[np.searchsorted(grid, fc)]), stop_min_db=s, firwin_edge_Hz=edge,
                meets_targets=(p <= MAX_PASS_DB and s >= MIN_STOP_DB))


def fir_float(x, h):
    # Model the pre-recording history as repeats of sample zero on every channel.
    padded = np.pad(x.astype(float), ((len(h) - 1, 0), (0, 0)), mode="edge")
    return signal.lfilter(h, [1.], padded, axis=0)[len(h) - 1:]


def fir_fixed(x, q):
    """Six separate causal delay lines. Round ties toward +infinity, then saturate."""
    history = np.tile(x[0], (len(q), 1)).astype(np.int64)
    y = np.empty_like(x, dtype=np.int64)
    peak, clips = 0, 0
    for k, sample in enumerate(x):
        history[1:] = history[:-1].copy()
        history[0] = sample
        acc = q @ history          # sum of coefficient times current/previous inputs
        peak = max(peak, int(np.abs(acc).max()))
        rounded = (acc + SCALE // 2) >> FRAC
        clips += int(np.sum((rounded < -32768) | (rounded > 32767)))
        y[k] = np.clip(rounded, -32768, 32767)
    return y, peak, clips


def validation(val, h, q, fs):
    """Keep causal timing in the plots. Align only for the RMS calculation."""
    result = []
    example = None
    peak = clips = 0
    max_error = 0.
    lag = len(h) // 2

    def band_power(data):
        f, p = signal.welch(data, fs=fs, window="hann",
                            nperseg=min(256, len(data)), nfft=512, axis=0)
        return p[f >= STOP].sum()

    for name, (t, x) in val.items():
        y, acc_peak, nclip = fir_fixed(x, q)
        max_error = max(max_error, float(np.max(np.abs(y - fir_float(x, h)))))
        clips += nclip
        peak = max(peak, acc_peak)
        if example is None:
            example = (name, t, x, y)
        length = len(x) - lag
        if length < 2:
            raise ValueError(f"{name} is too short for the selected delay.")
        for sensor, sl in GROUPS.items():
            raw_power = band_power(x[:, sl])
            filtered_power = band_power(y[:, sl])
            change = 10 * np.log10(max(filtered_power, 1e-30) / max(raw_power, 1e-30))
            raw = x[:length, sl].astype(float)
            diff = y[lag:, sl] - raw
            centered = raw - raw.mean(axis=0)
            relative = np.linalg.norm(diff) / max(np.linalg.norm(centered), 1e-15)
            result.append(dict(recording=name, filter="FIR", sensor=sensor,
                               band_change_db=change, lag_samples=lag,
                               aligned_relative_rms=relative))
    checks = dict(peak_abs_accumulator=peak, clipped_values=clips, max_abs_error_counts=max_error)
    return result, checks, example


def write_table(path, rows):
    with path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def export_hardware(out, q, example):
    """Integer coefficient files and one six-channel, time-ordered test vector."""
    n = len(q)
    body = ", ".join(str(int(v)) for v in q)
    # This bound covers every possible signed 16-bit input history plus rounding.
    bound = 32768 * int(np.abs(q).sum()) + SCALE // 2
    bits = 1 + bound.bit_length()
    (out / "fir_coeffs_pkg.vhd").write_text(f"""-- Generated by fir_design.py. First tap multiplies the newest sample.
-- One history per channel, filled with the first sample after reset.
package fir_coeffs_pkg is
    constant N_TAPS    : positive := {n};
    constant COEF_W    : positive := 18;
    constant COEF_FRAC : natural  := {FRAC};
    constant ACC_W     : positive := {bits};
    type fir_coefficients is array (0 to N_TAPS-1) of integer;
    constant COEFS : fir_coefficients := ({body});
end package fir_coeffs_pkg;
""", encoding="ascii")
    (out / "fir_coeffs.coe").write_text("radix=10;\ncoefdata=\n" + body + ";\n", encoding="ascii")
    _, _, x, y = example
    np.savetxt(out / "tb_input.txt", x, fmt="%d")
    np.savetxt(out / "tb_expected.txt", y, fmt="%d")
    return bits, bound


def draw(out, f, psd, h, q, fs, fc, example):
    # Figure 1. FIR frequency response and training motion spectrum.
    freqs = np.linspace(0, fs / 2, 1024)
    _, response = signal.freqz(h, worN=freqs, fs=fs)
    _, response_q = signal.freqz(q / SCALE, worN=freqs, fs=fs)

    fig, ax = plt.subplots(2, 1, figsize=(9, 7), sharex=True)
    ax[0].plot(freqs, db(response), label="float")
    ax[0].plot(freqs, db(response_q), "--", label="fixed-point coefficients")
    ax[0].set(ylabel="Gain [dB]", ylim=(-70, 3), title="FIR frequency response")
    ax[1].semilogy(f, psd[:, :3].sum(1), label="gyro")
    ax[1].semilogy(f, psd[:, 3:].sum(1), label="accel")
    ax[1].set(xlabel="Frequency [Hz]", ylabel="PSD [counts²/Hz]", title="Training motion spectrum")
    for a in ax:
        a.axvline(fc, color="k", linestyle=":")
        a.grid()
        a.legend()
    fig.tight_layout()
    fig.savefig(out / "response_and_spectrum.png", dpi=150)

    # Figure 2. Raw and FIR-filtered signals from the first validation recording.
    name, t, x, y = example
    fig2, ax = plt.subplots(6, 1, figsize=(10, 12), sharex=True)
    for i, a in enumerate(ax):
        a.plot(t, x[:, i], label="raw", linewidth=0.8)
        a.plot(t, y[:, i], label="FIR", linewidth=1.2)
        a.set_ylabel(CHANNELS[i])
        a.grid()
    ax[0].legend()
    ax[0].set_title(f"Validation example: {name}")
    ax[-1].set_xlabel("Time [s]")
    fig2.tight_layout()
    fig2.savefig(out / "raw_vs_fir.png", dpi=150)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--data", type=Path, default=HERE / "gesture_data" / "Filter_session")
    parser.add_argument("--taps", type=int, help="Override automatic selection with an odd number from 7 to 41")
    parser.add_argument("--no-show", action="store_true")
    args = parser.parse_args()
    train, val, test_count = load_data(args.data)
    dt = np.concatenate([np.diff(t) for t, _ in train.values()])
    fs = float(1 / np.median(dt))
    fc = CUTOFF_HZ
    if not PASS < fc < STOP < fs / 2:
        parser.error("Check the FIR cutoff, sampling rate and evaluation bands.")
    print(f"Split: {len(train)} train, {len(val)} validation, {test_count} test (unopened)")
    print(f"Design rate {fs:.3f} Hz. Training samples per elapsed second: {1/dt.mean():.3f}.")
    f, psd, stats = training_spectrum(train, fs, fc)

    # Among the scanned odd lengths, use the shortest meeting both targets.
    candidates = [candidate(n, fs, fc) for n in range(7, 42, 2)]
    if args.taps is not None:
        chosen = next((r for r in candidates if r["taps"] == args.taps), None)
    else:
        chosen = next((r for r in candidates if r["meets_targets"]), None)
    if chosen is None:
        parser.error("No matching length. Choose an odd --taps from 7 to 41 or revisit the design targets.")
    n = chosen["taps"]
    h, q, edge = design_fir(n, fs, fc)
    print(f"{n} taps, order {n-1}, {n//2} samples delay ({chosen['delay_ms']:.2f} ms)")
    print(f"At {fc:g} Hz: {chosen['gain_at_fc_db']:.3f} dB. "
          f"Worst passband deviation: {chosen['pass_max_abs_db']:.2f} dB. "
          f"Minimum stopband rejection: {chosen['stop_min_db']:.2f} dB.")
    if not chosen["meets_targets"]:
        print("This trial length misses at least one of the proposed response targets.")
    rows, checks, example = validation(val, h, q, fs)
    out = HERE / "fir_output" / f"squares_{n}taps"
    out.mkdir(parents=True, exist_ok=True)
    bits, bound = export_hardware(out, q, example)
    summary = dict(fs=fs, training_rate_from_elapsed_time_Hz=1 / dt.mean(), fc=fc, order=n-1,
                   method="Hamming window, linear phase", selection=chosen,
                   targets=dict(pass_edge_Hz=PASS, max_deviation_dB=MAX_PASS_DB,
                                stop_edge_Hz=STOP, min_rejection_dB=MIN_STOP_DB),
                   float_taps=h.tolist(), coefficients=q.tolist(), coefficient_bits=18,
                   fractional_bits=FRAC, accumulator_bits=bits, bound_including_rounding=bound,
                   group_delay_samples=n//2, group_delay_ms=chosen["delay_ms"],
                   training_files=list(train), validation_files=list(val), unopened_tests=test_count,
                   validation_example=example[0], training_spectra=stats, fixed_point_checks=checks)
    (out / "design.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    write_table(out / "candidates.csv", candidates)
    write_table(out / "validation.csv", rows)
    print(f"Maximum FIR fixed vs float error: {checks['max_abs_error_counts']:.3f} counts. "
          f"Clipped outputs: {checks['clipped_values']}. Accumulator width: {bits} bits.")
    for sensor in GROUPS:
        subset = [r for r in rows if r["sensor"] == sensor]
        change = np.mean([r["band_change_db"] for r in subset])
        rms = np.mean([r["aligned_relative_rms"] for r in subset])
        print(f"{sensor:5} FIR: {change:.2f} dB above {STOP:g} Hz, aligned RMS change {100*rms:.1f}%")
    draw(out, f, psd, h, q, fs, fc, example)
    print(f"Saved results to {out}")
    if not args.no_show:
        plt.show()


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError) as exc:
        raise SystemExit(f"Cannot complete the FIR design: {exc}") from exc
