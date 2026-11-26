`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg rstn;
  reg t;
  wire q_ref;
  wire q_dut;

  RefModule good1 (.clk(clk), .rstn(rstn), .t(t), .q(q_ref));
  TopModule top_module1 (.clk(clk), .rstn(rstn), .t(t), .q(q_dut));

  initial begin
    rstn = 1'b0;
    t = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      rstn <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      t <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_q = 0, et_q = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (q_ref !== (q_ref ^ q_dut ^ q_ref)) begin
      if (err_q == 0) et_q = $time;
      err_q = err_q + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_q) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "q", err_q, et_q);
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
