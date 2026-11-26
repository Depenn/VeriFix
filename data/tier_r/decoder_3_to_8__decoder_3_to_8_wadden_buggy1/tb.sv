`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;  // hanya penanda waktu sampel; DUT tidak memakai clk
  integer sd = 42;
  reg A;
  reg B;
  reg C;
  reg en;
  wire Y7_ref;
  wire Y7_dut;
  wire Y6_ref;
  wire Y6_dut;
  wire Y5_ref;
  wire Y5_dut;
  wire Y4_ref;
  wire Y4_dut;
  wire Y3_ref;
  wire Y3_dut;
  wire Y2_ref;
  wire Y2_dut;
  wire Y1_ref;
  wire Y1_dut;
  wire Y0_ref;
  wire Y0_dut;

  RefModule good1 (.A(A), .B(B), .C(C), .en(en), .Y7(Y7_ref), .Y6(Y6_ref), .Y5(Y5_ref), .Y4(Y4_ref), .Y3(Y3_ref), .Y2(Y2_ref), .Y1(Y1_ref), .Y0(Y0_ref));
  TopModule top_module1 (.A(A), .B(B), .C(C), .en(en), .Y7(Y7_dut), .Y6(Y6_dut), .Y5(Y5_dut), .Y4(Y4_dut), .Y3(Y3_dut), .Y2(Y2_dut), .Y1(Y1_dut), .Y0(Y0_dut));

  initial begin
    A = $random(sd);
    B = $random(sd);
    C = $random(sd);
    en = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      A <= $random(sd);
      B <= $random(sd);
      C <= $random(sd);
      en <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_Y7 = 0, et_Y7 = 0;
  integer err_Y6 = 0, et_Y6 = 0;
  integer err_Y5 = 0, et_Y5 = 0;
  integer err_Y4 = 0, et_Y4 = 0;
  integer err_Y3 = 0, et_Y3 = 0;
  integer err_Y2 = 0, et_Y2 = 0;
  integer err_Y1 = 0, et_Y1 = 0;
  integer err_Y0 = 0, et_Y0 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (Y7_ref !== (Y7_ref ^ Y7_dut ^ Y7_ref)) begin
      if (err_Y7 == 0) et_Y7 = $time;
      err_Y7 = err_Y7 + 1;
      bad = 1;
    end
    if (Y6_ref !== (Y6_ref ^ Y6_dut ^ Y6_ref)) begin
      if (err_Y6 == 0) et_Y6 = $time;
      err_Y6 = err_Y6 + 1;
      bad = 1;
    end
    if (Y5_ref !== (Y5_ref ^ Y5_dut ^ Y5_ref)) begin
      if (err_Y5 == 0) et_Y5 = $time;
      err_Y5 = err_Y5 + 1;
      bad = 1;
    end
    if (Y4_ref !== (Y4_ref ^ Y4_dut ^ Y4_ref)) begin
      if (err_Y4 == 0) et_Y4 = $time;
      err_Y4 = err_Y4 + 1;
      bad = 1;
    end
    if (Y3_ref !== (Y3_ref ^ Y3_dut ^ Y3_ref)) begin
      if (err_Y3 == 0) et_Y3 = $time;
      err_Y3 = err_Y3 + 1;
      bad = 1;
    end
    if (Y2_ref !== (Y2_ref ^ Y2_dut ^ Y2_ref)) begin
      if (err_Y2 == 0) et_Y2 = $time;
      err_Y2 = err_Y2 + 1;
      bad = 1;
    end
    if (Y1_ref !== (Y1_ref ^ Y1_dut ^ Y1_ref)) begin
      if (err_Y1 == 0) et_Y1 = $time;
      err_Y1 = err_Y1 + 1;
      bad = 1;
    end
    if (Y0_ref !== (Y0_ref ^ Y0_dut ^ Y0_ref)) begin
      if (err_Y0 == 0) et_Y0 = $time;
      err_Y0 = err_Y0 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_Y7) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y7", err_Y7, et_Y7);
    if (err_Y6) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y6", err_Y6, et_Y6);
    if (err_Y5) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y5", err_Y5, et_Y5);
    if (err_Y4) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y4", err_Y4, et_Y4);
    if (err_Y3) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y3", err_Y3, et_Y3);
    if (err_Y2) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y2", err_Y2, et_Y2);
    if (err_Y1) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y1", err_Y1, et_Y1);
    if (err_Y0) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "Y0", err_Y0, et_Y0);
    $display("Hint: Total mismatched samples is %1d out of %1d samples\n", errors, clocks);
    $display("Simulation finished at %0d ps", $time);
    $display("Mismatches: %1d in %1d samples", errors, clocks);
  end

  initial begin
    #1000000
    $display("TIMEOUT");
    $finish();
  end

endmodule
