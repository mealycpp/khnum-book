# Experiment 02: Dual-channel discretes: confirm, either, miscompare

Read the same four discretes over two separate harnesses, A and B, and show where the channels confirm, where either is high, and where they miscompare.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 02.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `dual_channel_top`
- `tb/`: the testbench `dual_channel_top_tb.v`
- `xdc/dual_channel_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s dual_channel_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/dual_channel_top.xdc` as constraints and `tb/*.v` as simulation sources, set `dual_channel_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/02_dual_channel dual_channel_top out/02_dual_channel
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
