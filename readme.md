# ⏰ VLSI-Based Digital Clock with Alarm System (RTL Design)

## 🚀 Project Overview

This project implements a **Digital Clock with Alarm Functionality** using **Verilog HDL**.  
It is designed as a **synchronous digital system** that simulates real-world clock behavior using counters, clock dividers, and comparator logic.

The project is fully simulation-based and tested using **online Verilog simulators (OneCompiler / EDA Playground)**.

---

## 🎯 Problem Statement

Design a digital system that:
- Tracks real-time in HH:MM:SS format
- Counts seconds, minutes, and hours using hardware counters
- Stores alarm time
- Triggers alarm when current time matches alarm time
- Works using synchronous digital design principles

---

## 🧠 Key Features

✔ 24-hour digital clock format  
✔ Seconds counter (0–59)  
✔ Minutes counter (0–59)  
✔ Hours counter (0–23)  
✔ Alarm register (HH:MM)  
✔ Alarm comparator logic  
✔ Alarm enable/disable control  
✔ Simulation-based verification  
✔ RTL modular design  

---

## 🏗️ Project Architecture
Clock Input
↓
Clock Divider (Frequency Reduction)
↓
Seconds Counter (0–59)
↓
Minutes Counter (0–59)
↓
Hours Counter (0–23)
↓
Alarm Register (HH:MM)
↓
Comparator Logic
↓
Alarm Output Signal
↓
Display (Simulation Monitor / Waveform)
## ⚙️ Digital Design Concepts Used

| Component | Purpose |
|----------|--------|
| Clock Divider | Converts fast clock to 1 Hz |
| Counter | Implements seconds/minutes/hours |
| Register | Stores alarm time |
| Comparator | Checks alarm match condition |
| Reset Logic | Initializes system |
| Testbench | Verifies functionality |
| $monitor | Debug output in simulation |

---

## 🧾 Folder Structure
VLSI-DIGITAL-CLOCK-ALARM-SYSTEM/
│
├── rtl/
│ └── digital_clock.v
│
├── tb/
│ └── tb_clock.v
│
├── simulation/
│ └── wave.vcd
│
├── outputs/
│ └── simulation_log.txt
│
├── waveforms/
│ └── waveform.png
│
├── README.md

author
gauri k