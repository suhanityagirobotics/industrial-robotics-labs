# Suhani Tyagi | Industrial Robotics & Intelligent Automation

**Applied Artificial Intelligence student at VILNIUS TECH**  
Practical portfolio covering industrial robot programming, offline simulation, embedded sensing, mobile robot navigation and robot-based decision logic.

This repository documents university laboratory projects and the engineering work behind them. It is organised for reviewers who want to understand the problem, the system, the implementation, the evidence and the limitations—not just browse a collection of screenshots.

## Start here

| Project | Engineering focus | Evidence in this repository |
|---|---|---|
| [01 · Industrial robot control](lab-01-industrial-robot-control/README.md) | ABB GoFa, Yaskawa Motoman, RAPID, INFORM, motion control, pick and place | Robot programs, pendant photographs and lab documentation |
| [02 · External sensor integration](04-arduino-ultrasonic-yaskawa/README.md) | Arduino Uno, HC-SR04, relay interface, Yaskawa digital input | Arduino sketch, wiring/setup photographs and robot-side job |
| [03 · Offline programming and cell preparation](03-Robodk-Yaskawa/README.md) | RoboDK, tool centre point (TCP), user frames, simulation, JBI export | Generated Yaskawa job and RoboDK screenshot; native station file still to be added |
| [04 · SHERPA-B mobile robot](lab-04-sherpa-b/README.md) | LiDAR mapping, map preparation, navigation zones and autonomous missions | Laboratory workflow and report-based documentation; standalone evidence files still to be added |
| [05 · Robot Tic-Tac-Toe](02-yaskawa-robot-programming/README.md) | INFORM job structure, rule-based decisions and pen trajectory execution | Four job files, photographs and demonstration video |

## Technical areas demonstrated

- **Industrial robot programming:** ABB RAPID and Yaskawa INFORM; joint, linear and circular motion; taught positions; loops; timers; gripper routines.
- **Offline programming:** RoboDK station setup, robot/tool/workpiece frames, TCP calibration, simulation and Yaskawa JBI generation.
- **Embedded sensing:** Arduino Uno, HC-SR04 ultrasonic ranging, relay switching and a 24 V robot-controller digital input.
- **Mobile robotics:** SHERPA-B Follow-me mapping, MapFabric map processing, RoadEditor navigation zones and Mission Editor routes.
- **Robot task logic:** board-state variables, win/block checks, conditional logic, subroutines and cell-specific robot motion.
- **Supporting tools:** Python and NumPy for a numerical TCP-calibration demonstration; SolidWorks was used during the robotic-cell laboratory for tool/part modelling.

## How to review a project

Each project README is intended to answer five practical questions:

1. **Problem:** What was the robot or system required to do?
2. **System:** Which robot, controller, sensors, tools and software were used?
3. **Implementation:** Which programs, motion instructions or workflows were developed?
4. **Verification:** What was tested on the simulator or physical equipment, and what evidence is available?
5. **Limitations:** Which controller-specific settings, taught positions or external assets are not included?

## Project scope and reproducibility

These projects were completed in a university laboratory context; some activities were team exercises. The project pages distinguish the documented group task from the files currently available in this repository. They should not be interpreted as production-certified automation systems.

Robot programs are **reference material, not ready-to-run deployment packages**. Before any physical execution, a qualified operator must verify the robot model, controller version, tool data, work frame, taught positions, payload, speed limits, workspace and safeguarding. The Tic-Tac-Toe taught positions and some laboratory controller settings are stored on the physical controller and are not represented as portable files here.

## Repository roadmap

The next documentation improvements are to add the native RoboDK station and simulation export, upload the five SHERPA-B task images, extract the additional ABB/Yaskawa media from the supplied archives, and record any controller-specific files that can be shared safely.

## Author

**Suhani Tyagi**  
Applied Artificial Intelligence · VILNIUS TECH  
[GitHub profile](https://github.com/suhanityagirobotics) · [LinkedIn](https://www.linkedin.com/in/suhanityagi06/)

---
*Built as an evidence-led engineering portfolio: clear implementation, honest limitations and reproducible project documentation.*