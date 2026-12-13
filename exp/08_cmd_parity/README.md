# Experiment 08: Parity on a command byte

Generate the parity bit for a command byte two different ways, and check a command that arrived with its parity bit.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 08.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `cmd_parity_top`
- `tb/`: the testbench `cmd_parity_top_tb.v`
- `xdc/cmd_parity_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s cmd_parity_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/cmd_parity_top.xdc` as constraints and `tb/*.v` as simulation sources, set `cmd_parity_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/08_cmd_parity cmd_parity_top out/08_cmd_parity
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
