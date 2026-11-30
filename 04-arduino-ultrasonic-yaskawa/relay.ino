// Ultrasonic sensor (HC-SR04) + 1-channel 5V relay
// Relay switches ON when an object is closer than DISTANCE_CM.

// ---- Pins ----
const int TRIG_PIN  = 11;
const int ECHO_PIN  = 10;
const int RELAY_PIN = 7;   // change to the pin your relay's IN/S wire is on

// ---- Settings ----
const int  DISTANCE_CM      = 20;    // trigger distance in cm
const bool RELAY_ACTIVE_LOW = false; // set true if your relay clicks ON with LOW

void relayOn()  { digitalWrite(RELAY_PIN, RELAY_ACTIVE_LOW ? LOW  : HIGH); }
void relayOff() { digitalWrite(RELAY_PIN, RELAY_ACTIVE_LOW ? HIGH : LOW);  }

long readDistanceCm() {
  // Send a 10 µs pulse on TRIG
  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(2);
  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG_PIN, LOW);

  // Measure echo time (timeout 30 ms ≈ 5 m)
  long duration = pulseIn(ECHO_PIN, HIGH, 30000);
  if (duration == 0) return -1;      // no echo / out of range
  return duration * 0.0343 / 2;      // speed of sound: 0.0343 cm/µs
}

void setup() {
  Serial.begin(9600);
  pinMode(TRIG_PIN, OUTPUT);
  pinMode(ECHO_PIN, INPUT);
  pinMode(RELAY_PIN, OUTPUT);
  relayOff();
}

void loop() {
  long distance = readDistanceCm();

  if (distance < 0) {
    Serial.println("Out of range");
    relayOff();
  } else {
    Serial.print("Distance: ");
    Serial.print(distance);
    Serial.println(" cm");

    if (distance <= DISTANCE_CM) {
      relayOn();
    } else {
      relayOff();
    }
  }
  delay(100);
}
