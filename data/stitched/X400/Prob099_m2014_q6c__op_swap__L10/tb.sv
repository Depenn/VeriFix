`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n638;
  reg n764;
  reg [4:0] n437;
  reg [3:0] n536;
  reg n363;
  reg n058;
  reg n540;
  reg n314;
  reg [5:0] n878;
  reg [15:0] n098;
  reg n806;
  reg [3:0] n430;
  reg n543;
  reg n943;
  reg n618;
  reg [15:0] n114;
  reg n758;
  reg [4:0] n773;
  reg n534;
  reg [2:0] n410;
  reg n200;
  reg n790;
  reg n433;
  reg n321;
  reg [4:0] n734;
  reg [99:0] n719;
  reg n825;
  reg n134;
  reg n757;
  reg n561;
  reg n937;
  reg [4:0] n468;
  reg n064;
  reg n131;
  reg [1:0] n581;
  reg [15:0] n665;
  reg [4:0] n472;
  reg n517;
  reg [31:0] n198;
  reg n036;
  reg n541;
  reg n478;
  reg [4:0] n814;
  reg n388;
  reg n139;
  reg n124;
  reg n210;
  reg [15:0] n870;
  reg [1:0] n461;
  reg n260;
  reg n024;
  wire [3:0] n531_ref;
  wire [3:0] n531_dut;
  wire n015_ref;
  wire n015_dut;
  wire n284_ref;
  wire n284_dut;
  wire n840_ref;
  wire n840_dut;
  wire n270_ref;
  wire n270_dut;
  wire n300_ref;
  wire n300_dut;
  wire n296_ref;
  wire n296_dut;
  wire n207_ref;
  wire n207_dut;
  wire n550_ref;
  wire n550_dut;
  wire n390_ref;
  wire n390_dut;
  wire n749_ref;
  wire n749_dut;
  wire [7:0] n316_ref;
  wire [7:0] n316_dut;
  wire [31:0] n041_ref;
  wire [31:0] n041_dut;
  wire n697_ref;
  wire n697_dut;
  wire n955_ref;
  wire n955_dut;
  wire [15:0] n833_ref;
  wire [15:0] n833_dut;
  wire [15:0] n535_ref;
  wire [15:0] n535_dut;
  wire n901_ref;
  wire n901_dut;
  wire n718_ref;
  wire n718_dut;
  wire n337_ref;
  wire n337_dut;
  wire n600_ref;
  wire n600_dut;
  wire n750_ref;
  wire n750_dut;
  wire n372_ref;
  wire n372_dut;
  wire [1:0] n424_ref;
  wire [1:0] n424_dut;
  wire [15:0] n225_ref;
  wire [15:0] n225_dut;
  wire n349_ref;
  wire n349_dut;
  wire [7:0] n654_ref;
  wire [7:0] n654_dut;
  wire n108_ref;
  wire n108_dut;
  wire [31:0] n731_ref;
  wire [31:0] n731_dut;
  wire [99:0] n906_ref;
  wire [99:0] n906_dut;
  wire n144_ref;
  wire n144_dut;
  wire [1:0] n645_ref;
  wire [1:0] n645_dut;
  wire [99:0] n172_ref;
  wire [99:0] n172_dut;
  wire n821_ref;
  wire n821_dut;
  wire n996_ref;
  wire n996_dut;
  wire [3:0] n282_ref;
  wire [3:0] n282_dut;
  wire n448_ref;
  wire n448_dut;
  wire n255_ref;
  wire n255_dut;
  wire [7:0] n882_ref;
  wire [7:0] n882_dut;
  wire n735_ref;
  wire n735_dut;
  wire [1:0] n062_ref;
  wire [1:0] n062_dut;
  wire n875_ref;
  wire n875_dut;
  wire [3:0] n369_ref;
  wire [3:0] n369_dut;
  wire [3:0] n168_ref;
  wire [3:0] n168_dut;
  wire [7:0] n983_ref;
  wire [7:0] n983_dut;
  wire n197_ref;
  wire n197_dut;
  wire [3:0] n668_ref;
  wire [3:0] n668_dut;
  wire n350_ref;
  wire n350_dut;
  wire n551_ref;
  wire n551_dut;

  RefModule good1 (.clk(clk), .n638(n638), .n764(n764), .n437(n437), .n536(n536), .n363(n363), .n058(n058), .n540(n540), .n314(n314), .n878(n878), .n098(n098), .n806(n806), .n430(n430), .n543(n543), .n943(n943), .n618(n618), .n114(n114), .n758(n758), .n773(n773), .n534(n534), .n410(n410), .n200(n200), .n790(n790), .n433(n433), .n321(n321), .n734(n734), .n719(n719), .n825(n825), .n134(n134), .n757(n757), .n561(n561), .n937(n937), .n468(n468), .n064(n064), .n131(n131), .n581(n581), .n665(n665), .n472(n472), .n517(n517), .n198(n198), .n036(n036), .n541(n541), .n478(n478), .n814(n814), .n388(n388), .n139(n139), .n124(n124), .n210(n210), .n870(n870), .n461(n461), .n260(n260), .n024(n024), .n531(n531_ref), .n015(n015_ref), .n284(n284_ref), .n840(n840_ref), .n270(n270_ref), .n300(n300_ref), .n296(n296_ref), .n207(n207_ref), .n550(n550_ref), .n390(n390_ref), .n749(n749_ref), .n316(n316_ref), .n041(n041_ref), .n697(n697_ref), .n955(n955_ref), .n833(n833_ref), .n535(n535_ref), .n901(n901_ref), .n718(n718_ref), .n337(n337_ref), .n600(n600_ref), .n750(n750_ref), .n372(n372_ref), .n424(n424_ref), .n225(n225_ref), .n349(n349_ref), .n654(n654_ref), .n108(n108_ref), .n731(n731_ref), .n906(n906_ref), .n144(n144_ref), .n645(n645_ref), .n172(n172_ref), .n821(n821_ref), .n996(n996_ref), .n282(n282_ref), .n448(n448_ref), .n255(n255_ref), .n882(n882_ref), .n735(n735_ref), .n062(n062_ref), .n875(n875_ref), .n369(n369_ref), .n168(n168_ref), .n983(n983_ref), .n197(n197_ref), .n668(n668_ref), .n350(n350_ref), .n551(n551_ref));
  TopModule top_module1 (.clk(clk), .n638(n638), .n764(n764), .n437(n437), .n536(n536), .n363(n363), .n058(n058), .n540(n540), .n314(n314), .n878(n878), .n098(n098), .n806(n806), .n430(n430), .n543(n543), .n943(n943), .n618(n618), .n114(n114), .n758(n758), .n773(n773), .n534(n534), .n410(n410), .n200(n200), .n790(n790), .n433(n433), .n321(n321), .n734(n734), .n719(n719), .n825(n825), .n134(n134), .n757(n757), .n561(n561), .n937(n937), .n468(n468), .n064(n064), .n131(n131), .n581(n581), .n665(n665), .n472(n472), .n517(n517), .n198(n198), .n036(n036), .n541(n541), .n478(n478), .n814(n814), .n388(n388), .n139(n139), .n124(n124), .n210(n210), .n870(n870), .n461(n461), .n260(n260), .n024(n024), .n531(n531_dut), .n015(n015_dut), .n284(n284_dut), .n840(n840_dut), .n270(n270_dut), .n300(n300_dut), .n296(n296_dut), .n207(n207_dut), .n550(n550_dut), .n390(n390_dut), .n749(n749_dut), .n316(n316_dut), .n041(n041_dut), .n697(n697_dut), .n955(n955_dut), .n833(n833_dut), .n535(n535_dut), .n901(n901_dut), .n718(n718_dut), .n337(n337_dut), .n600(n600_dut), .n750(n750_dut), .n372(n372_dut), .n424(n424_dut), .n225(n225_dut), .n349(n349_dut), .n654(n654_dut), .n108(n108_dut), .n731(n731_dut), .n906(n906_dut), .n144(n144_dut), .n645(n645_dut), .n172(n172_dut), .n821(n821_dut), .n996(n996_dut), .n282(n282_dut), .n448(n448_dut), .n255(n255_dut), .n882(n882_dut), .n735(n735_dut), .n062(n062_dut), .n875(n875_dut), .n369(n369_dut), .n168(n168_dut), .n983(n983_dut), .n197(n197_dut), .n668(n668_dut), .n350(n350_dut), .n551(n551_dut));

  initial begin
    n638 = $random(sd);
    n764 = $random(sd);
    n437 = $random(sd);
    n536 = $random(sd);
    n363 = $random(sd);
    n058 = $random(sd);
    n540 = 1'b1;
    n314 = 1'b1;
    n878 = $random(sd);
    n098 = $random(sd);
    n806 = $random(sd);
    n430 = $random(sd);
    n543 = 1'b1;
    n943 = $random(sd);
    n618 = 1'b1;
    n114 = $random(sd);
    n758 = $random(sd);
    n773 = $random(sd);
    n534 = $random(sd);
    n410 = $random(sd);
    n200 = 1'b1;
    n790 = $random(sd);
    n433 = $random(sd);
    n321 = $random(sd);
    n734 = $random(sd);
    n719 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n825 = $random(sd);
    n134 = 1'b1;
    n757 = 1'b1;
    n561 = $random(sd);
    n937 = 1'b1;
    n468 = $random(sd);
    n064 = $random(sd);
    n131 = 1'b1;
    n581 = $random(sd);
    n665 = $random(sd);
    n472 = $random(sd);
    n517 = $random(sd);
    n198 = $random(sd);
    n036 = 1'b0;
    n541 = $random(sd);
    n478 = $random(sd);
    n814 = $random(sd);
    n388 = $random(sd);
    n139 = 1'b1;
    n124 = $random(sd);
    n210 = 1'b1;
    n870 = $random(sd);
    n461 = $random(sd);
    n260 = $random(sd);
    n024 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n638 <= $random(sd);
      n764 <= $random(sd);
      n437 <= $random(sd);
      n536 <= $random(sd);
      n363 <= $random(sd);
      n058 <= $random(sd);
      n540 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n314 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n878 <= $random(sd);
      n098 <= $random(sd);
      n806 <= $random(sd);
      n430 <= $random(sd);
      n543 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n943 <= $random(sd);
      n618 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n114 <= $random(sd);
      n758 <= $random(sd);
      n773 <= $random(sd);
      n534 <= $random(sd);
      n410 <= $random(sd);
      n200 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n790 <= $random(sd);
      n433 <= $random(sd);
      n321 <= $random(sd);
      n734 <= $random(sd);
      n719 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n825 <= $random(sd);
      n134 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n757 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n561 <= $random(sd);
      n937 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n468 <= $random(sd);
      n064 <= $random(sd);
      n131 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n581 <= $random(sd);
      n665 <= $random(sd);
      n472 <= $random(sd);
      n517 <= $random(sd);
      n198 <= $random(sd);
      n036 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n541 <= $random(sd);
      n478 <= $random(sd);
      n814 <= $random(sd);
      n388 <= $random(sd);
      n139 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n124 <= $random(sd);
      n210 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n870 <= $random(sd);
      n461 <= $random(sd);
      n260 <= $random(sd);
      n024 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n531 = 0, et_n531 = 0;
  integer err_n015 = 0, et_n015 = 0;
  integer err_n284 = 0, et_n284 = 0;
  integer err_n840 = 0, et_n840 = 0;
  integer err_n270 = 0, et_n270 = 0;
  integer err_n300 = 0, et_n300 = 0;
  integer err_n296 = 0, et_n296 = 0;
  integer err_n207 = 0, et_n207 = 0;
  integer err_n550 = 0, et_n550 = 0;
  integer err_n390 = 0, et_n390 = 0;
  integer err_n749 = 0, et_n749 = 0;
  integer err_n316 = 0, et_n316 = 0;
  integer err_n041 = 0, et_n041 = 0;
  integer err_n697 = 0, et_n697 = 0;
  integer err_n955 = 0, et_n955 = 0;
  integer err_n833 = 0, et_n833 = 0;
  integer err_n535 = 0, et_n535 = 0;
  integer err_n901 = 0, et_n901 = 0;
  integer err_n718 = 0, et_n718 = 0;
  integer err_n337 = 0, et_n337 = 0;
  integer err_n600 = 0, et_n600 = 0;
  integer err_n750 = 0, et_n750 = 0;
  integer err_n372 = 0, et_n372 = 0;
  integer err_n424 = 0, et_n424 = 0;
  integer err_n225 = 0, et_n225 = 0;
  integer err_n349 = 0, et_n349 = 0;
  integer err_n654 = 0, et_n654 = 0;
  integer err_n108 = 0, et_n108 = 0;
  integer err_n731 = 0, et_n731 = 0;
  integer err_n906 = 0, et_n906 = 0;
  integer err_n144 = 0, et_n144 = 0;
  integer err_n645 = 0, et_n645 = 0;
  integer err_n172 = 0, et_n172 = 0;
  integer err_n821 = 0, et_n821 = 0;
  integer err_n996 = 0, et_n996 = 0;
  integer err_n282 = 0, et_n282 = 0;
  integer err_n448 = 0, et_n448 = 0;
  integer err_n255 = 0, et_n255 = 0;
  integer err_n882 = 0, et_n882 = 0;
  integer err_n735 = 0, et_n735 = 0;
  integer err_n062 = 0, et_n062 = 0;
  integer err_n875 = 0, et_n875 = 0;
  integer err_n369 = 0, et_n369 = 0;
  integer err_n168 = 0, et_n168 = 0;
  integer err_n983 = 0, et_n983 = 0;
  integer err_n197 = 0, et_n197 = 0;
  integer err_n668 = 0, et_n668 = 0;
  integer err_n350 = 0, et_n350 = 0;
  integer err_n551 = 0, et_n551 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n531_ref !== (n531_ref ^ n531_dut ^ n531_ref)) begin
      if (err_n531 == 0) et_n531 = $time;
      err_n531 = err_n531 + 1;
      bad = 1;
    end
    if (n015_ref !== (n015_ref ^ n015_dut ^ n015_ref)) begin
      if (err_n015 == 0) et_n015 = $time;
      err_n015 = err_n015 + 1;
      bad = 1;
    end
    if (n284_ref !== (n284_ref ^ n284_dut ^ n284_ref)) begin
      if (err_n284 == 0) et_n284 = $time;
      err_n284 = err_n284 + 1;
      bad = 1;
    end
    if (n840_ref !== (n840_ref ^ n840_dut ^ n840_ref)) begin
      if (err_n840 == 0) et_n840 = $time;
      err_n840 = err_n840 + 1;
      bad = 1;
    end
    if (n270_ref !== (n270_ref ^ n270_dut ^ n270_ref)) begin
      if (err_n270 == 0) et_n270 = $time;
      err_n270 = err_n270 + 1;
      bad = 1;
    end
    if (n300_ref !== (n300_ref ^ n300_dut ^ n300_ref)) begin
      if (err_n300 == 0) et_n300 = $time;
      err_n300 = err_n300 + 1;
      bad = 1;
    end
    if (n296_ref !== (n296_ref ^ n296_dut ^ n296_ref)) begin
      if (err_n296 == 0) et_n296 = $time;
      err_n296 = err_n296 + 1;
      bad = 1;
    end
    if (n207_ref !== (n207_ref ^ n207_dut ^ n207_ref)) begin
      if (err_n207 == 0) et_n207 = $time;
      err_n207 = err_n207 + 1;
      bad = 1;
    end
    if (n550_ref !== (n550_ref ^ n550_dut ^ n550_ref)) begin
      if (err_n550 == 0) et_n550 = $time;
      err_n550 = err_n550 + 1;
      bad = 1;
    end
    if (n390_ref !== (n390_ref ^ n390_dut ^ n390_ref)) begin
      if (err_n390 == 0) et_n390 = $time;
      err_n390 = err_n390 + 1;
      bad = 1;
    end
    if (n749_ref !== (n749_ref ^ n749_dut ^ n749_ref)) begin
      if (err_n749 == 0) et_n749 = $time;
      err_n749 = err_n749 + 1;
      bad = 1;
    end
    if (n316_ref !== (n316_ref ^ n316_dut ^ n316_ref)) begin
      if (err_n316 == 0) et_n316 = $time;
      err_n316 = err_n316 + 1;
      bad = 1;
    end
    if (n041_ref !== (n041_ref ^ n041_dut ^ n041_ref)) begin
      if (err_n041 == 0) et_n041 = $time;
      err_n041 = err_n041 + 1;
      bad = 1;
    end
    if (n697_ref !== (n697_ref ^ n697_dut ^ n697_ref)) begin
      if (err_n697 == 0) et_n697 = $time;
      err_n697 = err_n697 + 1;
      bad = 1;
    end
    if (n955_ref !== (n955_ref ^ n955_dut ^ n955_ref)) begin
      if (err_n955 == 0) et_n955 = $time;
      err_n955 = err_n955 + 1;
      bad = 1;
    end
    if (n833_ref !== (n833_ref ^ n833_dut ^ n833_ref)) begin
      if (err_n833 == 0) et_n833 = $time;
      err_n833 = err_n833 + 1;
      bad = 1;
    end
    if (n535_ref !== (n535_ref ^ n535_dut ^ n535_ref)) begin
      if (err_n535 == 0) et_n535 = $time;
      err_n535 = err_n535 + 1;
      bad = 1;
    end
    if (n901_ref !== (n901_ref ^ n901_dut ^ n901_ref)) begin
      if (err_n901 == 0) et_n901 = $time;
      err_n901 = err_n901 + 1;
      bad = 1;
    end
    if (n718_ref !== (n718_ref ^ n718_dut ^ n718_ref)) begin
      if (err_n718 == 0) et_n718 = $time;
      err_n718 = err_n718 + 1;
      bad = 1;
    end
    if (n337_ref !== (n337_ref ^ n337_dut ^ n337_ref)) begin
      if (err_n337 == 0) et_n337 = $time;
      err_n337 = err_n337 + 1;
      bad = 1;
    end
    if (n600_ref !== (n600_ref ^ n600_dut ^ n600_ref)) begin
      if (err_n600 == 0) et_n600 = $time;
      err_n600 = err_n600 + 1;
      bad = 1;
    end
    if (n750_ref !== (n750_ref ^ n750_dut ^ n750_ref)) begin
      if (err_n750 == 0) et_n750 = $time;
      err_n750 = err_n750 + 1;
      bad = 1;
    end
    if (n372_ref !== (n372_ref ^ n372_dut ^ n372_ref)) begin
      if (err_n372 == 0) et_n372 = $time;
      err_n372 = err_n372 + 1;
      bad = 1;
    end
    if (n424_ref !== (n424_ref ^ n424_dut ^ n424_ref)) begin
      if (err_n424 == 0) et_n424 = $time;
      err_n424 = err_n424 + 1;
      bad = 1;
    end
    if (n225_ref !== (n225_ref ^ n225_dut ^ n225_ref)) begin
      if (err_n225 == 0) et_n225 = $time;
      err_n225 = err_n225 + 1;
      bad = 1;
    end
    if (n349_ref !== (n349_ref ^ n349_dut ^ n349_ref)) begin
      if (err_n349 == 0) et_n349 = $time;
      err_n349 = err_n349 + 1;
      bad = 1;
    end
    if (n654_ref !== (n654_ref ^ n654_dut ^ n654_ref)) begin
      if (err_n654 == 0) et_n654 = $time;
      err_n654 = err_n654 + 1;
      bad = 1;
    end
    if (n108_ref !== (n108_ref ^ n108_dut ^ n108_ref)) begin
      if (err_n108 == 0) et_n108 = $time;
      err_n108 = err_n108 + 1;
      bad = 1;
    end
    if (n731_ref !== (n731_ref ^ n731_dut ^ n731_ref)) begin
      if (err_n731 == 0) et_n731 = $time;
      err_n731 = err_n731 + 1;
      bad = 1;
    end
    if (n906_ref !== (n906_ref ^ n906_dut ^ n906_ref)) begin
      if (err_n906 == 0) et_n906 = $time;
      err_n906 = err_n906 + 1;
      bad = 1;
    end
    if (n144_ref !== (n144_ref ^ n144_dut ^ n144_ref)) begin
      if (err_n144 == 0) et_n144 = $time;
      err_n144 = err_n144 + 1;
      bad = 1;
    end
    if (n645_ref !== (n645_ref ^ n645_dut ^ n645_ref)) begin
      if (err_n645 == 0) et_n645 = $time;
      err_n645 = err_n645 + 1;
      bad = 1;
    end
    if (n172_ref !== (n172_ref ^ n172_dut ^ n172_ref)) begin
      if (err_n172 == 0) et_n172 = $time;
      err_n172 = err_n172 + 1;
      bad = 1;
    end
    if (n821_ref !== (n821_ref ^ n821_dut ^ n821_ref)) begin
      if (err_n821 == 0) et_n821 = $time;
      err_n821 = err_n821 + 1;
      bad = 1;
    end
    if (n996_ref !== (n996_ref ^ n996_dut ^ n996_ref)) begin
      if (err_n996 == 0) et_n996 = $time;
      err_n996 = err_n996 + 1;
      bad = 1;
    end
    if (n282_ref !== (n282_ref ^ n282_dut ^ n282_ref)) begin
      if (err_n282 == 0) et_n282 = $time;
      err_n282 = err_n282 + 1;
      bad = 1;
    end
    if (n448_ref !== (n448_ref ^ n448_dut ^ n448_ref)) begin
      if (err_n448 == 0) et_n448 = $time;
      err_n448 = err_n448 + 1;
      bad = 1;
    end
    if (n255_ref !== (n255_ref ^ n255_dut ^ n255_ref)) begin
      if (err_n255 == 0) et_n255 = $time;
      err_n255 = err_n255 + 1;
      bad = 1;
    end
    if (n882_ref !== (n882_ref ^ n882_dut ^ n882_ref)) begin
      if (err_n882 == 0) et_n882 = $time;
      err_n882 = err_n882 + 1;
      bad = 1;
    end
    if (n735_ref !== (n735_ref ^ n735_dut ^ n735_ref)) begin
      if (err_n735 == 0) et_n735 = $time;
      err_n735 = err_n735 + 1;
      bad = 1;
    end
    if (n062_ref !== (n062_ref ^ n062_dut ^ n062_ref)) begin
      if (err_n062 == 0) et_n062 = $time;
      err_n062 = err_n062 + 1;
      bad = 1;
    end
    if (n875_ref !== (n875_ref ^ n875_dut ^ n875_ref)) begin
      if (err_n875 == 0) et_n875 = $time;
      err_n875 = err_n875 + 1;
      bad = 1;
    end
    if (n369_ref !== (n369_ref ^ n369_dut ^ n369_ref)) begin
      if (err_n369 == 0) et_n369 = $time;
      err_n369 = err_n369 + 1;
      bad = 1;
    end
    if (n168_ref !== (n168_ref ^ n168_dut ^ n168_ref)) begin
      if (err_n168 == 0) et_n168 = $time;
      err_n168 = err_n168 + 1;
      bad = 1;
    end
    if (n983_ref !== (n983_ref ^ n983_dut ^ n983_ref)) begin
      if (err_n983 == 0) et_n983 = $time;
      err_n983 = err_n983 + 1;
      bad = 1;
    end
    if (n197_ref !== (n197_ref ^ n197_dut ^ n197_ref)) begin
      if (err_n197 == 0) et_n197 = $time;
      err_n197 = err_n197 + 1;
      bad = 1;
    end
    if (n668_ref !== (n668_ref ^ n668_dut ^ n668_ref)) begin
      if (err_n668 == 0) et_n668 = $time;
      err_n668 = err_n668 + 1;
      bad = 1;
    end
    if (n350_ref !== (n350_ref ^ n350_dut ^ n350_ref)) begin
      if (err_n350 == 0) et_n350 = $time;
      err_n350 = err_n350 + 1;
      bad = 1;
    end
    if (n551_ref !== (n551_ref ^ n551_dut ^ n551_ref)) begin
      if (err_n551 == 0) et_n551 = $time;
      err_n551 = err_n551 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n531) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n531", err_n531, et_n531);
    if (err_n015) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n015", err_n015, et_n015);
    if (err_n284) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n284", err_n284, et_n284);
    if (err_n840) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n840", err_n840, et_n840);
    if (err_n270) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n270", err_n270, et_n270);
    if (err_n300) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n300", err_n300, et_n300);
    if (err_n296) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n296", err_n296, et_n296);
    if (err_n207) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n207", err_n207, et_n207);
    if (err_n550) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n550", err_n550, et_n550);
    if (err_n390) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n390", err_n390, et_n390);
    if (err_n749) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n749", err_n749, et_n749);
    if (err_n316) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n316", err_n316, et_n316);
    if (err_n041) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n041", err_n041, et_n041);
    if (err_n697) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n697", err_n697, et_n697);
    if (err_n955) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n955", err_n955, et_n955);
    if (err_n833) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n833", err_n833, et_n833);
    if (err_n535) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n535", err_n535, et_n535);
    if (err_n901) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n901", err_n901, et_n901);
    if (err_n718) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n718", err_n718, et_n718);
    if (err_n337) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n337", err_n337, et_n337);
    if (err_n600) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n600", err_n600, et_n600);
    if (err_n750) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n750", err_n750, et_n750);
    if (err_n372) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n372", err_n372, et_n372);
    if (err_n424) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n424", err_n424, et_n424);
    if (err_n225) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n225", err_n225, et_n225);
    if (err_n349) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n349", err_n349, et_n349);
    if (err_n654) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n654", err_n654, et_n654);
    if (err_n108) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n108", err_n108, et_n108);
    if (err_n731) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n731", err_n731, et_n731);
    if (err_n906) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n906", err_n906, et_n906);
    if (err_n144) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n144", err_n144, et_n144);
    if (err_n645) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n645", err_n645, et_n645);
    if (err_n172) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n172", err_n172, et_n172);
    if (err_n821) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n821", err_n821, et_n821);
    if (err_n996) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n996", err_n996, et_n996);
    if (err_n282) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n282", err_n282, et_n282);
    if (err_n448) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n448", err_n448, et_n448);
    if (err_n255) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n255", err_n255, et_n255);
    if (err_n882) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n882", err_n882, et_n882);
    if (err_n735) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n735", err_n735, et_n735);
    if (err_n062) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n062", err_n062, et_n062);
    if (err_n875) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n875", err_n875, et_n875);
    if (err_n369) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n369", err_n369, et_n369);
    if (err_n168) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n168", err_n168, et_n168);
    if (err_n983) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n983", err_n983, et_n983);
    if (err_n197) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n197", err_n197, et_n197);
    if (err_n668) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n668", err_n668, et_n668);
    if (err_n350) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n350", err_n350, et_n350);
    if (err_n551) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n551", err_n551, et_n551);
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
