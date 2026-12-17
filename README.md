# Digital Parking Garage Counter

A parking garage controller implemented in SystemVerilog and tested on a Basys 3 FPGA using AMD Vivado, with a SystemVerilog testbench and MATLAB simulation for verification.

## Overview

This project uses a 10-state finite state machine (FSM) to track parking occupancy, enforce capacity limits, and handle simultaneous entry and exit events.

The FPGA implementation includes pushbutton debouncing, single-pulse generation, clock-based timers, entry/exit indicators, and a multiplexed seven-segment occupancy display.

## Features

- 10-state FSM for parking occupancy tracking
- Capacity-limit enforcement
- Simultaneous entry and exit handling
- Empty and full boundary conditions
- Pushbutton debouncing and single-pulse generation
- Clock-based timers for entry/exit indicators
- Multiplexed seven-segment occupancy display
- SystemVerilog testbench and MATLAB simulation

## Tools and Hardware

- SystemVerilog
- AMD Vivado
- Digilent Basys 3 FPGA
- MATLAB

## Project Files

The project files are located inside the
`Digital-Parking-Garage-Counter` folder.

| Folder | Contents |
|--------|----------|
| [src](Digital-Parking-Garage-Counter/src/) | FSM, FPGA wrapper, and supporting design modules |
| [sim](Digital-Parking-Garage-Counter/sim/) | SystemVerilog simulation testbench |
| [constraints](Digital-Parking-Garage-Counter/constraints/) | Basys 3 pin and timing constraints |
| [matlab](Digital-Parking-Garage-Counter/matlab/) | MATLAB verification script |
| [docs](Digital-Parking-Garage-Counter/docs/) | Project documentation, screenshots, and hardware pictures |

## Design

### Occupancy Control

The FSM tracks occupancy and updates the count based on entry and exit events. Its control logic handles capacity limits and simultaneous entry/exit inputs.

### Input Processing

Pushbutton debouncing and single-pulse generation convert physical button presses into controlled events for the occupancy logic.

### Display and Indicators

The seven-segment display shows parking occupancy. Clock-based timers control the entry/exit indicators.

## Verification

### SystemVerilog Testbench

The testbench checks state transitions, counting accuracy, and boundary conditions, including empty and full occupancy.

### MATLAB Simulation

A MATLAB simulation checks the occupancy model and expected counting behavior. It provides an additional way to examine state transitions and capacity boundaries.

![MATLAB verification results](https://drive.google.com/file/d/1EllB5a6gZhIyhaP2hhqhOUhe4nwPFOUY/view?usp=sharing)

## Hardware Demonstration

The design was implemented on a Basys 3 FPGA to demonstrate occupancy tracking, display operation, and entry/exit indications.

![Basys 3 hardware demonstration](https://drive.google.com/file/d/1wxYVrx20BNLcMgK1y5NGPLCAQrgkcIuU/view?usp=sharing)

## Running the Project

### Vivado Simulation

1. Download or clone this repository.
2. Create a Vivado project targeting the Basys 3 FPGA.
3. Add the files in `src` as design sources.
4. Add the testbench in `sim` as a simulation source.
5. Select the testbench as the simulation top.
6. Run behavioral simulation and inspect the results.

### FPGA Implementation

1. Add the Basys 3 XDC file from `constraints`.
2. Select the board-level wrapper as the design top.
3. Run synthesis and implementation.
4. Generate the bitstream.
5. Connect the Basys 3 and program it through Hardware Manager.
6. Exercise the entry, exit, and reset controls and observe the display and indicators.

### MATLAB

1. Open the verification script from `matlab`.
2. Make sure any required input files are available.
3. Run the script.
4. Review the generated results and plots.

## Contributors

- Aidan Lam
- Alejandro Diaz
- David Medina

This project was completed as a group academic project at California State University, Long Beach.
