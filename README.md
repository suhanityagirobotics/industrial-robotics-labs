# Industrial Robotics Portfolio

Practical robotics and automation work completed during the *Robots, Intelligent Automation* course at VILNIUS TECH.

The repository brings together industrial robot operation, robot programming, offline simulation, mobile robot navigation and a robot Tic-Tac-Toe project. Some activities were completed in groups; each project page describes the available evidence and notes any limitations.

## Hands-on work

The work represented here includes ABB GoFa and Yaskawa Motoman operation and programming, RoboDK station modelling and simulation, Python-based TCP-calibration calculations, SHERPA-B mapping and mission setup, and a Yaskawa robot Tic-Tac-Toe demonstration.

**Laboratory portfolio defence: 9/10** (VILNIUS TECH).

## Projects

| Project | Platforms and tools | Evidence |
|---|---|---|
| [Industrial robot control](industrial-robot-control/README.md) | ABB GoFa, Yaskawa Motoman, RAPID, INFORM | Pendant photos, program examples and demonstrations |
| [Offline robot programming](robodk-offline-programming/README.md) | RoboDK, Yaskawa Motoman HP6, Python, NumPy | Native station, simulation, JBI export and TCP-calibration example |
| [SHERPA-B mobile robot navigation](sherpa-b-mobile-robot/README.md) | SHERPA-B, ToolSuite, MapFabric, RoadEditor, Mission Editor | Mapping, navigation-zone and mission screenshots |
| [Robot Tic-Tac-Toe](robot-tic-tac-toe/README.md) | Yaskawa Motoman, INFORM | Decision and motion job excerpts, robot demonstration |

## Skills represented

- **Industrial robotics:** ABB GoFa, Yaskawa Motoman, jogging, taught positions and robot motion
- **Robot programming:** ABB RAPID and Yaskawa INFORM
- **Offline programming:** RoboDK station setup, targets, simulation and post-processing
- **Mobile robotics:** SHERPA-B mapping, navigation zones and autonomous mission workflow
- **Programming and calculations:** Python, NumPy and basic TCP-calibration mathematics
- **Mechanical design exposure:** SolidWorks modelling during laboratory work

## Notes on evidence and limitations

Some laboratory activities were completed in groups. The project pages distinguish the files and demonstrations available in this repository from information that remains on physical robot controllers.

Some programs are excerpts or educational examples rather than complete controller-ready packages. ABB target data is shortened, the mobile-robot work documents the tool workflow rather than a ROS source-code package, and the RoboDK JBI export must be checked against the actual robot tool and work-frame settings.

The RoboDK JBI export uses Tool 9 and BASE coordinates. The example listing in the written report uses Tool 4 and USER 1; these are not presented as identical.

Always verify the robot model, tool, work frame, taught positions, speed, collision clearance and safety setup before running a program on physical equipment.

## About

**Suhani Tyagi**  
Applied Artificial Intelligence, VILNIUS TECH

[GitHub](https://github.com/suhanityagirobotics) · [LinkedIn](https://www.linkedin.com/in/suhanityagi06/)
