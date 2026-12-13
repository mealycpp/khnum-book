# Experiment 20: Thruster pulse counter: up, down, load, saturate

Count commanded thruster pulses up and down with the buttons, load a value from the switches, and choose between wrapping and stopping at the limits.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 20.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `pulse_count_top`
- `tb/`: the testbench `pulse_count_top_tb.v`
- `xdc/pulse_count_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s pulse_count_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/pulse_count_top.xdc` as constraints and `tb/*.v` as simulation sources, set `pulse_count_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/20_pulse_count pulse_count_top out/20_pulse_count
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
