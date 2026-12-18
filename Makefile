# rv32i-cpu: simulation with Icarus Verilog
#
#   make test        run every testbench in tb/ (tb_<name>.sv)
#   make sim-alu     run only tb/tb_alu.sv
#   make wave-alu    run tb_alu, then open its waveform in GTKWave
#   make clean       delete build/
#
# A testbench passes when it prints "TEST PASSED".

IVERILOG ?= iverilog
VVP      ?= vvp
GTKWAVE  ?= gtkwave
IVFLAGS  := -g2012 -Wall

BUILD := build

# The package must be compiled before the modules that import it.
PKG   := rtl/rv32i_pkg.sv
RTL   := $(PKG) $(filter-out $(PKG),$(wildcard rtl/*.sv))
TBS   := $(wildcard tb/tb_*.sv)
TESTS := $(patsubst tb/tb_%.sv,%,$(TBS))

.PHONY: all test clean
.SECONDARY:

all: test

test: $(addprefix sim-,$(TESTS))
	@echo "All testbenches passed: $(TESTS)"

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/tb_%.vvp: tb/tb_%.sv $(RTL) | $(BUILD)
	$(IVERILOG) $(IVFLAGS) -s tb_$* -o $@ $(RTL) $<

sim-%: $(BUILD)/tb_%.vvp
	$(VVP) -n $< | tee $(BUILD)/tb_$*.log
	@grep -q "TEST PASSED" $(BUILD)/tb_$*.log || { echo "tb_$* FAILED"; exit 1; }

wave-%: sim-%
	$(GTKWAVE) $(BUILD)/tb_$*.vcd &

clean:
	rm -rf $(BUILD)
