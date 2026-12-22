# Industrial Robotics Lab Work

Hi, I'm Suhani, an Applied Artificial Intelligence student at VILNIUS TECH.

This repository documents practical work from my *Robots, Intelligent Automation* course. It brings together industrial robot operation, robot programming, sensor integration, offline simulation, mobile robot navigation and a robot Tic-Tac-Toe project.

The work includes group laboratory activities. Project pages describe the available evidence and identify where controller-specific data, complete source files or independent validation are not included.

## My hands-on contribution

I personally carried out the practical work across these laboratories, including ABB and Yaskawa robot operation and programming, Arduino sensor wiring and coding, RoboDK station modelling and simulation, the Python TCP-calibration example, SHERPA-B mapping and mission setup, and the Yaskawa Tic-Tac-Toe program. I used the laboratory brief, technical references and guidance where needed, but the hands-on implementation and learning were primarily my own. The repository notes where work was completed in a group and where files or controller data are incomplete.

**Laboratory portfolio defence: 9/10** (VILNIUS TECH).

## Projects at a glance

| Lab | Project | Platforms and tools | Evidence |
|---|---|---|---|
| 01 | Industrial robot control | ABB GoFa, Yaskawa Motoman, RAPID, INFORM | Pendant photos, program examples and video demonstrations |
| 02 | Ultrasonic sensor integration | Arduino Uno, HC-SR04, relay, Yaskawa controller I/O | Arduino sketch, wiring photos, robot-side job excerpt and demo video |
| 03 | Offline robot programming | RoboDK, Yaskawa Motoman HP6, Python, NumPy | Native station, simulation, JBI export and TCP-calibration example |
| 04 | Mobile robot navigation | SHERPA-B, ToolSuite, MapFabric, RoadEditor, Mission Editor | Mapping, navigation-zone and mission screenshots |
| 05 | Robot Tic-Tac-Toe | Yaskawa Motoman, INFORM | Decision and motion job excerpts, robot demonstration |

## Project details

### Lab 01 – Industrial robot control

Worked with an ABB GoFa CRB 15000 and a Yaskawa Motoman robot. Exercises included jogging, teaching positions, changing motion speeds, writing RAPID and INFORM program examples, and testing robot movements.

[Open Lab 01 documentation – ABB GoFa and Yaskawa Motoman](lab-01-industrial-robot-control/README.md)

### Lab 02 – Ultrasonic sensor and Yaskawa robot

An Arduino Uno reads an HC-SR04 sensor and switches a relay when an object is within the set distance. The relay is connected to a general-purpose input on the Yaskawa controller.

[Open Lab 02 documentation, sketch and wiring photos](04-arduino-ultrasonic-yaskawa/README.md)

### Lab 03 – Offline programming with RoboDK

Created and simulated a drawing path in RoboDK, then exported a Yaskawa INFORM job. The repository includes the native station, exported JBI file and a Python example demonstrating TCP calibration calculations with synthetic data.

[Open Lab 03 documentation and files](03-Robodk-Yaskawa/README.md)

### Lab 04 – SHERPA-B mobile robot

Worked through a mobile robot workflow: recording the laboratory with Follow-me, preparing a map in MapFabric, setting navigation areas in RoadEditor and building a mission in Mission Editor.

[Open Lab 04 documentation and photos](lab-04-sherpa-b/README.md)

### Lab 05 – Robot Tic-Tac-Toe

Programmed a Yaskawa robot to choose a cell on a 3×3 board and draw its mark with a pen. The documented decision logic checks for an immediate winning move, blocks an opponent where possible and otherwise follows a fixed cell priority.

[Open Lab 05 programs, explanation and video](02-yaskawa-robot-programming/README.md)

## Skills and tools represented

- **Industrial robotics:** ABB GoFa, Yaskawa Motoman, jogging, taught positions and robot motion
- **Robot programming:** ABB RAPID and Yaskawa INFORM
- **Offline programming:** RoboDK station setup, targets, simulation and post-processing
- **Embedded hardware:** Arduino Uno, HC-SR04 ultrasonic sensor, relay switching and digital I/O
- **Mobile robotics:** SHERPA-B mapping, navigation zones and autonomous mission workflow
- **Programming and calculations:** Python, NumPy and basic TCP-calibration mathematics
- **Mechanical design exposure:** SolidWorks modelling during laboratory work

## Notes on evidence and limitations

Some laboratory activities were completed in groups. The project pages distinguish the files and demonstrations available in this repository from information that remains on the physical robot controllers.

Some programs are excerpts or educational examples rather than complete controller-ready packages. For example, ABB target data is shortened, the Lab 02 robot-side job depends on taught controller positions, and the RoboDK JBI export must be checked against the actual robot tool and work-frame settings.

The RoboDK JBI export in this repository uses Tool 9 and BASE coordinates. The example listing in the written report uses Tool 4 and USER 1. That difference is noted rather than presenting the two files as identical.

Always verify the robot model, tool, work frame, taught positions, speed, collision clearance and safety setup before running a program on physical equipment.

## About

**Suhani Tyagi**  
Applied Artificial Intelligence, VILNIUS TECH

[GitHub](https://github.com/suhanityagirobotics) · [LinkedIn](https://www.linkedin.com/in/suhanityagi06/)
