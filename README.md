<p align="center"><img src="assets/banner.svg" alt="KHNUM: 100 Experiments on the Nexys A7 in Verilog" width="100%"></p>

<p align="center"><a href="https://github.com/mealycpp"><img src="assets/rscl.png" alt="RSCL seal" width="210"></a></p>

<p align="center">
  <a href="#run-it"><img src="https://img.shields.io/badge/board-Nexys%20A7--100T-c8962a?style=for-the-badge&labelColor=0b1a33" alt=""></a>
  <a href="#run-it"><img src="https://img.shields.io/badge/language-Verilog%202005%20%7C%202012-c8962a?style=for-the-badge&labelColor=0b1a33" alt=""></a>
  <a href="#chapters-1-to-3-free-code"><img src="https://img.shields.io/badge/free%20code-chapters%201--3-c8962a?style=for-the-badge&labelColor=0b1a33" alt=""></a>
  <a href="code-pack/khnum-code-pack-v1.zip"><img src="https://img.shields.io/badge/code%20pack-experiments%2028--100-c8962a?style=for-the-badge&labelColor=0b1a33" alt=""></a>
  <a href="#the-book"><img src="https://img.shields.io/badge/book-Amazon%20coming%20soon-c8962a?style=for-the-badge&labelColor=0b1a33" alt=""></a>
</p>

<p align="center"><img src="assets/stats.svg" alt="100 experiments, 13 chapters, 472 traced requirements, 100 clean Vivado builds, 3 gates per design" width="100%"></p>

<p align="center"><b>One board, one satellite, one hundred steps. From a switch and an LED to a flight computer, every design traced from requirement to proof.</b></p>

<img src="assets/divider.svg" alt="" width="100%">

## The book

<table><tr><td width="38%"><img src="assets/cover.png" alt="KHNUM cover" width="100%"></td><td>

**KHNUM: 100 Experiments on the Nexys A7 in Verilog**<br>by Prof. Mohamed El-Hadedy

Every experiment builds a piece of **NUT-1**, a small satellite avionics box on the Digilent Nexys A7-100T. It ends with a flight computer: an 8-bit processor of our own running a flight program, telemetry over UART and Ethernet, ARP and ping answered in hardware, DDR2 memory protected by SECDED with a scrubber, and a watchdog.

Each experiment gives the idea, where the circuit is used in real systems, its block diagram, numbered requirements, the testbench results, a verification matrix and what the board should show.

This repository holds the **code**; the **book** holds the explanation.

<img src="https://img.shields.io/badge/Amazon-coming%20soon-c8962a?style=for-the-badge&labelColor=0b1a33" alt="Amazon: coming soon">

</td></tr></table>

<img src="assets/divider.svg" alt="" width="100%">

## Watch it first

<p align="center"><img src="assets/cover.gif" alt="KHNUM promo" width="90%"></p>

## Flip through the book

<p align="center"><img src="assets/flip.gif" alt="Pages from the book" width="70%"></p>

- **Chapter 0, the method:** the design flow, how to read Vivado's reports (DRC, timing slack), requirements and how the testbenches check them, and the three gates.
- **Every experiment:** the idea, where it is used, the circuit, the requirements, the testbench results, the board steps and the lesson.
- **599 pages, one book.** The full code lives here.

<img src="assets/divider.svg" alt="" width="100%">

## Thirteen chapters

<p align="center"><img src="assets/chapters.gif" alt="The chapter openings" width="70%"></p>

| Chapter | Theme | Experiments | Code |
|---|---|---|---|
| **01** | Ground support panel | 1–12 | free, below |
| **02** | Telemetry display | 13–18 | free, below |
| **03** | Mission clock | 19–27 | free, below |
| **04** | Clocks, resets and discretes | 28–35 | code pack |
| **05** | Mode logic | 36–46 | code pack |
| **06** | Power and thermal | 47–54 | code pack |
| **07** | Data integrity | 55–62 | code pack |
| **08** | Ground link | 63–70 | code pack |
| **09** | Ground station screen | 71–76 | code pack |
| **10** | Sensors | 77–82 | code pack |
| **11** | Alarms and buses | 83–88 | code pack |
| **12** | Keyboard and storage | 89–94 | code pack |
| **13** | Flight computer | 95–100 | code pack |

<img src="assets/divider.svg" alt="" width="100%">

## What every experiment looks like

<table><tr>
<td width="50%"><img src="assets/cpu.png" alt="Block diagram" width="100%"><br><sub><b>The circuit.</b> The NUT-8 processor (experiment 95).</sub></td>
<td width="50%"><img src="assets/verify.png" alt="Verification results" width="100%"><br><sub><b>The proof.</b> Every requirement checked by its ID (experiment 75).</sub></td>
</tr><tr>
<td><img src="assets/groundtrack.png" alt="Ground track" width="100%"><br><sub><b>The ground station.</b> The orbit ground track on VGA (experiment 75).</sub></td>
<td><img src="assets/board.png" alt="Nexys A7 board" width="100%"><br><sub><b>The board.</b> Every design built in Vivado for the Nexys A7-100T.</sub></td>
</tr></table>

<img src="assets/divider.svg" alt="" width="100%">

## Run it

```
sh tools/sim.sh exp/12_tlm_pack       # simulate in Icarus Verilog, both Verilog modes
vivado -mode batch -source tools/build.tcl -tclargs exp/12_tlm_pack tlm_pack_top out/12_tlm_pack
```

Each experiment folder has `rtl/` (the design), `tb/` (the testbench and board-part models), `xdc/` (the pins), `docs/` (the circuit) and a README.

<img src="assets/divider.svg" alt="" width="100%">

## Chapters 1 to 3: free code

<img src="docs/ch01.png" width="100%">

| # | Experiment | The circuit |
|---|---|---|
| **01** | [First light: the discrete monitor](exp/01_discrete_monitor) | <img src="exp/01_discrete_monitor/docs/circuit.png" width="260"> |
| **02** | [Dual-channel discretes: confirm, either, miscompare](exp/02_dual_channel) | <img src="exp/02_dual_channel/docs/circuit.png" width="260"> |
| **03** | [Interlock logic on two arm switches](exp/03_interlock) | <img src="exp/03_interlock/docs/circuit.png" width="260"> |
| **04** | [Subsystem power select: a decoder from gates](exp/04_power_select) | <img src="exp/04_power_select/docs/circuit.png" width="260"> |
| **05** | [Fault annunciator: the priority encoder](exp/05_fault_priority) | <img src="exp/05_fault_priority/docs/circuit.png" width="260"> |
| **06** | [Redundant sun-sensor select: one mux, three designs](exp/06_sensor_select) | <img src="exp/06_sensor_select/docs/circuit.png" width="260"> |
| **07** | [Limit checker: is the reading in range?](exp/07_limit_check) | <img src="exp/07_limit_check/docs/circuit.png" width="260"> |
| **08** | [Parity on a command byte](exp/08_cmd_parity) | <img src="exp/08_cmd_parity/docs/circuit.png" width="260"> |
| **09** | [Solar array angle from a Gray-coded encoder](exp/09_array_angle) | <img src="exp/09_array_angle/docs/circuit.png" width="260"> |
| **10** | [Checksum adder: a ripple-carry chain](exp/10_checksum) | <img src="exp/10_checksum/docs/circuit.png" width="260"> |
| **11** | [Signed delta-V: add, subtract and overflow](exp/11_delta_v) | <img src="exp/11_delta_v/docs/circuit.png" width="260"> |
| **12** | [Packing telemetry fields: shifts and rotates](exp/12_tlm_pack) | <img src="exp/12_tlm_pack/docs/circuit.png" width="260"> |

<img src="docs/ch02.png" width="100%">

| # | Experiment | The circuit |
|---|---|---|
| **13** | [One telemetry digit in hex](exp/13_tlm_digit) | <img src="exp/13_tlm_digit/docs/circuit.png" width="260"> |
| **14** | [Status flags: blank, stale, invalid and lamp test](exp/14_status_flags) | <img src="exp/14_status_flags/docs/circuit.png" width="260"> |
| **15** | [A command word and its complement on eight digits](exp/15_cmd_word) | <img src="exp/15_cmd_word/docs/circuit.png" width="260"> |
| **16** | [Engineering units in decimal: double dabble](exp/16_eng_units) | <img src="exp/16_eng_units/docs/circuit.png" width="260"> |
| **17** | [Power budget: balance and eclipse energy](exp/17_power_budget) | <img src="exp/17_power_budget/docs/circuit.png" width="260"> |
| **18** | [Beacon: nUt-1 scrolls its callsign](exp/18_beacon) | <img src="exp/18_beacon/docs/circuit.png" width="260"> |

<img src="docs/ch03.png" width="100%">

| # | Experiment | The circuit |
|---|---|---|
| **19** | [Mission time base: the tick generator](exp/19_time_base) | <img src="exp/19_time_base/docs/circuit.png" width="260"> |
| **20** | [Thruster pulse counter: up, down, load, saturate](exp/20_pulse_count) | <img src="exp/20_pulse_count/docs/circuit.png" width="260"> |
| **21** | [Mission elapsed time: mod-N counters in a chain](exp/21_met) | <img src="exp/21_met/docs/circuit.png" width="260"> |
| **22** | [Power-up sequencer: ring and Johnson counters](exp/22_sequencer) | <img src="exp/22_sequencer/docs/circuit.png" width="260"> |
| **23** | [An event counter that is safe to read: Gray code](exp/23_gray_events) | <img src="exp/23_gray_events/docs/circuit.png" width="260"> |
| **24** | [Housekeeping counter panel: arrays of instances](exp/24_hk_panel) | <img src="exp/24_hk_panel/docs/circuit.png" width="260"> |
| **25** | [Packet sequence count to 99,999,999](exp/25_seq_count) | <img src="exp/25_seq_count/docs/circuit.png" width="260"> |
| **26** | [Spacecraft clock HH.MM.SS with set buttons](exp/26_sc_clock) | <img src="exp/26_sc_clock/docs/circuit.png" width="260"> |
| **27** | [Countdown to the burn, with an audible T-0](exp/27_countdown) | <img src="exp/27_countdown/docs/circuit.png" width="260"> |

<img src="assets/divider.svg" alt="" width="100%">

## Chapters 4 to 13: the code pack

<img src="docs/pack.png" width="100%">

Experiments 28 to 100 are in [`code-pack/khnum-code-pack-v1.zip`](code-pack/khnum-code-pack-v1.zip). It is encrypted with AES-256; **the password is printed on the last page of the book.** Open it with [7-Zip](https://www.7-zip.org) on Windows, Keka on macOS, or `7z x` on Linux (the zip tool built into Windows cannot open AES archives).

<p align="center">
<img src="docs/peek_95.png" width="32%"> <img src="docs/peek_75.png" width="32%"> <img src="docs/peek_98.png" width="32%"><br>
<sub>From the code pack: the NUT-8 processor (95), the orbit ground track on VGA (75), Ethernet ARP and ping (98)</sub>
</p>

<details><summary><b>All 73 experiments in the code pack</b></summary>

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

</details>

The full verification matrix, all 472 requirements with their checks and failures, is in [docs/verification-matrix.pdf](docs/verification-matrix.pdf).

<img src="assets/divider.svg" alt="" width="100%">

## Acknowledgments

The Reconfigurable Space Computing Lab (RSCL@CPP) gratefully acknowledges the support of its sponsors.

<p align="center">
  <img src="assets/sponsors.png" alt="Sponsors: AFRL, Agreement FA8650-24-2-2403; U.S. DoD, Award W911NF-24-1-0265; U.S. Navy NEEC, Grant N00174-23-1-0002; ONR SFRP, Summer Faculty Research Program" width="100%">
</p>

| Sponsor | Award |
|---|---|
| Air Force Research Laboratory (AFRL) | Agreement FA8650-24-2-2403 |
| U.S. Department of Defense (DoD) | Award W911NF-24-1-0265 |
| U.S. Navy, Naval Engineering Education Center (NEEC) | Grant N00174-23-1-0002 |
| Office of Naval Research (ONR) | Summer Faculty Research Program (SFRP) |

<img src="assets/divider.svg" alt="" width="100%">

<p align="center">
  <img src="assets/cover.png" alt="KHNUM cover" width="230">
  &nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://github.com/mealycpp"><img src="assets/rscl.png" alt="RSCL seal" width="230"></a>
</p>

<p align="center">
<b>Prof. Mohamed El-Hadedy</b><br>
Department of Electrical and Computer Engineering, California State Polytechnic University, Pomona<br>
Director, Reconfigurable Space Computing Lab (RSCL@CPP)<br>
<a href="https://github.com/mealycpp">github.com/mealycpp</a>
</p>

<img src="assets/divider.svg" alt="" width="100%">

## License

**© 2026 Mohamed El-Hadedy. All rights reserved.** This is not an open-source project.

You may download the code and use it for your own personal study alongside the book, and you may share the link to this page. You may **not** redistribute or re-host it, modify and republish it, sell it, share the code-pack password, or use it in a course, textbook, product or for training machine-learning models without written permission from the author. See [LICENSE](LICENSE) for the full terms.

Permission requests: mealy@cpp.edu
