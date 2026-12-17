"""Gesture recorder with a live 3D position estimate in the XY, XZ and YZ planes.

Same recorder, keys and saved files as gesture_recorder.py (it is reused, not
copied). Only the reference planes on the right change:

  gesture_recorder.py         where the board POINTS (gyro orientation only).
                              Fine for wrist gestures, but gestures drawn with
                              the arm barely turn the board, so they showed up
                              tiny, edge-on, or as a line when the wrong board
                              axis was picked as the pointer.
  gesture_recorder_update.py  where the board MOVES: gyro orientation rotates
                              the acceleration into the world frame, gravity is
                              removed, and it is integrated twice. Velocity is
                              reset to zero whenever the hand pauses (start,
                              corners, end), which keeps the drift in check.

The planes autoscale in cm (same scale in all three) and the plane that faces
the drawing is highlighted. While the hand is still moving the trace is
provisional; it settles each time the hand pauses and is final after the trial.
The view is turned about the vertical so the drawing's main horizontal
direction is X: vertical drawings face you in XZ, horizontal ones in XY.
For clean shapes: keep still ~0.5 s at the start, pause briefly at corners,
and stop before the recording ends.

The planes are a visual reference only. The saved CSVs contain only the
3-axis acceleration and gyro data, exactly as before.

Auto recording (mainly for idle): pick a gesture with 1-5, then press A
instead of Space. After the usual countdown, each trial records 4 s, then a
1 s window lets you press R to throw it away; otherwise it is saved and the
next trial starts at once. A discarded trial is recorded again after the 1 s
pause. Press A again to stop auto mode (Space then continues by hand). It
also stops by itself when the batch is complete.

Batch size: before starting a batch, Up/Down (or +/-) change it by 1 and
PgUp/PgDn by 10; it is locked while a batch runs. --batch N sets the start value.

Run:   python gesture_recorder_update.py [--port COM6] [--batch 30]
View:  python gesture_recorder_update.py --view gesture_data/session_.../circle/circle_001.csv
"""

import argparse
import time
from pathlib import Path
from types import SimpleNamespace

import matplotlib.pyplot as plt
import numpy as np

import gesture_recorder as base
from gesture_recorder import trajectory

GRAVITY = 9.80665
STILL_GYRO = np.deg2rad(12)   # rad/s: below this (smoothed) the hand counts as paused ...
STILL_ACC = 0.35              # ... if | |a| - g | is also below this (m/s²)
STILL_SMOOTH = 7              # samples (~70 ms) of smoothing for the pause detector
MIN_HALF_SPAN_CM = 10         # planes never zoom in further than ±10 cm

AUTO_RECORD = 4.0             # s recorded per trial in auto mode
AUTO_REVIEW = 1.0             # s to press R before the trial is saved automatically
MANUAL_RECORD, MANUAL_COUNTDOWN = base.RECORD_DURATION, base.COUNTDOWN

# Batch size, editable before a batch starts (the base recorder reads it live).
BATCH_KEYS = {"up": 1, "+": 1, "down": -1, "-": -1, "pageup": 10, "pagedown": -10}
MAX_BATCH = 999

PLANES = (("X", "Y"), ("X", "Z"), ("Y", "Z"))
PLANE_NOTE = ("Reference only: approximate position of the board (acceleration "
              "rotated by the gyro orientation, gravity removed, integrated twice, "
              "velocity reset when the hand pauses). Z = up, view turned so the drawing's main horizontal direction is X; scale approximate. "
              "The program only saves the 3-axis acceleration and gyro data.")


def rotation_matrices(q):
    """Body-to-world rotation matrices (n, 3, 3) from quaternions (n, 4) as w, x, y, z."""
    w, x, y, z = np.asarray(q).T
    return np.stack([
        np.stack([1 - 2 * (y * y + z * z), 2 * (x * y - w * z), 2 * (x * z + w * y)], -1),
        np.stack([2 * (x * y + w * z), 1 - 2 * (x * x + z * z), 2 * (y * z - w * x)], -1),
        np.stack([2 * (x * z - w * y), 2 * (y * z + w * x), 1 - 2 * (x * x + y * y)], -1),
    ], 1)


def still_mask(acc, gyro):
    """True where the hand is paused (low rotation and |a| close to 1 g)."""
    width = max(1, min(STILL_SMOOTH, len(acc)))  # first frames of a trial have few samples
    kernel = np.ones(width) / width
    rate = np.convolve(np.linalg.norm(gyro, axis=1), kernel, "same")
    dev = np.convolve(np.abs(np.linalg.norm(acc, axis=1) - GRAVITY), kernel, "same")
    return (rate < STILL_GYRO) & (dev < STILL_ACC)


def estimate_position(t, acc, gyro, final=True):
    """Approximate position (n, 3) in metres, world frame (Z up, X/Y = start heading).

    t in s, acc in m/s², gyro in rad/s. Each movement between two pauses is
    integrated to velocity and its velocity drift is removed so that it ends
    at zero. With final=False the last movement may still be in progress, so
    it is left uncorrected (provisional live view).
    """
    t = np.asarray(t, float)
    acc = np.asarray(acc, float)
    gyro = np.asarray(gyro, float)
    q = trajectory.integrate_orientation(t, acc, gyro)
    world = np.einsum("nij,nj->ni", rotation_matrices(q), acc)
    rest = t <= trajectory.STATIONARY_DURATION
    if np.count_nonzero(rest) < 2:
        rest = np.arange(len(t)) < 3
    world -= world[rest].mean(axis=0)  # gravity (and any accelerometer offset) measured at rest

    still = still_mask(acc, gyro)
    still[rest] = True
    velocity = np.zeros_like(world)
    n, i = len(t), 0
    while i < n:
        if still[i]:
            i += 1
            continue
        j = i
        while j < n and not still[j]:
            j += 1
        a, b = i - 1, min(j, n - 1)  # from the last paused sample to the next one
        tt = t[a:b + 1] - t[a]
        seg = np.zeros((len(tt), 3))
        seg[1:] = np.cumsum(0.5 * (world[a + 1:b + 1] + world[a:b]) * np.diff(tt)[:, None], axis=0)
        if j < n or final:  # the movement ended (or the trial did): it must end at rest
            seg -= (tt / tt[-1])[:, None] * seg[-1]
        velocity[a:b + 1] = seg
        i = j
    position = np.zeros_like(velocity)
    position[1:] = np.cumsum(0.5 * (velocity[1:] + velocity[:-1]) * np.diff(t)[:, None], axis=0)
    return position


def align_heading(position):
    """Turn the trace about the vertical (Z) axis so its main horizontal direction
    is X. A drawing in any vertical plane then faces you in the XZ plane, and
    Z stays up. Only the view changes, never the saved data."""
    horizontal = position[:, :2] - position[:, :2].mean(axis=0)
    if len(position) < 3 or not np.ptp(horizontal, axis=0).any():
        return position
    _, _, vt = np.linalg.svd(horizontal, full_matrices=False)
    angle = np.arctan2(vt[0, 1], vt[0, 0])
    angle = (angle + np.pi / 2) % np.pi - np.pi / 2  # either direction of the axis: take the smaller turn
    c, s = np.cos(angle), np.sin(angle)
    turned = position.copy()
    turned[:, 0] = c * position[:, 0] + s * position[:, 1]
    turned[:, 1] = -s * position[:, 0] + c * position[:, 1]
    return turned


def best_plane(position_cm):
    """Index of the plane in PLANES that shows the largest area of the drawing."""
    span = np.ptp(position_cm, axis=0)
    return int(np.argmax([span[0] * span[1], span[0] * span[2], span[1] * span[2]]))


def setup_planes(axes):
    artists = []
    for ax, (h, v) in zip(axes, PLANES):
        line, = ax.plot([], [], color="tab:blue", linewidth=1.6)
        start, = ax.plot([], [], "o", color="tab:green", markersize=5)
        end, = ax.plot([], [], "x", color="tab:red", markersize=7)
        ax.set_aspect("equal", adjustable="box")
        ax.set_xlabel(f"{h} [cm]")
        ax.set_ylabel(f"{v} [cm]")
        ax.grid(alpha=0.4)
        artists.append((ax, line, start, end))
    update_planes(artists, None)
    return artists


def update_planes(artists, position_cm, label=""):
    """Draw the position (cm) in the three planes, all with the same scale."""
    if position_cm is None or len(position_cm) < 2:
        for ax, line, start, end in artists:
            for artist in (line, start, end):
                artist.set_data([], [])
            ax.set_xlim(-MIN_HALF_SPAN_CM, MIN_HALF_SPAN_CM)
            ax.set_ylim(-MIN_HALF_SPAN_CM, MIN_HALF_SPAN_CM)
            ax.set_title(f"{ax.get_xlabel()[0]}{ax.get_ylabel()[0]} plane", fontsize=10,
                         color="black", fontweight="normal")
        return
    half = max(MIN_HALF_SPAN_CM, 0.55 * np.ptp(position_cm, axis=0).max())
    center = (position_cm.max(axis=0) + position_cm.min(axis=0)) / 2
    best = best_plane(position_cm)
    for k, ((ax, line, start, end), (h, v)) in enumerate(zip(artists, PLANES)):
        i, j = "XYZ".index(h), "XYZ".index(v)
        line.set_data(position_cm[:, i], position_cm[:, j])
        start.set_data([position_cm[0, i]], [position_cm[0, j]])
        end.set_data([position_cm[-1, i]], [position_cm[-1, j]])
        ax.set_xlim(center[i] - half, center[i] + half)
        ax.set_ylim(center[j] - half, center[j] + half)
        title = f"{h}{v} plane{label}" + ("  ◀ faces the drawing" if k == best else "")
        ax.set_title(title, fontsize=10, color="tab:blue" if k == best else "black",
                     fontweight="bold" if k == best else "normal")


class GestureRecorderUpdate(base.GestureRecorder):
    """gesture_recorder.GestureRecorder with position planes instead of pointer planes."""

    def __init__(self, port=base.PORT):
        super().__init__(port)
        plane_axes = [artists[0].axes for artists in self.plane_artists]
        for ax in plane_axes:
            ax.cla()
        self.plane_artists = setup_planes(plane_axes)
        note_ax = self.plane_message.axes
        for text in list(note_ax.texts):
            if text is not self.plane_message:
                text.remove()
        note_ax.text(0.0, 0.98, PLANE_NOTE, va="top", ha="left", fontsize=8.5, color="0.3",
                     wrap=True, transform=note_ax.transAxes,
                     bbox=dict(boxstyle="round", facecolor="0.95", edgecolor="0.7"))
        self.plane_message.set_position((0.0, 0.3))
        self.clear_trajectory()
        self.auto = False
        self.auto_state = self.state
        self.state_since = time.perf_counter()

    # --- Auto recording ------------------------------------------------------
    # The base recorder reads RECORD_DURATION and COUNTDOWN from its module each
    # time it uses them, so auto mode switches those and restores them on exit.
    def set_auto(self, on):
        self.auto = on
        base.RECORD_DURATION = AUTO_RECORD if on else MANUAL_RECORD
        base.COUNTDOWN = 0.0 if on else MANUAL_COUNTDOWN
        self.ax[1].set_xlim(0, base.RECORD_DURATION)

    def discard(self):
        super().on_key(SimpleNamespace(key="r"))

    def on_key(self, event):
        if event.key in BATCH_KEYS:
            # Only before a batch starts: once trials are saved, the size is locked.
            if self.state == "ready":
                base.SAMPLES_PER_GESTURE = min(MAX_BATCH, max(1, base.SAMPLES_PER_GESTURE + BATCH_KEYS[event.key]))
                self.last_saved = ""
            return
        if event.key != "a":
            return super().on_key(event)
        if self.auto:
            # Stop auto mode. A trial not yet saved is never saved silently: drop it.
            if self.state in ("countdown", "recording", "review"):
                self.discard()
            self.set_auto(False)
            self.last_saved = "Auto recording stopped. Space = next trial by hand, A = auto again."
        elif self.gesture is not None and self.state in ("ready", "paused"):
            self.set_auto(True)
            base.COUNTDOWN = MANUAL_COUNTDOWN  # the usual countdown before the first trial only
            self.start_countdown()
            base.COUNTDOWN = 0.0
            if self.state != "countdown":  # no fresh IMU data
                self.set_auto(False)
                self.last_saved = "Auto recording not started: no IMU data."

    def update(self, frame):
        super().update(frame)
        if not self.auto:
            return
        now = time.perf_counter()
        if self.state != self.auto_state:
            self.auto_state, self.state_since = self.state, now
        waited = now - self.state_since >= AUTO_REVIEW
        if self.state == "review" and waited:
            if self.timing_error or len(self.samples) < 3:
                self.discard()
                self.last_saved = "Bad trial discarded automatically, recording it again."
            else:
                self.save_recording()  # also starts the next trial, or ends the batch
                if self.state == "ready":
                    self.set_auto(False)
                    self.last_saved += " Auto recording finished."
        elif self.state == "paused" and waited:
            self.start_countdown()  # after R (or no data): record the trial again
        if self.state != self.auto_state:
            self.auto_state, self.state_since = self.state, now

    def update_instructions(self, now, deadline, sample_count):
        super().update_instructions(now, deadline, sample_count)
        self.menu.set_text(self.menu.get_text() + "    |    A = auto recording " + ("ON" if self.auto else "off"))
        if not self.auto:
            if self.gesture is not None and self.state in ("ready", "paused"):
                self.title.set_text(self.title.get_text() + "   (A = auto recording)")
            if self.state == "ready":
                lines = self.title.get_text().split("\n")
                size = "" if "Batch size" in lines[0] else f"Batch size {base.SAMPLES_PER_GESTURE}: "
                lines[0] += f"   |   {size}Up/Down or +/- change the batch size, PgUp/PgDn by 10"
                self.title.set_text("\n".join(lines))
            return
        trial = f"{self.gesture.capitalize()} {self.batch_saved + 1}/{base.SAMPLES_PER_GESTURE}"
        if self.state == "review":
            left = max(0.0, AUTO_REVIEW - (now - self.state_since))
            message = (f"AUTO   {trial}   {sample_count} samples   saving in {left:.1f} s"
                       "   |   R = discard   |   A = stop auto")
        elif self.state == "paused":
            message = f"AUTO   {trial}   recording again in a moment   |   A = stop auto"
        else:
            message = "AUTO   " + self.title.get_text().split("\n")[0] + "   |   R = discard   |   A = stop auto"
        if self.last_saved:
            message += f"\n{self.last_saved}"
        self.title.set_text(message)

    def clear_trajectory(self):
        if not hasattr(self, "plane_artists") or len(self.plane_artists[0]) != 4:
            return super().clear_trajectory()  # base class, during its own __init__
        update_planes(self.plane_artists, None)
        self.plane_message.set_text("The position is drawn live while recording.\n"
                                    "Keep still at the start, pause at corners.\n"
                                    "Green o = start, red x = now / end.")

    def show_pointer(self, data, final):
        """Redraw the position estimate (about 5 ms for a 5 s trial)."""
        if len(data) < 3 or np.any(np.diff(data[:, 0]) <= 0):
            if final:
                self.plane_message.set_text("Insufficient valid samples.\nPress R to repeat.")
            return
        try:
            position = estimate_position(data[:, 0] - data[0, 0], data[:, 4:7],
                                         np.deg2rad(data[:, 1:4]), final) * 100
            position = align_heading(position)
        except ValueError as exc:
            self.plane_message.set_text(f"Position unavailable:\n{exc}")
            return
        if not np.isfinite(position).all():
            return
        update_planes(self.plane_artists, position, "" if final else " (live)")
        span = np.ptp(position, axis=0)
        state = ("final" if final else
                 "live, provisional while moving" if not still_mask(data[-3:, 4:7], np.deg2rad(data[-3:, 1:4])).all()
                 else "live, hand paused")
        self.plane_message.set_text(f"Size {span[0]:.0f} x {span[1]:.0f} x {span[2]:.0f} cm (X x Y x Z), {state}.\n"
                                    "Green o = start, red x = now / end.")


def view_file(filename):
    """Show the final position planes of a saved recording."""
    t, acc, gyro = trajectory.load_recording(filename, "raw")
    position = align_heading(estimate_position(t, acc, gyro) * 100)
    fig, axes = plt.subplots(1, 3, figsize=(15, 5.5))
    update_planes(setup_planes(axes), position)
    span = np.ptp(position, axis=0)
    fig.suptitle(f"{Path(filename).name}: {len(t)} samples, {t[-1]:.2f} s, "
                 f"size {span[0]:.0f} x {span[1]:.0f} x {span[2]:.0f} cm")
    fig.text(0.5, 0.015, PLANE_NOTE, ha="center", fontsize=9, color="0.35", wrap=True)
    fig.tight_layout(rect=(0, 0.13, 1, 0.95))
    plt.show()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Record matching raw, IIR and FIR IMU samples "
                                                 "(with live XY/XZ/YZ position planes).")
    parser.add_argument("--port", default=base.PORT, help=f"UART port (default {base.PORT})")
    parser.add_argument("--view", type=Path, metavar="CSV",
                        help="Only show the position planes of a saved recording")
    parser.add_argument("--batch", type=int, default=base.SAMPLES_PER_GESTURE,
                        help=f"Trials per batch at start-up (default {base.SAMPLES_PER_GESTURE}); "
                             "also editable in the window with Up/Down before a batch starts")
    args = parser.parse_args()
    if not 1 <= args.batch <= MAX_BATCH:
        parser.error(f"--batch must be between 1 and {MAX_BATCH}")
    base.SAMPLES_PER_GESTURE = args.batch
    if args.view:
        view_file(args.view)
    else:
        GestureRecorderUpdate(args.port).run()
