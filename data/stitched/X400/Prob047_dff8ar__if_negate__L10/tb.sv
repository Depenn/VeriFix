`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n090;
  reg n037;
  reg n326;
  reg n211;
  reg n713;
  reg [1:0] n104;
  reg n839;
  reg n354;
  reg n803;
  reg [3:0] n204;
  reg n675;
  reg [99:0] n160;
  reg [3:0] n969;
  reg n620;
  reg [63:0] n677;
  reg [99:0] n710;
  reg n107;
  reg [9:0] n212;
  reg [1023:0] n915;
  reg n091;
  reg [7:0] n809;
  reg n798;
  reg n834;
  reg n075;
  reg n985;
  reg n120;
  reg n284;
  reg n671;
  reg n903;
  reg n830;
  reg [1:0] n442;
  reg [7:0] n291;
  reg n305;
  reg n168;
  reg [7:0] n541;
  reg n631;
  reg n219;
  reg n466;
  reg n320;
  reg [511:0] n244;
  reg [3:0] n337;
  reg [3:0] n146;
  reg n928;
  reg [2:0] n685;
  reg n805;
  reg [3:0] n322;
  reg [3:0] n763;
  reg n775;
  reg n190;
  reg n758;
  reg n133;
  reg n025;
  reg n088;
  reg n616;
  reg n313;
  wire n110_ref;
  wire n110_dut;
  wire [3:0] n890_ref;
  wire [3:0] n890_dut;
  wire n624_ref;
  wire n624_dut;
  wire [1:0] n246_ref;
  wire [1:0] n246_dut;
  wire n480_ref;
  wire n480_dut;
  wire n544_ref;
  wire n544_dut;
  wire [7:0] n892_ref;
  wire [7:0] n892_dut;
  wire n663_ref;
  wire n663_dut;
  wire n038_ref;
  wire n038_dut;
  wire n770_ref;
  wire n770_dut;
  wire n919_ref;
  wire n919_dut;
  wire [7:0] n621_ref;
  wire [7:0] n621_dut;
  wire n410_ref;
  wire n410_dut;
  wire n955_ref;
  wire n955_dut;
  wire [3:0] n282_ref;
  wire [3:0] n282_dut;
  wire [15:0] n432_ref;
  wire [15:0] n432_dut;
  wire [63:0] n629_ref;
  wire [63:0] n629_dut;
  wire [3:0] n996_ref;
  wire [3:0] n996_dut;
  wire n599_ref;
  wire n599_dut;
  wire n558_ref;
  wire n558_dut;
  wire n557_ref;
  wire n557_dut;
  wire [3:0] n161_ref;
  wire [3:0] n161_dut;
  wire n293_ref;
  wire n293_dut;
  wire n717_ref;
  wire n717_dut;
  wire n727_ref;
  wire n727_dut;
  wire n687_ref;
  wire n687_dut;
  wire n428_ref;
  wire n428_dut;
  wire [99:0] n494_ref;
  wire [99:0] n494_dut;
  wire n033_ref;
  wire n033_dut;
  wire n673_ref;
  wire n673_dut;
  wire n614_ref;
  wire n614_dut;
  wire n836_ref;
  wire n836_dut;
  wire [3:0] n788_ref;
  wire [3:0] n788_dut;
  wire n348_ref;
  wire n348_dut;
  wire n580_ref;
  wire n580_dut;
  wire [3:0] n159_ref;
  wire [3:0] n159_dut;
  wire n612_ref;
  wire n612_dut;
  wire n155_ref;
  wire n155_dut;
  wire [15:0] n780_ref;
  wire [15:0] n780_dut;
  wire n984_ref;
  wire n984_dut;
  wire n935_ref;
  wire n935_dut;
  wire [3:1] n179_ref;
  wire [3:1] n179_dut;
  wire [3:0] n608_ref;
  wire [3:0] n608_dut;
  wire n408_ref;
  wire n408_dut;
  wire [511:0] n637_ref;
  wire [511:0] n637_dut;
  wire n356_ref;
  wire n356_dut;

  RefModule good1 (.clk(clk), .n090(n090), .n037(n037), .n326(n326), .n211(n211), .n713(n713), .n104(n104), .n839(n839), .n354(n354), .n803(n803), .n204(n204), .n675(n675), .n160(n160), .n969(n969), .n620(n620), .n677(n677), .n710(n710), .n107(n107), .n212(n212), .n915(n915), .n091(n091), .n809(n809), .n798(n798), .n834(n834), .n075(n075), .n985(n985), .n120(n120), .n284(n284), .n671(n671), .n903(n903), .n830(n830), .n442(n442), .n291(n291), .n305(n305), .n168(n168), .n541(n541), .n631(n631), .n219(n219), .n466(n466), .n320(n320), .n244(n244), .n337(n337), .n146(n146), .n928(n928), .n685(n685), .n805(n805), .n322(n322), .n763(n763), .n775(n775), .n190(n190), .n758(n758), .n133(n133), .n025(n025), .n088(n088), .n616(n616), .n313(n313), .n110(n110_ref), .n890(n890_ref), .n624(n624_ref), .n246(n246_ref), .n480(n480_ref), .n544(n544_ref), .n892(n892_ref), .n663(n663_ref), .n038(n038_ref), .n770(n770_ref), .n919(n919_ref), .n621(n621_ref), .n410(n410_ref), .n955(n955_ref), .n282(n282_ref), .n432(n432_ref), .n629(n629_ref), .n996(n996_ref), .n599(n599_ref), .n558(n558_ref), .n557(n557_ref), .n161(n161_ref), .n293(n293_ref), .n717(n717_ref), .n727(n727_ref), .n687(n687_ref), .n428(n428_ref), .n494(n494_ref), .n033(n033_ref), .n673(n673_ref), .n614(n614_ref), .n836(n836_ref), .n788(n788_ref), .n348(n348_ref), .n580(n580_ref), .n159(n159_ref), .n612(n612_ref), .n155(n155_ref), .n780(n780_ref), .n984(n984_ref), .n935(n935_ref), .n179(n179_ref), .n608(n608_ref), .n408(n408_ref), .n637(n637_ref), .n356(n356_ref));
  TopModule top_module1 (.clk(clk), .n090(n090), .n037(n037), .n326(n326), .n211(n211), .n713(n713), .n104(n104), .n839(n839), .n354(n354), .n803(n803), .n204(n204), .n675(n675), .n160(n160), .n969(n969), .n620(n620), .n677(n677), .n710(n710), .n107(n107), .n212(n212), .n915(n915), .n091(n091), .n809(n809), .n798(n798), .n834(n834), .n075(n075), .n985(n985), .n120(n120), .n284(n284), .n671(n671), .n903(n903), .n830(n830), .n442(n442), .n291(n291), .n305(n305), .n168(n168), .n541(n541), .n631(n631), .n219(n219), .n466(n466), .n320(n320), .n244(n244), .n337(n337), .n146(n146), .n928(n928), .n685(n685), .n805(n805), .n322(n322), .n763(n763), .n775(n775), .n190(n190), .n758(n758), .n133(n133), .n025(n025), .n088(n088), .n616(n616), .n313(n313), .n110(n110_dut), .n890(n890_dut), .n624(n624_dut), .n246(n246_dut), .n480(n480_dut), .n544(n544_dut), .n892(n892_dut), .n663(n663_dut), .n038(n038_dut), .n770(n770_dut), .n919(n919_dut), .n621(n621_dut), .n410(n410_dut), .n955(n955_dut), .n282(n282_dut), .n432(n432_dut), .n629(n629_dut), .n996(n996_dut), .n599(n599_dut), .n558(n558_dut), .n557(n557_dut), .n161(n161_dut), .n293(n293_dut), .n717(n717_dut), .n727(n727_dut), .n687(n687_dut), .n428(n428_dut), .n494(n494_dut), .n033(n033_dut), .n673(n673_dut), .n614(n614_dut), .n836(n836_dut), .n788(n788_dut), .n348(n348_dut), .n580(n580_dut), .n159(n159_dut), .n612(n612_dut), .n155(n155_dut), .n780(n780_dut), .n984(n984_dut), .n935(n935_dut), .n179(n179_dut), .n608(n608_dut), .n408(n408_dut), .n637(n637_dut), .n356(n356_dut));

  initial begin
    n090 = $random(sd);
    n037 = $random(sd);
    n326 = $random(sd);
    n211 = 1'b1;
    n713 = 1'b1;
    n104 = $random(sd);
    n839 = $random(sd);
    n354 = $random(sd);
    n803 = $random(sd);
    n204 = $random(sd);
    n675 = $random(sd);
    n160 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n969 = $random(sd);
    n620 = $random(sd);
    n677 = {$random(sd), $random(sd)};
    n710 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n107 = $random(sd);
    n212 = $random(sd);
    n915 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n091 = 1'b1;
    n809 = $random(sd);
    n798 = 1'b1;
    n834 = $random(sd);
    n075 = 1'b1;
    n985 = $random(sd);
    n120 = $random(sd);
    n284 = $random(sd);
    n671 = $random(sd);
    n903 = $random(sd);
    n830 = $random(sd);
    n442 = $random(sd);
    n291 = $random(sd);
    n305 = $random(sd);
    n168 = $random(sd);
    n541 = $random(sd);
    n631 = 1'b1;
    n219 = $random(sd);
    n466 = 1'b1;
    n320 = $random(sd);
    n244 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n337 = $random(sd);
    n146 = $random(sd);
    n928 = $random(sd);
    n685 = $random(sd);
    n805 = 1'b1;
    n322 = $random(sd);
    n763 = $random(sd);
    n775 = $random(sd);
    n190 = 1'b1;
    n758 = 1'b1;
    n133 = $random(sd);
    n025 = 1'b1;
    n088 = $random(sd);
    n616 = $random(sd);
    n313 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n090 <= $random(sd);
      n037 <= $random(sd);
      n326 <= $random(sd);
      n211 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n713 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n104 <= $random(sd);
      n839 <= $random(sd);
      n354 <= $random(sd);
      n803 <= $random(sd);
      n204 <= $random(sd);
      n675 <= $random(sd);
      n160 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n969 <= $random(sd);
      n620 <= $random(sd);
      n677 <= {$random(sd), $random(sd)};
      n710 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n107 <= $random(sd);
      n212 <= $random(sd);
      n915 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n091 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n809 <= $random(sd);
      n798 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n834 <= $random(sd);
      n075 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n985 <= $random(sd);
      n120 <= $random(sd);
      n284 <= $random(sd);
      n671 <= $random(sd);
      n903 <= $random(sd);
      n830 <= $random(sd);
      n442 <= $random(sd);
      n291 <= $random(sd);
      n305 <= $random(sd);
      n168 <= $random(sd);
      n541 <= $random(sd);
      n631 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n219 <= $random(sd);
      n466 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n320 <= $random(sd);
      n244 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n337 <= $random(sd);
      n146 <= $random(sd);
      n928 <= $random(sd);
      n685 <= $random(sd);
      n805 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n322 <= $random(sd);
      n763 <= $random(sd);
      n775 <= $random(sd);
      n190 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n758 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n133 <= $random(sd);
      n025 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n088 <= $random(sd);
      n616 <= $random(sd);
      n313 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n110 = 0, et_n110 = 0;
  integer err_n890 = 0, et_n890 = 0;
  integer err_n624 = 0, et_n624 = 0;
  integer err_n246 = 0, et_n246 = 0;
  integer err_n480 = 0, et_n480 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n892 = 0, et_n892 = 0;
  integer err_n663 = 0, et_n663 = 0;
  integer err_n038 = 0, et_n038 = 0;
  integer err_n770 = 0, et_n770 = 0;
  integer err_n919 = 0, et_n919 = 0;
  integer err_n621 = 0, et_n621 = 0;
  integer err_n410 = 0, et_n410 = 0;
  integer err_n955 = 0, et_n955 = 0;
  integer err_n282 = 0, et_n282 = 0;
  integer err_n432 = 0, et_n432 = 0;
  integer err_n629 = 0, et_n629 = 0;
  integer err_n996 = 0, et_n996 = 0;
  integer err_n599 = 0, et_n599 = 0;
  integer err_n558 = 0, et_n558 = 0;
  integer err_n557 = 0, et_n557 = 0;
  integer err_n161 = 0, et_n161 = 0;
  integer err_n293 = 0, et_n293 = 0;
  integer err_n717 = 0, et_n717 = 0;
  integer err_n727 = 0, et_n727 = 0;
  integer err_n687 = 0, et_n687 = 0;
  integer err_n428 = 0, et_n428 = 0;
  integer err_n494 = 0, et_n494 = 0;
  integer err_n033 = 0, et_n033 = 0;
  integer err_n673 = 0, et_n673 = 0;
  integer err_n614 = 0, et_n614 = 0;
  integer err_n836 = 0, et_n836 = 0;
  integer err_n788 = 0, et_n788 = 0;
  integer err_n348 = 0, et_n348 = 0;
  integer err_n580 = 0, et_n580 = 0;
  integer err_n159 = 0, et_n159 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n155 = 0, et_n155 = 0;
  integer err_n780 = 0, et_n780 = 0;
  integer err_n984 = 0, et_n984 = 0;
  integer err_n935 = 0, et_n935 = 0;
  integer err_n179 = 0, et_n179 = 0;
  integer err_n608 = 0, et_n608 = 0;
  integer err_n408 = 0, et_n408 = 0;
  integer err_n637 = 0, et_n637 = 0;
  integer err_n356 = 0, et_n356 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n110_ref !== (n110_ref ^ n110_dut ^ n110_ref)) begin
      if (err_n110 == 0) et_n110 = $time;
      err_n110 = err_n110 + 1;
      bad = 1;
    end
    if (n890_ref !== (n890_ref ^ n890_dut ^ n890_ref)) begin
      if (err_n890 == 0) et_n890 = $time;
      err_n890 = err_n890 + 1;
      bad = 1;
    end
    if (n624_ref !== (n624_ref ^ n624_dut ^ n624_ref)) begin
      if (err_n624 == 0) et_n624 = $time;
      err_n624 = err_n624 + 1;
      bad = 1;
    end
    if (n246_ref !== (n246_ref ^ n246_dut ^ n246_ref)) begin
      if (err_n246 == 0) et_n246 = $time;
      err_n246 = err_n246 + 1;
      bad = 1;
    end
    if (n480_ref !== (n480_ref ^ n480_dut ^ n480_ref)) begin
      if (err_n480 == 0) et_n480 = $time;
      err_n480 = err_n480 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n892_ref !== (n892_ref ^ n892_dut ^ n892_ref)) begin
      if (err_n892 == 0) et_n892 = $time;
      err_n892 = err_n892 + 1;
      bad = 1;
    end
    if (n663_ref !== (n663_ref ^ n663_dut ^ n663_ref)) begin
      if (err_n663 == 0) et_n663 = $time;
      err_n663 = err_n663 + 1;
      bad = 1;
    end
    if (n038_ref !== (n038_ref ^ n038_dut ^ n038_ref)) begin
      if (err_n038 == 0) et_n038 = $time;
      err_n038 = err_n038 + 1;
      bad = 1;
    end
    if (n770_ref !== (n770_ref ^ n770_dut ^ n770_ref)) begin
      if (err_n770 == 0) et_n770 = $time;
      err_n770 = err_n770 + 1;
      bad = 1;
    end
    if (n919_ref !== (n919_ref ^ n919_dut ^ n919_ref)) begin
      if (err_n919 == 0) et_n919 = $time;
      err_n919 = err_n919 + 1;
      bad = 1;
    end
    if (n621_ref !== (n621_ref ^ n621_dut ^ n621_ref)) begin
      if (err_n621 == 0) et_n621 = $time;
      err_n621 = err_n621 + 1;
      bad = 1;
    end
    if (n410_ref !== (n410_ref ^ n410_dut ^ n410_ref)) begin
      if (err_n410 == 0) et_n410 = $time;
      err_n410 = err_n410 + 1;
      bad = 1;
    end
    if (n955_ref !== (n955_ref ^ n955_dut ^ n955_ref)) begin
      if (err_n955 == 0) et_n955 = $time;
      err_n955 = err_n955 + 1;
      bad = 1;
    end
    if (n282_ref !== (n282_ref ^ n282_dut ^ n282_ref)) begin
      if (err_n282 == 0) et_n282 = $time;
      err_n282 = err_n282 + 1;
      bad = 1;
    end
    if (n432_ref !== (n432_ref ^ n432_dut ^ n432_ref)) begin
      if (err_n432 == 0) et_n432 = $time;
      err_n432 = err_n432 + 1;
      bad = 1;
    end
    if (n629_ref !== (n629_ref ^ n629_dut ^ n629_ref)) begin
      if (err_n629 == 0) et_n629 = $time;
      err_n629 = err_n629 + 1;
      bad = 1;
    end
    if (n996_ref !== (n996_ref ^ n996_dut ^ n996_ref)) begin
      if (err_n996 == 0) et_n996 = $time;
      err_n996 = err_n996 + 1;
      bad = 1;
    end
    if (n599_ref !== (n599_ref ^ n599_dut ^ n599_ref)) begin
      if (err_n599 == 0) et_n599 = $time;
      err_n599 = err_n599 + 1;
      bad = 1;
    end
    if (n558_ref !== (n558_ref ^ n558_dut ^ n558_ref)) begin
      if (err_n558 == 0) et_n558 = $time;
      err_n558 = err_n558 + 1;
      bad = 1;
    end
    if (n557_ref !== (n557_ref ^ n557_dut ^ n557_ref)) begin
      if (err_n557 == 0) et_n557 = $time;
      err_n557 = err_n557 + 1;
      bad = 1;
    end
    if (n161_ref !== (n161_ref ^ n161_dut ^ n161_ref)) begin
      if (err_n161 == 0) et_n161 = $time;
      err_n161 = err_n161 + 1;
      bad = 1;
    end
    if (n293_ref !== (n293_ref ^ n293_dut ^ n293_ref)) begin
      if (err_n293 == 0) et_n293 = $time;
      err_n293 = err_n293 + 1;
      bad = 1;
    end
    if (n717_ref !== (n717_ref ^ n717_dut ^ n717_ref)) begin
      if (err_n717 == 0) et_n717 = $time;
      err_n717 = err_n717 + 1;
      bad = 1;
    end
    if (n727_ref !== (n727_ref ^ n727_dut ^ n727_ref)) begin
      if (err_n727 == 0) et_n727 = $time;
      err_n727 = err_n727 + 1;
      bad = 1;
    end
    if (n687_ref !== (n687_ref ^ n687_dut ^ n687_ref)) begin
      if (err_n687 == 0) et_n687 = $time;
      err_n687 = err_n687 + 1;
      bad = 1;
    end
    if (n428_ref !== (n428_ref ^ n428_dut ^ n428_ref)) begin
      if (err_n428 == 0) et_n428 = $time;
      err_n428 = err_n428 + 1;
      bad = 1;
    end
    if (n494_ref !== (n494_ref ^ n494_dut ^ n494_ref)) begin
      if (err_n494 == 0) et_n494 = $time;
      err_n494 = err_n494 + 1;
      bad = 1;
    end
    if (n033_ref !== (n033_ref ^ n033_dut ^ n033_ref)) begin
      if (err_n033 == 0) et_n033 = $time;
      err_n033 = err_n033 + 1;
      bad = 1;
    end
    if (n673_ref !== (n673_ref ^ n673_dut ^ n673_ref)) begin
      if (err_n673 == 0) et_n673 = $time;
      err_n673 = err_n673 + 1;
      bad = 1;
    end
    if (n614_ref !== (n614_ref ^ n614_dut ^ n614_ref)) begin
      if (err_n614 == 0) et_n614 = $time;
      err_n614 = err_n614 + 1;
      bad = 1;
    end
    if (n836_ref !== (n836_ref ^ n836_dut ^ n836_ref)) begin
      if (err_n836 == 0) et_n836 = $time;
      err_n836 = err_n836 + 1;
      bad = 1;
    end
    if (n788_ref !== (n788_ref ^ n788_dut ^ n788_ref)) begin
      if (err_n788 == 0) et_n788 = $time;
      err_n788 = err_n788 + 1;
      bad = 1;
    end
    if (n348_ref !== (n348_ref ^ n348_dut ^ n348_ref)) begin
      if (err_n348 == 0) et_n348 = $time;
      err_n348 = err_n348 + 1;
      bad = 1;
    end
    if (n580_ref !== (n580_ref ^ n580_dut ^ n580_ref)) begin
      if (err_n580 == 0) et_n580 = $time;
      err_n580 = err_n580 + 1;
      bad = 1;
    end
    if (n159_ref !== (n159_ref ^ n159_dut ^ n159_ref)) begin
      if (err_n159 == 0) et_n159 = $time;
      err_n159 = err_n159 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n155_ref !== (n155_ref ^ n155_dut ^ n155_ref)) begin
      if (err_n155 == 0) et_n155 = $time;
      err_n155 = err_n155 + 1;
      bad = 1;
    end
    if (n780_ref !== (n780_ref ^ n780_dut ^ n780_ref)) begin
      if (err_n780 == 0) et_n780 = $time;
      err_n780 = err_n780 + 1;
      bad = 1;
    end
    if (n984_ref !== (n984_ref ^ n984_dut ^ n984_ref)) begin
      if (err_n984 == 0) et_n984 = $time;
      err_n984 = err_n984 + 1;
      bad = 1;
    end
    if (n935_ref !== (n935_ref ^ n935_dut ^ n935_ref)) begin
      if (err_n935 == 0) et_n935 = $time;
      err_n935 = err_n935 + 1;
      bad = 1;
    end
    if (n179_ref !== (n179_ref ^ n179_dut ^ n179_ref)) begin
      if (err_n179 == 0) et_n179 = $time;
      err_n179 = err_n179 + 1;
      bad = 1;
    end
    if (n608_ref !== (n608_ref ^ n608_dut ^ n608_ref)) begin
      if (err_n608 == 0) et_n608 = $time;
      err_n608 = err_n608 + 1;
      bad = 1;
    end
    if (n408_ref !== (n408_ref ^ n408_dut ^ n408_ref)) begin
      if (err_n408 == 0) et_n408 = $time;
      err_n408 = err_n408 + 1;
      bad = 1;
    end
    if (n637_ref !== (n637_ref ^ n637_dut ^ n637_ref)) begin
      if (err_n637 == 0) et_n637 = $time;
      err_n637 = err_n637 + 1;
      bad = 1;
    end
    if (n356_ref !== (n356_ref ^ n356_dut ^ n356_ref)) begin
      if (err_n356 == 0) et_n356 = $time;
      err_n356 = err_n356 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n110) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n110", err_n110, et_n110);
    if (err_n890) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n890", err_n890, et_n890);
    if (err_n624) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n624", err_n624, et_n624);
    if (err_n246) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n246", err_n246, et_n246);
    if (err_n480) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n480", err_n480, et_n480);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n892) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n892", err_n892, et_n892);
    if (err_n663) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n663", err_n663, et_n663);
    if (err_n038) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n038", err_n038, et_n038);
    if (err_n770) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n770", err_n770, et_n770);
    if (err_n919) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n919", err_n919, et_n919);
    if (err_n621) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n621", err_n621, et_n621);
    if (err_n410) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n410", err_n410, et_n410);
    if (err_n955) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n955", err_n955, et_n955);
    if (err_n282) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n282", err_n282, et_n282);
    if (err_n432) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n432", err_n432, et_n432);
    if (err_n629) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n629", err_n629, et_n629);
    if (err_n996) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n996", err_n996, et_n996);
    if (err_n599) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n599", err_n599, et_n599);
    if (err_n558) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n558", err_n558, et_n558);
    if (err_n557) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n557", err_n557, et_n557);
    if (err_n161) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n161", err_n161, et_n161);
    if (err_n293) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n293", err_n293, et_n293);
    if (err_n717) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n717", err_n717, et_n717);
    if (err_n727) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n727", err_n727, et_n727);
    if (err_n687) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n687", err_n687, et_n687);
    if (err_n428) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n428", err_n428, et_n428);
    if (err_n494) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n494", err_n494, et_n494);
    if (err_n033) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n033", err_n033, et_n033);
    if (err_n673) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n673", err_n673, et_n673);
    if (err_n614) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n614", err_n614, et_n614);
    if (err_n836) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n836", err_n836, et_n836);
    if (err_n788) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n788", err_n788, et_n788);
    if (err_n348) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n348", err_n348, et_n348);
    if (err_n580) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n580", err_n580, et_n580);
    if (err_n159) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n159", err_n159, et_n159);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n155) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n155", err_n155, et_n155);
    if (err_n780) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n780", err_n780, et_n780);
    if (err_n984) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n984", err_n984, et_n984);
    if (err_n935) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n935", err_n935, et_n935);
    if (err_n179) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n179", err_n179, et_n179);
    if (err_n608) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n608", err_n608, et_n608);
    if (err_n408) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n408", err_n408, et_n408);
    if (err_n637) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n637", err_n637, et_n637);
    if (err_n356) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n356", err_n356, et_n356);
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
