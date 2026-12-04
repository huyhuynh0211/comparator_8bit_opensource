`timescale 1ns/1ps
module comparator_8bit_tb;
  reg  [7:0] A, B;
  wire       LT, EQ, GT;

  integer i, j, errors, total;
  reg exp_lt, exp_eq, exp_gt;

  // VDD/GND để hở như trong tb của repo (mô phỏng logic không cần).
  comparator_8bit dut (.A(A), .B(B), .LT(LT), .EQ(EQ), .GT(GT));

  initial begin
    $dumpfile("comparator_8bit.vcd");
    $dumpvars(0, comparator_8bit_tb);
    errors = 0;
    total  = 0;

    for (i = 0; i < 256; i = i + 1) begin
      for (j = 0; j < 256; j = j + 1) begin
        A = i[7:0];
        B = j[7:0];
        #10;
        exp_lt = ($signed(A) <  $signed(B));
        exp_eq = ($signed(A) == $signed(B));
        exp_gt = ($signed(A) >  $signed(B));
        total = total + 1;
        if ({LT, EQ, GT} !== {exp_lt, exp_eq, exp_gt}) begin
          errors = errors + 1;
          $display("FAIL: A=%0d B=%0d -> LT=%b EQ=%b GT=%b (expect %b%b%b)",
                   $signed(A), $signed(B), LT, EQ, GT, exp_lt, exp_eq, exp_gt);
        end
      end
    end

    if (errors == 0)
      $display("---------------------------------------");
    if (errors == 0)
      $display("TEST PASSED: All %0d cases successful!", total);
    else
      $display("TEST FAILED: %0d errors / %0d cases", errors, total);
    $finish;
  end
endmodule

