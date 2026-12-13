<p align="center"><img src="docs/cover.png" width="300" alt="KHNUM cover"></p>

# KHNUM: 100 Experiments on the Nexys A7 in Verilog

**by Prof. Mohamed El-Hadedy, Reconfigurable Space Computing Lab, Cal Poly Pomona**

One board, one satellite, one hundred steps. Every experiment in the book builds a piece of NUT-1, a small satellite
avionics box on the Digilent Nexys A7-100T: from a switch and an LED in Chapter 1 to a flight computer in Chapter 13,
with its own 8-bit processor, Ethernet, DDR2 memory with EDAC and a watchdog.

Every experiment comes with numbered requirements, a testbench that checks each requirement by its ID, a verification
matrix, and three gates: simulation in two Verilog modes, a clean Vivado build, and a board check.

This repository holds the code. The book holds the explanation: the theory, the block architecture, where each circuit
is used in real systems, the requirements, the verification results and what the board should show.

## The code

- **Chapters 1 to 3 (experiments 01 to 27)** are here, free, in `exp/`.
- **Chapters 4 to 13 (experiments 28 to 100)** are in the **KHNUM code pack**, `khnum-code-pack-v1.zip` on the
  [Releases](../../releases) page. It is encrypted with AES-256; the password is printed on the last page of the book.
  Open it with [7-Zip](https://www.7-zip.org) on Windows, Keka or `7z` on macOS, or `7z x` on Linux. The zip tool built
  into Windows cannot open AES-encrypted archives.

Each experiment folder has `rtl/` (the design), `tb/` (the testbench and board-part models), `xdc/` (the pins) and a README.

```
sh tools/sim.sh exp/12_tlm_pack       # simulate an experiment in Icarus Verilog
vivado -mode batch -source tools/build.tcl -tclargs exp/12_tlm_pack tlm_pack_top out/12_tlm_pack
```

## Experiments in this repository

| # | Experiment |
|---|---|
| 01 | [First light: the discrete monitor](exp/01_discrete_monitor) |
| 02 | [Dual-channel discretes: confirm, either, miscompare](exp/02_dual_channel) |
| 03 | [Interlock logic on two arm switches](exp/03_interlock) |
| 04 | [Subsystem power select: a decoder from gates](exp/04_power_select) |
| 05 | [Fault annunciator: the priority encoder](exp/05_fault_priority) |
| 06 | [Redundant sun-sensor select: one mux, three designs](exp/06_sensor_select) |
| 07 | [Limit checker: is the reading in range?](exp/07_limit_check) |
| 08 | [Parity on a command byte](exp/08_cmd_parity) |
| 09 | [Solar array angle from a Gray-coded encoder](exp/09_array_angle) |
| 10 | [Checksum adder: a ripple-carry chain](exp/10_checksum) |
| 11 | [Signed delta-V: add, subtract and overflow](exp/11_delta_v) |
| 12 | [Packing telemetry fields: shifts and rotates](exp/12_tlm_pack) |
| 13 | [One telemetry digit in hex](exp/13_tlm_digit) |
| 14 | [Status flags: blank, stale, invalid and lamp test](exp/14_status_flags) |
| 15 | [A command word and its complement on eight digits](exp/15_cmd_word) |
| 16 | [Engineering units in decimal: double dabble](exp/16_eng_units) |
| 17 | [Power budget: balance and eclipse energy](exp/17_power_budget) |
| 18 | [Beacon: nUt-1 scrolls its callsign](exp/18_beacon) |
| 19 | [Mission time base: the tick generator](exp/19_time_base) |
| 20 | [Thruster pulse counter: up, down, load, saturate](exp/20_pulse_count) |
| 21 | [Mission elapsed time: mod-N counters in a chain](exp/21_met) |
| 22 | [Power-up sequencer: ring and Johnson counters](exp/22_sequencer) |
| 23 | [An event counter that is safe to read: Gray code](exp/23_gray_events) |
| 24 | [Housekeeping counter panel: arrays of instances](exp/24_hk_panel) |
| 25 | [Packet sequence count to 99,999,999](exp/25_seq_count) |
| 26 | [Spacecraft clock HH.MM.SS with set buttons](exp/26_sc_clock) |
| 27 | [Countdown to the burn, with an audible T-0](exp/27_countdown) |

## Experiments in the code pack

| # | Experiment |
|---|---|
| 28 | Why a divided clock is wrong: the telemetry sampler |
| 29 | A discrete from another box: the two-flop synchronizer |
| 30 | One command, one pulse: the edge detector |
| 31 | The relay that lies: counting bounces |
| 32 | The umbilical discrete debouncer |
| 33 | Deriving the bus clock with the MMCM |
| 34 | Two-step commanding: long press arms, double press fires |
| 35 | Power-on reset done right |
| 36 | Burn timer: a three-state machine |
| 37 | Command validator: Moore and Mealy side by side |
| 38 | Unlock code: three detectors, one of them wrong |
| 39 | Pyro pulse: one exact pulse per command |
| 40 | Serial command frame with parity |
| 41 | Mode manager: binary and one-hot |
| 42 | Arm, then execute within a window |
| 43 | Solar array deployment, one hinge at a time |
| 44 | Frame sync: hunting for the marker 1ACFFC1D |
| 45 | Bus arbiter: fixed priority and round robin |
| 46 | The watchdog |
| 47 | Heater drive: pulse-width modulation |
| 48 | Heater soft start |
| 49 | Die temperature from the XADC |
| 50 | Supply rail monitor |
| 51 | Survival heater: a thermostat with a dead band |
| 52 | Battery bus voltage on the analog header |
| 53 | Load shedding on a sagging bus |
| 54 | Proportional heater control |
| 55 | Frame check: CRC-16, one bit at a time |
| 56 | The same CRC, a byte per clock |
| 57 | Hamming (7,4): an error that names itself |
| 58 | SECDED: correct one error, detect two |
| 59 | The CCSDS randomizer |
| 60 | Protected memory in block RAM |
| 61 | The memory scrubber |
| 62 | Triple modular redundancy |
| 63 | The beacon: NUT-1 speaks |
| 64 | Listening to the ground |
| 65 | Commands in plain text |
| 66 | Telemetry frames |
| 67 | A queue for commands |
| 68 | Debugging the link inside the chip |
| 69 | Finding the baud rate |
| 70 | The telecommand link |
| 71 | First light on the ground screen |
| 72 | Words on the screen |
| 73 | Housekeeping at a glance |
| 74 | The strip chart |
| 75 | The ground track |
| 76 | The ground console |
| 77 | The first sensor: who are you? |
| 78 | Which way is down? |
| 79 | A second bus: I2C |
| 80 | Two thermometers |
| 81 | Listening for vibration |
| 82 | The sensor hub |
| 83 | Caution and warning |
| 84 | A word bus: ARINC 429 out |
| 85 | A word bus: ARINC 429 in |
| 86 | A command bus: 1553 out |
| 87 | A command bus: 1553 in |
| 88 | Bus controller and remote terminal |
| 89 | Key codes: the keyboard speaks PS/2 |
| 90 | The local console: type a command |
| 91 | Storage: wake the microSD card |
| 92 | Storage: write a block, read it back |
| 93 | Storage: read the configuration flash |
| 94 | The flight recorder |
| 95 | NUT-8: a processor of our own |
| 96 | The housekeeping computer |
| 97 | Ethernet: a beacon to the whole network |
| 98 | Ethernet: answering ARP and ping |
| 99 | Mass memory: DDR2 with EDAC |
| 100 | NUT-1's flight computer |

---
Copyright 2026 Mohamed El-Hadedy. All rights reserved. See [LICENSE](LICENSE).
