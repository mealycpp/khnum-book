# Experiment 15: A command word and its complement on eight digits

Drive all eight digits by time multiplexing: the 16-bit command word in hex on the right, and its bitwise complement on the left as a check copy.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 15.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `cmd_word_top`
- `tb/`: the testbench `cmd_word_top_tb.v` and the models of the board parts it uses
- `xdc/cmd_word_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s cmd_word_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/cmd_word_top.xdc` as constraints and `tb/*.v` as simulation sources, set `cmd_word_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/15_cmd_word cmd_word_top out/15_cmd_word
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
