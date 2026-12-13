# Experiment 16: Engineering units in decimal: double dabble

Show a raw 10-bit sensor count twice: in hex on the left, as the telemetry packet carries it, and in decimal on the right, with leading zeros dark.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 16.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `eng_units_top`
- `tb/`: the testbench `eng_units_top_tb.v` and the models of the board parts it uses
- `xdc/eng_units_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s eng_units_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/eng_units_top.xdc` as constraints and `tb/*.v` as simulation sources, set `eng_units_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/16_eng_units eng_units_top out/16_eng_units
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
