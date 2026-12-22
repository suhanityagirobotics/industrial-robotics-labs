# Lab 05 · Yaskawa Robot Tic-Tac-Toe

**Focus:** an industrial robot that selects a cell on a 3×3 board using rule-based logic, then moves a pen through taught points to draw its mark.

This is the most integrated robot-programming exercise in the portfolio: it combines controller variables, conditional logic, reusable jobs and physical robot motion.

## Demonstration

[Watch the Yaskawa Tic-Tac-Toe demonstration](https://github.com/user-attachments/assets/f365bfa8-9296-4619-a316-7953f1ab3f37)

The repository also includes photographs of the robot at the whiteboard and drawing a mark.

## System

- Yaskawa industrial robot arm with controller and Smart Pendant
- Yaskawa INFORM job language
- Pen holder mounted on the robot end effector
- Whiteboard with a manually updated 3×3 grid

## Board representation

The nine cells are represented by byte variables B015–B023, numbered left-to-right and top-to-bottom.

| Cell | Controller variable | Meaning |
|---:|---|---|
| 1–9 | B015–B023 | 0 = empty, 1 = human mark, 4 = robot mark |
| Selected cell | B024 | Cell number for the robot's next move |
| Line sum | B027 | Temporary sum while checking a row, column or diagonal |
| Target sum | B028 | 8 = robot win check; 2 = human threat/block check |

## Decision logic

The controller follows a simple priority strategy:

1. **Win:** check whether two robot marks and one empty cell form a line (sum = 8).
2. **Block:** if no winning move exists, check whether two human marks and one empty cell form a line (sum = 2).
3. **Choose a free cell:** centre first, then corners, then edges.

The win/block routine checks all eight possible lines: three rows, three columns and two diagonals. If the board is full, the selected-cell variable remains zero and the robot does not draw.

## INFORM job structure

| File | Role |
|---|---|
| [TTT-TURN.txt](jobs/TTT-TURN.txt) | Entry job in the repository: calls the decision job and then the motion job |
| [TTT-1.txt](jobs/TTT-1.txt) | Selects a move using win, block and fallback priority |
| [TTT-WB.txt](jobs/TTT-WB.txt) | Checks board lines and updates the selected cell |
| [TTT-MOVE.txt](jobs/TTT-MOVE.txt) | Executes the taught pen trajectory for the selected cell |

The code is intentionally split into decision and motion jobs, which makes the logic easier to inspect separately from the robot path.

## Motion implementation

The motion job first moves to the home position P000. It then uses the selected cell number to choose the corresponding group of six linear-motion points. Across nine cells, this requires 54 taught points (P001–P054). After drawing, the robot returns to its home position.

The taught coordinates are stored on the physical controller and are not included as portable position data in this repository. A new board/robot setup therefore requires the positions to be taught and validated again.

## What this demonstrates

- Structuring a robot task into multiple INFORM jobs
- Using byte variables to represent a simple game state
- Implementing rule-based decisions with conditional instructions
- Checking rows, columns and diagonals
- Connecting decision logic to position-dependent robot motion
- Executing a physical drawing task with a pen-mounted end effector

## Known limitations and next improvements

- The human's move is entered manually into the controller variables; there is no camera-based board detection.
- The strategy checks immediate wins and blocks but does not search the full game tree, so it is not guaranteed to play optimally.
- The taught positions are fixed to the laboratory board placement.
- A full reset routine is not included in the documented program.

Possible next steps are a minimax decision strategy, automatic board-state detection with a camera, and a calibration method that adapts the drawing points to a changed board position.

## Naming note

The compiled laboratory report calls the main job TTT-RUN in its description, while the repository contains TTT-TURN.txt as the entry job. This README follows the actual filename in the repository. Confirm the job name on the Smart Pendant before documenting it as the final controller name.

## Safety and execution note

The text files explain the job logic but do not include the controller's taught position data. Do not execute them on a robot without verifying all 55 taught positions, the pen TCP, the user frame, payload, speed settings and the safe working area.

## Team context

This was documented as part of the university laboratory work. The compiled report identifies the laboratory group; this page describes the project implementation and available repository evidence without claiming that every team activity was completed individually.