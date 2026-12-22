# Lab 01 · Industrial Robot Control

**Focus:** operating and programming two industrial robot platforms—an ABB GoFa collaborative robot and a Yaskawa Motoman industrial robot.

This laboratory introduced pendant operation, safety controls, coordinate systems, taught positions, motion programming, speed changes, repeated execution and object manipulation.

## Part A · ABB GoFa CRB 15000

[Open the ABB GoFa project documentation](../labs/lab-01-abb-gofa-robot-programming/README.md)

The ABB work used RAPID on the OmniCore controller. The documented exercises include jogging, target teaching, speed comparison, a WHILE TRUE loop, a five-iteration FOR loop, gripper operation, triangle/square trajectories and a cube pick-and-place cycle.

**Available files:** speed_demo.mod, infinite_loop.mod, pick_and_place.mod, setup/pendant photographs and an original media archive.

**Important limitation:** some RAPID target configuration values are abbreviated in the report, and the gripper procedures AOpenGripper / ACloseGripper are external dependencies. Treat the listings as learning/reference files, not controller-ready programs.

## Part B · Yaskawa Motoman

[Open the Yaskawa Motoman control documentation](../yaskawa-motoman-control/README.md)

The Yaskawa work used the programming pendant and INFORM. It covers jogging in joint/world/tool/user coordinates, position variables, initial motion tests and a pen-drawn trajectory combining straight segments and a quarter-circle arc.

**Available evidence:** trajectory job documentation, photographs and links to demonstration videos. Some media is referenced through GitHub attachments or an archive rather than as individually named repository files.

## Engineering concepts

| Concept | Where it appears |
|---|---|
| Joint and Cartesian jogging | ABB and Yaskawa pendant exercises |
| Position teaching | ABB robtarget; Yaskawa P position variables |
| Motion types | MoveJ / MOVJ, plus linear and circular path instructions |
| Speed and path blending | ABB speed/zone data and Yaskawa speed settings |
| Program flow | Loops, waits/timers and reusable procedures |
| Manipulation | ABB gripper test and cube pick-and-place |
| Trajectory drawing | Yaskawa pen path with straight and circular segments |

## Team context

The compiled laboratory report lists Hanae Belahsen, Mithil Vaishnav, Reese Larrauri and Suhani Tyagi as the group members. The linked project pages describe the documented laboratory work and available files; they do not assign exclusive authorship of every group activity.

## Review checklist

- [x] ABB RAPID examples and pendant evidence
- [x] Yaskawa INFORM trajectory explanation and evidence
- [ ] Extract the additional media archives into individually named image/video files
- [ ] Add a concise comparison of ABB RAPID and Yaskawa INFORM using specific examples from the programs