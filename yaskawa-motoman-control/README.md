# Lab 01 – Yaskawa Motoman Jogging and Trajectory Programming

This page covers the Yaskawa part of Lab 01. We used the programming pendant to jog the robot, save positions and run a drawing trajectory with a pen attached to the gripper.

## Robot and tools

- Yaskawa Motoman industrial robot
- Robot controller and programming pendant
- Pen attached to the gripper
- Paper fixed to the table
- INFORM programming language

## Jogging and teaching positions

We practised moving the robot along the X, Y and Z axes and changing between joint, World/Base, Tool and User coordinate systems. We also changed the jogging speed and saved taught positions such as P000, P001 and P002.

## Drawing path

The assigned path included:

- A 200 mm vertical straight line
- A 200 mm horizontal straight line
- A 90° quarter-circle arc with a 150 mm radius
- A final 150 mm vertical straight line

The program used INFORM motion instructions such as `MOVJ`, `MOVL` and `MOVC`, with timers for pauses. The taught position data is stored on the robot controller and is not included here.

## Example instruction sequence

The following sequence is transcribed from the laboratory report. It is included to show the motion sequence; it is not a complete job with position data.

```text
NOP

MOVJ P001 VJ=10.00
TIMER T=1.00
MOVJ P002 V=11.0
MOVC P003 V=11.0
MOVC P004 V=11.0
MOVC P005 V=11.0
MOVJ P006 V=11.0
TIMER T=1.00

END
```

## Photos and videos

The photos below are from the laboratory session and show the pendant settings, robot movement, planned drawing path and pen setup.

### Programming pendant

![Yaskawa pendant job screen](Screenshot%202026-12-22%20165023.png)

![Yaskawa taught position screen](Screenshot%202026-12-22%20165103.png)

### Robot movement and trajectory

![Yaskawa robot motion sequence](Screenshot%202026-12-22%20165127.png)

![Drawing trajectory sketch](Screenshot%202026-12-22%20165152.png)

![Trajectory waypoints on the whiteboard](Screenshot%202026-12-22%20165207.png)

### Tool setup and trajectory execution

![Pen and gripper setup](Screenshot%202026-12-22%20165221.png)

![Yaskawa robot during trajectory programming](Screenshot%202026-12-22%20165236.png)

![Yaskawa robot trajectory execution](Screenshot%202026-12-22%20165252.png)

### Videos

- [Initial robot motion tests](https://drive.google.com/file/d/1BR1xvggE9YbUYMZSzrqOmBztmmvztFzF/view?usp=sharing)
- [Trajectory and pen setup](https://drive.google.com/file/d/19FmE50R0b7R_Ce6cnfiNJ0-FQ5aauWDk/view?usp=sharing)
- [Trajectory execution – video 1](https://drive.google.com/file/d/1Du5d_vrtArRHg0ZRCSwClFBJ3O4jSZSn/view?usp=sharing)
- [Trajectory execution – video 2](https://drive.google.com/file/d/1M2pmtS5bTyQ2_HO2_kS00QbZXCGMJ1sX/view?usp=sharing)

This was part of the group laboratory work documented in the compiled course report. The Yaskawa project page describes the work and the available evidence; the robot's taught position data remains on the controller.

*Based on the Yaskawa section of Lab 01 in the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
