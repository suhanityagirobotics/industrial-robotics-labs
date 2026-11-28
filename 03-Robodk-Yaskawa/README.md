# RoboDK Lab 3 – Yaskawa Motoman HP6

Offline robot program created in **RoboDK 6.2.2** for a **Yaskawa Motoman HP6**, exported as a Yaskawa INFORM job (`.JBI`).

![RoboDK station](robodk.png)
## Overview

| Item | Details |
|------|---------|
| Robot | Yaskawa Motoman HP6 |
| Software | RoboDK 6.2.2 (Free/Limited) |
| Program name | SUHANI |
| Tool | Pen_TCP (Tool 9) |
| Reference frame | Paper_Frame |
| Position type | Base, Cartesian (RECTAN) |
| Created | 28 Nov 2026 |

## Folder Structure

```
03-Robodk-Yaskawa/
├── README.md
├── program/
│   └── SUHANI.JBI
├── station/
│   └── lab3.rdk
└── media/
    ├── screenshot.png
    └── simulation.mp4
```

## Program Description

The robot moves to a start position with a joint move (`MOVJ`), then draws a path through four targets using linear moves (`MOVL`).

| Step | Instruction | Target | X (mm) | Y (mm) | Z (mm) | Speed |
|------|-------------|--------|--------|--------|--------|-------|
| 1 | MOVJ | Target 1 | 400.000 | 0.000 | 400.000 | VJ=50.00 |
| 2 | MOVL | Target 2 | 300.000 | -10.000 | 150.000 | V=100.0 |
| 3 | MOVL | Target 3 | 341.197 | 150.000 | 585.590 | V=100.0 |
| 4 | MOVL | Target 4 | 350.000 | 100.000 | 450.000 | V=100.0 |
| 5 | MOVL | Target 5 | 341.197 | 250.000 | 585.590 | V=100.0 |

Orientation (Rx, Ry, Rz) is approximately (-180°, 0°, 0°) for all targets.

## How to Use

1. Install [RoboDK](https://robodk.com/download).
2. Open `station/lab3.rdk` in RoboDK.
3. Double-click the **SUHANI** program in the station tree and press **Play** to simulate.
4. To run on a real controller, load `program/SUHANI.JBI` and first verify the tool data (Tool 9) and user frame on the robot.

## Simulation
https://github.com/user-attachments/assets/cab5173f-cf32-4f37-8c7e-8c63767e88f1

## Real Robot Demonstration

Video of the Yaskawa Motoman HP6 executing the SUHANI program on the real robot.

https://github.com/user-attachments/assets/cf40b3e2-8d21-4763-b986-6b2c187411ea





## Notes  

- The program was generated automatically by RoboDK using nominal kinematics.
- Check all targets for reachability and collisions before running on real hardware.

## Author

Suhani
