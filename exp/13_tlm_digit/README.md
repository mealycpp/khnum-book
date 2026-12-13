# Experiment 13: One telemetry digit in hex

Show NUT-1's 4-bit mode code as one hexadecimal digit on the 7-segment display, with the same code in binary on the LEDs.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 13.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `tlm_digit_top`
- `tb/`: the testbench `tlm_digit_top_tb.v` and the models of the board parts it uses
- `xdc/tlm_digit_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s tlm_digit_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/tlm_digit_top.xdc` as constraints and `tb/*.v` as simulation sources, set `tlm_digit_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/13_tlm_digit tlm_digit_top out/13_tlm_digit
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
