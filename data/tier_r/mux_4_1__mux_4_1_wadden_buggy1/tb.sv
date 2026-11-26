`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;  // hanya penanda waktu sampel; DUT tidak memakai clk
  integer sd = 42;
  reg [3:0] a;
  reg [3:0] b;
  reg [3:0] c;
  reg [3:0] d;
  reg [1:0] sel;
  wire [3:0] out_ref;
  wire [3:0] out_dut;

  RefModule good1 (.a(a), .b(b), .c(c), .d(d), .sel(sel), .out(out_ref));
  TopModule top_module1 (.a(a), .b(b), .c(c), .d(d), .sel(sel), .out(out_dut));

  initial begin
    a = $random(sd);
    b = $random(sd);
    c = $random(sd);
    d = $random(sd);
    sel = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      a <= $random(sd);
      b <= $random(sd);
      c <= $random(sd);
      d <= $random(sd);
      sel <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_out = 0, et_out = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (out_ref !== (out_ref ^ out_dut ^ out_ref)) begin
      if (err_out == 0) et_out = $time;
      err_out = err_out + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_out) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "out", err_out, et_out);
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
