# Experiment 23: An event counter that is safe to read: Gray code

Count events in a register that holds Gray code, so that only one bit ever changes per event, and show the same count in binary beside it.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 23.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `gray_events_top`
- `tb/`: the testbench `gray_events_top_tb.v`
- `xdc/gray_events_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s gray_events_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/gray_events_top.xdc` as constraints and `tb/*.v` as simulation sources, set `gray_events_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/23_gray_events gray_events_top out/23_gray_events
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
