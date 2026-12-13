# Experiment 09: Solar array angle from a Gray-coded encoder

Decode the 4-bit Gray code from the solar array's shaft encoder into a position, and turn a commanded position into the Gray code the encoder should show.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 09.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `array_angle_top`
- `tb/`: the testbench `array_angle_top_tb.v`
- `xdc/array_angle_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s array_angle_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/array_angle_top.xdc` as constraints and `tb/*.v` as simulation sources, set `array_angle_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/09_array_angle array_angle_top out/09_array_angle
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
