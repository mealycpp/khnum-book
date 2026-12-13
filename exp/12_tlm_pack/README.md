# Experiment 12: Packing telemetry fields: shifts and rotates

Move a telemetry field into place with left and right shifts, and rotate a byte without losing a bit, by an amount set on the switches.

Explained step by step, with its requirements, block diagram, verification matrix and board steps, in **KHNUM: 100 Experiments on the Nexys A7 in Verilog** by Prof. Mohamed El-Hadedy, Experiment 12.

## The circuit

![The circuit](docs/circuit.png)

## Files

- `rtl/`: the design; the top module is `tlm_pack_top`
- `tb/`: the testbench `tlm_pack_top_tb.v`
- `xdc/tlm_pack_top.xdc`: the pins, generated from Digilent's master XDC

## Simulate

From this folder, with Icarus Verilog:

```
iverilog -g2005 -s tlm_pack_top_tb -o sim tb/*.v rtl/*.v
vvp sim
```

The last line must be `done: 0 errors`.

## Build

In Vivado, add `rtl/*.v` as design sources, `xdc/tlm_pack_top.xdc` as constraints and `tb/*.v` as simulation sources, set `tlm_pack_top` as the top, and generate the bitstream. Or from the command line, from the top of the repository:

```
vivado -mode batch -source tools/build.tcl -tclargs exp/12_tlm_pack tlm_pack_top out/12_tlm_pack
```

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See LICENSE.
