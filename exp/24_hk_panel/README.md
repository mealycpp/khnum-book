# Experiment 24: Housekeeping counter panel: arrays of instances

Run four housekeeping event counters side by side, 00 to 99 each, on the eight digits, all four made by one generate loop.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 24.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `hk_panel_top`
- `tb/`: the testbench `hk_panel_top_tb.v` and the models of the board parts it uses
- `xdc/hk_panel_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s hk_panel_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/hk_panel_top.xdc` as constraints and `tb/*.v` as simulation sources, set `hk_panel_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/24_hk_panel hk_panel_top out/24_hk_panel
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
