# Experiment 01: First light: the discrete monitor

Run the whole Vivado flow once, with the smallest circuit on NUT-1: sixteen discrete inputs, each shown on its own status lamp.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 01.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `discrete_monitor`
- `tb/`: the testbench `discrete_monitor_tb.v`
- `xdc/discrete_monitor.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s discrete_monitor_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/discrete_monitor.xdc` as constraints and `tb/*.v` as simulation sources, set `discrete_monitor` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/01_discrete_monitor discrete_monitor out/01_discrete_monitor
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
