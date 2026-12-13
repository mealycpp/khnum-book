# Experiment 25: Packet sequence count to 99,999,999

Count transmitted packets on all eight digits in decimal, from 00000000 to 99999999, at four selectable rates, with a preset that tests the roll-over.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 25.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `seq_count_top`
- `tb/`: the testbench `seq_count_top_tb.v` and the models of the board parts it uses
- `xdc/seq_count_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s seq_count_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/seq_count_top.xdc` as constraints and `tb/*.v` as simulation sources, set `seq_count_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/25_seq_count seq_count_top out/25_seq_count
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
