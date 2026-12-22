# Lab 01 · ABB GoFa CRB 15000 Robot Programming

**Focus:** learning collaborative industrial robot operation and developing RAPID programs for jogging, speed control, repeated motion, gripper operation, geometric trajectories and pick-and-place.

This page documents Part A of the Industrial Robot Control laboratory. The Yaskawa Motoman exercises are documented separately in the [Yaskawa project page](../../yaskawa-motoman-control/README.md).

## System

- ABB GoFa CRB 15000 collaborative robot
- OmniCore controller and FlexPendant
- Electric two-finger gripper
- Cube used for the pick-and-place exercise
- ABB RAPID programming language

![ABB GoFa laboratory setup](abb_gofa_setup.jpg)

## Work performed

- Practised pendant operation, emergency stop and enabling-device procedures.
- Jogged the robot in linear and axis jogging modes and used coordinate-system settings.
- Taught and modified target positions.
- Compared motion speeds, including v5000 and v50 examples.
- Programmed repeated motion using a FOR loop and continuous execution using WHILE TRUE / controller run mode.
- Tested the gripper open/close procedures.
- Programmed a triangular path and a square path in a vertical plane.
- Developed a cube pick-and-place sequence with programmed waits.

## Program files

| File | Purpose |
|---|---|
| [speed_demo.mod](speed_demo.mod) | Demonstrates movement at different programmed speeds |
| [infinite_loop.mod](infinite_loop.mod) | Demonstrates a repeated motion using WHILE TRUE |
| [pick_and_place.mod](pick_and_place.mod) | Contains the main, gripper-test, shape and pick-and-place routines |

## Selected evidence

![ABB GoFa gripper holding a cube](abb_gofa_gripper_cube.jpg)

![FlexPendant jogging settings](pendant_jog_settings.jpg)

![RAPID procedures on the FlexPendant](pendant_program_procedures.jpg)

![Target declarations on the FlexPendant](pendant_program_targets.jpg)

![Speed demonstration on the FlexPendant](pendant_speed_demo.jpg)

The repository also contains files.zip, an original media archive. Additional pendant and pick-and-place images mentioned in earlier documentation are not all present as individual image files yet; extract and upload them before adding further embedded image links.

## RAPID concepts used

- Target data (robtarget) for taught positions and orientations
- MoveJ instructions for joint movement
- Speed data and zone data to control motion speed and corner blending
- FOR and WHILE loops for repeated motion
- WaitTime for pauses
- Procedures for reusable gripper and task routines

## Limitations and safe reuse

Some target configuration and external-axis values are abbreviated in the compiled report. The gripper procedures AOpenGripper and ACloseGripper are provided by a separate controller module that is not included here. The project files are therefore useful for reading and learning, but are not a complete controller deployment package.

Before executing any program, verify the target data, tool definition, payload, gripper configuration, workspace, operating mode, speed limits and safeguarding on the actual robot.

## Team context

The compiled laboratory report lists Hanae Belahsen, Mithil Vaishnav, Reese Larrauri and Suhani Tyagi as the group members. This page documents the team's laboratory work and the files available in the repository; it does not assign exclusive authorship of every group activity.

## Source

Based on the ABB section of the compiled *Robots, Intelligent Automation* laboratory report (Lab 01, report pages 3–15).