# Digital Parking Garage Counter

A parking garage controller implemented in SystemVerilog
and tested on a Basys 3 FPGA using AMD Vivado.

## Overview

The controller uses a 10-state finite state machine to track
parking occupancy, enforce capacity limits, and handle
simultaneous entry and exit events.

## Features

- Occupancy tracking with empty and full boundary conditions
- Simultaneous entry and exit handling
- Pushbutton debouncing and single-pulse generation
- Clock-based timers and entry/exit indicators
- Multiplexed seven-segment occupancy display

## Tools and Hardware

- SystemVerilog
- AMD Vivado
- Basys 3 FPGA
- MATLAB

## Verification

A SystemVerilog testbench and MATLAB simulation were used
to check state transitions, counting accuracy, and boundary
conditions, including empty and full occupancy.

## Project Files

- src: Design source files and FPGA wrapper
- sim: Simulation testbench
- constraints: Basys 3 pin and timing constraints
- matlab: MATLAB verification scripts
- docs: Project documentation and results
