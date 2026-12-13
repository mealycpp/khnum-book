# Experiment 05: Fault annunciator: the priority encoder

Sixteen fault flags come in. Show the number of the most serious raised fault, and light MASTER CAUTION when any fault is raised.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 05.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `fault_priority_top`
- `tb/`: the testbench `fault_priority_top_tb.v`
- `xdc/fault_priority_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s fault_priority_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/fault_priority_top.xdc` as constraints and `tb/*.v` as simulation sources, set `fault_priority_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/05_fault_priority fault_priority_top out/05_fault_priority
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
