# Experiment 22: Power-up sequencer: ring and Johnson counters

Walk a single "your turn" lamp across eight subsystems with a ring counter, and bring eight power rails up one by one and down again with a Johnson counter.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 22.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `sequencer_top`
- `tb/`: the testbench `sequencer_top_tb.v`
- `xdc/sequencer_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s sequencer_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/sequencer_top.xdc` as constraints and `tb/*.v` as simulation sources, set `sequencer_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/22_sequencer sequencer_top out/22_sequencer
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
