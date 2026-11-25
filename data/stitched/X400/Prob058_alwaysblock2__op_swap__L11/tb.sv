`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n382;
  reg n132;
  reg [1:0] n493;
  reg n456;
  reg n409;
  reg [15:0] n275;
  reg n623;
  reg n889;
  reg [15:0] n856;
  reg n524;
  reg n809;
  reg n417;
  reg [4:0] n318;
  reg n859;
  reg [4:0] n581;
  reg n310;
  reg n471;
  reg [4:0] n138;
  reg n392;
  reg n433;
  reg n865;
  reg [4:0] n808;
  reg n736;
  reg n130;
  reg [3:0] n357;
  reg [2:0] n536;
  reg [1:0] n378;
  reg n118;
  reg [7:0] n800;
  reg n644;
  reg n532;
  reg n444;
  reg [99:0] n638;
  reg n526;
  reg n111;
  reg n263;
  reg n431;
  reg n641;
  reg [5:0] n126;
  reg [7:0] n539;
  reg n652;
  reg [255:0] n961;
  reg [15:0] n428;
  reg n195;
  reg n529;
  reg n214;
  reg n335;
  reg n520;
  reg [7:0] n602;
  reg n762;
  reg [99:0] n425;
  reg n988;
  reg n588;
  reg [4:0] n398;
  reg n566;
  reg n255;
  reg n709;
  reg n166;
  reg n454;
  reg n916;
  reg n648;
  reg n811;
  reg [1:0] n567;
  reg [4:0] n671;
  reg n534;
  reg n934;
  reg n791;
  reg n479;
  reg [3:0] n864;
  reg [3:0] n061;
  wire [24:0] n088_ref;
  wire [24:0] n088_dut;
  wire n375_ref;
  wire n375_dut;
  wire n076_ref;
  wire n076_dut;
  wire n473_ref;
  wire n473_dut;
  wire [3:0] n872_ref;
  wire [3:0] n872_dut;
  wire [7:0] n833_ref;
  wire [7:0] n833_dut;
  wire n135_ref;
  wire n135_dut;
  wire n924_ref;
  wire n924_dut;
  wire n821_ref;
  wire n821_dut;
  wire n959_ref;
  wire n959_dut;
  wire n499_ref;
  wire n499_dut;
  wire [7:0] n202_ref;
  wire [7:0] n202_dut;
  wire n312_ref;
  wire n312_dut;
  wire n556_ref;
  wire n556_dut;
  wire n364_ref;
  wire n364_dut;
  wire [3:0] n349_ref;
  wire [3:0] n349_dut;
  wire [7:0] n439_ref;
  wire [7:0] n439_dut;
  wire n681_ref;
  wire n681_dut;
  wire n227_ref;
  wire n227_dut;
  wire [7:0] n368_ref;
  wire [7:0] n368_dut;
  wire n585_ref;
  wire n585_dut;
  wire n450_ref;
  wire n450_dut;
  wire [1:0] n950_ref;
  wire [1:0] n950_dut;
  wire n780_ref;
  wire n780_dut;
  wire [99:0] n440_ref;
  wire [99:0] n440_dut;
  wire n113_ref;
  wire n113_dut;
  wire [7:0] n402_ref;
  wire [7:0] n402_dut;
  wire n995_ref;
  wire n995_dut;
  wire n792_ref;
  wire n792_dut;
  wire n279_ref;
  wire n279_dut;
  wire [7:0] n894_ref;
  wire [7:0] n894_dut;
  wire n265_ref;
  wire n265_dut;
  wire n153_ref;
  wire n153_dut;
  wire n732_ref;
  wire n732_dut;
  wire n675_ref;
  wire n675_dut;
  wire [15:0] n751_ref;
  wire [15:0] n751_dut;
  wire n384_ref;
  wire n384_dut;
  wire n906_ref;
  wire n906_dut;
  wire [3:0] n008_ref;
  wire [3:0] n008_dut;
  wire n393_ref;
  wire n393_dut;
  wire [3:0] n761_ref;
  wire [3:0] n761_dut;
  wire [3:0] n636_ref;
  wire [3:0] n636_dut;
  wire n103_ref;
  wire n103_dut;
  wire n948_ref;
  wire n948_dut;
  wire n047_ref;
  wire n047_dut;
  wire [3:0] n373_ref;
  wire [3:0] n373_dut;
  wire n787_ref;
  wire n787_dut;
  wire n612_ref;
  wire n612_dut;
  wire n785_ref;
  wire n785_dut;
  wire n484_ref;
  wire n484_dut;
  wire [2:0] n718_ref;
  wire [2:0] n718_dut;
  wire [3:0] n337_ref;
  wire [3:0] n337_dut;
  wire n506_ref;
  wire n506_dut;
  wire [3:0] n023_ref;
  wire [3:0] n023_dut;
  wire [7:0] n074_ref;
  wire [7:0] n074_dut;
  wire n475_ref;
  wire n475_dut;
  wire n923_ref;
  wire n923_dut;
  wire [15:0] n458_ref;
  wire [15:0] n458_dut;
  wire n546_ref;
  wire n546_dut;
  wire n866_ref;
  wire n866_dut;
  wire n009_ref;
  wire n009_dut;
  wire n746_ref;
  wire n746_dut;
  wire [3:0] n358_ref;
  wire [3:0] n358_dut;
  wire n385_ref;
  wire n385_dut;
  wire n197_ref;
  wire n197_dut;

  RefModule good1 (.clk(clk), .n382(n382), .n132(n132), .n493(n493), .n456(n456), .n409(n409), .n275(n275), .n623(n623), .n889(n889), .n856(n856), .n524(n524), .n809(n809), .n417(n417), .n318(n318), .n859(n859), .n581(n581), .n310(n310), .n471(n471), .n138(n138), .n392(n392), .n433(n433), .n865(n865), .n808(n808), .n736(n736), .n130(n130), .n357(n357), .n536(n536), .n378(n378), .n118(n118), .n800(n800), .n644(n644), .n532(n532), .n444(n444), .n638(n638), .n526(n526), .n111(n111), .n263(n263), .n431(n431), .n641(n641), .n126(n126), .n539(n539), .n652(n652), .n961(n961), .n428(n428), .n195(n195), .n529(n529), .n214(n214), .n335(n335), .n520(n520), .n602(n602), .n762(n762), .n425(n425), .n988(n988), .n588(n588), .n398(n398), .n566(n566), .n255(n255), .n709(n709), .n166(n166), .n454(n454), .n916(n916), .n648(n648), .n811(n811), .n567(n567), .n671(n671), .n534(n534), .n934(n934), .n791(n791), .n479(n479), .n864(n864), .n061(n061), .n088(n088_ref), .n375(n375_ref), .n076(n076_ref), .n473(n473_ref), .n872(n872_ref), .n833(n833_ref), .n135(n135_ref), .n924(n924_ref), .n821(n821_ref), .n959(n959_ref), .n499(n499_ref), .n202(n202_ref), .n312(n312_ref), .n556(n556_ref), .n364(n364_ref), .n349(n349_ref), .n439(n439_ref), .n681(n681_ref), .n227(n227_ref), .n368(n368_ref), .n585(n585_ref), .n450(n450_ref), .n950(n950_ref), .n780(n780_ref), .n440(n440_ref), .n113(n113_ref), .n402(n402_ref), .n995(n995_ref), .n792(n792_ref), .n279(n279_ref), .n894(n894_ref), .n265(n265_ref), .n153(n153_ref), .n732(n732_ref), .n675(n675_ref), .n751(n751_ref), .n384(n384_ref), .n906(n906_ref), .n008(n008_ref), .n393(n393_ref), .n761(n761_ref), .n636(n636_ref), .n103(n103_ref), .n948(n948_ref), .n047(n047_ref), .n373(n373_ref), .n787(n787_ref), .n612(n612_ref), .n785(n785_ref), .n484(n484_ref), .n718(n718_ref), .n337(n337_ref), .n506(n506_ref), .n023(n023_ref), .n074(n074_ref), .n475(n475_ref), .n923(n923_ref), .n458(n458_ref), .n546(n546_ref), .n866(n866_ref), .n009(n009_ref), .n746(n746_ref), .n358(n358_ref), .n385(n385_ref), .n197(n197_ref));
  TopModule top_module1 (.clk(clk), .n382(n382), .n132(n132), .n493(n493), .n456(n456), .n409(n409), .n275(n275), .n623(n623), .n889(n889), .n856(n856), .n524(n524), .n809(n809), .n417(n417), .n318(n318), .n859(n859), .n581(n581), .n310(n310), .n471(n471), .n138(n138), .n392(n392), .n433(n433), .n865(n865), .n808(n808), .n736(n736), .n130(n130), .n357(n357), .n536(n536), .n378(n378), .n118(n118), .n800(n800), .n644(n644), .n532(n532), .n444(n444), .n638(n638), .n526(n526), .n111(n111), .n263(n263), .n431(n431), .n641(n641), .n126(n126), .n539(n539), .n652(n652), .n961(n961), .n428(n428), .n195(n195), .n529(n529), .n214(n214), .n335(n335), .n520(n520), .n602(n602), .n762(n762), .n425(n425), .n988(n988), .n588(n588), .n398(n398), .n566(n566), .n255(n255), .n709(n709), .n166(n166), .n454(n454), .n916(n916), .n648(n648), .n811(n811), .n567(n567), .n671(n671), .n534(n534), .n934(n934), .n791(n791), .n479(n479), .n864(n864), .n061(n061), .n088(n088_dut), .n375(n375_dut), .n076(n076_dut), .n473(n473_dut), .n872(n872_dut), .n833(n833_dut), .n135(n135_dut), .n924(n924_dut), .n821(n821_dut), .n959(n959_dut), .n499(n499_dut), .n202(n202_dut), .n312(n312_dut), .n556(n556_dut), .n364(n364_dut), .n349(n349_dut), .n439(n439_dut), .n681(n681_dut), .n227(n227_dut), .n368(n368_dut), .n585(n585_dut), .n450(n450_dut), .n950(n950_dut), .n780(n780_dut), .n440(n440_dut), .n113(n113_dut), .n402(n402_dut), .n995(n995_dut), .n792(n792_dut), .n279(n279_dut), .n894(n894_dut), .n265(n265_dut), .n153(n153_dut), .n732(n732_dut), .n675(n675_dut), .n751(n751_dut), .n384(n384_dut), .n906(n906_dut), .n008(n008_dut), .n393(n393_dut), .n761(n761_dut), .n636(n636_dut), .n103(n103_dut), .n948(n948_dut), .n047(n047_dut), .n373(n373_dut), .n787(n787_dut), .n612(n612_dut), .n785(n785_dut), .n484(n484_dut), .n718(n718_dut), .n337(n337_dut), .n506(n506_dut), .n023(n023_dut), .n074(n074_dut), .n475(n475_dut), .n923(n923_dut), .n458(n458_dut), .n546(n546_dut), .n866(n866_dut), .n009(n009_dut), .n746(n746_dut), .n358(n358_dut), .n385(n385_dut), .n197(n197_dut));

  initial begin
    n382 = 1'b1;
    n132 = 1'b1;
    n493 = $random(sd);
    n456 = $random(sd);
    n409 = $random(sd);
    n275 = $random(sd);
    n623 = $random(sd);
    n889 = 1'b0;
    n856 = $random(sd);
    n524 = $random(sd);
    n809 = $random(sd);
    n417 = $random(sd);
    n318 = $random(sd);
    n859 = 1'b1;
    n581 = $random(sd);
    n310 = $random(sd);
    n471 = $random(sd);
    n138 = $random(sd);
    n392 = $random(sd);
    n433 = $random(sd);
    n865 = $random(sd);
    n808 = $random(sd);
    n736 = $random(sd);
    n130 = $random(sd);
    n357 = $random(sd);
    n536 = $random(sd);
    n378 = $random(sd);
    n118 = $random(sd);
    n800 = $random(sd);
    n644 = $random(sd);
    n532 = $random(sd);
    n444 = $random(sd);
    n638 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n526 = $random(sd);
    n111 = 1'b0;
    n263 = $random(sd);
    n431 = $random(sd);
    n641 = $random(sd);
    n126 = $random(sd);
    n539 = $random(sd);
    n652 = $random(sd);
    n961 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n428 = $random(sd);
    n195 = $random(sd);
    n529 = $random(sd);
    n214 = 1'b1;
    n335 = $random(sd);
    n520 = 1'b1;
    n602 = $random(sd);
    n762 = $random(sd);
    n425 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n988 = $random(sd);
    n588 = $random(sd);
    n398 = $random(sd);
    n566 = $random(sd);
    n255 = $random(sd);
    n709 = 1'b1;
    n166 = $random(sd);
    n454 = $random(sd);
    n916 = $random(sd);
    n648 = 1'b1;
    n811 = $random(sd);
    n567 = $random(sd);
    n671 = $random(sd);
    n534 = $random(sd);
    n934 = $random(sd);
    n791 = $random(sd);
    n479 = $random(sd);
    n864 = $random(sd);
    n061 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n382 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n132 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n493 <= $random(sd);
      n456 <= $random(sd);
      n409 <= $random(sd);
      n275 <= $random(sd);
      n623 <= $random(sd);
      n889 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n856 <= $random(sd);
      n524 <= $random(sd);
      n809 <= $random(sd);
      n417 <= $random(sd);
      n318 <= $random(sd);
      n859 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n581 <= $random(sd);
      n310 <= $random(sd);
      n471 <= $random(sd);
      n138 <= $random(sd);
      n392 <= $random(sd);
      n433 <= $random(sd);
      n865 <= $random(sd);
      n808 <= $random(sd);
      n736 <= $random(sd);
      n130 <= $random(sd);
      n357 <= $random(sd);
      n536 <= $random(sd);
      n378 <= $random(sd);
      n118 <= $random(sd);
      n800 <= $random(sd);
      n644 <= $random(sd);
      n532 <= $random(sd);
      n444 <= $random(sd);
      n638 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n526 <= $random(sd);
      n111 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n263 <= $random(sd);
      n431 <= $random(sd);
      n641 <= $random(sd);
      n126 <= $random(sd);
      n539 <= $random(sd);
      n652 <= $random(sd);
      n961 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n428 <= $random(sd);
      n195 <= $random(sd);
      n529 <= $random(sd);
      n214 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n335 <= $random(sd);
      n520 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n602 <= $random(sd);
      n762 <= $random(sd);
      n425 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n988 <= $random(sd);
      n588 <= $random(sd);
      n398 <= $random(sd);
      n566 <= $random(sd);
      n255 <= $random(sd);
      n709 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n166 <= $random(sd);
      n454 <= $random(sd);
      n916 <= $random(sd);
      n648 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n811 <= $random(sd);
      n567 <= $random(sd);
      n671 <= $random(sd);
      n534 <= $random(sd);
      n934 <= $random(sd);
      n791 <= $random(sd);
      n479 <= $random(sd);
      n864 <= $random(sd);
      n061 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n088 = 0, et_n088 = 0;
  integer err_n375 = 0, et_n375 = 0;
  integer err_n076 = 0, et_n076 = 0;
  integer err_n473 = 0, et_n473 = 0;
  integer err_n872 = 0, et_n872 = 0;
  integer err_n833 = 0, et_n833 = 0;
  integer err_n135 = 0, et_n135 = 0;
  integer err_n924 = 0, et_n924 = 0;
  integer err_n821 = 0, et_n821 = 0;
  integer err_n959 = 0, et_n959 = 0;
  integer err_n499 = 0, et_n499 = 0;
  integer err_n202 = 0, et_n202 = 0;
  integer err_n312 = 0, et_n312 = 0;
  integer err_n556 = 0, et_n556 = 0;
  integer err_n364 = 0, et_n364 = 0;
  integer err_n349 = 0, et_n349 = 0;
  integer err_n439 = 0, et_n439 = 0;
  integer err_n681 = 0, et_n681 = 0;
  integer err_n227 = 0, et_n227 = 0;
  integer err_n368 = 0, et_n368 = 0;
  integer err_n585 = 0, et_n585 = 0;
  integer err_n450 = 0, et_n450 = 0;
  integer err_n950 = 0, et_n950 = 0;
  integer err_n780 = 0, et_n780 = 0;
  integer err_n440 = 0, et_n440 = 0;
  integer err_n113 = 0, et_n113 = 0;
  integer err_n402 = 0, et_n402 = 0;
  integer err_n995 = 0, et_n995 = 0;
  integer err_n792 = 0, et_n792 = 0;
  integer err_n279 = 0, et_n279 = 0;
  integer err_n894 = 0, et_n894 = 0;
  integer err_n265 = 0, et_n265 = 0;
  integer err_n153 = 0, et_n153 = 0;
  integer err_n732 = 0, et_n732 = 0;
  integer err_n675 = 0, et_n675 = 0;
  integer err_n751 = 0, et_n751 = 0;
  integer err_n384 = 0, et_n384 = 0;
  integer err_n906 = 0, et_n906 = 0;
  integer err_n008 = 0, et_n008 = 0;
  integer err_n393 = 0, et_n393 = 0;
  integer err_n761 = 0, et_n761 = 0;
  integer err_n636 = 0, et_n636 = 0;
  integer err_n103 = 0, et_n103 = 0;
  integer err_n948 = 0, et_n948 = 0;
  integer err_n047 = 0, et_n047 = 0;
  integer err_n373 = 0, et_n373 = 0;
  integer err_n787 = 0, et_n787 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n785 = 0, et_n785 = 0;
  integer err_n484 = 0, et_n484 = 0;
  integer err_n718 = 0, et_n718 = 0;
  integer err_n337 = 0, et_n337 = 0;
  integer err_n506 = 0, et_n506 = 0;
  integer err_n023 = 0, et_n023 = 0;
  integer err_n074 = 0, et_n074 = 0;
  integer err_n475 = 0, et_n475 = 0;
  integer err_n923 = 0, et_n923 = 0;
  integer err_n458 = 0, et_n458 = 0;
  integer err_n546 = 0, et_n546 = 0;
  integer err_n866 = 0, et_n866 = 0;
  integer err_n009 = 0, et_n009 = 0;
  integer err_n746 = 0, et_n746 = 0;
  integer err_n358 = 0, et_n358 = 0;
  integer err_n385 = 0, et_n385 = 0;
  integer err_n197 = 0, et_n197 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n088_ref !== (n088_ref ^ n088_dut ^ n088_ref)) begin
      if (err_n088 == 0) et_n088 = $time;
      err_n088 = err_n088 + 1;
      bad = 1;
    end
    if (n375_ref !== (n375_ref ^ n375_dut ^ n375_ref)) begin
      if (err_n375 == 0) et_n375 = $time;
      err_n375 = err_n375 + 1;
      bad = 1;
    end
    if (n076_ref !== (n076_ref ^ n076_dut ^ n076_ref)) begin
      if (err_n076 == 0) et_n076 = $time;
      err_n076 = err_n076 + 1;
      bad = 1;
    end
    if (n473_ref !== (n473_ref ^ n473_dut ^ n473_ref)) begin
      if (err_n473 == 0) et_n473 = $time;
      err_n473 = err_n473 + 1;
      bad = 1;
    end
    if (n872_ref !== (n872_ref ^ n872_dut ^ n872_ref)) begin
      if (err_n872 == 0) et_n872 = $time;
      err_n872 = err_n872 + 1;
      bad = 1;
    end
    if (n833_ref !== (n833_ref ^ n833_dut ^ n833_ref)) begin
      if (err_n833 == 0) et_n833 = $time;
      err_n833 = err_n833 + 1;
      bad = 1;
    end
    if (n135_ref !== (n135_ref ^ n135_dut ^ n135_ref)) begin
      if (err_n135 == 0) et_n135 = $time;
      err_n135 = err_n135 + 1;
      bad = 1;
    end
    if (n924_ref !== (n924_ref ^ n924_dut ^ n924_ref)) begin
      if (err_n924 == 0) et_n924 = $time;
      err_n924 = err_n924 + 1;
      bad = 1;
    end
    if (n821_ref !== (n821_ref ^ n821_dut ^ n821_ref)) begin
      if (err_n821 == 0) et_n821 = $time;
      err_n821 = err_n821 + 1;
      bad = 1;
    end
    if (n959_ref !== (n959_ref ^ n959_dut ^ n959_ref)) begin
      if (err_n959 == 0) et_n959 = $time;
      err_n959 = err_n959 + 1;
      bad = 1;
    end
    if (n499_ref !== (n499_ref ^ n499_dut ^ n499_ref)) begin
      if (err_n499 == 0) et_n499 = $time;
      err_n499 = err_n499 + 1;
      bad = 1;
    end
    if (n202_ref !== (n202_ref ^ n202_dut ^ n202_ref)) begin
      if (err_n202 == 0) et_n202 = $time;
      err_n202 = err_n202 + 1;
      bad = 1;
    end
    if (n312_ref !== (n312_ref ^ n312_dut ^ n312_ref)) begin
      if (err_n312 == 0) et_n312 = $time;
      err_n312 = err_n312 + 1;
      bad = 1;
    end
    if (n556_ref !== (n556_ref ^ n556_dut ^ n556_ref)) begin
      if (err_n556 == 0) et_n556 = $time;
      err_n556 = err_n556 + 1;
      bad = 1;
    end
    if (n364_ref !== (n364_ref ^ n364_dut ^ n364_ref)) begin
      if (err_n364 == 0) et_n364 = $time;
      err_n364 = err_n364 + 1;
      bad = 1;
    end
    if (n349_ref !== (n349_ref ^ n349_dut ^ n349_ref)) begin
      if (err_n349 == 0) et_n349 = $time;
      err_n349 = err_n349 + 1;
      bad = 1;
    end
    if (n439_ref !== (n439_ref ^ n439_dut ^ n439_ref)) begin
      if (err_n439 == 0) et_n439 = $time;
      err_n439 = err_n439 + 1;
      bad = 1;
    end
    if (n681_ref !== (n681_ref ^ n681_dut ^ n681_ref)) begin
      if (err_n681 == 0) et_n681 = $time;
      err_n681 = err_n681 + 1;
      bad = 1;
    end
    if (n227_ref !== (n227_ref ^ n227_dut ^ n227_ref)) begin
      if (err_n227 == 0) et_n227 = $time;
      err_n227 = err_n227 + 1;
      bad = 1;
    end
    if (n368_ref !== (n368_ref ^ n368_dut ^ n368_ref)) begin
      if (err_n368 == 0) et_n368 = $time;
      err_n368 = err_n368 + 1;
      bad = 1;
    end
    if (n585_ref !== (n585_ref ^ n585_dut ^ n585_ref)) begin
      if (err_n585 == 0) et_n585 = $time;
      err_n585 = err_n585 + 1;
      bad = 1;
    end
    if (n450_ref !== (n450_ref ^ n450_dut ^ n450_ref)) begin
      if (err_n450 == 0) et_n450 = $time;
      err_n450 = err_n450 + 1;
      bad = 1;
    end
    if (n950_ref !== (n950_ref ^ n950_dut ^ n950_ref)) begin
      if (err_n950 == 0) et_n950 = $time;
      err_n950 = err_n950 + 1;
      bad = 1;
    end
    if (n780_ref !== (n780_ref ^ n780_dut ^ n780_ref)) begin
      if (err_n780 == 0) et_n780 = $time;
      err_n780 = err_n780 + 1;
      bad = 1;
    end
    if (n440_ref !== (n440_ref ^ n440_dut ^ n440_ref)) begin
      if (err_n440 == 0) et_n440 = $time;
      err_n440 = err_n440 + 1;
      bad = 1;
    end
    if (n113_ref !== (n113_ref ^ n113_dut ^ n113_ref)) begin
      if (err_n113 == 0) et_n113 = $time;
      err_n113 = err_n113 + 1;
      bad = 1;
    end
    if (n402_ref !== (n402_ref ^ n402_dut ^ n402_ref)) begin
      if (err_n402 == 0) et_n402 = $time;
      err_n402 = err_n402 + 1;
      bad = 1;
    end
    if (n995_ref !== (n995_ref ^ n995_dut ^ n995_ref)) begin
      if (err_n995 == 0) et_n995 = $time;
      err_n995 = err_n995 + 1;
      bad = 1;
    end
    if (n792_ref !== (n792_ref ^ n792_dut ^ n792_ref)) begin
      if (err_n792 == 0) et_n792 = $time;
      err_n792 = err_n792 + 1;
      bad = 1;
    end
    if (n279_ref !== (n279_ref ^ n279_dut ^ n279_ref)) begin
      if (err_n279 == 0) et_n279 = $time;
      err_n279 = err_n279 + 1;
      bad = 1;
    end
    if (n894_ref !== (n894_ref ^ n894_dut ^ n894_ref)) begin
      if (err_n894 == 0) et_n894 = $time;
      err_n894 = err_n894 + 1;
      bad = 1;
    end
    if (n265_ref !== (n265_ref ^ n265_dut ^ n265_ref)) begin
      if (err_n265 == 0) et_n265 = $time;
      err_n265 = err_n265 + 1;
      bad = 1;
    end
    if (n153_ref !== (n153_ref ^ n153_dut ^ n153_ref)) begin
      if (err_n153 == 0) et_n153 = $time;
      err_n153 = err_n153 + 1;
      bad = 1;
    end
    if (n732_ref !== (n732_ref ^ n732_dut ^ n732_ref)) begin
      if (err_n732 == 0) et_n732 = $time;
      err_n732 = err_n732 + 1;
      bad = 1;
    end
    if (n675_ref !== (n675_ref ^ n675_dut ^ n675_ref)) begin
      if (err_n675 == 0) et_n675 = $time;
      err_n675 = err_n675 + 1;
      bad = 1;
    end
    if (n751_ref !== (n751_ref ^ n751_dut ^ n751_ref)) begin
      if (err_n751 == 0) et_n751 = $time;
      err_n751 = err_n751 + 1;
      bad = 1;
    end
    if (n384_ref !== (n384_ref ^ n384_dut ^ n384_ref)) begin
      if (err_n384 == 0) et_n384 = $time;
      err_n384 = err_n384 + 1;
      bad = 1;
    end
    if (n906_ref !== (n906_ref ^ n906_dut ^ n906_ref)) begin
      if (err_n906 == 0) et_n906 = $time;
      err_n906 = err_n906 + 1;
      bad = 1;
    end
    if (n008_ref !== (n008_ref ^ n008_dut ^ n008_ref)) begin
      if (err_n008 == 0) et_n008 = $time;
      err_n008 = err_n008 + 1;
      bad = 1;
    end
    if (n393_ref !== (n393_ref ^ n393_dut ^ n393_ref)) begin
      if (err_n393 == 0) et_n393 = $time;
      err_n393 = err_n393 + 1;
      bad = 1;
    end
    if (n761_ref !== (n761_ref ^ n761_dut ^ n761_ref)) begin
      if (err_n761 == 0) et_n761 = $time;
      err_n761 = err_n761 + 1;
      bad = 1;
    end
    if (n636_ref !== (n636_ref ^ n636_dut ^ n636_ref)) begin
      if (err_n636 == 0) et_n636 = $time;
      err_n636 = err_n636 + 1;
      bad = 1;
    end
    if (n103_ref !== (n103_ref ^ n103_dut ^ n103_ref)) begin
      if (err_n103 == 0) et_n103 = $time;
      err_n103 = err_n103 + 1;
      bad = 1;
    end
    if (n948_ref !== (n948_ref ^ n948_dut ^ n948_ref)) begin
      if (err_n948 == 0) et_n948 = $time;
      err_n948 = err_n948 + 1;
      bad = 1;
    end
    if (n047_ref !== (n047_ref ^ n047_dut ^ n047_ref)) begin
      if (err_n047 == 0) et_n047 = $time;
      err_n047 = err_n047 + 1;
      bad = 1;
    end
    if (n373_ref !== (n373_ref ^ n373_dut ^ n373_ref)) begin
      if (err_n373 == 0) et_n373 = $time;
      err_n373 = err_n373 + 1;
      bad = 1;
    end
    if (n787_ref !== (n787_ref ^ n787_dut ^ n787_ref)) begin
      if (err_n787 == 0) et_n787 = $time;
      err_n787 = err_n787 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n785_ref !== (n785_ref ^ n785_dut ^ n785_ref)) begin
      if (err_n785 == 0) et_n785 = $time;
      err_n785 = err_n785 + 1;
      bad = 1;
    end
    if (n484_ref !== (n484_ref ^ n484_dut ^ n484_ref)) begin
      if (err_n484 == 0) et_n484 = $time;
      err_n484 = err_n484 + 1;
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
    if (n506_ref !== (n506_ref ^ n506_dut ^ n506_ref)) begin
      if (err_n506 == 0) et_n506 = $time;
      err_n506 = err_n506 + 1;
      bad = 1;
    end
    if (n023_ref !== (n023_ref ^ n023_dut ^ n023_ref)) begin
      if (err_n023 == 0) et_n023 = $time;
      err_n023 = err_n023 + 1;
      bad = 1;
    end
    if (n074_ref !== (n074_ref ^ n074_dut ^ n074_ref)) begin
      if (err_n074 == 0) et_n074 = $time;
      err_n074 = err_n074 + 1;
      bad = 1;
    end
    if (n475_ref !== (n475_ref ^ n475_dut ^ n475_ref)) begin
      if (err_n475 == 0) et_n475 = $time;
      err_n475 = err_n475 + 1;
      bad = 1;
    end
    if (n923_ref !== (n923_ref ^ n923_dut ^ n923_ref)) begin
      if (err_n923 == 0) et_n923 = $time;
      err_n923 = err_n923 + 1;
      bad = 1;
    end
    if (n458_ref !== (n458_ref ^ n458_dut ^ n458_ref)) begin
      if (err_n458 == 0) et_n458 = $time;
      err_n458 = err_n458 + 1;
      bad = 1;
    end
    if (n546_ref !== (n546_ref ^ n546_dut ^ n546_ref)) begin
      if (err_n546 == 0) et_n546 = $time;
      err_n546 = err_n546 + 1;
      bad = 1;
    end
    if (n866_ref !== (n866_ref ^ n866_dut ^ n866_ref)) begin
      if (err_n866 == 0) et_n866 = $time;
      err_n866 = err_n866 + 1;
      bad = 1;
    end
    if (n009_ref !== (n009_ref ^ n009_dut ^ n009_ref)) begin
      if (err_n009 == 0) et_n009 = $time;
      err_n009 = err_n009 + 1;
      bad = 1;
    end
    if (n746_ref !== (n746_ref ^ n746_dut ^ n746_ref)) begin
      if (err_n746 == 0) et_n746 = $time;
      err_n746 = err_n746 + 1;
      bad = 1;
    end
    if (n358_ref !== (n358_ref ^ n358_dut ^ n358_ref)) begin
      if (err_n358 == 0) et_n358 = $time;
      err_n358 = err_n358 + 1;
      bad = 1;
    end
    if (n385_ref !== (n385_ref ^ n385_dut ^ n385_ref)) begin
      if (err_n385 == 0) et_n385 = $time;
      err_n385 = err_n385 + 1;
      bad = 1;
    end
    if (n197_ref !== (n197_ref ^ n197_dut ^ n197_ref)) begin
      if (err_n197 == 0) et_n197 = $time;
      err_n197 = err_n197 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n088) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n088", err_n088, et_n088);
    if (err_n375) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n375", err_n375, et_n375);
    if (err_n076) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n076", err_n076, et_n076);
    if (err_n473) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n473", err_n473, et_n473);
    if (err_n872) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n872", err_n872, et_n872);
    if (err_n833) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n833", err_n833, et_n833);
    if (err_n135) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n135", err_n135, et_n135);
    if (err_n924) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n924", err_n924, et_n924);
    if (err_n821) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n821", err_n821, et_n821);
    if (err_n959) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n959", err_n959, et_n959);
    if (err_n499) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n499", err_n499, et_n499);
    if (err_n202) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n202", err_n202, et_n202);
    if (err_n312) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n312", err_n312, et_n312);
    if (err_n556) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n556", err_n556, et_n556);
    if (err_n364) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n364", err_n364, et_n364);
    if (err_n349) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n349", err_n349, et_n349);
    if (err_n439) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n439", err_n439, et_n439);
    if (err_n681) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n681", err_n681, et_n681);
    if (err_n227) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n227", err_n227, et_n227);
    if (err_n368) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n368", err_n368, et_n368);
    if (err_n585) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n585", err_n585, et_n585);
    if (err_n450) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n450", err_n450, et_n450);
    if (err_n950) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n950", err_n950, et_n950);
    if (err_n780) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n780", err_n780, et_n780);
    if (err_n440) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n440", err_n440, et_n440);
    if (err_n113) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n113", err_n113, et_n113);
    if (err_n402) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n402", err_n402, et_n402);
    if (err_n995) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n995", err_n995, et_n995);
    if (err_n792) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n792", err_n792, et_n792);
    if (err_n279) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n279", err_n279, et_n279);
    if (err_n894) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n894", err_n894, et_n894);
    if (err_n265) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n265", err_n265, et_n265);
    if (err_n153) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n153", err_n153, et_n153);
    if (err_n732) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n732", err_n732, et_n732);
    if (err_n675) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n675", err_n675, et_n675);
    if (err_n751) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n751", err_n751, et_n751);
    if (err_n384) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n384", err_n384, et_n384);
    if (err_n906) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n906", err_n906, et_n906);
    if (err_n008) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n008", err_n008, et_n008);
    if (err_n393) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n393", err_n393, et_n393);
    if (err_n761) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n761", err_n761, et_n761);
    if (err_n636) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n636", err_n636, et_n636);
    if (err_n103) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n103", err_n103, et_n103);
    if (err_n948) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n948", err_n948, et_n948);
    if (err_n047) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n047", err_n047, et_n047);
    if (err_n373) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n373", err_n373, et_n373);
    if (err_n787) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n787", err_n787, et_n787);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n785) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n785", err_n785, et_n785);
    if (err_n484) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n484", err_n484, et_n484);
    if (err_n718) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n718", err_n718, et_n718);
    if (err_n337) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n337", err_n337, et_n337);
    if (err_n506) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n506", err_n506, et_n506);
    if (err_n023) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n023", err_n023, et_n023);
    if (err_n074) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n074", err_n074, et_n074);
    if (err_n475) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n475", err_n475, et_n475);
    if (err_n923) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n923", err_n923, et_n923);
    if (err_n458) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n458", err_n458, et_n458);
    if (err_n546) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n546", err_n546, et_n546);
    if (err_n866) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n866", err_n866, et_n866);
    if (err_n009) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n009", err_n009, et_n009);
    if (err_n746) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n746", err_n746, et_n746);
    if (err_n358) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n358", err_n358, et_n358);
    if (err_n385) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n385", err_n385, et_n385);
    if (err_n197) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n197", err_n197, et_n197);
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
