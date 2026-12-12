"""Record one labelled IMU gesture at a time from the PYNQ-Z2 UART."""

import csv
import threading
import time
from collections import deque
from datetime import datetime
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import serial
from matplotlib.animation import FuncAnimation

from gesture_trajectory import reconstruct_trajectory


PORT = "COM10"
BAUD_RATE = 115200
GESTURE = "square"
COUNTDOWN = 3.0          # seconds before recording starts
RECORD_DURATION = 5.0   # seconds of recorded data
CHANNELS = ["gx", "gy", "gz", "ax", "ay", "az"]
DATA_DIR = Path(__file__).parent / "gesture_data"


def parse_sample(line):
    fields = dict(field.split(":") for field in line.split(","))
    values = [float(fields[ch]) for ch in CHANNELS]
    values[3:] = [a * 9.80665 for a in values[3:]]  # g to m/s²
    if not np.all(np.isfinite(values)):
        raise ValueError("Invalid measurement")
    return values


class GestureRecorder:
    def __init__(self):
        self.lock = threading.Lock()
        self.stop_event = threading.Event()
        self.history = deque(maxlen=500)
        self.samples = []
        self.capture_start = None
        self.capture_end = None
        self.state = "idle"
        self.error = None
        self.connected = False
        self.last_saved = ""
        self.session = DATA_DIR / datetime.now().strftime("session_%Y%m%d_%H%M%S_%f") / GESTURE
        self.number = 1
        self.start_time = time.perf_counter()

        # R discards the trial instead of triggering Matplotlib's Home action.
        plt.rcParams["keymap.home"] = [k for k in plt.rcParams["keymap.home"] if k != "r"]
        self.fig = plt.figure(figsize=(14, 8))
        layout = self.fig.add_gridspec(2, 2, width_ratios=(1.35, 1))
        acc_ax = self.fig.add_subplot(layout[0, 0])
        gyro_ax = self.fig.add_subplot(layout[1, 0], sharex=acc_ax)
        self.ax = [acc_ax, gyro_ax]
        self.trajectory_ax = self.fig.add_subplot(layout[:, 1])
        self.acc_lines = [self.ax[0].plot([], [], label=axis)[0] for axis in "XYZ"]
        self.gyro_lines = [self.ax[1].plot([], [], label=axis)[0] for axis in "XYZ"]
        self.ax[0].set_ylim(-40, 40)
        self.ax[1].set_ylim(-300, 300)
        self.ax[0].set_ylabel("Acceleration [m/s²]")
        self.ax[1].set_ylabel("Angular velocity [°/s]")
        self.ax[1].set_xlabel("Time [s]")
        for axis in self.ax:
            axis.legend(loc="upper right")
            axis.grid()
        self.ax[1].set_xlim(0, RECORD_DURATION)
        self.trajectory_ax.set_title("Approximate XY trajectory")
        self.trajectory_ax.set_xlabel("Relative X displacement [m]")
        self.trajectory_ax.set_ylabel("Relative Y displacement [m]")
        self.trajectory_ax.set_aspect("equal", adjustable="box")
        self.trajectory_ax.grid()
        self.path_line, = self.trajectory_ax.plot([], [], color="tab:blue", label="Estimated path")
        self.start_marker, = self.trajectory_ax.plot([], [], "o", color="tab:green", label="Start")
        self.end_marker, = self.trajectory_ax.plot([], [], "x", color="tab:red", label="End")
        self.trajectory_ax.legend(loc="upper right")
        self.trajectory_message = self.trajectory_ax.text(
            0.5, 0.5, "", transform=self.trajectory_ax.transAxes,
            ha="center", va="center", wrap=True,
        )
        self.clear_trajectory()
        self.title = self.fig.suptitle("Connecting to IMU...", fontsize=14)
        self.fig.tight_layout(rect=(0, 0, 1, 0.91))
        self.fig.canvas.mpl_connect("key_press_event", self.on_key)

    def acquire_data(self):
        """Continuously drain UART, including during idle and review."""
        try:
            with serial.Serial(PORT, BAUD_RATE, timeout=0.2) as ser:
                ser.reset_input_buffer()
                self.connected = True
                while not self.stop_event.is_set():
                    line = ser.readline().decode(errors="ignore").strip()
                    try:
                        values = parse_sample(line)
                    except (ValueError, KeyError):
                        continue

                    with self.lock:
                        now = time.perf_counter()
                        self.history.append([now - self.start_time] + values)
                        if self.capture_start is not None and self.capture_start <= now < self.capture_end:
                            self.samples.append([now - self.capture_start] + values)
        except (serial.SerialException, OSError) as exc:
            self.error = str(exc)
            print(f"Serial error: {exc}")
        finally:
            self.connected = False

    def on_key(self, event):
        key = event.key
        if key == "escape":
            plt.close(self.fig)
            return

        if key in (" ", "space"):
            if self.state == "idle" and self.connected:
                with self.lock:
                    if not self.history:
                        return
                    self.samples = []
                    self.capture_start = time.perf_counter() + COUNTDOWN
                    self.capture_end = self.capture_start + RECORD_DURATION
                    self.state = "countdown"
                self.last_saved = ""
                self.clear_trajectory()
            elif self.state == "review":
                self.save_recording()
        elif key == "r" and self.state in ("countdown", "recording", "review"):
            with self.lock:
                self.capture_start = None
                self.capture_end = None
                self.samples = []
            self.state = "idle"
            self.clear_trajectory()

    def save_recording(self):
        with self.lock:
            samples = self.samples.copy()
        if len(samples) < 2:
            self.last_saved = "Too few samples. Press R to retry."
            return

        filename = self.session / f"{GESTURE}_{self.number:03d}.csv"
        try:
            self.session.mkdir(parents=True, exist_ok=True)
            with filename.open("x", newline="") as file:
                writer = csv.writer(file)
                writer.writerow(["time"] + CHANNELS)
                writer.writerows(samples)
        except OSError as exc:
            self.last_saved = f"Save failed: {exc}"
            return

        self.last_saved = f"Saved {filename.name} ({len(samples)} samples)"
        print(f"{self.last_saved}: {filename}")
        self.number += 1
        self.state = "idle"
        self.clear_trajectory()

    def clear_trajectory(self):
        for line in (self.path_line, self.start_marker, self.end_marker):
            line.set_data([], [])
        self.trajectory_ax.set_xlim(-0.25, 0.25)
        self.trajectory_ax.set_ylim(-0.25, 0.25)
        self.trajectory_message.set_text("Path appears after recording")

    def show_trajectory(self, data):
        """Reconstruct the completed trial once, without changing its samples."""
        if len(data) < 3 or np.any(np.diff(data[:, 0]) <= 0):
            self.trajectory_message.set_text("Insufficient valid samples\nPress R to repeat")
            return

        t = data[:, 0] - data[0, 0]
        try:
            position = reconstruct_trajectory(t, data[:, 4:7], np.deg2rad(data[:, 1:4]))
        except ValueError as exc:
            self.trajectory_message.set_text(f"Trajectory unavailable\n{exc}")
            return

        if not np.isfinite(position).all():
            self.trajectory_message.set_text("Trajectory unavailable\nInvalid integration result")
            return

        x, y = position[:, 0], position[:, 1]
        self.path_line.set_data(x, y)
        self.start_marker.set_data([x[0]], [y[0]])
        self.end_marker.set_data([x[-1]], [y[-1]])
        self.trajectory_message.set_text("")
        # Equal X and Y scaling preserves the geometry of the estimated path.
        radius = max(np.ptp(x), np.ptp(y), 0.1) * 0.6
        x_center = (x.min() + x.max()) / 2
        y_center = (y.min() + y.max()) / 2
        self.trajectory_ax.set_xlim(x_center - radius, x_center + radius)
        self.trajectory_ax.set_ylim(y_center - radius, y_center + radius)

    def update(self, frame):
        now = time.perf_counter()
        completed = False
        with self.lock:
            if self.state == "countdown" and now >= self.capture_start:
                self.state = "recording"
            if self.state == "recording" and now >= self.capture_end:
                self.state = "review"
                self.capture_start = None
                self.capture_end = None
                completed = True
            data = np.asarray(self.samples if self.state in ("recording", "review") else self.history)
            deadline = self.capture_start if self.state == "countdown" else self.capture_end

        if completed:
            self.show_trajectory(data)

        if self.state == "countdown":
            message = f"Draw a {GESTURE} in {max(1, int(np.ceil(deadline - now)))}... Get ready.\nKeep still briefly at the start and end."
        elif self.state == "recording":
            message = f"Draw a {GESTURE} now! {max(0, deadline - now):.1f} s remaining"
        elif self.state == "review":
            message = f"{GESTURE.capitalize()} captured ({len(data)} samples). Space = save, R = discard"
        else:
            message = f"Draw a {GESTURE} (#{self.number:03d}). Press Space to start."
            if not self.connected or len(data) == 0:
                message = "Waiting for incoming IMU data..."
        if self.last_saved:
            message += f"\n{self.last_saved}"
        if self.error:
            message += f"\nSerial error: {self.error}"
        self.title.set_text(message)

        for i in range(3):
            if len(data):
                self.gyro_lines[i].set_data(data[:, 0], data[:, i + 1])
                self.acc_lines[i].set_data(data[:, 0], data[:, i + 4])
            else:
                self.gyro_lines[i].set_data([], [])
                self.acc_lines[i].set_data([], [])
        if self.state in ("recording", "review"):
            self.ax[1].set_xlim(0, RECORD_DURATION)
        elif len(data):
            self.ax[1].set_xlim(max(0, data[-1, 0] - 5), max(5, data[-1, 0]))

    def run(self):
        thread = threading.Thread(target=self.acquire_data)
        thread.start()
        animation = FuncAnimation(self.fig, self.update, interval=50, cache_frame_data=False)
        try:
            plt.show()
        finally:
            self.stop_event.set()
            thread.join()


if __name__ == "__main__":
    GestureRecorder().run()
