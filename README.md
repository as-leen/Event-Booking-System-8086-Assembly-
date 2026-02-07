# Event Booking System (8086 Assembly)

## Overview
This project is a console-based Event Booking System developed using 8086 Assembly as part of a Computer Organization course.
The system allows users to view available events, book tickets, calculate the total price, and apply a student discount.
It demonstrates low-level programming concepts including register manipulation, interrupts, procedures, and conditional branching.

## Features
- Menu-driven console interface
- Display available events with details:
  - Event ID
  - Event name
  - Date and time
  - Location
  - Ticket price
  - Availability
- Book one or more tickets by selecting an event ID
- Calculate and display the total price
- Apply a 30% student discount
- Clean program termination

## Technologies Used
- 8086 Assembly Language
- DOS Interrupts (INT 21h)
- emu8086 Emulator

## Requirements
- emu8086 (recommended)
  OR
- MASM/TASM with DOSBox

## How to Run (emu8086)
1. Open the file src/Event_Booking_System.asm using emu8086
2. Click Compile
3. Click Run
4. Follow the on-screen menu instructions

## Program Flow
1. Display main menu
2. User selects an option:
   - Display available events
   - Book a ticket
   - Display total price and apply discount
   - Exit
3. The system processes user input using INT 21h
4. Prices are calculated and displayed using a custom decimal output procedure

## Project Structure
Event-Booking-System-Assembly/
├── src/
│   └── Event_Booking_System.asm
├── docs/
│   └── Event_Booking_System_Report.pdf
└── README.md

## Notes
- This is an educational project created for a Computer Organization course.
- The report included in the docs folder explains the problem, solution, inputs, outputs, and includes screenshots of execution.


## License
This project is intended for educational purposes only.
