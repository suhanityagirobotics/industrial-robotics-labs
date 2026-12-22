# Lab 03 – Offline Programming in RoboDK

In this lab, our group used RoboDK to create a drawing path for a Yaskawa Motoman HP6. We set up the robot and pen tool in the software, created targets, simulated the path and exported a Yaskawa job.

## Files in this folder

- [SUHANI.JBI](SUHANI.JBI) – the Yaskawa job exported from RoboDK.
- [robodk.png](robodk.png) – screenshot of the RoboDK work.
- [tcp_calibration_demo.py](tcp_calibration_demo.py) – Python example of the TCP calculation described below.

## Work carried out

1. Added the Yaskawa Motoman model in RoboDK.
2. Defined the pen tool and its tool centre point (TCP).
3. Set up a reference frame on the paper.
4. Created five Cartesian targets for the path.
5. Simulated the robot movement.
6. Exported the program using the Motoman post processor.
7. Calibrated the pen TCP and taught a user frame on the real robot before testing.

The lab report describes the TCP calibration using five positions where the pen tip touches the same fixed point. It also describes teaching the paper frame with three points: ORG, XX and XY.

## About the JBI file

The checked-in [SUHANI.JBI](SUHANI.JBI) contains five Cartesian targets, uses Tool 9 and declares BASE coordinates. It starts with a joint move and then uses linear moves.

There is a difference between this file and the example listing in the report. The report's listing shows Tool 4, USER 1 and seven targets (including approach and lift positions). I have not assumed that these are the same export. The station file and the final controller settings still need to be checked against the version used for the physical demonstration.

## TCP calculation example

The Python file demonstrates the least-squares calculation using generated test poses. It uses a known 150 mm tool offset so the result can be checked. These are synthetic values, not measurements from the laboratory robot.

To run it:

```bash
python -m pip install numpy
python tcp_calibration_demo.py
```

## Videos

- [RoboDK simulation](https://github.com/user-attachments/assets/cab5173f-cf32-4f37-8c7e-8c63767e88f1)
- [Robot running the program](https://github.com/user-attachments/assets/cf40b3e2-8d21-4763-b986-6b2c187411ea)

## Still to add

The native RoboDK station file (.rdk), if available, and a video file stored directly in this folder would make it easier for someone else to open and review the work.

Before running an exported program, check the robot model, active tool, work frame, target positions, speed, collision clearance and safety setup. The JBI coordinates in this repository should not be treated as ready-to-run positions.

*Based on Lab 03 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
