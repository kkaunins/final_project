"""Live demo: shows the IMU stream and the CNN / SNN decisions made on the board.

    python live_demo.py                 # COM6, prompted mode
    python live_demo.py --port COM7 --log

Two modes (key m switches):
  prompted   (default) press SPACE -> 3-2-1 countdown -> GO: do ONE gesture within the 4 s recording
             (grey band in the plot). The board classifies every 0.25 s the last 2.46 s (256 samples);
             all windows that lie completely inside the 4 s recording vote, the result is shown at the end
             (majority, ties broken by the summed scores). Start the gesture right at GO.
  continuous the board's decision every 0.25 s, majority of the last 3.
Keys 0 = raw, 1 = IIR, 2 = FIR switch the PL stream and the weight set together.
With --log every board decision (and in prompted mode every trial) is appended to results/live_log_<time>.csv.
"""
import argparse
import collections
import csv
import time

import matplotlib.pyplot as plt
import numpy as np

import board_link as bl
import data

SET_NAMES = ["raw", "IIR", "FIR"]
SHOW_S = 6.0                         # seconds of signal in the plot
REC_S = 4.0                          # prompted recording length
COUNTDOWN_S = 3.0
WIN = data.WIN                       # 256 samples per network window


def vote(results, key_cls, key_score):
    """Majority of the window decisions; ties -> largest summed score among the tied classes."""
    cnt = collections.Counter(r[key_cls] for r in results)
    top = max(cnt.values())
    tied = [c for c, n in cnt.items() if n == top]
    tot = np.sum([r[key_score] for r in results], axis=0)
    best = max(tied, key=lambda c: tot[c])
    return best, cnt


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default=bl.PORT)
    ap.add_argument("--log", action="store_true")
    args = ap.parse_args()

    b = bl.Board(args.port, timeout=0.01)
    b.send(b"v")
    info = b.info()
    cps = info["cps"] if info else 325_000_000
    rec_n = int(round(REC_S * data.FS))
    hist = int(SHOW_S * data.FS)

    st = dict(mode="prompted", phase="idle", t_go=0.0, start=0, results=[], msg="press SPACE, then do one gesture at GO",
              n=0, last=None, set=None)
    sig = collections.deque(maxlen=hist)
    votes = {"cnn": collections.deque(maxlen=3), "snn": collections.deque(maxlen=3)}
    logw = logf = None
    if args.log:
        path = data.IB / "results" / f"live_log_{time.strftime('%Y%m%d_%H%M%S')}.csv"
        logf = open(path, "w", newline="")
        logw = csv.writer(logf)
        logw.writerow(["pc_time", "kind", "seq", "set", "cnn", "snn", "cnn_us", "snn_us", "cnn_arm_us", "snn_arm_us",
                       "n_in", "n_hid", "cnn_votes", "snn_votes"])
        print("logging to", path)

    plt.ion()
    fig = plt.figure(figsize=(11, 7))
    gs = fig.add_gridspec(4, 2, height_ratios=[1.1, 1.1, 0.5, 1])
    ax_g, ax_a = fig.add_subplot(gs[0, :]), fig.add_subplot(gs[1, :])
    ax_m = fig.add_subplot(gs[2, :]); ax_m.axis("off")
    ax_c, ax_s = fig.add_subplot(gs[3, 0]), fig.add_subplot(gs[3, 1])
    lg = [ax_g.plot([], [], lw=1, label=n)[0] for n in data.CHANNELS[:3]]
    la = [ax_a.plot([], [], lw=1, label=n)[0] for n in data.CHANNELS[3:]]
    ax_g.legend(loc="upper left", ncol=3, fontsize=8); ax_a.legend(loc="upper left", ncol=3, fontsize=8)
    ax_g.set_ylabel("gyro [counts]"); ax_a.set_ylabel("accel [counts]")
    spans = [ax.axvspan(0, 0, color="0.85", zorder=0) for ax in (ax_g, ax_a)]
    big = ax_m.text(0.5, 0.5, "", ha="center", va="center", fontsize=20, weight="bold", transform=ax_m.transAxes)
    bc = ax_c.bar(data.CLASSES, [0] * 5, color="#4C72B0")
    bs = ax_s.bar(data.CLASSES, [0] * 5, color="#DD8452")
    title = fig.suptitle("waiting for the board ...")

    def on_key(ev):
        if ev.key in ("0", "1", "2"):
            b.send(ev.key.encode())
            for v in votes.values():
                v.clear()
            st.update(phase="idle", msg="press SPACE, then do one gesture at GO")
        elif ev.key == "m":
            st["mode"] = "continuous" if st["mode"] == "prompted" else "prompted"
            st.update(phase="idle", msg="press SPACE, then do one gesture at GO")
        elif ev.key == " " and st["mode"] == "prompted" and st["phase"] in ("idle", "done"):
            st.update(phase="countdown", t_go=time.time() + COUNTDOWN_S, results=[])
    fig.canvas.mpl_connect("key_press_event", on_key)

    def show_scores(cnn_vals, snn_vals):
        for bars, vals, ax in ((bc, cnn_vals, ax_c), (bs, snn_vals, ax_s)):
            v = np.array(vals, float)
            for r, h in zip(bars, v):
                r.set_height(h)
            ax.set_ylim(min(0, v.min()) * 1.1 - 1, max(1, v.max()) * 1.1)

    t_draw = 0.0
    while plt.fignum_exists(fig.number):
        for p in b.packets():
            if p["type"] in bl.SAMPLE:
                sig.append(p["x"]); st["n"] += 1
            elif p["type"] == bl.LIVE:
                st["last"] = p; st["set"] = p["set"]
                votes["cnn"].append(p["cnn_cls"]); votes["snn"].append(p["snn_cls"])
                end = st["n"]                       # window = the 256 samples up to here
                if st["phase"] == "recording" and end - WIN >= st["start"] and end <= st["start"] + rec_n:
                    st["results"].append(p)
                if logw:
                    us = lambda k: round(p[k] / cps * 1e6, 1)
                    logw.writerow([round(time.time(), 3), "window", p["id"], SET_NAMES[p["set"]],
                                   data.CLASSES[p["cnn_cls"]], data.CLASSES[p["snn_cls"]], us("t_cnn"), us("t_snn"),
                                   us("t_cnn_sw"), us("t_snn_sw"), p["n_in"], p["n_hid"], "", ""])

        # prompted-mode state machine (time for the countdown, sample count for the recording)
        if st["phase"] == "countdown":
            left = st["t_go"] - time.time()
            if left > 0:
                st["msg"] = f"get ready ... {int(np.ceil(left))}"
            else:
                st.update(phase="recording", start=st["n"])
        if st["phase"] == "recording":
            done_n = st["n"] - st["start"]
            st["msg"] = f"GO!  do the gesture   {max(0.0, REC_S - done_n / data.FS):.1f} s"
            if done_n >= rec_n + 30:                # + margin for the last result packet
                res = st["results"]
                if not res:
                    st.update(phase="done", msg="no complete window received - try again (SPACE)")
                else:
                    cc, ccnt = vote(res, "cnn_cls", "cnn_logits")
                    sc, scnt = vote(res, "snn_cls", "snn_scores")
                    n = len(res)
                    st.update(phase="done", msg=f"CNN: {data.CLASSES[cc]} ({ccnt[cc]}/{n})      "
                                                f"SNN: {data.CLASSES[sc]} ({scnt[sc]}/{n})      SPACE = again")
                    show_scores(np.sum([r["cnn_logits"] for r in res], 0), np.sum([r["snn_scores"] for r in res], 0))
                    if logw:
                        fmt = lambda c: " ".join(f"{data.CLASSES[k]}:{v}" for k, v in c.items())
                        logw.writerow([round(time.time(), 3), "trial", "", SET_NAMES[res[0]["set"]], data.CLASSES[cc],
                                       data.CLASSES[sc], "", "", "", "", "", "", fmt(ccnt), fmt(scnt)])

        if time.time() - t_draw > 0.08 and sig:
            t_draw = time.time()
            s = np.array(sig)
            x = (st["n"] - len(s) + np.arange(len(s))) / data.FS
            for k, ln in enumerate(lg): ln.set_data(x, s[:, k])
            for k, ln in enumerate(la): ln.set_data(x, s[:, 3 + k])
            x1 = st["n"] / data.FS
            for ax, part in ((ax_g, s[:, :3]), (ax_a, s[:, 3:])):
                ax.set_xlim(x1 - SHOW_S, x1)
                m = max(500, np.abs(part).max() * 1.1)
                ax.set_ylim(-m, m)
            if st["phase"] in ("recording", "done") and st["mode"] == "prompted":
                a0 = st["start"] / data.FS
                a1 = min(st["n"], st["start"] + rec_n) / data.FS
                for sp in spans:
                    sp.set_x(a0); sp.set_width(a1 - a0)
            else:
                for sp in spans:
                    sp.set_width(0)
            last = st["last"]
            if st["mode"] == "continuous" and last:
                maj = {k: data.CLASSES[collections.Counter(v).most_common(1)[0][0]] for k, v in votes.items() if v}
                show_scores(last["cnn_logits"], last["snn_scores"])
                big.set_text(f"CNN: {maj.get('cnn', '')}      SNN: {maj.get('snn', '')}")
                big.set_color("black")
            else:
                big.set_text(st["msg"])
                big.set_color({"countdown": "#C44E52", "recording": "#2E8B57"}.get(st["phase"], "black"))
            if last:
                ax_c.set_title(f"CNN scores   ({last['t_cnn'] / cps * 1e6:.0f} us in PL, "
                               f"{last['t_cnn_sw'] / cps * 1e6:.0f} us on ARM)", fontsize=9)
                ax_s.set_title(f"SNN scores   ({last['t_snn'] / cps * 1e6:.0f} us in PL, "
                               f"{last['n_in']} in / {last['n_hid']} hidden spikes)", fontsize=9)
                title.set_text(f"mode: {st['mode']} (m)   filter + weights: {SET_NAMES[last['set']]} "
                               f"(0 raw, 1 IIR, 2 FIR)   SPACE = record 4 s")
            fig.canvas.draw_idle()
        plt.pause(0.01)
    if logf:
        logf.close()
    b.close()


if __name__ == "__main__":
    main()
