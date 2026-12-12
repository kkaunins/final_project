"""Visualize approximate relative displacement from a saved IMU recording.

Assumes the IMU stays flat on a table and starts and ends at rest.
Only XY translation and optional rotation around Z are reconstructed.
The original CSV is only read.
"""

import argparse
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


DATA_DIR = Path(__file__).parent / "gesture_data"
STATIONARY_DURATION = 0.25  # seconds at the beginning of the recording
COMPENSATE_YAW = True      # use gz to correct in-plane rotation
MOTION_THRESHOLD = 0.2     # m/s², minimum significant XY acceleration
MOTION_PADDING = 0.1       # seconds retained before/after detected movement


def load_recording(filename):
    data = np.genfromtxt(filename, delimiter=",", names=True)
    data = np.atleast_1d(data)
    required = ("time", "gx", "gy", "gz", "ax", "ay", "az")
    if data.dtype.names is None or any(ch not in data.dtype.names for ch in required):
        raise ValueError(f"Expected CSV columns: {', '.join(required)}")

    t = data["time"].astype(float)
    gyro = np.column_stack([data[ch] for ch in ("gx", "gy", "gz")])
    acc = np.column_stack([data[ch] for ch in ("ax", "ay", "az")])
    if len(t) < 3 or not all(np.isfinite(a).all() for a in (t, gyro, acc)):
        raise ValueError("Recording must contain at least three valid samples.")
    if np.any(np.diff(t) <= 0):
        raise ValueError("Timestamps must be strictly increasing.")
    return t - t[0], acc, np.deg2rad(gyro)  # acceleration already in m/s²


def integrate(t, values):
    """Cumulative trapezoidal integration with initial value zero."""
    result = np.zeros_like(values, dtype=float)
    dt = np.diff(t)[:, None]
    result[1:] = np.cumsum(0.5 * (values[1:] + values[:-1]) * dt, axis=0)
    return result


def reconstruct_trajectory(t, acc, gyro):
    # Estimate horizontal acceleration offsets and Z gyro bias at rest.
    stationary = t <= STATIONARY_DURATION
    if np.count_nonzero(stationary) < 2 or t[-1] <= STATIONARY_DURATION:
        raise ValueError("Not enough samples in the initial stationary interval.")
    xy_acc = acc[:, :2] - acc[stationary, :2].mean(axis=0)

    # Find the movement interval, preserving internal constant-velocity periods.
    # This avoids integrating the long stationary periods before and after drawing.
    noise = np.linalg.norm(xy_acc[stationary], axis=1)
    threshold = max(MOTION_THRESHOLD, 5 * np.sqrt(np.mean(noise**2)))
    moving = np.flatnonzero(np.linalg.norm(xy_acc, axis=1) > threshold)
    position = np.zeros_like(acc, dtype=float)
    if not len(moving):
        return position

    first = np.searchsorted(t, t[moving[0]] - MOTION_PADDING)
    last = np.searchsorted(t, t[moving[-1]] + MOTION_PADDING, side="right")
    if last - first < 2:
        return position

    if COMPENSATE_YAW:
        # Rotate XY acceleration into the initial table coordinate frame.
        # Pitch and roll are assumed constant, so gx, gy and az are excluded.
        gz = gyro[:, 2] - gyro[stationary, 2].mean()
        yaw = integrate(t, gz[:, None])[:, 0]
        c, s = np.cos(yaw), np.sin(yaw)
        ax, ay = xy_acc[:, 0], xy_acc[:, 1]
        xy_acc = np.column_stack((c * ax - s * ay, s * ax + c * ay))

    # Integrate only the detected movement, enforcing zero endpoint velocities.
    motion_t = t[first:last] - t[first]
    velocity = integrate(motion_t, xy_acc[first:last])
    velocity -= (motion_t / motion_t[-1])[:, None] * velocity[-1]
    position[first:last, :2] = integrate(motion_t, velocity)
    position[last:, :2] = position[last - 1, :2]
    return position


def plot_trajectory(filename):
    t, acc, gyro = load_recording(filename)
    position = reconstruct_trajectory(t, acc, gyro)
    x, y = position[:, 0], position[:, 1]

    fig, ax = plt.subplots(figsize=(8, 8))
    ax.plot(x, y, color="tab:blue", linewidth=1.5, label="Estimated trajectory")
    ax.scatter(x[0], y[0], color="tab:green", marker="o", label="Start", zorder=3)
    ax.scatter(x[-1], y[-1], color="tab:red", marker="x", label="End", zorder=3)
    ax.set_xlabel("Relative X displacement [m]")
    ax.set_ylabel("Relative Y displacement [m]")
    ax.set_title(f"Approximate XY trajectory — {filename.name}\n{len(t)} samples, {t[-1]:.2f} s")
    ax.set_aspect("equal", adjustable="datalim")
    ax.grid()
    ax.legend()
    fig.tight_layout()
    plt.show()


def main():
    parser = argparse.ArgumentParser(description="Plot an approximate IMU trajectory.")
    parser.add_argument("file", nargs="?", type=Path, help="CSV recording (default: newest in gesture_data)")
    args = parser.parse_args()
    filename = args.file
    if filename is None:
        recordings = list(DATA_DIR.rglob("*.csv"))
        if not recordings:
            parser.error(f"No recordings found in {DATA_DIR}")
        filename = max(recordings, key=lambda path: path.stat().st_mtime_ns)
    try:
        plot_trajectory(filename)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
