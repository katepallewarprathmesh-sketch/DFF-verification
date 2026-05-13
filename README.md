# DFF-verification

This project provides a complete verification and testing system for a Data Flip-Flop (DFF) implemented in Verilog.

## Project Structure

- `src/`: Contains the RTL design of the DFF (`dff.sv`)
- `tb/`: Contains the testbench (`dff_tb.sv`)
- `sim/`: Contains simulation scripts (`run.sh`)

## DFF Description

The DFF is a synchronous flip-flop with active-low reset. It captures the input `d` on the rising edge of `clk` when `rst_n` is high. When `rst_n` is low, the output `q` is reset to 0.

## Verification Features

- Clock generation
- Reset testing
- Random data input testing
- Monitoring of signals

## Running the Simulation

1. Ensure Icarus Verilog is installed (`sudo apt install iverilog`)
2. Navigate to the `sim/` directory
3. Run `./run.sh`

The simulation will compile the design and testbench, then execute the test, displaying signal values over time.

## Test Coverage

The testbench applies 100 random data values, tests reset functionality, and monitors the DFF behavior.