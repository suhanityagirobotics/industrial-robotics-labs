# Lab 02 · Ultrasonic Sensor Integration with a Yaskawa Robot

**Focus:** reading distance with an Arduino Uno and HC-SR04 ultrasonic sensor, switching a relay at a distance threshold, and using the relay contact as a general-purpose digital input to trigger a Yaskawa robot job.

## System overview

The system converts a distance measurement into a simple ON/OFF signal:

~~~text
HC-SR04 sensor → Arduino Uno → 5 V relay → Yaskawa 24 V digital input
                                                  ↓
                                      Yaskawa INFORM job
~~~ 

The relay provides electrical separation between the Arduino-side circuit and the robot-controller input circuit. This is a general-purpose trigger demonstration, not a personnel-safety system.

## Hardware

| Component | Purpose |
|---|---|
| Arduino Uno | Reads the sensor and controls the relay |
| HC-SR04 | Ultrasonic distance measurement |
| 1-channel 5 V relay module | Switches the robot input circuit |
| Breadboard and jumper wires | Prototype connections |
| Yaskawa Motoman controller | Receives the input and starts the motion job |

## Wiring

| HC-SR04 | Arduino Uno |
|---|---|
| VCC | 5 V |
| GND | GND |
| TRIG | D11 |
| ECHO | D10 |

| Relay module | Connection |
|---|---|
| VCC / GND | Arduino 5 V / GND |
| IN | Arduino D7 |
| COM / NO contacts | General-purpose Yaskawa controller input circuit |

The laboratory report identifies the robot input as IN#(1), with the relay contact wired in the controller's 24 V input circuit. Confirm the actual terminal assignment and electrical ratings on the physical controller before connecting hardware.

## Arduino implementation

The sketch is [relay.ino](relay.ino).

1. Arduino sends a 10 µs trigger pulse.
2. The HC-SR04 echo duration is measured with pulseIn().
3. Distance is calculated as duration × 0.0343 / 2 in centimetres.
4. If the measured distance is 20 cm or less, the relay turns ON.
5. If the object is farther away or no echo is received before the timeout, the relay turns OFF.
6. The loop repeats every 100 ms and prints distance readings over Serial at 9600 baud.

Key settings:

| Setting | Value |
|---|---:|
| TRIG_PIN | 11 |
| ECHO_PIN | 10 |
| RELAY_PIN | 7 |
| DISTANCE_CM | 20 cm |
| RELAY_ACTIVE_LOW | false |

## Yaskawa robot-side job

The repository includes [SENSOR_TRIGGER_job_excerpt.txt](robot-side/SENSOR_TRIGGER_job_excerpt.txt), a reference excerpt transcribed from the robot program shown in the laboratory report. It is not a complete controller upload package.

The job waits for IN#(1) to turn ON, moves from waiting position P001 to working position P002, pauses for one second, returns to P001, waits for the input to turn OFF, and repeats.

P001 and P002 are taught positions stored on the controller. They are not universal coordinates and must be retaught/verified for the actual cell. The excerpt does not contain the controller's position data or complete job metadata.

## Evidence

- [Components](components.jpeg)
- [Arduino pin connections](arduino-pins.jpeg)
- [Sensor wiring](sensor-wiring.jpeg)
- [Complete setup](full-setup.jpeg)
- [Hand detection test](hand-test.jpeg)
- [Demonstration video](https://github.com/user-attachments/assets/2f8f2e07-3dcf-4e49-aadc-cd42524b0de7)

## Results documented in the laboratory

The report states that the sensor readings appeared in the Serial Monitor, the relay switched when an object came within the 20 cm threshold, and the Yaskawa controller received the signal and started the programmed motion.

## Engineering considerations and limitations

- A single threshold can cause rapid ON/OFF switching when the measured distance fluctuates near 20 cm. The report proposes hysteresis (for example, ON below 18 cm and OFF above 22 cm) or averaging measurements as improvements.
- The relay carries only a binary state; it does not transmit the measured distance to the robot.
- The sketch uses a configurable active-low setting because relay modules differ.
- The controller-side job depends on the correct input mapping and taught positions.

## Safety

The relay must only switch a suitable general-purpose input. Do not connect this prototype to an emergency stop, safety fence or other safety-rated circuit. Validate the wiring and program under the laboratory's safety procedure, with the robot in a controlled area and at a reduced test speed.

## Source

Based on the external-sensor integration section of the compiled *Robots, Intelligent Automation* laboratory report (Lab 02, report pages 16–23).