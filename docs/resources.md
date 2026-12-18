# Learning resources

In roughly the order they are needed.

## 1. Verilog / SystemVerilog
- [HDLBits](https://hdlbits.01xz.net/): Verilog exercises checked in the
  browser. Do the sections on combinational logic, sequential logic
  (registers) and finite state machines.
- Key points: `always_comb` vs `always_ff`, blocking `=` vs non-blocking
  `<=`, writing a self-checking testbench.

## 2. Tools
- Icarus Verilog + GTKWave. In WSL (Ubuntu):
  `sudo apt install iverilog gtkwave make`
- Install WSL from PowerShell (admin): `wsl --install -d Ubuntu`

## 3. The RV32I instruction set
- The RISC-V Unprivileged ISA specification, chapter "RV32I Base Integer
  Instruction Set": https://riscv.org/specifications/
- 32 registers, x0 is always 0. Six instruction formats: R, I, S, B, U, J.
- Practice assembly in [RARS](https://github.com/TheThirdOne/rars) or
  [Venus](https://venus.cs61c.org/).

## 4. Microarchitecture
- Harris & Harris, *Digital Design and Computer Architecture, RISC-V
  Edition*, chapter 7 (microarchitecture): builds a single-cycle, then a
  multicycle and a pipelined RISC-V processor. Check the McGill library.

## 5. Verification
- [riscv-tests](https://github.com/riscv-software-src/riscv-tests): the
  official per-instruction tests (`isa/rv32ui-*`), used for v2.
- RISC-V GNU toolchain (`riscv64-unknown-elf-gcc` with `-march=rv32i
  -mabi=ilp32`) to compile C programs for v3.
