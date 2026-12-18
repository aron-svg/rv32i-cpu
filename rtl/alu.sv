// 32-bit ALU for RV32I.
//
// TODO (you): implement every operation in rv32i_pkg::alu_op_e.
//   - Purely combinational: use always_comb or assign.
//   - Shifts use only the low 5 bits of b.
//   - SLT compares as signed, SLTU as unsigned.
//   - SRA keeps the sign bit (look up $signed and >>>).
// Run `make sim-alu` to check your work against tb/tb_alu.sv.
module alu
  import rv32i_pkg::*;
(
  input  logic [31:0] a,
  input  logic [31:0] b,
  input  alu_op_e     op,
  output logic [31:0] result,
  output logic        zero      // 1 when result == 0 (used by branches)
);

  // Placeholder so the project compiles. Replace with your implementation.
  assign result = 32'd0;
  assign zero   = (result == 32'd0);

endmodule
