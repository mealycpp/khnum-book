#!/bin/sh
# sim.sh <experiment folder> -- runs an experiment's testbench in Icarus Verilog, in both Verilog modes
set -e
cd "$1"
tb=$(basename tb/*_tb.v .v)
for mode in 2005 2012; do
  iverilog -g$mode -s "$tb" -o sim tb/*.v rtl/*.v
  echo "== Verilog-$mode"; vvp -n sim | grep '^done:'
done
rm -f sim
