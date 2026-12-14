# Additional Laboratory: Yaskawa Motoman Robot Control & Trajectory Programming

## Project Overview

This project documents practical work with a Yaskawa Motoman industrial robot, focusing on robot control, position teaching, motion programming, and trajectory execution.

The laboratory exercise involved operating the robot through its programming pendant, creating motion sequences using the INFORM programming language, and executing a custom drawing trajectory using a pen attached to the robot gripper.

The main objective was to understand industrial robot movement and programming through practical implementation.

## Laboratory Objectives

- Understand the operation of the Yaskawa Motoman programming pendant.
- Learn to jog the robot using different coordinate systems.
- Teach and modify robot positions.
- Develop robot motion programs using INFORM.
- Experiment with different robot movement types and speeds.
- Create and execute a custom trajectory.
- Run the programmed trajectory continuously in a loop.

## Hardware & Software

| Component | Description |
|---|---|
| Robot | Yaskawa Motoman industrial robot |
| Controller | Yaskawa robot controller |
| Programming Interface | Yaskawa programming pendant |
| Programming Language | INFORM |
| End Effector | Pen holder attached to the robot gripper |
| Work Surface | Paper fixed to the table |
| Simulation Software | RoboDK |

## 1. Robot Jogging and Position Teaching

The robot was controlled using the programming pendant.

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
4. Press SELECT and ENTER to store the position.
5. Use the saved position variable in the robot motion program.

## 2. Initial Motion Testing

Before developing the final trajectory, basic movement sequences were tested.

The robot was programmed to move between previously taught positions and return to its starting position.

Different movement speeds were also tested to understand how the robot responds to changes in motion commands.

## 3. Custom Trajectory Drawing

The main practical task involved programming the Yaskawa robot to draw a custom geometric trajectory using a pen attached to its gripper.

The assigned trajectory consisted of:

- A 200 mm vertical straight line.
- A 200 mm horizontal straight line.
- A quarter-circle arc with a radius of 150 mm.
- A final 150 mm vertical straight line.

The trajectory was planned using several taught positions, identified as `MOVJ1`–`MOVJ5`, `MOVC1` and `MOVC2`.

The pen was secured in the robot gripper, while the paper was fixed to the working table.

## 4. INFORM Motion Programming

The trajectory was implemented using Yaskawa INFORM motion instructions.

| Instruction | Purpose |
|---|---|
| `MOVJ` | Joint movement between positions |
| `MOVL` | Linear movement along a straight path |
| `MOVC` | Circular movement through defined points |
| `TIMER` | Introduces a programmed delay |

The program used joint movement for positioning and linear/circular movement for following the drawing trajectory.

The tested movement settings included:

- Joint speed: `VJ = 10.00`
- Linear/circular speed: `V = 11.0`
- Programmed pause: `TIMER T=1.00`

## 5. Continuous Program Execution

After completing the trajectory program, it was tested on the physical Yaskawa robot.

The program was executed in PLAY mode, allowing the robot to repeat the drawing sequence continuously.

The trajectory was also checked in RoboDK before execution on the physical robot.

## Results

The Yaskawa Motoman successfully executed the programmed drawing trajectory.

The robot followed the planned movement sequence using joint, linear and circular motion instructions. Continuous execution allowed the robot to repeat the trajectory without manually restarting the program after every cycle.

## Key Learning Outcomes

- Practical experience operating an industrial Yaskawa robot.
- Understanding of robot jogging and coordinate systems.
- Teaching and modifying Cartesian robot positions.
- Familiarity with Yaskawa INFORM programming.
- Understanding the differences between joint, linear and circular movements.
- Developing geometric trajectories for industrial robot applications.
- Testing robot programs through simulation and physical execution.

## Possible Improvements

- Improve trajectory accuracy through more precise position teaching.
- Experiment with different movement speeds.
- Explore more complex geometric paths.
- Integrate external sensors for automated trajectory control.

## Author

**Suhani Tyagi**

Applied Artificial Intelligence | Robotics | Intelligent Automation

GitHub: [@suhanityagirobotics](https://github.com/suhanityagirobotics)

---

**Academic Context:** This work was completed as part of the Robots, Intelligent Automation laboratory course at VILNIUS TECH.
