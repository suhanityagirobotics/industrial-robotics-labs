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

<img width="589" height="491" alt="01-pendant-position-menu-fig12" src="https://github.com/user-attachments/assets/7d9c1f55-2b3a-4dcc-b7d9-9a9f60e58a99" />



*Figure 1. Position variable menu and robot job.*

<img width="589" height="505" alt="02-taught-position-p002-fig13" src="https://github.com/user-attachments/assets/400a54f8-d317-4dfc-be64-1b895cb2564b" />


*Figure 2. Position variable P002 after teaching.*

## 2. Initial Motion Testing

Before developing the final trajectory, basic movement sequences were tested.

<img width="1140" height="500" alt="03-initial-motion-tests-fig14" src="https://github.com/user-attachments/assets/66c61b8b-0765-4257-84cb-13543fd59f35" />


*Figure 3. Initial motion tests between taught positions.*

## 3. Custom Trajectory Planning

The assigned trajectory consisted of a 200 mm vertical straight line, a 200 mm horizontal straight line, a quarter-circle arc (90°) with a radius of 150 mm, and a final 150 mm vertical straight line.

<img width="519" height="595" alt="04-trajectory-sketch-fig15" src="https://github.com/user-attachments/assets/a28d55b1-a79d-4a18-bf01-12ee44a79eb7" />

*Figure 4. Assigned straight-line and quarter-circle trajectory.*

<img width="519" height="924" alt="05-trajectory-waypoints-fig16" src="https://github.com/user-attachments/assets/abaa2728-7453-4f2c-abad-5a408f05b975" />


*Figure 5. Trajectory planning and waypoint identification.*

## 4. Physical Robot Setup

A pen was clamped in the gripper of the Yaskawa robot, while a sheet of paper was fixed to the working table.

<img width="439" height="586" alt="06-pen-gripper-setup-fig17" src="https://github.com/user-attachments/assets/1cc118b4-2d74-466b-9fc2-30419088d875" />

*Figure 6. Pen mounted in the Yaskawa robot gripper.*

## 5. INFORM Motion Programming

The trajectory was implemented using Yaskawa INFORM motion instructions.

| Instruction | Purpose |
|---|---|
| `MOVJ` | Joint movement between positions |
| `MOVL` | Linear movement along a straight path |
| `MOVC` | Circular movement through defined points |
| `TIMER` | Introduces a programmed delay |

### Trajectory instruction sequence

The following sequence is transcribed from the laboratory report. The taught position data are stored on the robot controller and are not included here.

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

## 6. Trajectory Execution and Continuous Operation

The drawing job was run in PLAY mode so that the robot repeated the shape continuously.

<img width="1140" height="500" alt="07-trajectory-execution-fig18" src="https://github.com/user-attachments/assets/3698bef6-5b0c-49d5-92b9-f85131ce3a3e" />


*Figure 7. Yaskawa robot executing the drawing trajectory.*

<img width="1140" height="500" alt="03-initial-motion-tests-fig14" src="https://github.com/user-attachments/assets/d75279ca-6471-47fe-999a-bc9c6e6e9455" />


*Figure 8. Continuous execution of the programmed drawing job.*

## 7. Video Demonstrations

- [Initial robot motion tests](https://drive.google.com/file/d/1BR1xvggE9YbUYMZSzrqOmBztmmvztFzF/view?usp=sharing)
- [Trajectory and pen setup demonstration](https://drive.google.com/file/d/19FmE50R0b7R_Ce6cnfiNJ0-FQ5aauWDk/view?usp=sharing)
- [Trajectory execution demonstration 1](https://drive.google.com/file/d/1Du5d_vrtArRHg0ZRCSwClFBJ3O4jSZSn/view?usp=sharing)
- [Trajectory execution demonstration 2](https://drive.google.com/file/d/1M2pmtS5bTyQ2_HO2_kS00QbZXCGMJ1sX/view?usp=sharing)

## 8. Results and Learning Outcomes

The Yaskawa Motoman executed the programmed drawing trajectory and repeated it in a loop. The laboratory provided practical experience in robot jogging, position teaching, INFORM motion instructions, trajectory planning and execution.

## Author

**Suhani Tyagi**

Applied Artificial Intelligence Student | Robotics | Intelligent Automation

GitHub: [@suhanityagirobotics](https://github.com/suhanityagirobotics)

---

*This additional laboratory project is part of my practical learning in industrial robotics and intelligent automation at VILNIUS TECH.*

---

## Media packaging

The illustrations embedded above currently use GitHub-hosted attachment URLs. The repository also contains `yaskawa-readme-media.zip`, an archive of the supporting image files. To make this project self-contained, extract that archive and upload the individual JPG files into a `media/` folder, then update the image links to use relative paths. The archive itself is not automatically expanded by GitHub.
