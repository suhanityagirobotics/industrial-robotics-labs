# Additional Lab: Yaskawa Motoman Robot Control & Trajectory Programming

## Project Overview

This project documents practical work with a Yaskawa Motoman industrial robot, focusing on robot control, position teaching, INFORM programming, and trajectory execution.

The practical exercise involved operating the robot through its programming pendant, creating motion sequences, and executing a custom geometric drawing trajectory using a pen attached to the robot gripper.

The main objective was to understand industrial robot movement and programming through practical implementation.

## Laboratory Objectives

- Understand the operation of the Yaskawa Motoman programming pendant.
- Learn robot jogging using different coordinate systems.
- Teach, store and modify robot positions.
- Develop robot motion programs using INFORM.
- Experiment with different movement types and speeds.
- Create and execute a custom geometric trajectory.
- Run the programmed trajectory continuously in a loop.

## Hardware & Software

| Component | Description |
|---|---|
| Robot | Yaskawa Motoman industrial robot |
| Controller | Yaskawa robot controller |
| Programming Interface | Yaskawa programming pendant |
| Programming Language | INFORM |
| End Effector | Pen attached to the robot gripper |
| Work Surface | Paper fixed to the table |
| Simulation Software | RoboDK |

## 1. Robot Jogging and Position Teaching

The robot was controlled using the Yaskawa programming pendant.

Different movement directions were tested using the axis keys, including X, Y and Z movements, along with rotational movements.

The `COORD` key was used to switch between:

- Joint coordinates
- World (Base) coordinates
- Tool coordinates
- User coordinates

Movement speed was adjusted using the SLOW, FAST and HIGH SPEED settings.

Robot positions were stored in position variables such as `P000`, `P001` and `P002`.

The following procedure was used to teach positions:

1. Open VARIABLE → POSITION (ROBOT) from the Main Menu.
2. Select the required position variable.
3. Jog the robot to the desired location.
4. Press SELECT and ENTER to store the current position.
5. Use the saved position variable in the robot motion program.

![Yaskawa position variable menu](media/01-pendant-position-menu-fig12.jpg)

*Figure 1. Position variable menu and robot job.*

![Taught position P002](media/02-taught-position-p002-fig13.jpg)

*Figure 2. Position variable P002 after teaching.*

## 2. Initial Motion Testing

Before developing the final trajectory, basic movement sequences were tested.

The robot was programmed to move between previously taught positions and return to the starting position.

Different movement speeds were also tested to understand how the robot responds to changes in motion commands.

![Yaskawa initial motion tests](media/03-initial-motion-tests-fig14.jpg)

*Figure 3. Initial motion tests between taught positions.*

## 3. Custom Trajectory Planning

The main practical task involved programming the Yaskawa robot to draw a custom geometric trajectory using a pen attached to its gripper.

The assigned trajectory consisted of:

- A 200 mm vertical straight line.
- A 200 mm horizontal straight line.
- A quarter-circle arc (90°) with a radius of 150 mm.
- A final 150 mm vertical straight line.

The trajectory was planned using several taught positions, identified as `MOVJ1`–`MOVJ5`, `MOVC1` and `MOVC2`.

![Assigned trajectory sketch](media/04-trajectory-sketch-fig15.jpg)

*Figure 4. Assigned straight-line and quarter-circle trajectory.*

![Trajectory waypoints](media/05-trajectory-waypoints-fig16.jpg)

*Figure 5. Trajectory planning and waypoint identification.*

## 4. Physical Robot Setup

A pen was clamped in the gripper of the Yaskawa robot, while a sheet of paper was fixed to the working table.

This setup allowed the robot to physically reproduce the programmed trajectory.

![Pen clamped in the Yaskawa robot gripper](media/06-pen-gripper-setup-fig17.jpg)

*Figure 6. Pen mounted in the Yaskawa robot gripper.*

## 5. INFORM Motion Programming

The trajectory was implemented using Yaskawa INFORM motion instructions.

| Instruction | Purpose |
|---|---|
| `MOVJ` | Joint movement between positions |
| `MOVL` | Linear movement along a straight path |
| `MOVC` | Circular movement through defined points |
| `TIMER` | Introduces a programmed delay |

The program used joint movement for positioning and linear/circular movement for following the drawing trajectory.

### Trajectory Program

The following is the trajectory instruction sequence documented during the laboratory work:

```text
NOP

MOVJ P001 VJ=10.00       ' Movj1 - start point, pen on the paper
TIMER T=1.00             ' stop 1 s
MOVJ P002 V=11.0         ' Movj2 - straight line up 200 mm
MOVC P003 V=11.0         ' Movj3/Movc1 - line 200 mm to the arc start
MOVC P004 V=11.0         ' Movc2 - middle of the quarter circle R150
MOVC P005 V=11.0         ' Movj4 - end of the quarter circle
MOVJ P006 V=11.0         ' Movj5 - straight line up 150 mm
TIMER T=1.00

END
```

### Program Settings

- Joint movement speed: `VJ = 10.00`
- Linear and circular movement speed: `V = 11.0`
- Programmed delay: `TIMER T=1.00`

## 6. Trajectory Execution and Continuous Operation

After programming, the trajectory was tested on the physical Yaskawa robot.

The program was executed in PLAY mode, allowing the robot to repeat the drawing sequence continuously without manually restarting it after every cycle.

The trajectory was also checked in RoboDK before execution on the physical robot.

![Yaskawa robot executing the programmed trajectory](media/07-trajectory-execution-fig18.jpg)

*Figure 7. Yaskawa robot executing the drawing trajectory.*

![Yaskawa robot repeating the trajectory](media/08-continuous-loop-fig19.jpg)

*Figure 8. Continuous execution of the programmed drawing job.*

## 7. Video Demonstrations

The following recordings document the practical robot programming and execution activities.

- [Initial robot motion tests](https://drive.google.com/file/d/1BR1xvggE9YbUYMZSzrqOmBztmmvztFzF/view?usp=sharing)
- [Trajectory and pen setup demonstration](https://drive.google.com/file/d/19FmE50R0b7R_Ce6cnfiNJ0-FQ5aauWDk/view?usp=sharing)
- [Trajectory execution demonstration 1](https://drive.google.com/file/d/1Du5d_vrtArRHg0ZRCSwClFBJ3O4jSZSn/view?usp=sharing)
- [Trajectory execution demonstration 2](https://drive.google.com/file/d/1M2pmtS5bTyQ2_HO2_kS00QbZXCGMJ1sX/view?usp=sharing)

## 8. Results

The Yaskawa Motoman successfully executed the programmed drawing trajectory.

The robot followed the planned movement sequence using joint, linear and circular motion instructions. Continuous execution allowed the robot to repeat the trajectory without manually restarting the program after every cycle.

The laboratory demonstrated the practical application of position teaching, robot motion programming and trajectory execution.

## 9. Key Learning Outcomes

- Practical experience operating an industrial Yaskawa robot.
- Understanding robot jogging and coordinate systems.
- Teaching and modifying Cartesian robot positions.
- Familiarity with Yaskawa INFORM programming.
- Understanding joint, linear and circular movement instructions.
- Developing geometric trajectories for industrial robot applications.
- Testing robot programs through simulation and physical execution.

## 10. Possible Improvements

- Improve trajectory accuracy through more precise position teaching.
- Experiment with different movement speeds.
- Explore more complex geometric paths.
- Integrate external sensors for automated robot control.

## Author

**Suhani Tyagi**

Applied Artificial Intelligence Student | Robotics | Intelligent Automation

GitHub: [@suhanityagirobotics](https://github.com/suhanityagirobotics)

---

*This additional laboratory project is part of my practical learning in industrial robotics and intelligent automation at VILNIUS TECH.*
