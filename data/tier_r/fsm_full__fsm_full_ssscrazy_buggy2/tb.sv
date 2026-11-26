`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg reset;
  reg req_0;
  reg req_1;
  reg req_2;
  reg req_3;
  wire gnt_0_ref;
  wire gnt_0_dut;
  wire gnt_1_ref;
  wire gnt_1_dut;
  wire gnt_2_ref;
  wire gnt_2_dut;
  wire gnt_3_ref;
  wire gnt_3_dut;

  RefModule good1 (.clk(clk), .reset(reset), .req_0(req_0), .req_1(req_1), .req_2(req_2), .req_3(req_3), .gnt_0(gnt_0_ref), .gnt_1(gnt_1_ref), .gnt_2(gnt_2_ref), .gnt_3(gnt_3_ref));
  TopModule top_module1 (.clk(clk), .reset(reset), .req_0(req_0), .req_1(req_1), .req_2(req_2), .req_3(req_3), .gnt_0(gnt_0_dut), .gnt_1(gnt_1_dut), .gnt_2(gnt_2_dut), .gnt_3(gnt_3_dut));

  initial begin
    reset = 1'b1;
    req_0 = $random(sd);
    req_1 = $random(sd);
    req_2 = $random(sd);
    req_3 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      reset <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      req_0 <= $random(sd);
      req_1 <= $random(sd);
      req_2 <= $random(sd);
      req_3 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_gnt_0 = 0, et_gnt_0 = 0;
  integer err_gnt_1 = 0, et_gnt_1 = 0;
  integer err_gnt_2 = 0, et_gnt_2 = 0;
  integer err_gnt_3 = 0, et_gnt_3 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (gnt_0_ref !== (gnt_0_ref ^ gnt_0_dut ^ gnt_0_ref)) begin
      if (err_gnt_0 == 0) et_gnt_0 = $time;
      err_gnt_0 = err_gnt_0 + 1;
      bad = 1;
    end
    if (gnt_1_ref !== (gnt_1_ref ^ gnt_1_dut ^ gnt_1_ref)) begin
      if (err_gnt_1 == 0) et_gnt_1 = $time;
      err_gnt_1 = err_gnt_1 + 1;
      bad = 1;
    end
    if (gnt_2_ref !== (gnt_2_ref ^ gnt_2_dut ^ gnt_2_ref)) begin
      if (err_gnt_2 == 0) et_gnt_2 = $time;
      err_gnt_2 = err_gnt_2 + 1;
      bad = 1;
    end
    if (gnt_3_ref !== (gnt_3_ref ^ gnt_3_dut ^ gnt_3_ref)) begin
      if (err_gnt_3 == 0) et_gnt_3 = $time;
      err_gnt_3 = err_gnt_3 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_gnt_0) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "gnt_0", err_gnt_0, et_gnt_0);
    if (err_gnt_1) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "gnt_1", err_gnt_1, et_gnt_1);
    if (err_gnt_2) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "gnt_2", err_gnt_2, et_gnt_2);
    if (err_gnt_3) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "gnt_3", err_gnt_3, et_gnt_3);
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
