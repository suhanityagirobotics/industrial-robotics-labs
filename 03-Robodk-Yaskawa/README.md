# Lab 03 – Offline Programming in RoboDK

In this lab, our group used RoboDK to create a drawing path for a Yaskawa Motoman HP6. We set up the robot and pen tool in the software, created targets, simulated the path and exported a Yaskawa job.

## My hands-on contribution

I worked on the RoboDK station setup, robot/tool and reference-frame configuration, target creation, path simulation and Yaskawa program export. I also prepared the Python TCP-calibration example to demonstrate the least-squares calculation with synthetic test data. I used documentation and guidance where needed; the modelling, simulation and example implementation were primarily my work.

## Files in this folder

- [lab 3.rdk](lab%203.rdk) – the native RoboDK station file.
- [SIMULATION.mp4](SIMULATION.mp4) – recording of the RoboDK simulation.
- [SUHANI.JBI](SUHANI.JBI) – the Yaskawa job exported from RoboDK.
- [robodk.png](robodk.png) – screenshot of the RoboDK work.
- [tcp_calibration_demo.py](tcp_calibration_demo.py) – Python example of the TCP calculation described below.

## RoboDK station

The station contains the Yaskawa Motoman robot, a tool named `Pen_TCP`, a reference frame named `Paper_Frame`, five targets and a program named `SUHANI`. The screenshot below shows the station tree and target arrangement in RoboDK.

![RoboDK station with Pen_TCP, Paper_Frame, five targets and SUHANI program](robodk.png)

Open the [native station file](lab%203.rdk) in RoboDK to inspect the setup. The included [simulation video](SIMULATION.mp4) shows the recorded simulation.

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

### RoboDK simulation

The simulation MP4 is uploaded as a GitHub-hosted video attachment, so GitHub can display it inline:

https://github.com/user-attachments/assets/ac1961a1-98d9-413a-930f-c9d15049badb

The original [SIMULATION.mp4 file](https://github.com/suhanityagirobotics/industrial-robotics-labs/raw/refs/heads/main/03-Robodk-Yaskawa/SIMULATION.mp4) is also kept in the repository as a downloadable copy.

### Robot running the program

[Open the robot demonstration video](https://github.com/user-attachments/assets/cf40b3e2-8d21-4763-b986-6b2c187411ea)


Before running an exported program, check the robot model, active tool, work frame, target positions, speed, collision clearance and safety setup. The JBI coordinates in this repository should not be treated as ready-to-run positions.

*Based on Lab 03 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
