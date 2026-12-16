"""Verify the six FIR outputs saved by the batch gesture recorder.

Put this beside fir_design.py. The two recording trees must use the same
session, gesture and filename. All comparisons use unscaled integer counts.

    python verify_hw_fir.py                         # newest recorded FIR
    python verify_hw_fir.py --file gesture_data_fir/session_.../circle/circle_001.csv
    python verify_hw_fir.py --raw raw.csv --fir hardware.csv
    python verify_hw_fir.py --all --no-show         # all trials, one example plot

Use the coefficients that went into the bitstream. Override the default with
--design path/to/design.json or --design path/to/fir_coeffs_pkg.vhd.
"""

import argparse
import json
import re
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

from fir_design import CHANNELS, FRAC, fir_fixed

HERE = Path(__file__).resolve().parent
RAW_DIR = HERE / "gesture_data"
FIR_DIR = HERE / "gesture_data_fir"
DESIGN = HERE / "fir_output" / "squares_15taps" / "design.json"
OUTPUT = HERE / "fir_output" / "hw_check"


def coefficients(path):
    """Read the actual integer taps. Never redesign the filter during a check."""
    text = path.read_text(encoding="utf-8-sig")
    if path.suffix.lower() in (".vhd", ".vhdl"):
        # Accept the simple constant declarations exported by fir_design.py.
        text = re.sub(r"--.*", "", text)

        def constant(name):
            match = re.search(rf"\bconstant\s+{name}\b[^;]*?:=\s*([^;]+);", text, re.I)
            if not match:
                raise ValueError(f"{path} lacks the FIR constant {name}.")
            return match.group(1).strip()

        values = [int(x) for x in constant("COEFS").strip("()").split(",")]
        frac, taps = int(constant("COEF_FRAC")), int(constant("N_TAPS"))
    else:
        design = json.loads(text)
        values = design["coefficients"]
        frac, taps = design["fractional_bits"], design["order"] + 1
    q = np.asarray(values)
    if q.ndim != 1 or q.size != taps or taps < 1 or q.dtype.kind not in "iu":
        raise ValueError("Expected a flat list of signed integer FIR taps.")
    if frac != FRAC or np.any(q < -131072) or np.any(q > 131071):
        raise ValueError(f"Expected 18-bit FIR coefficients with {FRAC} fractional bits.")
    return q.astype(np.int64)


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


def analyse(raw_path, fir_path, q):
    if raw_path.resolve() == fir_path.resolve():
        raise ValueError("Select distinct RAW and FPGA FIR files.")
    t, seq, raw = read_csv(raw_path)
    ft, fseq, hw = read_csv(fir_path)
    # The recorder writes exactly the same time and sequence to both files.
    if len(t) != len(ft):
        raise ValueError(f"Unequal row counts (RAW {len(t)}, FIR {len(ft)}).")
    mismatch = np.flatnonzero((seq != fseq) | (t != ft))
    if mismatch.size:
        raise ValueError(f"Sequence or time mismatch at CSV line {mismatch[0]+2}. Check the pair.")

    # A 16-bit counter wraps from 65535 to 0 without a gap.
    step = np.diff(seq) % 65536
    if np.any(step == 0):
        raise ValueError("Repeated sequence number in the recording.")
    gaps = np.flatnonzero(step != 1) + 1
    edges = np.r_[0, gaps, len(t)]
    model = np.zeros_like(raw)
    valid = np.zeros(len(t), dtype=bool)
    for start, stop in zip(edges[:-1], edges[1:]):
        # FPGA history before a trial or gap is unknown. A length-N FIR
        # depends entirely on recorded inputs starting at index N-1.
        model[start:stop], _, _ = fir_fixed(raw[start:stop], q)
        valid[start + len(q) - 1:stop] = True

    # Both FIRs have the same causal delay. Do not shift either signal.
    error = np.abs(hw - model)
    bad = valid & np.any(error != 0, axis=1)
    n = int(valid.sum())
    peak = error[valid].max(axis=0) if n else None
    if bad.any():
        status = "FAIL"
    elif not n or not np.any(model[valid] != raw[valid]):
        status = "INCONCLUSIVE"
    elif len(gaps):
        status = "INCOMPLETE"
    else:
        status = "PASS"

    print(f"\n{fir_path}  [{status}]")
    print(f"  {n}/{len(t)} samples per channel checked, {len(gaps)} gaps, "
          f"{bad.sum()} mismatched samples")
    if n:
        print("  Maximum absolute error in counts  " +
              "  ".join(f"{ch}={v}" for ch, v in zip(CHANNELS, peak)))
    if bad.any():
        i = np.flatnonzero(bad)[0]
        j = np.argmax(error[i])
        print(f"  First mismatch at t={t[i]:.6f} s, seq={seq[i]}, {CHANNELS[j]}  "
              f"FPGA={hw[i,j]}  Python={model[i,j]}")
    elif not n:
        print(f"  Need at least {len(q)} consecutive samples.")
    elif status == "INCONCLUSIVE":
        print("  The reference never differs from RAW. Try a gesture with more motion.")
    elif len(gaps):
        print("  All comparable samples match. Repeat the trial for a gap-free check.")
    return dict(t=t-t[0], raw=raw, hw=hw, model=model, valid=valid, edges=edges,
                status=status, bad=int(bad.sum()), path=fir_path, taps=len(q))


def plot(result, show):
    """Use the same six traces as the IIR check and expose small errors below."""
    t, raw, hw, model = (result[k] for k in ("t", "raw", "hw", "model"))
    valid, edges, path = result["valid"], result["edges"], result["path"]
    status = result["status"]
    colours = {"PASS": "#08765f", "FAIL": "#b82735",
               "INCOMPLETE": "#a65b00", "INCONCLUSIVE": "#a65b00"}
    fig, axes = plt.subplots(7, 1, figsize=(11, 9.5), sharex=True)
    fig.subplots_adjust(left=.095, right=.97, top=.855, bottom=.075, hspace=.23)
    fig.text(.095, .957, f"FIR verification  /  {path.name}", fontsize=16, weight="bold")
    fig.text(.97, .957, status, ha="right", fontsize=15, color=colours[status], weight="bold")
    fig.text(.095, .922, f"{result['taps']} taps    |    {valid.sum()} of {len(t)} samples checked"
             f"    |    {result['bad']} mismatches    |    {len(edges)-2} sequence gaps",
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
        for start, stop in zip(edges[:-1], edges[1:]):
            first = min(start + result["taps"] - 1, stop)
            if start < first:
                ax.axvspan(t[start], t[min(first, stop-1)], color="#f8eaca", zorder=-1)
            if i < 6:
                ax.plot(t[start:stop], raw[start:stop, i], color="#8997a4", lw=.85, label="RAW")
                ax.plot(t[start:stop], hw[start:stop, i], color="#096591", lw=1.9, label="FPGA FIR")
                ax.plot(t[first:stop], model[first:stop, i], "--", color="#ef8123", lw=1.15,
                        label="Python fixed-point FIR")
            else:
                ax.plot(t[first:stop], err[first:stop], color="#273f53", lw=1)
    bad = valid & (err > 0)
    axes[-1].scatter(t[bad], err[bad], s=15, color="#bc2638", zorder=3)
    axes[-1].set_ylim(-.05 * max(1, err[valid].max(initial=0)),
                      1.15 * max(1, err[valid].max(initial=0)))
    axes[-1].set_xlabel("Time [s]")
    if len(t) > 1:
        axes[-1].set_xlim(0, t[-1])
    handles = axes[0].lines[:3] + [axes[0].patches[0]] if axes[0].patches else axes[0].lines[:3]
    fig.legend(handles, ["RAW", "FPGA FIR", "Python fixed-point FIR", "Unknown input history"],
               loc="upper left", bbox_to_anchor=(.086, .91), ncol=4, frameon=False, fontsize=10)
    fig.text(.016, .49, "Signed sensor counts", rotation=90, va="center", color="#45515a")

    # Keep verification artefacts outside the recording trees.
    folder = OUTPUT / path.relative_to(FIR_DIR).parent if FIR_DIR in path.parents else OUTPUT
    folder.mkdir(parents=True, exist_ok=True)
    image = folder / f"{path.stem}_fir_check.png"
    fig.savefig(image, dpi=155)
    print(f"Plot saved to {image}")
    if show:
        plt.show()
    plt.close(fig)


def recordings(args):
    if args.fir:
        if not args.file:
            raise ValueError("Pass both --raw raw.csv and --fir hardware.csv.")
        return [(args.file.resolve(), args.fir.resolve())]
    if args.file:
        p = args.file.resolve()
        for root in (RAW_DIR, FIR_DIR):
            if root in p.parents:
                rel = p.relative_to(root)
                return [(RAW_DIR / rel, FIR_DIR / rel)]
        raise ValueError("For files outside the recorder folders, use --raw and --fir together.")
    files = sorted(FIR_DIR.rglob("*.csv"), key=lambda p: p.stat().st_mtime_ns, reverse=True)
    if not files:
        raise ValueError(f"No FPGA FIR CSVs in {FIR_DIR}. Record a trial or use --raw and --fir.")
    return [(RAW_DIR / f.relative_to(FIR_DIR), f) for f in (files if args.all else files[:1])]


def main():
    ap = argparse.ArgumentParser(description="Offline check of the FPGA FIR against fir_design.fir_fixed.")
    group = ap.add_mutually_exclusive_group()
    group.add_argument("--file", "--raw", type=Path, help="Trial CSV from either tree, or RAW with --fir")
    group.add_argument("--all", action="store_true", help="Check all FIR CSVs and plot the worst trial")
    ap.add_argument("--fir", type=Path, help="Explicit FPGA output paired with --raw")
    ap.add_argument("--design", type=Path, help="FIR design.json or generated VHDL coefficient package")
    ap.add_argument("--no-show", action="store_true", help="Save the plot without opening a window")
    args = ap.parse_args()
    if args.no_show:
        plt.switch_backend("Agg")
    design = args.design or DESIGN
    if not args.design and not design.is_file() and (HERE / "fir_coeffs_pkg.vhd").is_file():
        design = HERE / "fir_coeffs_pkg.vhd"
    q = coefficients(design)
    print(f"Design {design}  ({len(q)} taps, {FRAC} fractional bits)")
    print(f"Excluding the first {len(q)-1} samples of each continuous segment.")
    pairs = recordings(args)
    example = None
    passes = failures = invalid = 0
    worst = (-1, -1)
    for raw, fir in pairs:
        try:
            result = analyse(raw, fir, q)
        except (OSError, ValueError) as exc:
            print(f"\n{fir}  [INVALID]  {exc}")
            invalid += 1
            continue
        status = result["status"]
        passes += status == "PASS"
        failures += status == "FAIL"
        rank = ({"PASS": 0, "INCOMPLETE": 1, "INCONCLUSIVE": 2, "FAIL": 3}[status], result["bad"])
        if rank > worst:
            worst, example = rank, result
    if args.all:
        print(f"\n{len(pairs)} trials, {passes} passed, {failures} failed, "
              f"{invalid} invalid, {len(pairs)-passes-failures-invalid} unresolved")
    if example is not None:
        plot(example, not args.no_show)
    return 1 if failures else (0 if passes == len(pairs) else 2)


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, ValueError, KeyError, TypeError) as exc:
        raise SystemExit(f"Cannot complete FIR verification. {exc}")
