# Experiment 14: Status flags: blank, stale, invalid and lamp test

Show one decimal telemetry digit with the flags a real display needs: blank it, mark it stale with the dot, flag values that are not digits, and test every lamp at once.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 14.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `status_flags_top`
- `tb/`: the testbench `status_flags_top_tb.v` and the models of the board parts it uses
- `xdc/status_flags_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s status_flags_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/status_flags_top.xdc` as constraints and `tb/*.v` as simulation sources, set `status_flags_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/14_status_flags status_flags_top out/14_status_flags
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
