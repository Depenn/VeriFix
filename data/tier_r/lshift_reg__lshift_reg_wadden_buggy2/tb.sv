`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg rstn;
  reg [7:0] load_val;
  reg load_en;
  wire [7:0] op_ref;
  wire [7:0] op_dut;

  RefModule good1 (.clk(clk), .rstn(rstn), .load_val(load_val), .load_en(load_en), .op(op_ref));
  TopModule top_module1 (.clk(clk), .rstn(rstn), .load_val(load_val), .load_en(load_en), .op(op_dut));

  initial begin
    rstn = 1'b0;
    load_val = $random(sd);
    load_en = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      rstn <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      load_val <= $random(sd);
      load_en <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_op = 0, et_op = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (op_ref !== (op_ref ^ op_dut ^ op_ref)) begin
      if (err_op == 0) et_op = $time;
      err_op = err_op + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_op) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "op", err_op, et_op);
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
