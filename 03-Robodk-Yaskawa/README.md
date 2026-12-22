# Lab 03 · RoboDK Offline Programming and Robotic Cell Preparation

**Focus:** creating an offline robot program, defining the pen tool and paper reference frame, simulating a trajectory and preparing the real Yaskawa cell for execution.

This page distinguishes the files currently checked into GitHub from the wider workflow described in the compiled laboratory report.

## Project at a glance

| Item | Repository evidence |
|---|---|
| Robot model in exported job | Yaskawa Motoman HP6 |
| Software documented | RoboDK 6.2.2 |
| Exported job | SUHANI.JBI |
| Tool in the checked-in JBI | Tool 9 |
| Coordinate type in the checked-in JBI | BASE / Cartesian |
| Targets in the checked-in JBI | Five Cartesian targets |
| Screenshot | robodk.png |
| TCP calculation example | tcp_calibration_demo.py (synthetic data only) |

## Files currently included

- [SUHANI.JBI](SUHANI.JBI) — Yaskawa INFORM job generated from RoboDK.
- [robodk.png](robodk.png) — RoboDK station/simulation screenshot.
- [tcp_calibration_demo.py](tcp_calibration_demo.py) — educational NumPy example of least-squares TCP calibration using synthetic pose data.

## Offline programming workflow documented in the laboratory

1. Load the Yaskawa robot model into RoboDK.
2. Define the pen tool and its tool centre point (TCP).
3. Define a reference frame on the paper.
4. Create Cartesian targets for the drawing path.
5. Build and simulate the motion program.
6. Generate a Yaskawa INFORM/JBI program with the Motoman post processor.
7. Calibrate the real pen TCP and teach the paper user frame on the robot.
8. Test the generated job at low speed before normal operation.

The laboratory report describes a five-pose reference-point TCP calibration and a three-point paper user frame (ORG, XX, XY). It also explains why the real controller's TCP and user frame must match the offline station.

## Checked-in JBI program

The current SUHANI.JBI file declares five Cartesian targets (C00000–C00004), uses Tool 9 and BASE coordinates, and executes an initial joint move followed by linear moves.

The target coordinates and motion sequence are contained in the JBI file itself. They are nominal exported coordinates and should not be treated as safe operating positions without controller-side verification.

## Important distinction between the report and the uploaded export

The compiled laboratory report's illustrative generated-job listing describes a different configuration: USER 1, TOOL 4 and approach/pen-down/lift positions spanning C00000–C00006. The checked-in SUHANI.JBI instead declares five targets, TOOL 9 and BASE coordinates.

I have kept this distinction explicit rather than presenting the repository file as an exact copy of the report listing. Confirm which export was used for the final physical demonstration before merging or replacing either artifact.

## TCP calibration example

Run the educational example with:

~~~bash
python -m pip install numpy
python tcp_calibration_demo.py
~~~

The example generates synthetic flange poses for a known 150 mm tool offset and solves the least-squares system. It demonstrates the mathematics described in the report; the data are not measured from the real Yaskawa robot and must not be used as its actual tool data.

## Demonstration evidence

The earlier project notes reference simulation and real-robot demonstration videos:

- [RoboDK simulation](https://github.com/user-attachments/assets/cab5173f-cf32-4f37-8c7e-8c63767e88f1)
- [Real robot demonstration](https://github.com/user-attachments/assets/cf40b3e2-8d21-4763-b986-6b2c187411ea)

## Evidence still to add

- The native RoboDK station file (.rdk), if available.
- A standalone simulation recording in the repository.
- The final TCP value and user-frame details recorded from the controller, if they can be shared.
- A clear note confirming whether the checked-in SUHANI.JBI is the same export used in the physical test.

## Safety and reproducibility

Before running any exported program, verify the robot model, controller/post-processor compatibility, active tool, user/base frame, payload, target reachability, collision clearance, speed and safeguarding. Test in teach mode at a suitably reduced speed under the laboratory's operating procedure.

## Source

Based on the RoboDK and robotic-cell preparation section of the compiled *Robots, Intelligent Automation* laboratory report (Lab 03, report pages 24–31).