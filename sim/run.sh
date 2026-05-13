#!/bin/bash

# Change to the script's directory
cd "$(dirname "$0")"

# Compile the design and testbench
iverilog -Wall -o dff_tb.vvp ../src/dff.sv ../tb/dff_tb.sv

# Check if compilation succeeded
if [ $? -eq 0 ]; then
    echo "Compilation successful. Running simulation..."
    # Run the simulation
    vvp dff_tb.vvp
else
    echo "Compilation failed."
fi