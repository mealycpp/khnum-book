# Experiment 17: Power budget: balance and eclipse energy

Show NUT-1's power balance (solar generation minus load) as a signed decimal number, and on a second page the energy the battery must supply through an eclipse.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 17.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `power_budget_top`
- `tb/`: the testbench `power_budget_top_tb.v` and the models of the board parts it uses
- `xdc/power_budget_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s power_budget_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/power_budget_top.xdc` as constraints and `tb/*.v` as simulation sources, set `power_budget_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/17_power_budget power_budget_top out/17_power_budget
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
