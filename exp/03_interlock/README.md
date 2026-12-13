# Experiment 03: Interlock logic on two arm switches

Build NUT-1's firing interlock lamps from Verilog's gate primitives: SAFE, FIRE PERMIT, INHIBIT and five more, all driven by ARM and ENABLE.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 03.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `interlock_top`
- `tb/`: the testbench `interlock_top_tb.v`
- `xdc/interlock_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s interlock_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/interlock_top.xdc` as constraints and `tb/*.v` as simulation sources, set `interlock_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/03_interlock interlock_top out/03_interlock
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
