# Lab 02 – Ultrasonic Sensor Integration with a Yaskawa Robot

In this lab, our group connected an Arduino Uno and an HC-SR04 ultrasonic sensor to a Yaskawa robot through a 5 V relay module. The Arduino measured the distance to an object and used the relay to switch a general-purpose digital input on the robot controller.

## My hands-on contribution

I assembled and wired the Arduino Uno, HC-SR04 ultrasonic sensor and relay circuit, wrote and tested the Arduino sketch, and connected the relay output to the Yaskawa controller's general-purpose input for the demonstration. I used the laboratory instructions and guidance where needed; the practical wiring and coding were primarily completed by me.

## Hardware

- Arduino Uno
- HC-SR04 ultrasonic distance sensor
- 1-channel 5 V relay module
- Breadboard and jumper wires
- Yaskawa Motoman robot and controller

### Components

![Arduino Uno, ultrasonic sensor and relay components](components.jpeg)

## Wiring

The HC-SR04 was connected to the Arduino as follows:

| HC-SR04 | Arduino Uno |
|---|---|
| VCC | 5 V |
| GND | GND |
| TRIG | D11 |
| ECHO | D10 |

The relay module used Arduino D7 as its signal pin. Its contacts were connected to a general-purpose robot controller input circuit.

![Arduino pin connections](arduino-pins.jpeg)

![Ultrasonic sensor and relay wiring](sensor-wiring.jpeg)

The report identifies the robot input as IN#(1). Check the controller's actual terminal assignment and electrical ratings before making this connection.

## How the system works

1. The Arduino sends a 10 µs trigger pulse to the HC-SR04.
2. It measures the echo duration using `pulseIn()`.
3. It converts the duration into distance in centimetres using the speed-of-sound calculation.
4. If the measured distance is 20 cm or less, the relay turns on; otherwise, it turns off.
5. The Arduino repeats the reading every 100 ms and prints the distance to the Serial Monitor at 9600 baud.

The Arduino code is available in [relay.ino](relay.ino).

## Complete setup and test

![Complete Arduino, sensor, relay and robot setup](full-setup.jpeg)

![Hand detection test with the ultrasonic sensor](hand-test.jpeg)

## Robot-side program

[SENSOR_TRIGGER_job_excerpt.txt](robot-side/SENSOR_TRIGGER_job_excerpt.txt) contains a short reference excerpt transcribed from the lab report. It waits for IN#(1), moves between P001 and P002, pauses for one second and returns to the waiting position.

This is an excerpt, not a complete controller job. P001 and P002 are taught positions saved on the physical robot controller and are not included in this repository.

## Demonstration video

[Watch the Arduino ultrasonic sensor and Yaskawa robot demonstration](https://github.com/user-attachments/assets/2f8f2e07-3dcf-4e49-aadc-cd42524b0de7)

## Result and limitations

The lab report records that the sensor readings appeared in the Serial Monitor, the relay switched at the 20 cm threshold and the robot responded to the input.

The relay sends only an ON/OFF signal; it does not transmit the measured distance to the controller. Readings close to the threshold may also cause repeated switching. Averaging or hysteresis could help reduce rapid switching.

**Safety note:** The relay is connected to a general-purpose input only. It must never be used as an emergency stop, safety fence input or any other safety-rated function.

*Based on Lab 02 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
