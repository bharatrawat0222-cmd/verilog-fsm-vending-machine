# FSM-Based Vending Machine Controller (Verilog HDL)

A 5-state Moore-style Finite State Machine (FSM) vending machine controller written in Verilog HDL, simulated with **Icarus Verilog + GTKWave**, and synthesized with **Yosys**.

## Features & Specifications
- **Supported Coins:** ₹5 (`coin_5`), ₹10 (`coin_10`)
- **Item Prices:** ₹10 (`sel_10`), ₹15 (`sel_15`), ₹20 (`sel_20`)
- **States (3-bit binary encoding):** `s0` (₹0), `s5` (₹5), `s10` (₹10), `s15` (₹15), `s20` (₹20)
- **Controls:** Synchronous active-high reset (`rst`) and transaction cancel/refund (`cancel`)
- **Priority Order:** `cancel` > `coin_5` > `coin_10` > `sel_10` > `sel_15` > `sel_20`
- **Outputs:** `dispense`, `insufficient_fund`, and 5-bit `change[4:0]` (handles exact dispense, overpayment refund, and cancel refund)

## Repository Structure
- `rtl/vending_machine.v` — Synthesizable FSM RTL code
- `tb/` — Testbench for functional verification
- Root directory — Architecture diagram, simulation waveforms, and gate-level schematic

## Hardware Architecture (FSM)
![FSM Architecture Diagram](fsm_state_diagram.png.png)

## Simulation Waveform (GTKWave)
![GTKWave Simulation Waveform](gtkwave_waveform.png.png)

## Gate-Level Synthesis (Yosys)
![Yosys Gate-Level Schematic](yosys_schematic.jpg.png)

## How to Run Locally
```bash
iverilog -o vending_sim rtl/vending_machine.v tb/tb_vending_machine.v
vvp vending_sim
gtkwave dump.vcd
