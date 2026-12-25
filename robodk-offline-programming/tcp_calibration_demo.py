"""Educational TCP-calibration demonstration using synthetic pose data.

This reproduces the least-squares example documented in the Lab 03 report.
The input poses are generated test data, not measurements from the laboratory robot.
Install dependency: pip install numpy
"""

from __future__ import annotations

import numpy as np


def rotation_matrix_xyz(rx_deg: float, ry_deg: float, rz_deg: float) -> np.ndarray:
    """Return Rz @ Ry @ Rx for fixed-axis XYZ angles, in degrees."""
    rx, ry, rz = np.radians([rx_deg, ry_deg, rz_deg])

    rx_matrix = np.array([
        [1.0, 0.0, 0.0],
        [0.0, np.cos(rx), -np.sin(rx)],
        [0.0, np.sin(rx), np.cos(rx)],
    ])
    ry_matrix = np.array([
        [np.cos(ry), 0.0, np.sin(ry)],
        [0.0, 1.0, 0.0],
        [-np.sin(ry), 0.0, np.cos(ry)],
    ])
    rz_matrix = np.array([
        [np.cos(rz), -np.sin(rz), 0.0],
        [np.sin(rz), np.cos(rz), 0.0],
        [0.0, 0.0, 1.0],
    ])

    return rz_matrix @ ry_matrix @ rx_matrix


def solve_tcp(
    flange_poses: list[tuple[float, float, float, float, float, float]],
) -> tuple[np.ndarray, np.ndarray, float]:
    """Solve R_i @ tcp + p_i = fixed_point by least squares.

    Each pose is (x, y, z, rx, ry, rz). All poses must place the unknown TCP
    at the same physical reference point.
    Returns (TCP offset, estimated reference point, maximum residual in mm).
    """
    if len(flange_poses) < 3:
        raise ValueError("At least three varied poses are required.")

    matrices: list[np.ndarray] = []
    values: list[np.ndarray] = []

    for pose in flange_poses:
        if len(pose) != 6:
            raise ValueError("Each pose must contain x, y, z, rx, ry, rz.")

        x, y, z, rx, ry, rz = pose
        rotation = rotation_matrix_xyz(rx, ry, rz)
        position = np.array([x, y, z], dtype=float)

        matrices.append(np.hstack((rotation, -np.eye(3))))
        values.append(-position)

    solution, *_ = np.linalg.lstsq(
        np.vstack(matrices), np.hstack(values), rcond=None
    )
    tcp_offset = solution[:3]
    fixed_point = solution[3:]

    residuals = [
        np.linalg.norm(
            rotation_matrix_xyz(*pose[3:]) @ tcp_offset
            + np.array(pose[:3], dtype=float)
            - fixed_point
        )
        for pose in flange_poses
    ]

    return tcp_offset, fixed_point, float(max(residuals))


def synthetic_test() -> None:
    """Generate varied poses for a known 150 mm tool offset and recover it."""
    true_tcp = np.array([0.0, 0.0, 150.0])
    true_reference = np.array([900.0, 100.0, 250.0])
    orientations = [
        (180, 0, 0),
        (160, 10, 0),
        (200, -15, 30),
        (170, 20, -40),
        (190, 0, 90),
    ]

    poses = [
        tuple(true_reference - rotation_matrix_xyz(*angles) @ true_tcp)
        + angles
        for angles in orientations
    ]

    tcp, reference, max_error = solve_tcp(poses)
    print("Recovered TCP offset [mm]:", np.round(tcp, 2))
    print("Estimated reference point [mm]:", np.round(reference, 2))
    print("Maximum residual [mm]:", round(max_error, 4))


if __name__ == "__main__":
    synthetic_test()
