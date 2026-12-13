# Experiment 11: Signed delta-V: add, subtract and overflow

Add or subtract a signed burn to a signed velocity in 4-bit two's complement, and raise the four flags, overflow above all.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 11.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `delta_v_top`
- `tb/`: the testbench `delta_v_top_tb.v`
- `xdc/delta_v_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s delta_v_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/delta_v_top.xdc` as constraints and `tb/*.v` as simulation sources, set `delta_v_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/11_delta_v delta_v_top out/11_delta_v
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
