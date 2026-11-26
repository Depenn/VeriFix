`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg reset;
  reg enable;
  wire [3:0] counter_out_ref;
  wire [3:0] counter_out_dut;
  wire overflow_out_ref;
  wire overflow_out_dut;

  RefModule good1 (.clk(clk), .reset(reset), .enable(enable), .counter_out(counter_out_ref), .overflow_out(overflow_out_ref));
  TopModule top_module1 (.clk(clk), .reset(reset), .enable(enable), .counter_out(counter_out_dut), .overflow_out(overflow_out_dut));

  initial begin
    reset = 1'b1;
    enable = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      reset <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      enable <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_counter_out = 0, et_counter_out = 0;
  integer err_overflow_out = 0, et_overflow_out = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (counter_out_ref !== (counter_out_ref ^ counter_out_dut ^ counter_out_ref)) begin
      if (err_counter_out == 0) et_counter_out = $time;
      err_counter_out = err_counter_out + 1;
      bad = 1;
    end
    if (overflow_out_ref !== (overflow_out_ref ^ overflow_out_dut ^ overflow_out_ref)) begin
      if (err_overflow_out == 0) et_overflow_out = $time;
      err_overflow_out = err_overflow_out + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_counter_out) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "counter_out", err_counter_out, et_counter_out);
    if (err_overflow_out) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "overflow_out", err_overflow_out, et_overflow_out);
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
