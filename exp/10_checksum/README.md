# Experiment 10: Checksum adder: a ripple-carry chain

Add the next byte of a telemetry block into the running checksum, with an 8-bit ripple-carry adder built by a generate loop.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 10.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `checksum_top`
- `tb/`: the testbench `checksum_top_tb.v`
- `xdc/checksum_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s checksum_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/checksum_top.xdc` as constraints and `tb/*.v` as simulation sources, set `checksum_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/10_checksum checksum_top out/10_checksum
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
