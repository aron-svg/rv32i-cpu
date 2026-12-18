# CLAUDE.md

## Project
A RV32I RISC-V processor written in SystemVerilog by a 2nd-year McGill
Computer Engineering student (has taken Digital Logic). It is a portfolio
project that will be linked from their resume and discussed in interviews.

The user prefers to be answered in **French**. Code, comments and commit
messages stay in English.

## Ground rule: who writes what
- **The user writes the processor RTL** (`rtl/`: ALU, register file,
  immediate generator, control unit, datapath...). They must be able to
  explain every line in an interview. Do not write or complete these modules
  unless they explicitly ask for the code. By default, explain the concept,
  point to the bug, give hints, or review their code.
- **Claude can write the tooling**: Makefile, CI, scripts (hex conversion,
  riscv-tests runner), testbench infrastructure, docs. Test cases are fine
  when asked, but say which ones you added.

## Roadmap
- [ ] **v1** single-cycle core running a hand-written assembly program
  - [ ] ALU (`rtl/alu.sv`, testbench `tb/tb_alu.sv` started)
  - [ ] register file (x0 hard-wired to 0)
  - [ ] immediate generator (I, S, B, U, J formats)
  - [ ] control unit
  - [ ] instruction memory and data memory (`$readmemh`)
  - [ ] top-level datapath + PC logic
- [ ] **v2** passes the official `rv32ui` tests from riscv-tests
- [ ] **v3** runs a C program compiled with the RISC-V GCC toolchain
- [ ] **v4** (bonus) 5-stage pipeline with hazard handling, measured CPI

Update the checkboxes when a step is done.

## Tools
- Simulator: Icarus Verilog (`iverilog -g2012`). Verilator may come later.
- Waveforms: GTKWave (VCD files in `build/`).
- CI: GitHub Actions on Ubuntu runs `make test` on every push.
- Locally the user is on Windows; the simulation tools are meant to run in
  WSL (Ubuntu).

## Commands
```
make test        # every tb/tb_*.sv; fails if one does not print "TEST PASSED"
make sim-alu     # one testbench
make wave-alu    # run it and open the waveform
make clean
```

## Conventions
- One module per file, file named after the module: `rtl/<name>.sv`.
- Testbench for module X: `tb/tb_X.sv`, top module `tb_X`. It must print
  `TEST PASSED` on success (the Makefile greps for it) and dump
  `build/tb_X.vcd`.
- Shared types and constants go in `rtl/rv32i_pkg.sv` (compiled first).
- `always_comb` for combinational logic, `always_ff @(posedge clk)` with
  non-blocking `<=` for registers. Never mix `=` and `<=` in one block.
- `logic` everywhere, no `reg`/`wire`.
- Stay within the SystemVerilog subset Icarus Verilog supports (no classes,
  no interfaces, no assertions); check it compiles with `make test`.

## Layout
```
rtl/        processor source
tb/         testbenches
programs/   assembly / C test programs and their .hex images
docs/       notes and learning resources
```
