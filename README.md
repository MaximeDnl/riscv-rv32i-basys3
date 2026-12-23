# RISC-V (RV32I) Single-Cycle Processor on Basys 3 FPGA

A 32-bit single-cycle RISC-V (`RV32I`) processor designed and implemented from scratch in Verilog HDL, targeting the **Digilent Basys 3** (AMD Artix-7 FPGA) using **AMD Vivado**.

The goal of this project is to build a complete bare-metal computer system capable of executing compiled C programs (via `riscv-gcc`) directly on hardware, with the final milestone of running a playable Tetris game over VGA.

---

## Architecture Overview

* **ISA:** RV32I (32-bit Base Integer Instruction Set)
* **Microarchitecture:** Single-cycle Harvard-like datapath
* **Target Hardware:** Digilent Basys 3 (`XC7A35T-1CPG236C`)
* **Toolchain:** AMD Vivado (RTL design, simulation, synthesis) & RISC-V GCC (bare-metal C compilation)
* **Memory (Current Stage):** 256 × 32-bit combinational instruction & data memories (`addr[9:2]`) for initial verification, planned for migration to FPGA Block RAM (BRAM) for C program execution.

---

## RTL Modules & Project Status

| Module | File | Description | Status |
| :--- | :--- | :--- | :---: |
| **ALU** | `alu.v` | 32-bit Arithmetic Logic Unit (10 operations: `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA`, `SLT`, `SLTU`) + `zero` flag | Verified |
| **Register File** | `regfile.v` | 32 × 32-bit general-purpose registers (`x0` hardwired to 0), 2 combinational read ports, 1 synchronous write port | Verified |
| **Program Counter** | `pc.v` | 32-bit synchronous PC register with reset | Verified |
| **Instruction Memory** | `imem.v` | Combinational ROM initialized via `$readmemh` | Verified |
| **Data Memory** | `dmem.v` | Combinational read / synchronous write RAM (`LW`, `SW`) | Verified |
| **Immediate Generator** | `imm_gen.v` | Sign-extension unit supporting all 5 RV32I immediate formats (`I`, `S`, `B`, `U`, `J`) | Verified |
| **Control Unit** | `control.v` | Main decoder & ALU decoder generating all datapath control signals | Verified |
| **Top-Level CPU** | `top.v` | Datapath integration, branching logic, and multiplexers | To Be Verified |

---

## Roadmap

- [x] Design and unit-test all 7 core RV32I datapath and control modules
- [ ] Integrate full single-cycle CPU in `top.v` and verify with assembly test programs
- [ ] Synthesize and deploy on Basys 3 FPGA (constraints `.xdc`, clock management, LEDs / 7-segment display)
- [ ] Migrate instruction/data memory to BRAM and add Memory-Mapped I/O (MMIO)
- [ ] Set up bare-metal RISC-V GCC toolchain and run compiled C programs on FPGA
- [ ] Implement VGA controller and button inputs to run Tetris in C

---

## Synthesis & Resource Utilization (Basys 3)

*To be updated after full `top.v` synthesis and implementation in Vivado.*

| Resource | Used | Available (Artix-7 35T) | Utilization |
| :--- | :---: | :---: | :---: |
| **LUT** | TBD | 20,800 | TBD |
| **FF** | TBD | 41,600 | TBD |
| **BRAM** | TBD | 50 | TBD |
| **Max Frequency ($F_{\max}$)** | TBD | — | — |

---

### Elaborated RTL Schematic

![RV32I Single-Cycle Processor — Elaborated RTL Schematic](docs/rtl_schematic_readme.png)

*Vivado elaborated RTL view of `top.v` (20 cells, 2 I/O ports `clk`/`rst`, 532 nets — pre-peripheral core).*

## Author

**Maxime Daniel**  
Engineering student — FPGA & Digital Design.