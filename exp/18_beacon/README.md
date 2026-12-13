# Experiment 18: Beacon: nUt-1 scrolls its callsign

Scroll NUT-1's beacon message, its callsign and mode, across the eight digits, with switches to hold it still and to reverse it.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 18.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `beacon_top`
- `tb/`: the testbench `beacon_top_tb.v` and the models of the board parts it uses
- `xdc/beacon_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s beacon_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/beacon_top.xdc` as constraints and `tb/*.v` as simulation sources, set `beacon_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/18_beacon beacon_top out/18_beacon
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
