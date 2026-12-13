# Experiment 27: Countdown to the burn, with an audible T-0

Count down to an engine burn from a time set on the switches, show bUrn at T-0, and sound a one-second 1 kHz tone on the audio jack.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 27.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `countdown_top`
- `tb/`: the testbench `countdown_top_tb.v` and the models of the board parts it uses
- `xdc/countdown_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s countdown_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/countdown_top.xdc` as constraints and `tb/*.v` as simulation sources, set `countdown_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/27_countdown countdown_top out/27_countdown
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
