// Testbench for rtl/alu.sv.
// Run: make sim-alu    Waveform: make wave-alu
`timescale 1ns/1ps

module tb_alu;
  import rv32i_pkg::*;

  logic [31:0] a, b, result;
  alu_op_e     op;
  logic        zero;

  integer checks = 0;
  integer errors = 0;

  alu dut (
    .a      (a),
    .b      (b),
    .op     (op),
    .result (result),
    .zero   (zero)
  );

  // Apply one operation and compare the result with the expected value.
  task automatic check(input alu_op_e t_op, input logic [31:0] t_a,
                       input logic [31:0] t_b, input logic [31:0] expected);
    begin
      op = t_op;
      a  = t_a;
      b  = t_b;
      #1;
      checks = checks + 1;
      if (result !== expected || zero !== (expected == 32'd0)) begin
        errors = errors + 1;
        $display("FAIL op=%0d a=%h b=%h : got result=%h zero=%b, expected %h",
                 t_op, t_a, t_b, result, zero, expected);
      end
    end
  endtask

  initial begin
    $dumpfile("build/tb_alu.vcd");
    $dumpvars(0, tb_alu);

    // Two examples to show the format.
    check(ALU_ADD, 32'd2, 32'd3, 32'd5);
    check(ALU_SUB, 32'd5, 32'd5, 32'd0);   // also checks zero = 1

    // TODO (you): add checks for every operation. Aim for the corner cases:
    //   - ADD/SUB overflow (32'hFFFF_FFFF + 1, 0 - 1)
    //   - SLT vs SLTU on negative numbers (32'hFFFF_FFFF vs 1)
    //   - SRA vs SRL on a negative number
    //   - shift amounts of 0, 31, and b with bits above bit 4 set (32'd33)

    if (errors == 0)
      $display("TEST PASSED (%0d checks)", checks);
    else
      $display("TEST FAILED (%0d of %0d checks failed)", errors, checks);
    $finish;
  end

endmodule
