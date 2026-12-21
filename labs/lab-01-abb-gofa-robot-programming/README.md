# Lab 01 – Part A: ABB GoFa (CRB 15000) Robot Programming

Laboratory work at VILNIUS TECH (course *Robots, Intelligent Automation*) on programming and operating an industrial robot. This folder documents the programs written in RAPID for an ABB GoFa collaborative robot (CRB 15000) with a gripper, using the ABB FlexPendant.

Part B of the same lab (Yaskawa Motoman) is in [`../lab-01-yaskawa-motoman-control`](../lab-01-yaskawa-motoman-control).

## Aim
Learn how industrial robots are controlled and write robot control programs for a robot specified by the teacher.

## Equipment
- ABB GoFa (CRB 15000) collaborative robot with OmniCore controller
- ABB FlexPendant (touchscreen with joystick, emergency stop and program editor)
- Schunk gripper
- Grey cube as the object to manipulate

![ABB GoFa robot and the lab setup](abb_gofa_setup.jpg)

## What I did
- [x] Learned the pendant controls and safety features: emergency stop button, manual mode, reduced jog speed (25%)
- [x] Wrote robot control programs in RAPID
- [x] Changed the movement speed (v5000 and v50 in the speed demo, jog speed in manual mode)
- [x] Created and used taught target positions (`robtarget`)
- [x] Jogged the robot in different jog modes (Axis 1-3 and Linear) in the World coordinate system
- [x] Ran a program in an infinite loop in two ways (`WHILE TRUE DO` and Continuous run mode)
- [x] Repeated a motion a set number of times (`FOR` loop, 5 repetitions)
- [x] Controlled the gripper (open and close procedures)
- [x] Moved the tool along a triangle and along a square in a vertical plane
- [x] Added pauses of different lengths between movements (`WaitTime` of 1, 2 and 3 seconds)
- [x] Programmed a pick and place of a cube, carrying it around the square before placing it

## Programs
| File | What it does |
|------|--------------|
| [speed_demo.mod](speed_demo.mod) | Moves to the home position, then to two taught points at a high speed (v5000) and a low speed (v50) |
| [infinite_loop.mod](infinite_loop.mod) | Infinite loop with `WHILE TRUE DO`: home → P1 → P2 again and again |
| [pick_and_place.mod](pick_and_place.mod) | Final program: five-repetition loop, gripper test, triangle, and the pick and place with the cube carried around the square |

Position and orientation values are copied from the lab report. The configuration data and external axes of each `robtarget` are shortened to `...`, and `AOpenGripper` / `ACloseGripper` are defined in a separate module that is not included, so the files are for reading, not for loading onto a controller.

### Procedures in `pick_and_place.mod`
| Procedure | Description |
|-----------|-------------|
| `main` | Moves to the home position, then repeats a move to `P1` five times |
| `grippertest` | Opens the gripper, waits 2 s, closes it, waits 2 s, opens it again |
| `Shape` | Moves through three taught points (`p1shape` → `P2shape` → `p3shape`) and returns to the first, so the tool follows a closed triangle |
| `Myprogram` | Goes to the start position, opens the gripper, moves to the pick-up point and closes the gripper on the cube, carries it around `Sq1` → `Sq2` → `sq3` → `Sq4`, moves to `Place`, opens the gripper to release the cube, waits 3 s and closes it again |

The square lies in a vertical plane in front of the robot: `Sq1` (y = 405 mm, z = 828 mm) and `Sq2` (y = 324 mm, z = 482 mm) are on one side, `sq3` (y = 14 mm, z = 482 mm) and `Sq4` (y = 14 mm, z = 736 mm) on the other, so it is about 390 mm wide and 350 mm high. In an earlier version of `Myprogram` the cube was placed through the approach point `Placeapp` above `Place`.

![Gripper holding the cube](abb_gofa_gripper_cube.jpg)

## Pendant screens
**Program with the gripper, shape and pick-and-place procedures**
![Program procedures on the pendant](pendant_program_procedures.jpg)

**Target declarations and main procedure**
![Target declarations on the pendant](pendant_program_targets.jpg)

**Speed demo with the program editor menu**
![Speed demo on the pendant](pendant_speed_demo.jpg)

**Infinite loop with `WHILE TRUE DO`**
![Infinite loop on the pendant](pendant_infinite_loop.jpg)

**Jog settings: World coordinate system, Linear jog mode, 25% jog speed**
![Jog settings on the pendant](pendant_jog_settings.jpg)

## Pick and place
**The robot picking up the cube**
![Pick up](pick_and_place_frames.jpg)

**One pick-and-place cycle, repeated in a loop**
![Pick and place loop](pick_and_place_loop_frames.jpg)

## Videos
- [Gripper test](https://drive.google.com/file/d/1jbja7FtsTGG5MBfxP2oW1oQHFe73fw4p/view?usp=sharing)
- [Pick and place, part 1](https://drive.google.com/file/d/1J1FQec6KGLvh0UqZkv2wKJN-syBuODGi/view?usp=sharing)
- [Pick and place, part 2](https://drive.google.com/file/d/1PSrZNjr0iPuLT0fzImwc5xYdlkzBHsbf/view?usp=sharing)
- [Pick and place, part 3](https://drive.google.com/file/d/1uvaylXGDiNH8FAaWE-Dtqp-R3NOQ6143/view?usp=sharing)

## Key RAPID concepts used
- `MoveJ target, speed, zone, tool`: joint movement to a target, with speed data (`v1000`, `v5000`, `v50`) and zone data (`z10`, `z50`)
- `robtarget`: a taught position, stored as a constant (x, y, z in mm, orientation as a quaternion)
- `FOR ... ENDFOR` and `WHILE TRUE DO ... ENDWHILE`: repeat a motion n times or forever
- `WaitTime`: pause between movements
- Procedures (`PROC`): reusable blocks such as gripper open and close

## Results
The robot changed its speed as programmed, repeated motions in a loop and n times, opened and closed the gripper, moved along a triangle and a vertical square, and carried a cube from the pick-up point to the place point with stops of 1–3 s, repeating the cycle in a loop. The "No errors in program" message on the FlexPendant confirmed the RAPID code before it was run.

## What I learned
- Teaching and naming target positions with the pendant
- How speed and zone data change the way the robot moves
- Splitting a task into procedures, such as a gripper test and a pick and place
- Safe operation in manual mode with a reduced jog speed
- A better pick and place would use `MoveL` with the zone `fine` at the pick-up and place points, and a tool data that describes the gripper, so the cube is gripped exactly at the taught point

## Team
Lab done as a group with Hanae Belahsen, Mithil Vaishnav and Reese Larrauri.
