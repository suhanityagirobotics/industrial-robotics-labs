# Lab 02 – Ultrasonic Sensor Integration with a Yaskawa Robot

In this lab, our group used an Arduino Uno and an HC-SR04 ultrasonic sensor to trigger a Yaskawa robot through a relay.

The Arduino measures the distance to an object. When the measured distance is 20 cm or less, it switches on a 5 V relay. The relay contacts are connected to a general-purpose 24 V digital input on the robot controller.

## Hardware

- Arduino Uno
- HC-SR04 ultrasonic sensor
- 1-channel 5 V relay module
- Breadboard and jumper wires
- Yaskawa Motoman robot and controller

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
| COM / NO | General-purpose robot controller input circuit |

The report identifies the robot input as IN#(1). Check the controller's actual terminal assignment and electrical ratings before making the connection.

## How it works

1. The Arduino sends a 10 µs pulse to the sensor.
2. It measures the echo duration using `pulseIn()`.
3. It converts the duration into distance in centimetres.
4. At 20 cm or closer, the relay turns on. Otherwise, it turns off.
5. The Arduino repeats the reading every 100 ms and prints the distance to the Serial Monitor at 9600 baud.

The Arduino sketch is [relay.ino](relay.ino).

## Robot-side program

[SENSOR_TRIGGER_job_excerpt.txt](robot-side/SENSOR_TRIGGER_job_excerpt.txt) contains a short reference excerpt transcribed from the lab report. It waits for IN#(1), moves between P001 and P002, pauses for one second and returns to the waiting position.

This is an excerpt, not a complete controller job. P001 and P002 are taught positions saved on the robot controller and are not included in this repository.

## Photos and video

- [Components](components.jpeg)
- [Arduino pin connections](arduino-pins.jpeg)
- [Sensor wiring](sensor-wiring.jpeg)
- [Complete setup](full-setup.jpeg)
- [Hand detection test](hand-test.jpeg)
- [Demonstration video](https://github.com/user-attachments/assets/2f8f2e07-3dcf-4e49-aadc-cd42524b0de7)

## Result and limitations

The lab report records that the sensor readings appeared in the Serial Monitor, the relay switched at the 20 cm threshold and the robot responded to the input.

One limitation is that the relay sends only an ON/OFF signal; it does not send the measured distance to the controller. Readings close to the threshold may also cause repeated switching. Hysteresis or averaging could help with that.

The relay must only be connected to a suitable general-purpose input. It must not be used for an emergency stop, safety fence or another safety-rated function.

*Based on Lab 02 of the VILNIUS TECH Robots, Intelligent Automation laboratory report.*
