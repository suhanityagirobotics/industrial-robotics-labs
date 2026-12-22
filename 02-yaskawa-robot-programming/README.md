# Lab 05 – Yaskawa Robot Tic-Tac-Toe

For this lab, our group programmed a Yaskawa robot to play Tic-Tac-Toe on a whiteboard. The robot keeps the board state in controller variables, chooses a cell and uses a pen attached to the robot to draw its mark.

## My hands-on contribution

I worked on the Yaskawa Tic-Tac-Toe programming, including the board-state variables, win/block checks, move-selection logic and robot drawing sequence. I used the laboratory instructions and guidance where needed; the programming and practical robot work were primarily completed by me. The human move is entered manually, and the documented strategy is not an exhaustive optimal-play algorithm.

[Watch the robot demonstration](https://github.com/user-attachments/assets/f365bfa8-9296-4619-a316-7953f1ab3f37)

## Hardware and setup

- Yaskawa industrial robot with Smart Pendant
- Pen holder attached to the robot
- Whiteboard with a 3×3 grid

The human player's move is entered into the robot's variables manually. The robot does not use a camera to read the board.

## How the board is stored

The nine cells are represented by byte variables B015–B023, numbered from left to right and top to bottom.

- `0` means an empty cell.
- `1` means the human player's mark.
- `4` means the robot's mark.
- B024 stores the cell selected for the robot's next move.
- B027 is used to add the values in a row, column or diagonal.
- B028 stores the sum the program is checking for.

## How the robot chooses a move

The program follows three steps:

1. It checks whether the robot can win by completing a line (sum = 8).
2. If there is no winning move, it checks whether it needs to block the human player (sum = 2).
3. If neither condition applies, it chooses the centre, then a corner, then an edge.

The win/block routine checks the three rows, three columns and two diagonals.

## INFORM jobs

| File | Purpose |
|---|---|
| [TTT-TURN.txt](jobs/TTT-TURN.txt) | Calls the decision job and then the motion job |
| [TTT-1.txt](jobs/TTT-1.txt) | Chooses the robot's move |
| [TTT-WB.txt](jobs/TTT-WB.txt) | Checks the board lines for a win or block |
| [TTT-MOVE.txt](jobs/TTT-MOVE.txt) | Moves the robot and draws the mark |

The motion job uses six taught points for each cell, or 54 points in total, plus P000 as the home position. These positions are stored on the robot controller and are not included in the repository.

## What could be improved

The current strategy only checks for an immediate win or block. It does not search all possible future moves, so it is not guaranteed to play optimally. A next version could use minimax and a camera to detect the human player's move automatically.

## Notes

The report refers to the main job as TTT-RUN in one section, while the entry file in this repository is named TTT-TURN.txt. The actual job name should be checked on the Smart Pendant.

The text files explain the logic but are not a complete robot setup. The taught positions, pen TCP and work frame must be checked on the actual robot before any execution.

*Based on Lab 05 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
