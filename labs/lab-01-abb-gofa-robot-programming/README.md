# Lab 01 – ABB GoFa CRB 15000 Robot Programming

In this part of the laboratory, our group worked with an ABB GoFa CRB 15000 collaborative robot. We used the FlexPendant to jog the robot, teach target positions, adjust movement speed and write RAPID routines.

## Equipment and software

- ABB GoFa CRB 15000 collaborative robot
- OmniCore controller and FlexPendant
- Gripper and cube
- ABB RAPID programming language

![ABB GoFa laboratory setup](abb_gofa_setup.jpg)

## Exercises

The practical work included:

- Jogging the robot in axis and linear modes.
- Teaching and editing target positions using the FlexPendant.
- Comparing different movement speeds.
- Repeating movements with a `FOR` loop and a `WHILE TRUE` loop.
- Testing gripper open and close procedures.
- Moving the tool through triangular and square paths.
- Picking up a cube, carrying it around a square path and placing it down.

## RAPID program files

| File | Purpose |
|---|---|
| [speed_demo.mod](speed_demo.mod) | Demonstrates movement at different speeds. |
| [infinite_loop.mod](infinite_loop.mod) | Shows repeated movement using a `WHILE TRUE` loop. |
| [pick_and_place.mod](pick_and_place.mod) | Contains gripper, shape movement and pick-and-place routines. |

The programs demonstrate RAPID concepts including `robtarget` data, `MoveJ`, speed and zone parameters, loops, `WaitTime` and procedures.

**Code limitations:** The target data in these files is shortened with `...` in places, and the gripper procedures `AOpenGripper` and `ACloseGripper` depend on a separate module that is not included. The files are for reviewing the program structure, not complete controller-ready packages. The pick-and-place listing also contains a home-position naming mismatch between the declared target and the one referenced in `main()`. These details should be resolved before any controller use.

## Laboratory photos

### Robot setup and gripper exercise

![ABB GoFa gripper holding a cube](abb_gofa_gripper_cube.jpg)

### FlexPendant jogging and programming

![Jog settings on the FlexPendant](pendant_jog_settings.jpg)

![Program procedures on the FlexPendant](pendant_program_procedures.jpg)

![Target positions on the FlexPendant](pendant_program_targets.jpg)

![Speed demonstration on the FlexPendant](pendant_speed_demo.jpg)

The [files.zip](files.zip) archive contains additional laboratory material.

## Safety and practical notes

These code excerpts are documentation of the laboratory exercises. Before running any program on a real robot, verify the complete target data, active tool, payload, gripper I/O mapping, workspace, speed limits and safety configuration. Test at an appropriate reduced speed and follow the laboratory's operating procedures.

This was group laboratory work. The compiled report lists Hanae Belahsen, Mithil Vaishnav, Reese Larrauri and Suhani Tyagi as the group members.

*Based on the ABB section of Lab 01 in the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
