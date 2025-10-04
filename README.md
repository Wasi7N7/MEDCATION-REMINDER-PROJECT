# Medication Reminder App & Dispenser (MRA)

**Developer:** Wasi  
**Category:** Health-Tech | IoT | Assistive Technology  

---

## Overview
The Medication Reminder App (MRA) is a smart health-assistive system designed to ensure **timely medication intake**, especially for elderly users, patients on strict medical regimens, or individuals with busy schedules. It combines a **mobile application** with a **Wi-Fi enabled medication dispenser** to provide reliable reminders and automate pill dispensing.

---

## Key Features

### Mobile Application
- **Alarm Scheduling:** Set up to two alarms, one for each medication compartment.  
- **Ringtone Customization:** Play user-selected MP3 audio as the alarm tone.  
- **Stop & Snooze Controls:** Dedicated buttons to pause or delay reminders.  
- **Motivational Quotes:** Display uplifting messages to encourage consistent medication intake.  
- **Dark Mode:** User-friendly interface with light/dark theme toggle.  
- **Alarm Management:** Option to delete and modify alarms.

### Hardware Dispenser
- **ESP8266 Controller:** Connects to Wi-Fi and communicates with the app via IP address `192.168.1.3`.  
- **Dual Servo Motor System:** Two SG90 servo motors, each controlling a flap for a dedicated pill compartment.  
- **Precise Dispensing:** Servos rotate to 90° to release a single pill, then return to the closed position instantly.  
- **Compartment Design:**  
  - Dimensions: 26 cm (L) × 15 cm (H) × 12.5 cm (B)  
  - Two separate storage areas with a partition  
  - Hinged lid for easy medication refills  
  - Servo flap area at the base for accurate pill release  
- **Pill Size Compatibility:** Optimized for standard paracetamol tablet dimensions.

---

## Technical Implementation
- **ESP8266 Firmware:** Written in Arduino IDE, uses HTTP requests from the mobile app to trigger servo movement.  
- **App-Dispenser Communication:** REST-style commands sent over the local network.  
- **Service Worker Integration:** Handles push notifications and background alarm control for snoozing/stopping.  
- **UI/UX Design:** Built with attention to clarity, accessibility, and minimal user interaction steps.

---

## Applications
- Medication management for elderly and chronic patients  
- Assisting individuals with memory-related conditions  
- Time-sensitive supplement or vitamin schedules

---

## Future Improvements
- Adding **RTC (Real-Time Clock)** module for offline timekeeping  
- **Cloud-based tracking** for medication adherence reports  
- **Voice assistant integration** for hands-free operation

---

