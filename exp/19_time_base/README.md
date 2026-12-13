# Experiment 19: Mission time base: the tick generator

Make NUT-1's time base: a 10 Hz tick and a 1 Hz tick from the 100 MHz clock, a decisecond count on the LEDs, and a heartbeat lamp.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 19.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `time_base_top`
- `tb/`: the testbench `time_base_top_tb.v`
- `xdc/time_base_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s time_base_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/time_base_top.xdc` as constraints and `tb/*.v` as simulation sources, set `time_base_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/19_time_base time_base_top out/19_time_base
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
