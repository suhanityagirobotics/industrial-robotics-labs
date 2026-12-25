# Lab 01 – Industrial Robot Control

This laboratory covered the operation and programming of two industrial robots: the ABB GoFa CRB 15000 and the Yaskawa Motoman. We used the programming pendants to jog the robots, teach positions, adjust speeds and run motion programs.

## My hands-on contribution

I personally operated and programmed both the ABB GoFa CRB 15000 and Yaskawa Motoman during the practical sessions. My work included jogging, teaching positions, changing motion speeds, working with coordinate systems, writing and running RAPID and INFORM examples, and carrying out the demonstrated robot movements. I used the lab instructions and guidance when needed; the practical work was primarily completed by me.

## 1. ABB GoFa CRB 15000

We used the ABB FlexPendant and RAPID to practise jogging, target teaching, speed changes, repeated movements, gripper operation, shape paths and a cube pick-and-place task.

### Robot setup and gripper

![ABB GoFa laboratory setup](abb/abb_gofa_setup.jpg)

![ABB GoFa gripper holding a cube](abb/abb_gofa_gripper_cube.jpg)

### FlexPendant programming

![Jog settings](abb/pendant_jog_settings.jpg)

![Program procedures](abb/pendant_program_procedures.jpg)

![Target positions](abb/pendant_program_targets.jpg)

![Speed demonstration](abb/pendant_speed_demo.jpg)

![Infinite loop pendant screen](abb/pendant_infinite_loop.jpg)

### Pick-and-place sequence

![Pick and place frames](abb/pick_and_place_frames.jpg)

![Pick and place loop frames](abb/pick_and_place_loop_frames.jpg)

### RAPID program files

| File | Purpose |
|---|---|
| [speed_demo.mod](abb/speed_demo.mod) | Demonstrates movement at different speeds. |
| [infinite_loop.mod](abb/infinite_loop.mod) | Shows repeated movement using a `WHILE TRUE` loop. |
| [pick_and_place.mod](abb/pick_and_place.mod) | Contains gripper, shape movement and pick-and-place routines. |
| [Additional laboratory archive](abb/files.zip) | Original additional ABB lab material. |

**Code limitations:** Some target data is shortened with `...`, and the gripper procedures `AOpenGripper` and `ACloseGripper` depend on a separate module that is not included. The pick-and-place listing also has a home-position naming mismatch. These files are examples for reviewing program structure, not complete controller-ready packages.

## 2. Yaskawa Motoman

The Yaskawa part focused on jogging, changing coordinate systems, teaching positions and programming a pen trajectory using INFORM.

### Jogging and teaching positions

We practised moving along the X, Y and Z axes and switching between joint, World/Base, Tool and User coordinate systems. We also changed jogging speed and saved taught positions such as P000, P001 and P002.

![Yaskawa pendant job screen](yaskawa/Screenshot%202026-12-22%20165023.png)

![Yaskawa taught position screen](yaskawa/Screenshot%202026-12-22%20165103.png)

### Drawing trajectory

The assigned path included:
- A 200 mm vertical straight line
- A 200 mm horizontal straight line
- A 90° quarter-circle arc with a 150 mm radius
- A final 150 mm vertical straight line

The motion sequence used `MOVJ`, `MOVL` and `MOVC` instructions, with timers for pauses. The taught position data remains on the robot controller and is not included here.

![Yaskawa robot motion sequence](yaskawa/Screenshot%202026-12-22%20165127.png)

![Drawing trajectory sketch](yaskawa/Screenshot%202026-12-22%20165152.png)

![Trajectory waypoints](yaskawa/Screenshot%202026-12-22%20165207.png)

![Pen and gripper setup](yaskawa/Screenshot%202026-12-22%20165221.png)

![Yaskawa robot during trajectory programming](yaskawa/Screenshot%202026-12-22%20165236.png)

![Yaskawa robot trajectory execution](yaskawa/Screenshot%202026-12-22%20165252.png)

### Videos

#### Yaskawa Motoman – Robot Demonstrations

**Video 1 – Initial Robot Motion and Jogging**

[▶ Watch Video 1](https://github.com/user-attachments/assets/02969596-4368-4202-b4d3-1e7b88da15d1)

**Video 2 – Trajectory and Pen Setup**

[▶ Watch Video 2](https://github.com/user-attachments/assets/dc34edb9-a36a-4bbc-ba87-d14c60c50d4a)

**Video 3 – Robot Trajectory Execution**

[▶ Watch Video 3](https://github.com/user-attachments/assets/5a035cef-620a-40b1-89fe-25b04ef92ffb)

**Video 4 – Robot Trajectory Execution (Second Demonstration)**

[▶ Watch Video 4](https://github.com/user-attachments/assets/b6f2ffc3-1958-49e1-8778-f69d0220b0be)

## Main topics covered

- Jogging in joint and Cartesian coordinate systems
- Teaching and editing robot positions
- Joint, linear and circular motion
- Speed settings and pauses
- Repeating movements with loops
- Gripper operation and object handling
- Programming with ABB RAPID and Yaskawa INFORM

Some taught positions and controller settings remain on the physical robots, so the code excerpts should be treated as examples rather than complete programs ready to run. Follow the laboratory's safety procedures and verify tool, payload, I/O, workspace and speed settings before any real-robot operation.

This was group laboratory work. The compiled report lists Hanae Belahsen, Mithil Vaishnav, Reese Larrauri and Suhani Tyagi as group members.

*Based on Lab 01 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
