"""Visualize a saved IMU recording as a pointer trace in the XY, XZ and YZ planes.

The gyro is integrated into an orientation and the plots show where one board
axis points (a laser pointer on a unit sphere, world frame, Z = up). The planes
are a visual reference only; recordings contain just acceleration and gyro data.
It suits gestures drawn by turning the wrist. Keep still for 0.25 s at the start.
New CSVs include seq and store signed counts. Older ones store °/s and m/s².
Use --stream raw, --stream iir or --stream fir. With no path, use the newest
raw recording and locate its matching stream. Older combined CSVs still work.
"""

import argparse
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


DATA_DIR = Path(__file__).parent / "gesture_data"
STREAM_FOLDERS = {"raw": "gesture_data", "iir": "gesture_data_iir", "fir": "gesture_data_fir"}
STATIONARY_DURATION = 0.25  # seconds at the beginning of the recording

# LSM6DSO32 settings, as configured in CTRL.vhd (CTRL1_XL = 0x40, CTRL2_G = 0x44).
GYRO_DPS_PER_COUNT = 0.0175        # ±500 °/s (was 0.00875 = ±250 °/s: gyro plots and yaw showed half the rate)
ACC_MPS2_PER_COUNT = 0.000122 * 9.80665  # ±4 g


def physical_units(counts):
    """Convert gx, gy, gz, ax, ay, az to °/s and m/s² for display only."""
    return np.asarray(counts, dtype=float) * ([GYRO_DPS_PER_COUNT] * 3 + [ACC_MPS2_PER_COUNT] * 3)


def file_stream(filename):
    """Identify a split CSV from its enclosing dataset directory."""
    for folder in Path(filename).resolve().parents:
        for kind, name in STREAM_FOLDERS.items():
            if folder.name == name:
                return kind, folder
    return "raw", None


def load_recording(filename, stream=None):
    filename = Path(filename).resolve()
    source, folder = file_stream(filename)
    stream = (stream or source).lower()
    if stream not in STREAM_FOLDERS:
        raise ValueError("Choose raw, iir or fir.")
    if folder is not None and stream != source:
        other = folder.with_name(STREAM_FOLDERS[stream]) / filename.relative_to(folder)
        if other.is_file():
            filename, source = other, stream
        elif source != "raw":
            raise ValueError(f"No matching {stream.upper()} file at {other}")
    # Older combined CSVs store filtered channels with iir_ and fir_ prefixes.
    prefix = "" if stream == source else stream + "_"
    data = np.genfromtxt(filename, delimiter=",", names=True)
    data = np.atleast_1d(data)
    columns = [prefix + ch for ch in ("gx", "gy", "gz", "ax", "ay", "az")]
    if not {"time", *columns}.issubset(data.dtype.names or ()):
        raise ValueError(f"No matching {stream.upper()} CSV or columns for {filename.name}.")

    t = data["time"].astype(float)
    channels = np.column_stack([data[ch] for ch in columns])
    if "seq" in data.dtype.names or stream != "raw":
        channels = physical_units(channels)
    gyro, acc = channels[:, :3], channels[:, 3:]
    if len(t) < 3 or not all(np.isfinite(a).all() for a in (t, gyro, acc)):
        raise ValueError("Recording must contain at least three valid samples.")
    if np.any(np.diff(t) <= 0):
        raise ValueError("Timestamps must be strictly increasing.")
    return t - t[0], acc, np.deg2rad(gyro)  # acceleration already in m/s²


# --- Pointer trace -----------------------------------------------------------
# Where the board points, not where it moves. The gyro is integrated once into an
# orientation (a few degrees of drift over a 5 s gesture), whereas position needs
# a double integration of acceleration and drifts by tens of cm in the air.
# Picture a laser pointer along one board axis drawing on a sphere around the
# hand: wrist-drawn circles, squares and triangles appear as their shapes in
# whichever plane faces the drawing.
GRAVITY = 9.80665
TILT_GAIN = 1.0      # rad/s per unit error: the accelerometer slowly pulls the tilt back
TILT_GATE = 0.1      # ... but only while | |a| - g | < 10 % of g (no hand acceleration)
REST_GYRO_STD = np.deg2rad(3.0)  # the start counts as "still" for the gyro bias below this


def _rest_mask(t):
    rest = t <= STATIONARY_DURATION
    if np.count_nonzero(rest) < 2:
        rest = np.arange(len(t)) < min(len(t), 3)
    return rest


def _align(u, v):
    """Unit quaternion (w, x, y, z) of the shortest rotation taking unit u to unit v."""
    w = 1.0 + float(np.dot(u, v))
    if w < 1e-9:  # opposite vectors: turn 180° about any axis perpendicular to u
        axis = np.cross(u, [1.0, 0.0, 0.0])
        if np.linalg.norm(axis) < 1e-6:
            axis = np.cross(u, [0.0, 1.0, 0.0])
        axis /= np.linalg.norm(axis)
        return (0.0, *axis)
    q = np.array([w, *np.cross(u, v)])
    return tuple(q / np.linalg.norm(q))


def integrate_orientation(t, acc, gyro):
    """Body-to-world orientation quaternions, shape (n, 4) as (w, x, y, z).

    World Z is the "up" the accelerometer measures during the still start, and
    world X/Y keep the board's initial heading. The gyro bias comes from the
    still start too. A light Mahony-style correction uses the accelerometer
    while it reads close to 1 g, which removes tilt drift but not heading drift.
    Plain floats in the loop keep a 5 s trial at a few ms, so the recorder can
    redraw it live.
    """
    t = np.asarray(t, float)
    acc = np.asarray(acc, float)
    gyro = np.asarray(gyro, float)
    rest = _rest_mask(t)
    bias = gyro[rest].mean(axis=0) if gyro[rest].std(axis=0).max() < REST_GYRO_STD else np.zeros(3)
    up = acc[rest].mean(axis=0)
    if not np.linalg.norm(up) > 0:
        raise ValueError("No accelerometer reading at the start.")
    qw, qx, qy, qz = _align(up / np.linalg.norm(up), np.array([0.0, 0.0, 1.0]))

    w = (gyro - bias).tolist()
    a = acc.tolist()
    dts = np.diff(t).tolist()
    out = np.empty((len(t), 4))
    out[0] = qw, qx, qy, qz
    for k, dt in enumerate(dts, start=1):
        wx = 0.5 * (w[k][0] + w[k - 1][0])
        wy = 0.5 * (w[k][1] + w[k - 1][1])
        wz = 0.5 * (w[k][2] + w[k - 1][2])
        ax, ay, az = a[k]
        norm_a = (ax * ax + ay * ay + az * az) ** 0.5
        if abs(norm_a - GRAVITY) < TILT_GATE * GRAVITY:
            # World up seen in the body frame (third row of the rotation matrix),
            # error = measured up x estimated up, fed back into the rates.
            vx = 2 * (qx * qz - qw * qy)
            vy = 2 * (qy * qz + qw * qx)
            vz = qw * qw - qx * qx - qy * qy + qz * qz
            ax, ay, az = ax / norm_a, ay / norm_a, az / norm_a
            wx += TILT_GAIN * (ay * vz - az * vy)
            wy += TILT_GAIN * (az * vx - ax * vz)
            wz += TILT_GAIN * (ax * vy - ay * vx)
        rate = (wx * wx + wy * wy + wz * wz) ** 0.5
        if rate * dt > 1e-12:
            half = 0.5 * rate * dt
            s = np.sin(half) / rate
            dw, dx, dy, dz = np.cos(half), wx * s, wy * s, wz * s
            qw, qx, qy, qz = (qw * dw - qx * dx - qy * dy - qz * dz,
                              qw * dx + qx * dw + qy * dz - qz * dy,
                              qw * dy - qx * dz + qy * dw + qz * dx,
                              qw * dz + qx * dy - qy * dx + qz * dw)
            n = (qw * qw + qx * qx + qy * qy + qz * qz) ** 0.5
            qw, qx, qy, qz = qw / n, qx / n, qy / n, qz / n
        out[k] = qw, qx, qy, qz
    return out


def choose_pointer_axis(gyro):
    """The board axis the hand rotates least about is the one doing the pointing."""
    return "xyz"[int(np.argmin(np.sqrt(np.mean(np.asarray(gyro, float) ** 2, axis=0))))]


def pointer_trace(t, acc, gyro, axis=None):
    """Unit vectors (n, 3) in the world frame along the chosen board axis.

    axis is "x", "y", "z", optionally with a leading "-", or None to pick it
    automatically. Returns (directions, axis name).
    """
    axis = axis or choose_pointer_axis(gyro)
    sign = -1.0 if axis.startswith("-") else 1.0
    i = "xyz".index(axis[-1])
    qw, qx, qy, qz = integrate_orientation(t, acc, gyro).T
    # Column i of the body-to-world rotation matrix.
    column = [
        (1 - 2 * (qy * qy + qz * qz), 2 * (qx * qy + qw * qz), 2 * (qx * qz - qw * qy)),
        (2 * (qx * qy - qw * qz), 1 - 2 * (qx * qx + qz * qz), 2 * (qy * qz + qw * qx)),
        (2 * (qx * qz + qw * qy), 2 * (qy * qz - qw * qx), 1 - 2 * (qx * qx + qy * qy)),
    ][i]
    return sign * np.column_stack(column), axis


PLANES = (("X", "Y"), ("X", "Z"), ("Y", "Z"))
PLANE_NOTE = ("Reference only: these planes show where the board points\n"
              "(gyro-integrated, world frame, Z = up, unit circle = 1).\n"
              "The program only saves the 3-axis acceleration and gyro data.")


def setup_planes(axes, title_suffix=""):
    """Prepare three 2D axes (XY, XZ, YZ) for the pointer tip. Returns artists."""
    circle = np.linspace(0, 2 * np.pi, 181)
    artists = []
    for ax, (h, v) in zip(axes, PLANES):
        ax.plot(np.cos(circle), np.sin(circle), color="0.75", linewidth=0.8, linestyle="--")
        line, = ax.plot([], [], color="tab:purple", linewidth=1.5)
        start, = ax.plot([], [], "o", color="tab:green", markersize=5)
        end, = ax.plot([], [], "x", color="tab:red", markersize=7)
        ax.set_xlim(-1.1, 1.1)
        ax.set_ylim(-1.1, 1.1)
        ax.set_aspect("equal", adjustable="box")
        ax.set_xlabel(h)
        ax.set_ylabel(v)
        ax.set_title(f"{h}{v} plane{title_suffix}", fontsize=10)
        ax.grid(alpha=0.4)
        artists.append((line, start, end))
    return artists


def update_planes(artists, directions):
    """Draw the pointer tip in the three planes. directions=None clears them.
    The red x marks the latest (current) position."""
    for (line, start, end), (h, v) in zip(artists, PLANES):
        if directions is None or not len(directions):
            for artist in (line, start, end):
                artist.set_data([], [])
            continue
        i, j = "XYZ".index(h), "XYZ".index(v)
        line.set_data(directions[:, i], directions[:, j])
        start.set_data([directions[0, i]], [directions[0, j]])
        end.set_data([directions[-1, i]], [directions[-1, j]])


def plot_trajectory(filename, stream=None, pointer_axis=None):
    stream = stream or file_stream(filename)[0]
    t, acc, gyro = load_recording(filename, stream)
    directions, axis = pointer_trace(t, acc, gyro, pointer_axis)

    fig, axes = plt.subplots(1, 3, figsize=(15, 5.5))
    fig.suptitle(f"{Path(filename).name} ({stream.upper()}): {len(t)} samples, {t[-1]:.2f} s, "
                 f"pointer = board {axis.upper()} axis")
    update_planes(setup_planes(axes), directions)
    fig.text(0.5, 0.015, PLANE_NOTE.replace("\n", " "), ha="center", fontsize=9, color="0.35")
    fig.tight_layout(rect=(0, 0.1, 1, 0.95))
    plt.show()


def main():
    parser = argparse.ArgumentParser(description="Plot the pointer trace of a recording in the XY, XZ and YZ planes.")
    parser.add_argument("file", nargs="?", type=Path, help="CSV recording (default: newest in gesture_data)")
    parser.add_argument("--stream", type=str.lower, choices=("raw", "iir", "fir"),
                        help="Choose the FPGA stream (default from folder, otherwise raw)")
    parser.add_argument("--pointer-axis", choices=("x", "y", "z", "-x", "-y", "-z"),
                        help="Board axis used as the pointer (default: the axis rotated about least)")
    args = parser.parse_args()
    filename = args.file
    if filename is None:
        recordings = list(DATA_DIR.rglob("*.csv"))
        if not recordings:
            parser.error(f"No recordings found in {DATA_DIR}")
        filename = max(recordings, key=lambda path: path.stat().st_mtime_ns)
    try:
        plot_trajectory(filename, args.stream, args.pointer_axis)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
