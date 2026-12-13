# Experiment 07: Limit checker: is the reading in range?

Check a telemetry reading against a low and a high limit, catch a limit table that makes no sense, and compare the reading with the ground's prediction.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 07.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `limit_check_top`
- `tb/`: the testbench `limit_check_top_tb.v`
- `xdc/limit_check_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s limit_check_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/limit_check_top.xdc` as constraints and `tb/*.v` as simulation sources, set `limit_check_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/07_limit_check limit_check_top out/07_limit_check
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
