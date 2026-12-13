# Experiment 06: Redundant sun-sensor select: one mux, three designs

Pick the prime sun sensor out of four with a 4:1 multiplexer, built three different ways, and light CROSS-CHECK OK while all three agree.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 06.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `sensor_select_top`
- `tb/`: the testbench `sensor_select_top_tb.v`
- `xdc/sensor_select_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s sensor_select_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/sensor_select_top.xdc` as constraints and `tb/*.v` as simulation sources, set `sensor_select_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/06_sensor_select sensor_select_top out/06_sensor_select
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
