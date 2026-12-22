# Lab 04 · SHERPA-B Mobile Robot Navigation

**Focus:** preparing a mobile robot for autonomous navigation by recording a LiDAR map, cleaning the map, defining permitted routes and programming a multi-stop mission.

This page documents the five-task workflow from the VILNIUS TECH *Robots, Intelligent Automation* laboratory report. The current repository addition is documentation-first: the compiled report contains the photographs, but the original standalone map, mission and image assets have not yet been uploaded.

## System overview

The SHERPA-B was operated through ToolSuite and configured for Follow-me and Autonomous operation. Its LiDAR data was used to build a map of the laboratory and support localisation.

## Workflow

| Stage | Tool / mode | Work performed | Output / purpose |
|---|---|---|---|
| 1. Record the environment | Follow-me | Connected to the robot over Wi-Fi, unlocked the wheels and walked the robot around the laboratory | Odometry/LiDAR recording (Log.odo) |
| 2. Build and clean the map | MapFabric | Replayed the log, aligned the map and removed dynamic objects such as chairs, tables and people | map.geo for localisation and map.txt for RoadEditor |
| 3. Define the navigation area | RoadEditor | Drew the movement zone and behaviour zones; added named destination points and the initial localisation point | Navigation circuit uploaded to the robot |
| 4. Program the route | Mission Editor | Built a mission with an execution block, an error-handling block and a repeat section | Mission sequence through the named destinations |
| 5. Validate autonomy | Autonomous mode | Updated the robot, localised against the map and ran the mission | Robot traversed the route and parked |

## Mission sequence

The documented route visits first, then second and third twice, continues to fourth, moves 0.5 m backwards, visits fifth and finishes in the parking zone. The mission includes an error branch that places the robot in an error state if a mission step fails.

## What was observed

According to the laboratory report, the robot traversed the destinations in the intended order, remained within the movement zone, avoided obstacles and parked at the end of the mission.

The workflow demonstrates how map quality, localisation, route boundaries and mission logic depend on one another: a poor map undermines localisation, and an unclear movement zone can undermine safe autonomous routing.

## Evidence to add

The report includes one image for each task. Upload the original images (or clear crops exported from the report) into media/ and use the following names:

- 01-follow-me-recording.jpg
- 02-mapfabric-map-cleaning.jpg
- 03-roadeditor-navigation-zones.jpg
- 04-mission-editor-route.jpg
- 05-autonomous-mission-run.jpg

Also add the original Log.odo, map.geo, map.txt or mission export only if they are available and permitted to share. Do not invent or recreate proprietary ToolSuite project files.

## Tools and concepts

- SHERPA-B mobile robot
- LiDAR-based environment recording and localisation
- ToolSuite
- MapFabric
- RoadEditor
- Mission Editor
- Autonomous mission execution and error handling

## Scope and limitations

This is a documented university laboratory exercise, not a general-purpose navigation stack. The report does not include ROS packages or a portable source-code implementation. The standalone map and mission files are not currently present in this repository.

## Team / authorship

The work is documented in the group's compiled laboratory report. Add individual contribution details only where they can be accurately confirmed by the team.

## References

The source for this page is the SHERPA-B section of the compiled *Robots, Intelligent Automation* laboratory report (Lab 04, report pages 32–37).