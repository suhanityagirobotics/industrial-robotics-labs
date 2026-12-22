# Lab 04 – SHERPA-B Mobile Robot

This lab was about preparing a SHERPA-B mobile robot to navigate around the laboratory. We used the robot's LiDAR data to build a map, set the areas where it could travel and create a mission with several destinations.

## 1. Recording the laboratory

We connected to the robot over Wi-Fi, opened ToolSuite and used Follow-me mode. One person walked around the laboratory while the robot followed and recorded the environment. The recording was saved as `Log.odo`.

## 2. Preparing the map in MapFabric

We replayed the log in MapFabric, aligned the map and removed objects that could move, such as chairs, tables and people. The report says that the process produced `map.geo` for localisation and `map.txt` for RoadEditor.

## 3. Setting up RoadEditor

We drew the movement area and behaviour zones, then added destination points. The initial point was used when the robot localised itself on the map. The updated circuit was sent to the robot.

## 4. Creating the mission

In Mission Editor, we made a route that visits `first`, then `second` and `third` twice, continues to `fourth`, moves backwards by 0.5 m, visits `fifth` and then parks.

The mission also has an error block. According to the report, this changes the robot to an error state if a mission step fails.

## 5. Running the mission

We updated the robot, switched it to Autonomous mode, localised it on the map and started the mission. The report records that the robot visited the points in order, stayed within the movement zone, avoided obstacles and parked at the end.

## Files and photos

The written report includes screenshots of all five tasks. The individual image files and the original map/mission files have not yet been added to this folder.

If the original files are available and can be shared, they can be added here:

## Photos

### 1. Recording the laboratory
![SHERPA-B Follow-me recording](media/01-follow-me-recording.jpg)

### 2. Preparing the map
![MapFabric map cleaning](media/02-mapfabric-map-cleaning.jpg)

### 3. Setting navigation zones
![RoadEditor navigation zones](media/03-roadeditor-navigation-zones.jpg)

### 4. Creating the mission
![Mission Editor route](media/04-mission-editor-route.jpg)

### 5. Autonomous operation
![SHERPA-B autonomous mission](media/05-autonomous-mission-run.jpg)`

The report does not include a ROS package or a separate source-code implementation for this work.

*Based on Lab 04 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
