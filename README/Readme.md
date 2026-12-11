# 32-bit RISC-V RV32I Single-Cycle Processor

## Overview

This project implements a 32-bit RISC-V single-cycle processor based on the RV32I instruction set architecture using Verilog HDL.

The processor implements the fundamental datapath and control logic required to execute instructions in a single clock cycle. The design focuses on understanding processor architecture, instruction execution, register operations, memory interfacing, and control signal generation.

## Architecture

The processor follows a single-cycle architecture with a Harvard-style organization for instruction and data memory.

The major functional components include:

- Program Counter (PC)
- Instruction Memory
- Register File (32 × 32-bit)
- Arithmetic Logic Unit (ALU)
- Instruction Decoder
- Main Control Unit
- Data Memory
- Next-PC selection logic

## Implementation

The processor is implemented using Verilog HDL.

Major design modules include:

- Program Counter with active-low reset
- Register File
- ALU
- Instruction Decoder
- Main Control Logic
- Instruction Memory
- Data Memory

Each module is implemented separately and integrated into the main processor core.

## Simulation and Verification

The processor was simulated using:

- Icarus Verilog — HDL compilation and simulation
- GTKWave — waveform visualization

Simulation waveforms were generated in VCD format to observe processor operation and signal transitions.

Assembly test programs were used to verify instruction execution.

## Repository Structure

```text
RV32I-Single-Cycle-Processor/
│
├── README.md
├── RTL/
├── Architecture/
├── Simulation/
└── .gitignore
```

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- RISC-V RV32I Architecture

## Learning Objectives

- Understanding RISC-V instruction execution.
- Designing a processor datapath and control unit.
- Implementing modular RTL components.
- Understanding register-file and ALU operations.
- Simulating and debugging digital hardware designs.

