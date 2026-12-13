# Experiment 04: Subsystem power select: a decoder from gates

Turn a 4-bit load code into exactly one of sixteen power lamps, using only NOT and AND gates.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 04.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `power_select_top`
- `tb/`: the testbench `power_select_top_tb.v`
- `xdc/power_select_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s power_select_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/power_select_top.xdc` as constraints and `tb/*.v` as simulation sources, set `power_select_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/04_power_select power_select_top out/04_power_select
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
