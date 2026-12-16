"""Record labelled IMU gestures from the PYNQ-Z2 UART.

Run python gesture_recorder.py or pass --port COM5 to change the serial port.
Choose a gesture with 1-5, then press Space to start a batch. During review,
Space saves the trial and starts the next countdown until the batch is full.
R discards one trial. Press Space to retry it. Esc closes the recorder.
Both the live graphs and the trajectory preview always show RAW data.

Enable SEND_RAW, SEND_IIR and SEND_FIR in imu_fir_iir.c. Each saved trial has
three matching CSVs in gesture_data, gesture_data_iir and gesture_data_fir.
All three use session_<timestamp>/<class>/<class>_NNN.csv and contain time,
seq and six signed counts. The original filter delays are preserved.
"""

import argparse
import csv
import struct
import threading
import time
from collections import deque
from datetime import datetime
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import serial
from matplotlib.animation import FuncAnimation

try:
    import gesture_trajectory as trajectory
except ModuleNotFoundError as exc:
    # Also support the uploaded pair when both filenames carry the "(1)" suffix.
    if exc.name != "gesture_trajectory" or not Path(__file__).with_name("gesture_trajectory(1).py").is_file():
        raise
    from importlib import import_module
    trajectory = import_module("gesture_trajectory(1)")


PORT = "COM6"
# PORT = "COM10"  # For Karlis laptop
BAUD_RATE = 115200
CLK_HZ = 250_000   # PL timestamp counter clock, as in iir_design.py
SYNC = b"\xA5\x5A"
RAW, IIR, FIR = 0, 1, 2
STREAMS = ("RAW", "IIR", "FIR")
# imu_fir_iir.c send_packet() sends sync, type, seq, ticks, six int16s and checksum.
PACKET = struct.Struct("<2sBHI6hB")
GESTURE_KEYS = {"1": "circle", "2": "square", "3": "triangle", "4": "stroke", "5": "idle"}
SAMPLES_PER_GESTURE = 10  # Number of complete recordings in one batch
COUNTDOWN = 2.0          # seconds before recording starts
RECORD_DURATION = 5.0   # seconds of recorded data
CHANNELS = ["gx", "gy", "gz", "ax", "ay", "az"]
CSV_HEADER = ["time", "seq"] + CHANNELS
DATA_DIR = Path(__file__).parent / "gesture_data"

# Based in the sequence number and PL timestamp, reassemble the three packets that make up one IMU sample
class PacketDecoder:
    """Reassemble UART packets and emit one row per complete IMU sample."""

    def __init__(self):
        self.buffer = bytearray()
        self.bad_checksums = 0
        self.incomplete = 0
        self.last_seen = [None] * len(STREAMS)
        self.key = None
        self.parts = {}

    def feed(self, chunk):
        self.buffer.extend(chunk)
        while True:
            start = self.buffer.find(SYNC)
            if start == -1:
                # Discard firmware messages, but keep a possible first sync byte.
                if self.buffer.endswith(SYNC[:1]):
                    del self.buffer[:-1]
                else:
                    self.buffer.clear()
                return
            del self.buffer[:start]
            if len(self.buffer) < PACKET.size:
                return

            frame = self.buffer[:PACKET.size]
            if (sum(frame[2:-1]) & 0xFF) != frame[-1]:
                self.bad_checksums += 1
                del self.buffer[0]  # A dropped byte may put the next sync inside this frame.
                continue
            # A dropped byte can make the next sync look like a valid checksum.
            # Keep a trailing A5 across chunk boundaries in case 5A follows it.
            if self.buffer[PACKET.size - 1:PACKET.size + 1] == SYNC:
                self.bad_checksums += 1
                del self.buffer[:PACKET.size - 1]
                continue
            del self.buffer[:PACKET.size - int(frame[-1] == SYNC[0])]
            _, kind, seq, ticks, *counts, _ = PACKET.unpack(frame)
            if kind not in (RAW, IIR, FIR):
                continue
            self.last_seen[kind] = time.perf_counter()

            # Vitis sends all three packets before starting the next sample.
            # A new key ends the previous group, even if a packet was lost.
            if self.key != (seq, ticks):
                if self.parts and len(self.parts) < len(STREAMS):
                    self.incomplete += 1
                self.key = (seq, ticks)
                self.parts.clear()
            if kind in self.parts:
                continue
            self.parts[kind] = counts
            if len(self.parts) == len(STREAMS):
                yield seq, ticks, self.parts[RAW] + self.parts[IIR] + self.parts[FIR]


class GestureRecorder:
    def __init__(self, port=PORT):
        if type(SAMPLES_PER_GESTURE) is not int or SAMPLES_PER_GESTURE < 1:
            raise ValueError("SAMPLES_PER_GESTURE must be a positive integer.")
        self.port = port
        self.lock = threading.Lock()
        self.stop_event = threading.Event()
        self.history = deque(maxlen=500)
        self.samples = []
        self.decoder = PacketDecoder()
        self.last_rx = self.last_sample = None
        self.first_tick = None
        self.gaps = 0
        self.timing_error = False
        self.capture_start = None
        self.capture_end = None
        self.state = "ready"
        self.error = None
        self.connected = False
        self.last_saved = ""
        # Create a session folder with a timestamp - date and time to the minute. Each gesture gets its own subfolder.
        self.session = DATA_DIR / datetime.now().strftime("session_%Y%m%d_%H%M")
        self.gesture = None
        self.batch_saved = 0  # Current batch only. File numbering continues across batches.
        self.saved_counts = {gesture: 0 for gesture in GESTURE_KEYS.values()}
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
        self.trajectory_ax.set_title("Approximate XY trajectory (RAW)")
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
        self.fig.text(0.5, 0.905, "Showing RAW    |    Saving RAW, IIR and FIR separately",
                      ha="center", fontsize=11)
        self.menu = self.fig.text(0.5, 0.02, "", ha="center", fontsize=11)
        self.fig.tight_layout(rect=(0, 0.06, 1, 0.89))
        self.fig.canvas.mpl_connect("key_press_event", self.on_key)

    def acquire_data(self):
        """Continuously drain UART, including between trials and during review."""
        try:
            with serial.Serial(self.port, BAUD_RATE, timeout=0.2) as ser:
                ser.reset_input_buffer()
                self.connected = True
                while not self.stop_event.is_set():
                    chunk = ser.read(min(ser.in_waiting, 4096) or 1)
                    if not chunk:
                        continue
                    self.last_rx = time.perf_counter()
                    for seq, ticks, counts in self.decoder.feed(chunk):
                        self.add_sample(seq, ticks, counts)
        except (serial.SerialException, OSError) as exc:
            self.error = str(exc)
            print(f"Serial error: {exc}")
        finally:
            self.connected = False

    def add_sample(self, seq, ticks, counts):
        # Host time drives the countdown. PL time avoids USB arrival jitter in the CSV.
        with self.lock:
            now = time.perf_counter()
            self.last_sample = now
            self.history.append([now - self.start_time, seq, *counts])
            if self.capture_start is None or not self.capture_start <= now < self.capture_end:
                return
            if self.first_tick is None:
                self.first_tick = ticks
            elapsed = ((ticks - self.first_tick) & 0xFFFFFFFF) / CLK_HZ
            if self.samples:
                last_time, last_seq = self.samples[-1][:2]
                if elapsed == last_time and seq == last_seq:
                    return
                if elapsed <= last_time or elapsed > RECORD_DURATION + 0.5:
                    self.timing_error = True
                    return
                if ((seq - last_seq) & 0xFFFF) != 1:
                    self.gaps += 1
            self.samples.append([elapsed, seq, *counts])

    def start_countdown(self):
        """Start the selected trial only if matched IMU data is arriving."""
        if self.gesture is None or not self.connected:
            return
        with self.lock:
            now = time.perf_counter()
            if self.last_sample is None or now - self.last_sample > 1:
                return
            self.samples = []
            self.first_tick = None
            self.gaps = 0
            self.timing_error = False
            self.capture_start = now + COUNTDOWN
            self.capture_end = self.capture_start + RECORD_DURATION
            self.state = "countdown"
        self.last_saved = ""

    def on_key(self, event):
        key = event.key
        if key == "escape":
            plt.close(self.fig)
            return

        # A paused batch still owns its label. Only 'ready' allows selection.
        if key in GESTURE_KEYS:
            if self.state == "ready":
                self.gesture = GESTURE_KEYS[key]
                self.last_saved = ""
            return

        if key in (" ", "space"):
            if self.state in ("ready", "paused"):
                self.start_countdown()
            elif self.state == "review" and not self.timing_error:
                self.save_recording()
        elif key == "r" and self.state in ("countdown", "recording", "review"):
            with self.lock:
                self.capture_start = None
                self.capture_end = None
                self.samples = []
            self.state = "paused"
            self.last_saved = "Trial discarded."
            self.clear_trajectory()

    # Recordings being saved in 3 different CSVs: RAW, IIR and FIR. Each CSV contains the same number of samples, with the same timestamps and sequence numbers.
    def save_recording(self):
        with self.lock:
            samples = self.samples.copy()
        if len(samples) < 3:
            self.last_saved = "Too few samples. Press R to retry."
            return

        gesture = self.gesture
        number = self.saved_counts[gesture] + 1
        name = f"{gesture}_{number:03d}.csv"
        # Each matched sample starts with time and seq, then three groups of six.
        outputs = [
            (DATA_DIR, slice(2, 8)),  # RAW
            (DATA_DIR.with_name("gesture_data_iir"), slice(8, 14)),
            (DATA_DIR.with_name("gesture_data_fir"), slice(14, 20)),
        ]
        created = []
        try:
            for root, columns in outputs:
                path = root / self.session.name / gesture / name
                path.parent.mkdir(parents=True, exist_ok=True)
                with path.open("x", newline="") as file:
                    created.append(path)
                    writer = csv.writer(file)
                    writer.writerow(CSV_HEADER)
                    writer.writerows(row[:2] + row[columns] for row in samples)
        except (OSError, csv.Error) as exc:
            # Remove only files created in this attempt so Space can retry safely.
            for path in created:
                try:
                    path.unlink(missing_ok=True)
                except OSError as cleanup_error:
                    print(f"Could not remove incomplete file {path}: {cleanup_error}")
            self.last_saved = f"Save failed: {exc}"
            return

        self.last_saved = f"Saved {name} in 3 folders ({len(samples)} samples each)"
        print(self.last_saved, *created, sep="\n")
        self.saved_counts[gesture] = number
        self.batch_saved += 1
        self.clear_trajectory()

        if self.batch_saved >= SAMPLES_PER_GESTURE:
            self.last_saved = f"{gesture.capitalize()} batch complete ({self.batch_saved}/{SAMPLES_PER_GESTURE} saved)."
            self.gesture = None
            self.batch_saved = 0
            self.state = "ready"
        else:
            # If data has stopped, stay paused until Space is pressed with fresh data.
            self.state = "paused"
            self.start_countdown()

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
            position = trajectory.reconstruct_trajectory(t, data[:, 4:7], np.deg2rad(data[:, 1:4]))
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
            rows = np.asarray(self.samples if self.state in ("recording", "review") else self.history)
            deadline = self.capture_start if self.state == "countdown" else self.capture_end

        # Rows contain time, seq, six RAW, six IIR and six FIR counts.
        data = rows
        if len(rows):
            raw = rows[:, 2:8]
            data = np.column_stack((rows[:, 0], trajectory.physical_units(raw)))
        if completed:
            if self.timing_error:
                self.trajectory_message.set_text("Invalid PL timestamps\nPress R to repeat")
            else:
                self.show_trajectory(data)

        self.update_instructions(now, deadline, len(data))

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

    def update_instructions(self, now, deadline, sample_count):
        options = []
        for key, name in GESTURE_KEYS.items():
            option = f"{key} {name.capitalize()} ({self.saved_counts[name]})"
            options.append(f"[ {option} ]" if name == self.gesture else option)
        hint = "Select with 1-5" if self.state == "ready" else "Selection locked"
        self.menu.set_text(f"{hint}    |    Saved this session    " + "     ".join(options))

        trial = ""
        if self.gesture:
            trial = f"{self.gesture.capitalize()} {self.batch_saved + 1}/{SAMPLES_PER_GESTURE}"
        if self.gesture is None:
            action = ""
        elif self.gesture == "idle":
            action = "Keep the IMU still throughout."
        elif self.gesture == "stroke":
            action = "Draw one straight line."
        else:
            action = f"Draw a {self.gesture}."

        if self.state == "countdown":
            seconds = max(1, int(np.ceil(deadline - now)))
            message = f"{trial} starts in {seconds} s. {action}"
            if self.gesture != "idle":
                message += "\nKeep still briefly at the start and end."
        elif self.state == "recording":
            message = f"{trial}   {action}   {max(0, deadline - now):.1f} s remaining"
        elif self.state == "review":
            if self.timing_error:
                message = f"{trial}   Check the PL clock or board reset. Press R to retry."
            elif sample_count < 3:
                message = f"{trial}   Too few matched samples. Check the UART stream and press R."
            else:
                warning = f", {self.gaps} sequence gaps" if self.gaps else ""
                if self.samples[-1][0] < RECORD_DURATION - 0.5:
                    warning += ", short recording"
                final = self.batch_saved + 1 == SAMPLES_PER_GESTURE
                next_step = "save and finish" if final else "save and start next"
                message = f"{trial}   {sample_count} samples{warning}   |   Space = {next_step}   |   R = discard"
        elif not self.connected:
            message = f"{trial}   Connecting to {self.port}..."
        elif self.last_rx is None or now - self.last_rx > 1:
            message = f"{trial}   Waiting for bytes on {self.port} at {BAUD_RATE} baud"
        elif self.last_sample is None or now - self.last_sample > 1:
            missing = [name for name, seen in zip(STREAMS, self.decoder.last_seen)
                       if seen is None or now - seen > 1]
            if len(missing) == len(STREAMS):
                message = f"{trial}   Waiting for valid A5 5A packets"
            elif missing:
                flags = ", ".join(f"SEND_{name}" for name in missing)
                message = f"{trial}   Missing {' + '.join(missing)}. Check {flags} in Vitis."
            else:
                message = f"{trial}   Waiting for matching sequence numbers and timestamps."
            if self.decoder.incomplete:
                message += f" ({self.decoder.incomplete} incomplete groups)"
            if self.decoder.bad_checksums:
                message += f" ({self.decoder.bad_checksums} bad checksums)"
        elif self.gesture is None:
            message = f"Choose a gesture with 1–5. Batch size = {SAMPLES_PER_GESTURE}."
        elif self.state == "paused":
            message = f"{trial}   Press Space to start this trial."
        else:
            message = f"{trial}   Press Space to start the batch."
        if self.last_saved:
            message += f"\n{self.last_saved}"
        if self.error:
            message += f"\nSerial error: {self.error}"
        self.title.set_text(message)

    def run(self):
        thread = threading.Thread(target=self.acquire_data)
        thread.start()
        animation = FuncAnimation(self.fig, self.update, interval=50, cache_frame_data=False)
        try:
            manager = plt.get_current_fig_manager()
            manager.full_screen_toggle()  # toggle fullscreen before showing
            plt.show()
        finally:
            self.stop_event.set()
            thread.join()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Record matching raw, IIR and FIR IMU samples.")
    parser.add_argument("--port", default=PORT, help=f"UART port (default {PORT})")
    GestureRecorder(parser.parse_args().port).run()
