# Industrial Robotics Lab Work

Hi, I'm Suhani, an Applied Artificial Intelligence student at VILNIUS TECH.

This repository contains practical work from my *Robots, Intelligent Automation* course. The projects cover ABB and Yaskawa robot programming, an Arduino sensor connected to a robot controller, offline programming in RoboDK, mobile robot navigation and a robot that plays Tic-Tac-Toe.

Some of the laboratory work was completed in a group. I've kept the project descriptions factual and noted where the files are examples or where controller-specific data is not included.

## Projects

### Lab 01 – Industrial robot control
Worked with an ABB GoFa CRB 15000 and a Yaskawa Motoman robot. The exercises included jogging, teaching positions, changing motion speeds, writing RAPID and INFORM programs, and testing robot movements.

- [Lab overview](lab-01-industrial-robot-control/README.md)
- [ABB GoFa programs and photos](labs/lab-01-abb-gofa-robot-programming/README.md)
- [Yaskawa jogging and trajectory work](yaskawa-motoman-control/README.md)

### Lab 02 – Ultrasonic sensor and Yaskawa robot
An Arduino Uno reads an HC-SR04 sensor and switches a relay when an object is within the set distance. The relay is connected to a general-purpose input on the Yaskawa controller.

[Project details, sketch and wiring photos](04-arduino-ultrasonic-yaskawa/README.md)

### Lab 03 – Offline programming with RoboDK
Created and simulated a drawing path in RoboDK, then exported a Yaskawa INFORM job. The repository has the exported JBI file and a small Python example that demonstrates the TCP calibration calculation using synthetic data.

[Project details and files](03-Robodk-Yaskawa/README.md)

### Lab 04 – SHERPA-B mobile robot
Worked through the mobile robot setup: recording the lab with Follow-me, preparing the map in MapFabric, setting navigation areas in RoadEditor and building a mission in Mission Editor.

[Project notes](lab-04-sherpa-b/README.md)

### Lab 05 – Robot Tic-Tac-Toe
Programmed a Yaskawa robot to choose a cell on a 3×3 board and draw its mark with a pen. The decision logic checks for a winning move, blocks the opponent where possible and otherwise follows a fixed cell priority.

[Programs, explanation and video](02-yaskawa-robot-programming/README.md)

## Tools and topics

- ABB RAPID and Yaskawa INFORM
- Industrial robot jogging, taught positions and motion instructions
- RoboDK offline programming
- Arduino Uno and HC-SR04 ultrasonic sensor
- Relay switching and digital I/O
- SHERPA-B mapping and autonomous missions
- Python and NumPy for a TCP calibration example
- SolidWorks for tool and part modelling during the lab

## Notes about the files

Some robot positions and settings are stored on the physical controllers and are not included here. A few programs are therefore useful for reading and understanding, but are not complete files that can be loaded directly onto a robot.

The RoboDK JBI export in this repository uses Tool 9 and BASE coordinates. The example listing in the written report uses Tool 4 and USER 1. I have kept that difference visible in the Lab 03 notes rather than implying the two files are identical.

Always check the robot model, tool, work frame, taught positions, speed and safety setup before running a program on physical equipment.

## About

**Suhani Tyagi**  
Applied Artificial Intelligence, VILNIUS TECH

[GitHub](https://github.com/suhanityagirobotics) · [LinkedIn](https://www.linkedin.com/in/suhanityagi06/)
