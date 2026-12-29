# 📡 Ultrasonic Radar – Real-Time Distance Monitor

An Arduino and ultrasonic sensor measure the distance to an object. A Processing app shows it live, and a buzzer alerts you when the object is too close.

![Demo](media/demo.gif)

[▶ Watch the demo video](media/demo.mp4)

## ✨ Features
- 📏 Live distance reading in centimetres
- 📊 Smoothed level bar (0–100 cm)
- 🟢🟠🔴 Green at 50 cm or more, orange from 20 to 50 cm, red below 20 cm
- 🔔 Buzzer and on-screen warning below 20 cm
- ❔ Shows “No Object” when no echo is received

## 🧰 Hardware
- Arduino board (e.g. Uno)
- Ultrasonic sensor (e.g. HC-SR04)
- Active buzzer
- Jumper wires and USB cable

## 🔌 Wiring
| Component | Pin | Arduino |
|---|---|---|
| Sensor | VCC | 5V |
| Sensor | GND | GND |
| Sensor | TRIG | D9 |
| Sensor | ECHO | D10 |
| Buzzer | + | D8 |
| Buzzer | − | GND |

## 🚀 Getting Started
1. Open `radar_4/radar_4.ino` in the Arduino IDE, select your board and port, then upload.
2. **Close the Arduino Serial Monitor**, so the port is free.
3. Open `radar4processing/radar4processing.pde` in Processing and click **Run**.
4. If no readings appear, check the port list in the Processing console and change the index in `Serial.list()[0]`.

## ⚙️ How It Works
The sensor sends an ultrasonic pulse and times the echo. Distance = time (µs) × 0.0343 / 2. The Arduino sends each reading over serial at 9600 baud (-1 means no echo), and Processing draws it.

## 📁 Project Structure
```
├── radar_4/radar_4.ino
├── radar4processing/radar4processing.pde
├── media/ (demo.gif, demo.mp4)
├── LICENSE
└── README.md
```

## 🔮 Future Improvements
- Add a servo motor for a sweeping radar display
- Select the serial port automatically
- Log readings to a file

## 👤 Author
**Kavin RK** · [LinkedIn](https://www.linkedin.com/in/kavin-rk-748591423)

## 📄 License
MIT
