# rv32i-cpu

A RISC-V processor implementing the RV32I base integer instruction set,
written in SystemVerilog and verified in simulation.

**Status:** in progress, building the single-cycle datapath.

## Roadmap
- [ ] v1: single-cycle core running a hand-written assembly program
- [ ] v2: passes the official `rv32ui` compliance tests (riscv-tests)
- [ ] v3: runs C programs compiled with the RISC-V GCC toolchain
- [ ] v4: 5-stage pipeline with hazard detection and forwarding

## Running the tests
Requires [Icarus Verilog](https://steveicarus.github.io/iverilog/) and
`make` (on Windows, use WSL). GTKWave is optional, for waveforms.

```sh
make test        # run every testbench
make wave-alu    # run the ALU testbench and open its waveform
```

## Layout
| Folder      | Contents                                  |
|-------------|-------------------------------------------|
| `rtl/`      | processor source (SystemVerilog)          |
| `tb/`       | testbenches                               |
| `programs/` | test programs (assembly, C) and hex files |
| `docs/`     | design notes                              |
