"""Report figures and one summary table from everything in results/. Missing inputs are skipped.

    python make_figures.py

Writes results/figures/*.png and results/summary.md
"""
import json
import re

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

import data
import models

RES = data.IB / "results"
FIG = RES / "figures"
CONDS = ["raw", "fir", "iir"]
COL = {"cnn": "#4C72B0", "snn": "#DD8452"}
plt.rcParams.update({"font.size": 9, "axes.spines.top": False, "axes.spines.right": False})


def load_json(p):
    return json.loads(p.read_text()) if p.exists() else None


def fig_confusions(M):
    fig, axs = plt.subplots(2, 3, figsize=(9, 5.6))
    for r, kind in enumerate(["cnn", "snn"]):
        for c, cond in enumerate(CONDS):
            ax = axs[r, c]
            m = M.get((kind, cond))
            if m is None:
                ax.axis("off"); continue
            cm = np.array(m["test"]["confusion"], float)
            cmn = cm / cm.sum(1, keepdims=True)
            ax.imshow(cmn, cmap="Blues", vmin=0, vmax=1)
            for i in range(5):
                for j in range(5):
                    ax.text(j, i, f"{cmn[i, j]:.2f}", ha="center", va="center", fontsize=7,
                            color="white" if cmn[i, j] > 0.6 else "black")
            ax.set_xticks(range(5)); ax.set_yticks(range(5))
            ax.set_xticklabels(data.CLASSES, rotation=45, ha="right", fontsize=7)
            ax.set_yticklabels(data.CLASSES if c == 0 else [], fontsize=7)
            ax.set_title(f"{kind.upper()} / {cond.upper()}  acc {m['test']['accuracy']:.2f}", fontsize=9)
    fig.supxlabel("predicted"); fig.supylabel("true")
    fig.suptitle(f"Held-out user ({data.TEST_USER}), window level, integer models (= hardware)")
    fig.tight_layout()
    fig.savefig(FIG / "confusion_matrices.png", dpi=200)
    plt.close(fig)


def fig_accuracy(M, louo):
    fig, ax = plt.subplots(figsize=(6, 3.2))
    x = np.arange(3)
    for k, kind in enumerate(["cnn", "snn"]):
        test = [M[(kind, c)]["test"]["accuracy"] if (kind, c) in M else np.nan for c in CONDS]
        val = [M[(kind, c)]["val"]["accuracy"] if (kind, c) in M else np.nan for c in CONDS]
        off = (k - 0.5) * 0.38
        ax.bar(x + off, test, 0.36, color=COL[kind], label=f"{kind.upper()} held-out user")
        ax.scatter(x + off, val, marker="_", s=300, color="black", zorder=3, label="validation (seen users)" if k == 0 else None)
        if louo:
            lo = [np.mean([r["acc"] for r in louo if r["model"] == kind and r["cond"] == c] or [np.nan]) for c in CONDS]
            ax.scatter(x + off, lo, marker="o", s=18, color="white", edgecolor="black", zorder=4,
                       label="leave-one-user-out mean" if k == 0 else None)
        for xi, v in zip(x + off, test):
            ax.text(xi, v + 0.01, f"{v:.2f}", ha="center", fontsize=7)
    ax.axhline(0.2, ls=":", color="grey", lw=1); ax.text(2.45, 0.21, "chance", fontsize=7, color="grey")
    ax.set_xticks(x); ax.set_xticklabels(["raw", "FIR", "IIR"])
    ax.set_ylim(0, 1.05); ax.set_ylabel("accuracy")
    ax.legend(fontsize=7, loc="lower right", ncol=2)
    fig.tight_layout()
    fig.savefig(FIG / "accuracy.png", dpi=200)
    plt.close(fig)


def fig_latency(rep):
    sets = [s for s in ("raw", "iir", "fir") if s in rep]
    if not sets:
        return
    mu = {k: np.mean([rep[s]["mean_us"][k] for s in sets]) for k in rep[sets[0]]["mean_us"]}
    fig, ax = plt.subplots(figsize=(6.2, 2.4))
    labels = ["CNN in PL", "CNN on ARM", "SNN in PL", "SNN on ARM"]
    comp = [mu["cnn_pl"], mu["cnn_arm"], mu["snn_pl"], mu["snn_arm"]]
    load = [mu["load_cnn"], 0, mu["load_snn"], 0]
    y = np.arange(4)[::-1]
    ax.barh(y, comp, color=[COL["cnn"], "#9DB4D8", COL["snn"], "#F0BE9A"], label="compute")
    ax.barh(y, load, left=comp, color="#BBBBBB", label="input transfer, AXI4-Lite (PL only)")
    for yi, l, c, lab in zip(y, load, comp, labels):
        txt = f" {c:,.0f} us" if l == 0 else f" {c:,.0f} + {l:,.0f} = {c + l:,.0f} us"
        ax.text(l + c, yi, txt, va="center", fontsize=8)
    sp_c, sp_s = mu["cnn_arm"] / mu["cnn_pl"], mu["snn_arm"] / mu["snn_pl"]
    ax.set_title(f"Compute speed-up PL vs ARM (650 MHz, -O2): CNN {sp_c:.0f}x, SNN {sp_s:.0f}x", fontsize=9)
    ax.set_yticks(y); ax.set_yticklabels(labels)
    ax.set_xlim(0, max(comp) * 1.25)
    ax.set_xlabel("time per window [us] (board, mean over 4221 replayed test windows)")
    ax.legend(fontsize=7, loc="upper right")
    fig.tight_layout()
    fig.savefig(FIG / "latency_pl_vs_arm.png", dpi=200)
    plt.close(fig)


def fig_snn_event_driven(cps):
    """Board measurement: SNN time in the PL follows the number of spikes; the CNN is constant."""
    p = RES / "board_replay_windows.csv"
    if not p.exists():
        return
    import csv
    rows = [r for r in csv.DictReader(open(p)) if r.get("t_snn")]
    if not rows:
        return
    sp = np.array([int(r["n_in"]) + int(r["n_hid"]) for r in rows])
    ts = np.array([int(r["t_snn"]) for r in rows]) / cps * 1e6
    tc = np.array([int(r["t_cnn"]) for r in rows]) / cps * 1e6
    fig, ax = plt.subplots(figsize=(5.5, 3))
    ax.scatter(sp, ts, s=3, alpha=0.4, color=COL["snn"], label="SNN in PL")
    ax.scatter(sp, tc, s=3, alpha=0.4, color=COL["cnn"], label="CNN in PL")
    k, d = np.polyfit(sp, ts, 1)
    xx = np.array([sp.min(), sp.max()])
    ax.plot(xx, k * xx + d, color="black", lw=0.8, ls="--")
    ax.text(xx[1], k * xx[1] + d, f"  {k * 1000:.1f} ns per spike", fontsize=7, va="center", ha="right")
    ax.set_xlabel("spikes in the window (input + hidden)")
    ax.set_ylabel("compute time [us]")
    ax.set_ylim(0, max(ts.max(), tc.max()) * 1.15)
    ax.legend(fontsize=7, loc="lower right", markerscale=3)
    ax.set_title(f"Board, {len(rows)} replayed windows: the SNN accelerator is event-driven", fontsize=9)
    fig.tight_layout()
    fig.savefig(FIG / "snn_time_vs_spikes.png", dpi=200)
    plt.close(fig)


def parse_util(path):
    if not path.exists():
        return None
    # | Instance | Module | Total LUTs | Logic LUTs | LUTRAMs | SRLs | FFs | RAMB36 | RAMB18 | DSP Blocks |
    rows = {}
    for line in path.read_text().splitlines():
        f = [c.strip() for c in line.split("|")]
        if len(f) >= 12 and f[3].isdigit():
            rows.setdefault(f[1], dict(lut=int(f[3]), ff=int(f[7]), bram=float(f[8]) + float(f[9]) / 2, dsp=int(f[10])))
    return rows


def fig_spikes():
    z = RES / "replay_set.npz"
    p = RES / "models" / "snn_iir_int.npz"
    if not z.exists() or not p.exists():
        return
    z = np.load(z)
    pz = np.load(p)
    P = {k: (pz[k] if pz[k].ndim else int(pz[k])) for k in pz.files}
    Q, y = z["iir_Q"], z["iir_y"]
    i = int(np.where(y == data.CLASSES.index("circle"))[0][len(np.where(y == data.CLASSES.index("circle"))[0]) // 2])
    x = Q[i].T                                             # [6, 256]
    xd = x[:, ::P["dec"]].astype(np.int64)
    T = xd.shape[1]
    ref = xd[:, 0].copy()
    v = np.zeros(P["hidden"], np.int64); s = np.zeros(P["hidden"], np.int64)
    sin_all, sh_all = np.zeros((12, T)), np.zeros((P["hidden"], T))
    for t in range(T):
        d = xd[:, t] - ref
        pos, neg = d >= P["theta"], d <= -P["theta"]
        ref += P["theta"] * pos - P["theta"] * neg
        si = np.concatenate([pos, neg]).astype(np.int64)
        v = v - (v >> P["l1"]) + P["w1"].astype(np.int64) @ si + P["wr"].astype(np.int64) @ s
        s = (v >= P["th1"]).astype(np.int64); v -= s * P["th1"]
        sin_all[:, t], sh_all[:, t] = si, s
    tt = np.arange(T) * P["dec"] / data.FS
    fig, axs = plt.subplots(3, 1, figsize=(7, 5), sharex=True, gridspec_kw=dict(height_ratios=[1.2, 1, 1.6]))
    for c in range(6):
        axs[0].plot(np.arange(256) / data.FS, x[c], lw=0.8, label=data.CHANNELS[c])
    axs[0].legend(ncol=6, fontsize=6, loc="upper right"); axs[0].set_ylabel("int8 input")
    r, c = np.nonzero(sin_all)
    axs[1].scatter(tt[c], r, s=3, marker="|", color="black")
    axs[1].set_yticks(range(12)); axs[1].set_yticklabels([f"{n}+" for n in data.CHANNELS] + [f"{n}-" for n in data.CHANNELS], fontsize=5)
    axs[1].set_ylabel("input spikes")
    r, c = np.nonzero(sh_all)
    axs[2].scatter(tt[c], r, s=2, marker="|", color=COL["snn"])
    axs[2].set_ylabel("hidden neuron"); axs[2].set_xlabel("time [s]")
    axs[0].set_title(f"SNN on one IIR-filtered 'circle' window: {int(sin_all.sum())} input, {int(sh_all.sum())} hidden spikes")
    fig.tight_layout()
    fig.savefig(FIG / "snn_spike_raster.png", dpi=200)
    plt.close(fig)


def fig_filtered_window():
    z = RES / "replay_set.npz"
    if not z.exists():
        return
    z = np.load(z)
    y = z["raw_y"]
    i = int(np.where(y == data.CLASSES.index("square"))[0][5])
    fig, axs = plt.subplots(2, 1, figsize=(7, 3.6), sharex=True)
    t = np.arange(data.WIN) / data.FS
    for name, ls in (("raw", "-"), ("fir", "--"), ("iir", ":")):
        W = z[f"{name}_W"][i]
        axs[0].plot(t, W[:, 0], ls, lw=0.9, label=name.upper())
        axs[1].plot(t, W[:, 3], ls, lw=0.9, label=name.upper())
    axs[0].set_ylabel("gx [counts]"); axs[1].set_ylabel("ax [counts]"); axs[1].set_xlabel("time [s]")
    axs[0].legend(fontsize=7, ncol=3)
    axs[0].set_title("One test window ('square'): raw vs PL-filter models (bit-exact)")
    fig.tight_layout()
    fig.savefig(FIG / "window_raw_fir_iir.png", dpi=200)
    plt.close(fig)


def fig_system():
    """Clean system overview for the report (the Vivado export is in block_design.svg/pdf)."""
    from matplotlib.patches import FancyBboxPatch
    fig, ax = plt.subplots(figsize=(9, 3.4))
    ax.set_xlim(0, 100); ax.set_ylim(0, 40); ax.axis("off")
    ax.add_patch(FancyBboxPatch((10.5, 1.5), 48, 37, boxstyle="round,pad=0.4", fc="#F3F6FB", ec="#8AA1C8", lw=1))
    ax.text(12, 36.3, "PL  (xc7z020)", fontsize=8, color="#4C72B0", weight="bold")
    ax.add_patch(FancyBboxPatch((61, 1.5), 22, 37, boxstyle="round,pad=0.4", fc="#FBF5EF", ec="#D9A982", lw=1))
    ax.text(62.5, 36.3, "PS  (ARM Cortex-A9)", fontsize=8, color="#C2692D", weight="bold")

    def box(x, y, w, h, t, fc="white", ec="#555555", fs=7):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.3", fc=fc, ec=ec, lw=0.9))
        ax.text(x + w / 2, y + h / 2, t, ha="center", va="center", fontsize=fs)

    def arrow(x0, y0, x1, y1, t=None, fs=6):
        ax.annotate("", (x1, y1), (x0, y0), arrowprops=dict(arrowstyle="-|>", lw=0.9, color="#333333"))
        if t:
            ax.text((x0 + x1) / 2, (y0 + y1) / 2 + 0.9, t, ha="center", fontsize=fs)

    box(0.5, 24, 8, 8, "IMU\nLSM6DSO32\n104 Hz")
    box(12, 24, 10, 8, "SPI master +\nsequencer\n(250 kHz)")
    box(25, 30, 9, 5, "IIR\n(4th-order)")
    box(25, 22, 9, 5, "FIR\n(15 taps)")
    box(37, 24, 9, 8, "sample_mux\nraw | IIR | FIR")
    box(48.5, 24, 8, 8, "AXI\nGPIO x3")
    box(14, 4, 19, 10, "CNN accelerator (HLS)\n3 conv + GAP + FC\nint8, 127 us", fc="#E4ECF7")
    box(36, 4, 19, 10, "SNN accelerator (HLS)\ndelta enc. + 64 RLIF\nevent-driven, 185 us", fc="#FBE8DA")
    box(63, 22, 18, 12, "window 256 x 6\n- window mean\nscale -> int8\n(every 0.25 s)")
    box(63, 4, 18, 12, "same CNN + SNN in C\n(4.1 / 5.7 ms)\nbit-exact check")
    box(88, 15, 11, 10, "PC\nlive_demo.py\nreplay_test.py")
    arrow(8.5, 28, 12, 28, "SPI")
    arrow(22, 29.5, 25, 32.5); arrow(22, 26.5, 25, 24.5); arrow(22, 28, 37, 28)
    arrow(34, 32.5, 37, 30); arrow(34, 24.5, 37, 26)
    arrow(46, 28, 48.5, 28); arrow(56.5, 28, 63, 28)
    arrow(63, 24, 33, 14, "AXI4-Lite"); arrow(63, 23, 55, 14)
    arrow(81, 26, 88, 21, "UART"); arrow(88, 18.5, 81, 12, "replay")
    ax.text(41.5, 33.5, "sel (0/1/2)", fontsize=6, ha="center")
    fig.tight_layout()
    fig.savefig(FIG / "system_overview.png", dpi=220)
    plt.close(fig)


def our_board_check():
    """The 20 squares recorded on our own board (DATA/small_square_dataset_Ale): what do the models say?"""
    files = sorted(data.OUR_BOARD.glob("session_*/square/*.csv"))
    if not files:
        return None
    xs = [data.load_csv(f) for f in files]
    out = {}
    for kind in ("cnn", "snn"):
        for cond in CONDS:
            p = RES / "models" / f"{kind}_{cond}_int.npz"
            m = load_json(RES / "metrics" / f"{kind}_{cond}.json")
            if not p.exists() or not m:
                continue
            z = np.load(p)
            if kind == "cnn":
                P = {"layers": [dict(w=z[f"w{i}"], b=z[f"b{i}"], shift=int(z[f"s{i}"]), k=k, stride=s, pad=pd)
                                for i, (_, _, _, k, s, pd) in enumerate(models.CNN_LAYERS)],
                     "fc_w": z["fc_w"], "fc_b": z["fc_b"]}
                f = lambda q: models.cnn_int_ref(P, q.T).argmax()
            else:
                P = {k: (z[k] if z[k].ndim else int(z[k])) for k in z.files}
                f = lambda q: models.snn_int_ref(P, q.T)[0].argmax()
            preds = []
            for x in xs:
                Q = data.normalise(data.windows(data.apply_filter(x, cond), stride=data.STRIDE), m["norm"])
                preds += [int(f(q)) for q in Q]
            out[f"{kind}_{cond}"] = {c: round(float(np.mean(np.array(preds) == i)), 3) for i, c in enumerate(data.CLASSES)}
    return dict(recordings=len(files), result=out)


def hls_latency():
    out = {}
    for m in ("cnn", "snn"):
        p = data.IB / "hls" / "build" / f"{m}_prj" / "sol" / "syn" / "report" / f"{m}_accel_csynth.rpt"
        if not p.exists():
            continue
        t = p.read_text()
        mm = re.search(r"Latency \(cycles\).*?\n.*?\n.*?\n\s*\|\s*(\d+)\|\s*(\d+)\|", t)
        if mm:
            out[m] = (int(mm.group(1)), int(mm.group(2)))
    return out


def main():
    FIG.mkdir(parents=True, exist_ok=True)
    M = {}
    for kind in ("cnn", "snn"):
        for cond in CONDS:
            m = load_json(RES / "metrics" / f"{kind}_{cond}.json")
            if m:
                M[(kind, cond)] = m
    louo = load_json(RES / "metrics" / "louo.json")
    rep = load_json(RES / "board_replay.json") or {}
    util = parse_util(RES / "vivado_reports" / "utilization_hier.rpt")
    fig_confusions(M)
    fig_accuracy(M, louo)
    fig_latency(rep)
    fig_spikes()
    fig_filtered_window()
    fig_system()
    fig_snn_event_driven(rep.get("timer_hz", 325_000_000))

    L = ["# Inference build - results summary (generated by python/make_figures.py)\n"]
    L.append(f"Test set: all recordings of user **{data.TEST_USER}** (never seen in training). "
             "Window = 256 samples (2.46 s); accuracy per window, and per recording (majority of its windows).\n")
    L.append("| model | input | val acc | test acc | test macro-F1 | test acc per recording | LOUO mean acc | SNN spikes in/hidden per window |")
    L.append("|---|---|---|---|---|---|---|---|")
    for (kind, cond), m in sorted(M.items()):
        lo = np.mean([r["acc"] for r in louo if r["model"] == kind and r["cond"] == cond]) if louo else float("nan")
        act = m["test"].get("activity")
        sp = f"{act['input_spikes_mean']:.0f} / {act['hidden_spikes_mean']:.0f}" if act else "-"
        L.append(f"| {kind.upper()} | {cond.upper()} | {m['val']['accuracy']:.3f} | {m['test']['accuracy']:.3f} | "
                 f"{m['test']['macro_f1']:.3f} | {m['test']['recording_vote_accuracy']:.3f} | {lo:.3f} | {sp} |")
    if louo:
        L.append("\nLeave-one-user-out accuracy per held-out user:\n")
        L.append("| model | input | " + " | ".join(data.USERS) + " |")
        L.append("|---|---|" + "---|" * len(data.USERS))
        for kind in ("cnn", "snn"):
            for cond in CONDS:
                v = {r["user"]: r["acc"] for r in louo if r["model"] == kind and r["cond"] == cond}
                if v:
                    L.append(f"| {kind.upper()} | {cond.upper()} | " + " | ".join(f"{v.get(u, float('nan')):.3f}" for u in data.USERS) + " |")
    ob = our_board_check()
    if ob:
        L.append(f"\nOur own board: {ob['recordings']} 'square' recordings (slow, on the table, DATA/small_square_dataset_Ale). "
                 "Share of windows given to each class:\n")
        L.append("| model | " + " | ".join(data.CLASSES) + " |")
        L.append("|---|" + "---|" * 5)
        for k, v in ob["result"].items():
            L.append(f"| {k} | " + " | ".join(f"{v[c]:.2f}" for c in data.CLASSES) + " |")
    hl = hls_latency()
    if hl:
        L.append("\nHLS latency estimate at 100 MHz: " + ", ".join(f"{k.upper()} {a}-{b} cycles" for k, (a, b) in hl.items()))
    if rep:
        L.append("\n## Board replay (PYNQ-Z2)\n")
        L.append("| set | windows | CNN bit-exact | SNN bit-exact | ARM sw == PL | CNN acc | SNN acc | CNN PL us | SNN PL us | CNN ARM us | SNN ARM us | transfer us |")
        L.append("|---|---|---|---|---|---|---|---|---|---|---|---|")
        for s in ("raw", "iir", "fir"):
            r = rep.get(s)
            if not r:
                continue
            u = r["mean_us"]
            L.append(f"| {s.upper()} | {r['windows']} | {r['cnn_bit_exact']}/{r['replies']} | {r['snn_bit_exact']}/{r['replies']} | "
                     f"{r['sw_equals_hw_both']}/{r['replies']} | {r['cnn_acc']:.3f} | {r['snn_acc']:.3f} | {u['cnn_pl']:.0f} | "
                     f"{u['snn_pl']:.0f} | {u['cnn_arm']:.0f} | {u['snn_arm']:.0f} | {u['load_cnn']:.0f} |")
    if util:
        L.append("\n## Resources (routed design, Vivado hierarchical utilisation)\n")
        L.append("| block | LUT | FF | BRAM tiles | DSP |")
        L.append("|---|---|---|---|---|")
        for key, name in (("design_1_wrapper", "whole design"), ("cnn_accel_0", "CNN accelerator"), ("snn_accel_0", "SNN accelerator"),
                          ("iir_filter_0", "IIR filter"), ("fir_filter_0", "FIR filter"), ("sample_mux_0", "sample_mux"),
                          ("smartconnect_0", "SmartConnect")):
            hit = [v for k, v in util.items() if k == key or k.endswith(key)]
            if hit:
                v = hit[0]
                L.append(f"| {name} | {v['lut']} | {v['ff']} | {v['bram']:g} | {v['dsp']} |")
        L.append("\nxc7z020 totals: 53200 LUT, 106400 FF, 140 BRAM tiles, 220 DSP.")
    (RES / "summary.md").write_text("\n".join(L) + "\n")
    print("\n".join(L))


if __name__ == "__main__":
    main()
