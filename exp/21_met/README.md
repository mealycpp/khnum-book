# Experiment 21: Mission elapsed time: mod-N counters in a chain

Show NUT-1's mission elapsed time as minutes and seconds, t   MM.SS, built from four mod-N counters chained by their carries.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 21.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `met_top`
- `tb/`: the testbench `met_top_tb.v` and the models of the board parts it uses
- `xdc/met_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s met_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/met_top.xdc` as constraints and `tb/*.v` as simulation sources, set `met_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/21_met met_top out/21_met
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
