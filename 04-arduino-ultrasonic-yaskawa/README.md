# Ultrasonic Sensor + Relay Trigger for a Yaskawa Robot

An Arduino Uno reads an HC-SR04 ultrasonic distance sensor and switches a 5V relay when an object comes closer than a set distance. The relay is wired to a digital input of the Yaskawa robot controller, so putting a hand near the sensor makes the robot start its movement.

## Demo Video
https://github.com/user-attachments/assets/2f8f2e07-3dcf-4e49-aadc-cd42524b0de7



## How It Works

1. The Arduino sends a 10 µs pulse on the sensor's TRIG pin.
2. The sensor returns an echo pulse. Its length is measured with `pulseIn()` and converted to centimetres (speed of sound 0.0343 cm/µs, divided by 2 for the round trip).
3. If the distance is **20 cm or less**, the relay switches ON. If it is farther, or no echo is received, the relay switches OFF.
4. The relay contacts close a digital input on the robot controller, and the robot program starts its movement.
5. This repeats every 100 ms, and the distance is printed to the Serial Monitor at 9600 baud.

## Hardware

| Part | Notes |
|------|-------|
| Arduino Uno | Powered and programmed over USB from a laptop |
| HC-SR04 ultrasonic sensor | 5V, TRIG and ECHO pins |
| 1-channel 5V relay module | Switches the robot input |
| Breadboard and jumper wires | |
| Yaskawa robot and controller | Receives the relay signal on a digital input |

## Wiring

| HC-SR04 | Arduino Uno |
|---------|-------------|
| VCC | 5V |
| GND | GND |
| TRIG | D11 |
| ECHO | D10 |

| Relay module | Connected to |
|--------------|--------------|
| VCC | Arduino 5V |
| GND | Arduino GND |
| IN | Arduino D7 |
| COM / NO contacts | Robot controller digital input (input no. X) |

## Settings in the Code

| Setting | Value | Meaning |
|---------|-------|---------|
| `TRIG_PIN` | 11 | Sensor trigger pin |
| `ECHO_PIN` | 10 | Sensor echo pin |
| `RELAY_PIN` | 7 | Relay signal pin |
| `DISTANCE_CM` | 20 | Relay switches ON at or below this distance |
| `RELAY_ACTIVE_LOW` | false | Set to `true` if the relay turns ON with a LOW signal |

## Robot Side

When the relay closes, the robot input turns ON and the robot program runs its movement. (Describe the robot program here: which input it reads and what motion it performs.)

## Photos

**Components before assembly** (the final setup uses the 1-channel relay)

![Components](components.jpeg)

**Sensor wires on the Arduino (pins 11 and 10)**

![Arduino pins](arduino-pins.jpeg)

**HC-SR04 sensor wiring (VCC, Trig, Echo, GND)**

![Sensor wiring](sensor-wiring.jpeg)

**Complete setup connected to the robot I/O**

![Full setup](full-setup.jpeg)

**Testing with a hand near the sensor**

![Hand test](hand-test.jpeg)

## Safety Notes

- The relay is used only as a switch contact for a general-purpose digital input. Do not connect it to safety circuits such as the E-stop or safety fence.
- Any object within range triggers the robot, so keep clear of its working area while testing and start at low speed.

## Files

- `ultrasonic_relay/ultrasonic_relay.ino` – Arduino sketch
- `components.jpeg`, `arduino-pins.jpeg`, `sensor-wiring.jpeg`, `full-setup.jpeg`, `hand-test.jpeg` – photos
- `demo.mp4` – demo video

## Author

Suhani
