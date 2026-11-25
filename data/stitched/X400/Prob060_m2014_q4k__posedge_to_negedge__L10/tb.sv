`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n068;
  reg [2:0] n705;
  reg n259;
  reg n784;
  reg [63:0] n435;
  reg n992;
  reg n647;
  reg [7:0] n076;
  reg n769;
  reg n711;
  reg n051;
  reg [7:0] n481;
  reg [3:0] n178;
  reg n472;
  reg n707;
  reg n280;
  reg [5:0] n378;
  reg [99:0] n597;
  reg n015;
  reg n803;
  reg n749;
  reg [3:0] n085;
  reg n466;
  reg [99:0] n603;
  reg [15:0] n558;
  reg [3:0] n536;
  reg [3:0] n765;
  reg [2:0] n883;
  reg n489;
  reg n855;
  reg n613;
  reg n860;
  reg [3:0] n757;
  reg n553;
  reg [99:0] n244;
  reg n303;
  reg n136;
  reg n734;
  reg n423;
  reg n269;
  reg n733;
  reg [3:0] n492;
  reg [2:0] n271;
  reg n788;
  reg n083;
  reg n775;
  reg [15:0] n442;
  reg n336;
  reg n958;
  reg [255:0] n924;
  reg [15:0] n929;
  reg n013;
  reg [7:0] n409;
  reg n078;
  reg n384;
  reg [511:0] n946;
  reg [1:0] n424;
  reg n343;
  wire n817_ref;
  wire n817_dut;
  wire n177_ref;
  wire n177_dut;
  wire n750_ref;
  wire n750_dut;
  wire n074_ref;
  wire n074_dut;
  wire [1:0] n008_ref;
  wire [1:0] n008_dut;
  wire [3:0] n851_ref;
  wire [3:0] n851_dut;
  wire n959_ref;
  wire n959_dut;
  wire n188_ref;
  wire n188_dut;
  wire n594_ref;
  wire n594_dut;
  wire [7:0] n209_ref;
  wire [7:0] n209_dut;
  wire [3:0] n141_ref;
  wire [3:0] n141_dut;
  wire n044_ref;
  wire n044_dut;
  wire n449_ref;
  wire n449_dut;
  wire n321_ref;
  wire n321_dut;
  wire n648_ref;
  wire n648_dut;
  wire n055_ref;
  wire n055_dut;
  wire [63:0] n510_ref;
  wire [63:0] n510_dut;
  wire n759_ref;
  wire n759_dut;
  wire n837_ref;
  wire n837_dut;
  wire n698_ref;
  wire n698_dut;
  wire [4:0] n247_ref;
  wire [4:0] n247_dut;
  wire n157_ref;
  wire n157_dut;
  wire n617_ref;
  wire n617_dut;
  wire n457_ref;
  wire n457_dut;
  wire [15:0] n346_ref;
  wire [15:0] n346_dut;
  wire n096_ref;
  wire n096_dut;
  wire [3:0] n709_ref;
  wire [3:0] n709_dut;
  wire n832_ref;
  wire n832_dut;
  wire n602_ref;
  wire n602_dut;
  wire [511:0] n400_ref;
  wire [511:0] n400_dut;
  wire n661_ref;
  wire n661_dut;
  wire [1:0] n254_ref;
  wire [1:0] n254_dut;
  wire n580_ref;
  wire n580_dut;
  wire [3:0] n340_ref;
  wire [3:0] n340_dut;
  wire n504_ref;
  wire n504_dut;
  wire n036_ref;
  wire n036_dut;
  wire n737_ref;
  wire n737_dut;
  wire n140_ref;
  wire n140_dut;
  wire n332_ref;
  wire n332_dut;
  wire n744_ref;
  wire n744_dut;
  wire n220_ref;
  wire n220_dut;
  wire n064_ref;
  wire n064_dut;
  wire [15:0] n557_ref;
  wire [15:0] n557_dut;
  wire [99:0] n609_ref;
  wire [99:0] n609_dut;
  wire n348_ref;
  wire n348_dut;
  wire n183_ref;
  wire n183_dut;
  wire [3:0] n932_ref;
  wire [3:0] n932_dut;
  wire n636_ref;
  wire n636_dut;
  wire [7:0] n693_ref;
  wire [7:0] n693_dut;
  wire n349_ref;
  wire n349_dut;
  wire n216_ref;
  wire n216_dut;
  wire [2:0] n875_ref;
  wire [2:0] n875_dut;
  wire n439_ref;
  wire n439_dut;
  wire n152_ref;
  wire n152_dut;
  wire [2:0] n054_ref;
  wire [2:0] n054_dut;
  wire n669_ref;
  wire n669_dut;

  RefModule good1 (.clk(clk), .n068(n068), .n705(n705), .n259(n259), .n784(n784), .n435(n435), .n992(n992), .n647(n647), .n076(n076), .n769(n769), .n711(n711), .n051(n051), .n481(n481), .n178(n178), .n472(n472), .n707(n707), .n280(n280), .n378(n378), .n597(n597), .n015(n015), .n803(n803), .n749(n749), .n085(n085), .n466(n466), .n603(n603), .n558(n558), .n536(n536), .n765(n765), .n883(n883), .n489(n489), .n855(n855), .n613(n613), .n860(n860), .n757(n757), .n553(n553), .n244(n244), .n303(n303), .n136(n136), .n734(n734), .n423(n423), .n269(n269), .n733(n733), .n492(n492), .n271(n271), .n788(n788), .n083(n083), .n775(n775), .n442(n442), .n336(n336), .n958(n958), .n924(n924), .n929(n929), .n013(n013), .n409(n409), .n078(n078), .n384(n384), .n946(n946), .n424(n424), .n343(n343), .n817(n817_ref), .n177(n177_ref), .n750(n750_ref), .n074(n074_ref), .n008(n008_ref), .n851(n851_ref), .n959(n959_ref), .n188(n188_ref), .n594(n594_ref), .n209(n209_ref), .n141(n141_ref), .n044(n044_ref), .n449(n449_ref), .n321(n321_ref), .n648(n648_ref), .n055(n055_ref), .n510(n510_ref), .n759(n759_ref), .n837(n837_ref), .n698(n698_ref), .n247(n247_ref), .n157(n157_ref), .n617(n617_ref), .n457(n457_ref), .n346(n346_ref), .n096(n096_ref), .n709(n709_ref), .n832(n832_ref), .n602(n602_ref), .n400(n400_ref), .n661(n661_ref), .n254(n254_ref), .n580(n580_ref), .n340(n340_ref), .n504(n504_ref), .n036(n036_ref), .n737(n737_ref), .n140(n140_ref), .n332(n332_ref), .n744(n744_ref), .n220(n220_ref), .n064(n064_ref), .n557(n557_ref), .n609(n609_ref), .n348(n348_ref), .n183(n183_ref), .n932(n932_ref), .n636(n636_ref), .n693(n693_ref), .n349(n349_ref), .n216(n216_ref), .n875(n875_ref), .n439(n439_ref), .n152(n152_ref), .n054(n054_ref), .n669(n669_ref));
  TopModule top_module1 (.clk(clk), .n068(n068), .n705(n705), .n259(n259), .n784(n784), .n435(n435), .n992(n992), .n647(n647), .n076(n076), .n769(n769), .n711(n711), .n051(n051), .n481(n481), .n178(n178), .n472(n472), .n707(n707), .n280(n280), .n378(n378), .n597(n597), .n015(n015), .n803(n803), .n749(n749), .n085(n085), .n466(n466), .n603(n603), .n558(n558), .n536(n536), .n765(n765), .n883(n883), .n489(n489), .n855(n855), .n613(n613), .n860(n860), .n757(n757), .n553(n553), .n244(n244), .n303(n303), .n136(n136), .n734(n734), .n423(n423), .n269(n269), .n733(n733), .n492(n492), .n271(n271), .n788(n788), .n083(n083), .n775(n775), .n442(n442), .n336(n336), .n958(n958), .n924(n924), .n929(n929), .n013(n013), .n409(n409), .n078(n078), .n384(n384), .n946(n946), .n424(n424), .n343(n343), .n817(n817_dut), .n177(n177_dut), .n750(n750_dut), .n074(n074_dut), .n008(n008_dut), .n851(n851_dut), .n959(n959_dut), .n188(n188_dut), .n594(n594_dut), .n209(n209_dut), .n141(n141_dut), .n044(n044_dut), .n449(n449_dut), .n321(n321_dut), .n648(n648_dut), .n055(n055_dut), .n510(n510_dut), .n759(n759_dut), .n837(n837_dut), .n698(n698_dut), .n247(n247_dut), .n157(n157_dut), .n617(n617_dut), .n457(n457_dut), .n346(n346_dut), .n096(n096_dut), .n709(n709_dut), .n832(n832_dut), .n602(n602_dut), .n400(n400_dut), .n661(n661_dut), .n254(n254_dut), .n580(n580_dut), .n340(n340_dut), .n504(n504_dut), .n036(n036_dut), .n737(n737_dut), .n140(n140_dut), .n332(n332_dut), .n744(n744_dut), .n220(n220_dut), .n064(n064_dut), .n557(n557_dut), .n609(n609_dut), .n348(n348_dut), .n183(n183_dut), .n932(n932_dut), .n636(n636_dut), .n693(n693_dut), .n349(n349_dut), .n216(n216_dut), .n875(n875_dut), .n439(n439_dut), .n152(n152_dut), .n054(n054_dut), .n669(n669_dut));

  initial begin
    n068 = $random(sd);
    n705 = $random(sd);
    n259 = $random(sd);
    n784 = $random(sd);
    n435 = {$random(sd), $random(sd)};
    n992 = $random(sd);
    n647 = 1'b1;
    n076 = $random(sd);
    n769 = 1'b1;
    n711 = $random(sd);
    n051 = 1'b1;
    n481 = $random(sd);
    n178 = $random(sd);
    n472 = $random(sd);
    n707 = $random(sd);
    n280 = $random(sd);
    n378 = $random(sd);
    n597 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n015 = $random(sd);
    n803 = 1'b1;
    n749 = $random(sd);
    n085 = $random(sd);
    n466 = $random(sd);
    n603 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n558 = $random(sd);
    n536 = $random(sd);
    n765 = $random(sd);
    n883 = $random(sd);
    n489 = 1'b1;
    n855 = $random(sd);
    n613 = $random(sd);
    n860 = 1'b1;
    n757 = $random(sd);
    n553 = $random(sd);
    n244 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n303 = $random(sd);
    n136 = $random(sd);
    n734 = $random(sd);
    n423 = $random(sd);
    n269 = $random(sd);
    n733 = 1'b1;
    n492 = $random(sd);
    n271 = $random(sd);
    n788 = $random(sd);
    n083 = 1'b1;
    n775 = $random(sd);
    n442 = $random(sd);
    n336 = $random(sd);
    n958 = $random(sd);
    n924 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n929 = $random(sd);
    n013 = $random(sd);
    n409 = $random(sd);
    n078 = $random(sd);
    n384 = $random(sd);
    n946 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n424 = $random(sd);
    n343 = 1'b0;
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n068 <= $random(sd);
      n705 <= $random(sd);
      n259 <= $random(sd);
      n784 <= $random(sd);
      n435 <= {$random(sd), $random(sd)};
      n992 <= $random(sd);
      n647 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n076 <= $random(sd);
      n769 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n711 <= $random(sd);
      n051 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n481 <= $random(sd);
      n178 <= $random(sd);
      n472 <= $random(sd);
      n707 <= $random(sd);
      n280 <= $random(sd);
      n378 <= $random(sd);
      n597 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n015 <= $random(sd);
      n803 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n749 <= $random(sd);
      n085 <= $random(sd);
      n466 <= $random(sd);
      n603 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n558 <= $random(sd);
      n536 <= $random(sd);
      n765 <= $random(sd);
      n883 <= $random(sd);
      n489 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n855 <= $random(sd);
      n613 <= $random(sd);
      n860 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n757 <= $random(sd);
      n553 <= $random(sd);
      n244 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n303 <= $random(sd);
      n136 <= $random(sd);
      n734 <= $random(sd);
      n423 <= $random(sd);
      n269 <= $random(sd);
      n733 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n492 <= $random(sd);
      n271 <= $random(sd);
      n788 <= $random(sd);
      n083 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n775 <= $random(sd);
      n442 <= $random(sd);
      n336 <= $random(sd);
      n958 <= $random(sd);
      n924 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n929 <= $random(sd);
      n013 <= $random(sd);
      n409 <= $random(sd);
      n078 <= $random(sd);
      n384 <= $random(sd);
      n946 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n424 <= $random(sd);
      n343 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n817 = 0, et_n817 = 0;
  integer err_n177 = 0, et_n177 = 0;
  integer err_n750 = 0, et_n750 = 0;
  integer err_n074 = 0, et_n074 = 0;
  integer err_n008 = 0, et_n008 = 0;
  integer err_n851 = 0, et_n851 = 0;
  integer err_n959 = 0, et_n959 = 0;
  integer err_n188 = 0, et_n188 = 0;
  integer err_n594 = 0, et_n594 = 0;
  integer err_n209 = 0, et_n209 = 0;
  integer err_n141 = 0, et_n141 = 0;
  integer err_n044 = 0, et_n044 = 0;
  integer err_n449 = 0, et_n449 = 0;
  integer err_n321 = 0, et_n321 = 0;
  integer err_n648 = 0, et_n648 = 0;
  integer err_n055 = 0, et_n055 = 0;
  integer err_n510 = 0, et_n510 = 0;
  integer err_n759 = 0, et_n759 = 0;
  integer err_n837 = 0, et_n837 = 0;
  integer err_n698 = 0, et_n698 = 0;
  integer err_n247 = 0, et_n247 = 0;
  integer err_n157 = 0, et_n157 = 0;
  integer err_n617 = 0, et_n617 = 0;
  integer err_n457 = 0, et_n457 = 0;
  integer err_n346 = 0, et_n346 = 0;
  integer err_n096 = 0, et_n096 = 0;
  integer err_n709 = 0, et_n709 = 0;
  integer err_n832 = 0, et_n832 = 0;
  integer err_n602 = 0, et_n602 = 0;
  integer err_n400 = 0, et_n400 = 0;
  integer err_n661 = 0, et_n661 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n580 = 0, et_n580 = 0;
  integer err_n340 = 0, et_n340 = 0;
  integer err_n504 = 0, et_n504 = 0;
  integer err_n036 = 0, et_n036 = 0;
  integer err_n737 = 0, et_n737 = 0;
  integer err_n140 = 0, et_n140 = 0;
  integer err_n332 = 0, et_n332 = 0;
  integer err_n744 = 0, et_n744 = 0;
  integer err_n220 = 0, et_n220 = 0;
  integer err_n064 = 0, et_n064 = 0;
  integer err_n557 = 0, et_n557 = 0;
  integer err_n609 = 0, et_n609 = 0;
  integer err_n348 = 0, et_n348 = 0;
  integer err_n183 = 0, et_n183 = 0;
  integer err_n932 = 0, et_n932 = 0;
  integer err_n636 = 0, et_n636 = 0;
  integer err_n693 = 0, et_n693 = 0;
  integer err_n349 = 0, et_n349 = 0;
  integer err_n216 = 0, et_n216 = 0;
  integer err_n875 = 0, et_n875 = 0;
  integer err_n439 = 0, et_n439 = 0;
  integer err_n152 = 0, et_n152 = 0;
  integer err_n054 = 0, et_n054 = 0;
  integer err_n669 = 0, et_n669 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n817_ref !== (n817_ref ^ n817_dut ^ n817_ref)) begin
      if (err_n817 == 0) et_n817 = $time;
      err_n817 = err_n817 + 1;
      bad = 1;
    end
    if (n177_ref !== (n177_ref ^ n177_dut ^ n177_ref)) begin
      if (err_n177 == 0) et_n177 = $time;
      err_n177 = err_n177 + 1;
      bad = 1;
    end
    if (n750_ref !== (n750_ref ^ n750_dut ^ n750_ref)) begin
      if (err_n750 == 0) et_n750 = $time;
      err_n750 = err_n750 + 1;
      bad = 1;
    end
    if (n074_ref !== (n074_ref ^ n074_dut ^ n074_ref)) begin
      if (err_n074 == 0) et_n074 = $time;
      err_n074 = err_n074 + 1;
      bad = 1;
    end
    if (n008_ref !== (n008_ref ^ n008_dut ^ n008_ref)) begin
      if (err_n008 == 0) et_n008 = $time;
      err_n008 = err_n008 + 1;
      bad = 1;
    end
    if (n851_ref !== (n851_ref ^ n851_dut ^ n851_ref)) begin
      if (err_n851 == 0) et_n851 = $time;
      err_n851 = err_n851 + 1;
      bad = 1;
    end
    if (n959_ref !== (n959_ref ^ n959_dut ^ n959_ref)) begin
      if (err_n959 == 0) et_n959 = $time;
      err_n959 = err_n959 + 1;
      bad = 1;
    end
    if (n188_ref !== (n188_ref ^ n188_dut ^ n188_ref)) begin
      if (err_n188 == 0) et_n188 = $time;
      err_n188 = err_n188 + 1;
      bad = 1;
    end
    if (n594_ref !== (n594_ref ^ n594_dut ^ n594_ref)) begin
      if (err_n594 == 0) et_n594 = $time;
      err_n594 = err_n594 + 1;
      bad = 1;
    end
    if (n209_ref !== (n209_ref ^ n209_dut ^ n209_ref)) begin
      if (err_n209 == 0) et_n209 = $time;
      err_n209 = err_n209 + 1;
      bad = 1;
    end
    if (n141_ref !== (n141_ref ^ n141_dut ^ n141_ref)) begin
      if (err_n141 == 0) et_n141 = $time;
      err_n141 = err_n141 + 1;
      bad = 1;
    end
    if (n044_ref !== (n044_ref ^ n044_dut ^ n044_ref)) begin
      if (err_n044 == 0) et_n044 = $time;
      err_n044 = err_n044 + 1;
      bad = 1;
    end
    if (n449_ref !== (n449_ref ^ n449_dut ^ n449_ref)) begin
      if (err_n449 == 0) et_n449 = $time;
      err_n449 = err_n449 + 1;
      bad = 1;
    end
    if (n321_ref !== (n321_ref ^ n321_dut ^ n321_ref)) begin
      if (err_n321 == 0) et_n321 = $time;
      err_n321 = err_n321 + 1;
      bad = 1;
    end
    if (n648_ref !== (n648_ref ^ n648_dut ^ n648_ref)) begin
      if (err_n648 == 0) et_n648 = $time;
      err_n648 = err_n648 + 1;
      bad = 1;
    end
    if (n055_ref !== (n055_ref ^ n055_dut ^ n055_ref)) begin
      if (err_n055 == 0) et_n055 = $time;
      err_n055 = err_n055 + 1;
      bad = 1;
    end
    if (n510_ref !== (n510_ref ^ n510_dut ^ n510_ref)) begin
      if (err_n510 == 0) et_n510 = $time;
      err_n510 = err_n510 + 1;
      bad = 1;
    end
    if (n759_ref !== (n759_ref ^ n759_dut ^ n759_ref)) begin
      if (err_n759 == 0) et_n759 = $time;
      err_n759 = err_n759 + 1;
      bad = 1;
    end
    if (n837_ref !== (n837_ref ^ n837_dut ^ n837_ref)) begin
      if (err_n837 == 0) et_n837 = $time;
      err_n837 = err_n837 + 1;
      bad = 1;
    end
    if (n698_ref !== (n698_ref ^ n698_dut ^ n698_ref)) begin
      if (err_n698 == 0) et_n698 = $time;
      err_n698 = err_n698 + 1;
      bad = 1;
    end
    if (n247_ref !== (n247_ref ^ n247_dut ^ n247_ref)) begin
      if (err_n247 == 0) et_n247 = $time;
      err_n247 = err_n247 + 1;
      bad = 1;
    end
    if (n157_ref !== (n157_ref ^ n157_dut ^ n157_ref)) begin
      if (err_n157 == 0) et_n157 = $time;
      err_n157 = err_n157 + 1;
      bad = 1;
    end
    if (n617_ref !== (n617_ref ^ n617_dut ^ n617_ref)) begin
      if (err_n617 == 0) et_n617 = $time;
      err_n617 = err_n617 + 1;
      bad = 1;
    end
    if (n457_ref !== (n457_ref ^ n457_dut ^ n457_ref)) begin
      if (err_n457 == 0) et_n457 = $time;
      err_n457 = err_n457 + 1;
      bad = 1;
    end
    if (n346_ref !== (n346_ref ^ n346_dut ^ n346_ref)) begin
      if (err_n346 == 0) et_n346 = $time;
      err_n346 = err_n346 + 1;
      bad = 1;
    end
    if (n096_ref !== (n096_ref ^ n096_dut ^ n096_ref)) begin
      if (err_n096 == 0) et_n096 = $time;
      err_n096 = err_n096 + 1;
      bad = 1;
    end
    if (n709_ref !== (n709_ref ^ n709_dut ^ n709_ref)) begin
      if (err_n709 == 0) et_n709 = $time;
      err_n709 = err_n709 + 1;
      bad = 1;
    end
    if (n832_ref !== (n832_ref ^ n832_dut ^ n832_ref)) begin
      if (err_n832 == 0) et_n832 = $time;
      err_n832 = err_n832 + 1;
      bad = 1;
    end
    if (n602_ref !== (n602_ref ^ n602_dut ^ n602_ref)) begin
      if (err_n602 == 0) et_n602 = $time;
      err_n602 = err_n602 + 1;
      bad = 1;
    end
    if (n400_ref !== (n400_ref ^ n400_dut ^ n400_ref)) begin
      if (err_n400 == 0) et_n400 = $time;
      err_n400 = err_n400 + 1;
      bad = 1;
    end
    if (n661_ref !== (n661_ref ^ n661_dut ^ n661_ref)) begin
      if (err_n661 == 0) et_n661 = $time;
      err_n661 = err_n661 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n580_ref !== (n580_ref ^ n580_dut ^ n580_ref)) begin
      if (err_n580 == 0) et_n580 = $time;
      err_n580 = err_n580 + 1;
      bad = 1;
    end
    if (n340_ref !== (n340_ref ^ n340_dut ^ n340_ref)) begin
      if (err_n340 == 0) et_n340 = $time;
      err_n340 = err_n340 + 1;
      bad = 1;
    end
    if (n504_ref !== (n504_ref ^ n504_dut ^ n504_ref)) begin
      if (err_n504 == 0) et_n504 = $time;
      err_n504 = err_n504 + 1;
      bad = 1;
    end
    if (n036_ref !== (n036_ref ^ n036_dut ^ n036_ref)) begin
      if (err_n036 == 0) et_n036 = $time;
      err_n036 = err_n036 + 1;
      bad = 1;
    end
    if (n737_ref !== (n737_ref ^ n737_dut ^ n737_ref)) begin
      if (err_n737 == 0) et_n737 = $time;
      err_n737 = err_n737 + 1;
      bad = 1;
    end
    if (n140_ref !== (n140_ref ^ n140_dut ^ n140_ref)) begin
      if (err_n140 == 0) et_n140 = $time;
      err_n140 = err_n140 + 1;
      bad = 1;
    end
    if (n332_ref !== (n332_ref ^ n332_dut ^ n332_ref)) begin
      if (err_n332 == 0) et_n332 = $time;
      err_n332 = err_n332 + 1;
      bad = 1;
    end
    if (n744_ref !== (n744_ref ^ n744_dut ^ n744_ref)) begin
      if (err_n744 == 0) et_n744 = $time;
      err_n744 = err_n744 + 1;
      bad = 1;
    end
    if (n220_ref !== (n220_ref ^ n220_dut ^ n220_ref)) begin
      if (err_n220 == 0) et_n220 = $time;
      err_n220 = err_n220 + 1;
      bad = 1;
    end
    if (n064_ref !== (n064_ref ^ n064_dut ^ n064_ref)) begin
      if (err_n064 == 0) et_n064 = $time;
      err_n064 = err_n064 + 1;
      bad = 1;
    end
    if (n557_ref !== (n557_ref ^ n557_dut ^ n557_ref)) begin
      if (err_n557 == 0) et_n557 = $time;
      err_n557 = err_n557 + 1;
      bad = 1;
    end
    if (n609_ref !== (n609_ref ^ n609_dut ^ n609_ref)) begin
      if (err_n609 == 0) et_n609 = $time;
      err_n609 = err_n609 + 1;
      bad = 1;
    end
    if (n348_ref !== (n348_ref ^ n348_dut ^ n348_ref)) begin
      if (err_n348 == 0) et_n348 = $time;
      err_n348 = err_n348 + 1;
      bad = 1;
    end
    if (n183_ref !== (n183_ref ^ n183_dut ^ n183_ref)) begin
      if (err_n183 == 0) et_n183 = $time;
      err_n183 = err_n183 + 1;
      bad = 1;
    end
    if (n932_ref !== (n932_ref ^ n932_dut ^ n932_ref)) begin
      if (err_n932 == 0) et_n932 = $time;
      err_n932 = err_n932 + 1;
      bad = 1;
    end
    if (n636_ref !== (n636_ref ^ n636_dut ^ n636_ref)) begin
      if (err_n636 == 0) et_n636 = $time;
      err_n636 = err_n636 + 1;
      bad = 1;
    end
    if (n693_ref !== (n693_ref ^ n693_dut ^ n693_ref)) begin
      if (err_n693 == 0) et_n693 = $time;
      err_n693 = err_n693 + 1;
      bad = 1;
    end
    if (n349_ref !== (n349_ref ^ n349_dut ^ n349_ref)) begin
      if (err_n349 == 0) et_n349 = $time;
      err_n349 = err_n349 + 1;
      bad = 1;
    end
    if (n216_ref !== (n216_ref ^ n216_dut ^ n216_ref)) begin
      if (err_n216 == 0) et_n216 = $time;
      err_n216 = err_n216 + 1;
      bad = 1;
    end
    if (n875_ref !== (n875_ref ^ n875_dut ^ n875_ref)) begin
      if (err_n875 == 0) et_n875 = $time;
      err_n875 = err_n875 + 1;
      bad = 1;
    end
    if (n439_ref !== (n439_ref ^ n439_dut ^ n439_ref)) begin
      if (err_n439 == 0) et_n439 = $time;
      err_n439 = err_n439 + 1;
      bad = 1;
    end
    if (n152_ref !== (n152_ref ^ n152_dut ^ n152_ref)) begin
      if (err_n152 == 0) et_n152 = $time;
      err_n152 = err_n152 + 1;
      bad = 1;
    end
    if (n054_ref !== (n054_ref ^ n054_dut ^ n054_ref)) begin
      if (err_n054 == 0) et_n054 = $time;
      err_n054 = err_n054 + 1;
      bad = 1;
    end
    if (n669_ref !== (n669_ref ^ n669_dut ^ n669_ref)) begin
      if (err_n669 == 0) et_n669 = $time;
      err_n669 = err_n669 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n817) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n817", err_n817, et_n817);
    if (err_n177) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n177", err_n177, et_n177);
    if (err_n750) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n750", err_n750, et_n750);
    if (err_n074) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n074", err_n074, et_n074);
    if (err_n008) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n008", err_n008, et_n008);
    if (err_n851) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n851", err_n851, et_n851);
    if (err_n959) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n959", err_n959, et_n959);
    if (err_n188) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n188", err_n188, et_n188);
    if (err_n594) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n594", err_n594, et_n594);
    if (err_n209) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n209", err_n209, et_n209);
    if (err_n141) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n141", err_n141, et_n141);
    if (err_n044) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n044", err_n044, et_n044);
    if (err_n449) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n449", err_n449, et_n449);
    if (err_n321) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n321", err_n321, et_n321);
    if (err_n648) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n648", err_n648, et_n648);
    if (err_n055) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n055", err_n055, et_n055);
    if (err_n510) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n510", err_n510, et_n510);
    if (err_n759) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n759", err_n759, et_n759);
    if (err_n837) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n837", err_n837, et_n837);
    if (err_n698) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n698", err_n698, et_n698);
    if (err_n247) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n247", err_n247, et_n247);
    if (err_n157) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n157", err_n157, et_n157);
    if (err_n617) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n617", err_n617, et_n617);
    if (err_n457) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n457", err_n457, et_n457);
    if (err_n346) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n346", err_n346, et_n346);
    if (err_n096) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n096", err_n096, et_n096);
    if (err_n709) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n709", err_n709, et_n709);
    if (err_n832) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n832", err_n832, et_n832);
    if (err_n602) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n602", err_n602, et_n602);
    if (err_n400) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n400", err_n400, et_n400);
    if (err_n661) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n661", err_n661, et_n661);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n580) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n580", err_n580, et_n580);
    if (err_n340) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n340", err_n340, et_n340);
    if (err_n504) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n504", err_n504, et_n504);
    if (err_n036) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n036", err_n036, et_n036);
    if (err_n737) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n737", err_n737, et_n737);
    if (err_n140) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n140", err_n140, et_n140);
    if (err_n332) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n332", err_n332, et_n332);
    if (err_n744) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n744", err_n744, et_n744);
    if (err_n220) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n220", err_n220, et_n220);
    if (err_n064) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n064", err_n064, et_n064);
    if (err_n557) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n557", err_n557, et_n557);
    if (err_n609) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n609", err_n609, et_n609);
    if (err_n348) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n348", err_n348, et_n348);
    if (err_n183) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n183", err_n183, et_n183);
    if (err_n932) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n932", err_n932, et_n932);
    if (err_n636) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n636", err_n636, et_n636);
    if (err_n693) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n693", err_n693, et_n693);
    if (err_n349) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n349", err_n349, et_n349);
    if (err_n216) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n216", err_n216, et_n216);
    if (err_n875) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n875", err_n875, et_n875);
    if (err_n439) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n439", err_n439, et_n439);
    if (err_n152) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n152", err_n152, et_n152);
    if (err_n054) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n054", err_n054, et_n054);
    if (err_n669) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n669", err_n669, et_n669);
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
