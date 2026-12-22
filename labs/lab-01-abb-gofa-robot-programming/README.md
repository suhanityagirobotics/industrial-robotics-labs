# Lab 01 – ABB GoFa CRB 15000

In this part of the lab, our group worked with an ABB GoFa CRB 15000 collaborative robot. We used the FlexPendant to jog the robot, teach positions and write RAPID programs.

## Equipment

- ABB GoFa CRB 15000
- OmniCore controller and FlexPendant
- Gripper and cube
- ABB RAPID

![ABB GoFa laboratory setup](abb_gofa_setup.jpg)

## Exercises

We worked through the following tasks:

- Jogging the robot in axis and linear modes.
- Teaching and editing target positions.
- Comparing different movement speeds.
- Repeating movements using a `FOR` loop and a `WHILE TRUE` loop.
- Opening and closing the gripper.
- Moving the tool along a triangle and a square.
- Picking up a cube, moving it around a square path and placing it down.

## Program files

| File | What it contains |
|---|---|
| [speed_demo.mod](speed_demo.mod) | Movement at different speeds |
| [infinite_loop.mod](infinite_loop.mod) | Repeated movement using a `WHILE TRUE` loop |
| [pick_and_place.mod](pick_and_place.mod) | Gripper test, shape movement and pick-and-place routines |

## Photos

![Gripper holding the cube](abb_gofa_gripper_cube.jpg)

![Jog settings on the FlexPendant](pendant_jog_settings.jpg)

![Program procedures on the FlexPendant](pendant_program_procedures.jpg)

![Target positions on the FlexPendant](pendant_program_targets.jpg)

![Speed demonstration](pendant_speed_demo.jpg)

There is also a [files.zip](files.zip) archive with additional lab material. It has not yet been unpacked into separate images in this folder.

## RAPID notes

The programs use target data (`robtarget`), `MoveJ`, speed and zone data, loops, `WaitTime` and procedures.

Some target configuration values in the report are shortened, and the gripper procedures `AOpenGripper` and `ACloseGripper` depend on another module that is not included. The files are useful for reviewing the program structure, but they are not a complete controller package.

Check the target positions, tool, payload, gripper, workspace and safety settings before running any program on a real robot.

This was group laboratory work. The compiled report lists Hanae Belahsen, Mithil Vaishnav, Reese Larrauri and Suhani Tyagi as the group members.

*Based on the ABB section of Lab 01 in the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
