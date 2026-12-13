# Experiment 26: Spacecraft clock HH.MM.SS with set buttons

Keep NUT-1's 24-hour spacecraft clock, HH.MM.SS, and set its hours and minutes with held buttons.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 26.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `sc_clock_top`
- `tb/`: the testbench `sc_clock_top_tb.v` and the models of the board parts it uses
- `xdc/sc_clock_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s sc_clock_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/sc_clock_top.xdc` as constraints and `tb/*.v` as simulation sources, set `sc_clock_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/26_sc_clock sc_clock_top out/26_sc_clock
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
