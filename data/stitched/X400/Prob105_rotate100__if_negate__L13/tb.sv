`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n408;
  reg n426;
  reg n429;
  reg n518;
  reg [7:0] n577;
  reg n657;
  reg [99:0] n597;
  reg n342;
  reg [1:0] n203;
  reg n307;
  reg n269;
  reg n837;
  reg [7:0] n074;
  reg [3:0] n161;
  reg n221;
  reg n186;
  reg n243;
  reg n563;
  reg [63:0] n849;
  reg n080;
  reg n162;
  reg n918;
  reg [15:0] n410;
  reg n665;
  reg n557;
  reg n164;
  reg [5:0] n919;
  reg [7:0] n882;
  reg n496;
  reg [511:0] n829;
  reg [99:0] n169;
  reg n288;
  reg n817;
  reg [1:0] n997;
  reg n542;
  reg n651;
  reg n488;
  reg n033;
  reg n010;
  reg [31:0] n189;
  reg n370;
  reg n825;
  reg n319;
  reg n933;
  reg [1:0] n464;
  reg n549;
  reg n841;
  reg n407;
  reg n545;
  reg [2:0] n021;
  reg n523;
  reg [7:0] n336;
  reg [3:0] n585;
  wire [7:0] n263_ref;
  wire [7:0] n263_dut;
  wire n450_ref;
  wire n450_dut;
  wire [63:0] n083_ref;
  wire [63:0] n083_dut;
  wire [99:0] n838_ref;
  wire [99:0] n838_dut;
  wire n372_ref;
  wire n372_dut;
  wire n743_ref;
  wire n743_dut;
  wire [7:0] n202_ref;
  wire [7:0] n202_dut;
  wire n766_ref;
  wire n766_dut;
  wire n782_ref;
  wire n782_dut;
  wire n423_ref;
  wire n423_dut;
  wire n469_ref;
  wire n469_dut;
  wire [7:0] n937_ref;
  wire [7:0] n937_dut;
  wire n405_ref;
  wire n405_dut;
  wire n713_ref;
  wire n713_dut;
  wire [99:0] n607_ref;
  wire [99:0] n607_dut;
  wire n763_ref;
  wire n763_dut;
  wire [31:0] n017_ref;
  wire [31:0] n017_dut;
  wire [99:0] n400_ref;
  wire [99:0] n400_dut;
  wire n944_ref;
  wire n944_dut;
  wire [99:0] n723_ref;
  wire [99:0] n723_dut;
  wire [7:0] n363_ref;
  wire [7:0] n363_dut;
  wire n873_ref;
  wire n873_dut;
  wire n840_ref;
  wire n840_dut;
  wire [15:0] n150_ref;
  wire [15:0] n150_dut;
  wire n897_ref;
  wire n897_dut;
  wire [7:0] n151_ref;
  wire [7:0] n151_dut;
  wire n987_ref;
  wire n987_dut;
  wire [99:0] n798_ref;
  wire [99:0] n798_dut;
  wire n909_ref;
  wire n909_dut;
  wire n979_ref;
  wire n979_dut;
  wire n040_ref;
  wire n040_dut;
  wire n466_ref;
  wire n466_dut;
  wire n772_ref;
  wire n772_dut;
  wire n104_ref;
  wire n104_dut;
  wire n362_ref;
  wire n362_dut;
  wire n379_ref;
  wire n379_dut;
  wire n238_ref;
  wire n238_dut;
  wire [511:0] n167_ref;
  wire [511:0] n167_dut;
  wire n077_ref;
  wire n077_dut;
  wire n190_ref;
  wire n190_dut;
  wire [99:0] n845_ref;
  wire [99:0] n845_dut;
  wire n674_ref;
  wire n674_dut;
  wire n252_ref;
  wire n252_dut;
  wire [2:0] n746_ref;
  wire [2:0] n746_dut;
  wire n533_ref;
  wire n533_dut;
  wire n956_ref;
  wire n956_dut;
  wire [1:0] n482_ref;
  wire [1:0] n482_dut;
  wire n047_ref;
  wire n047_dut;
  wire n936_ref;
  wire n936_dut;
  wire n658_ref;
  wire n658_dut;
  wire n951_ref;
  wire n951_dut;
  wire n854_ref;
  wire n854_dut;
  wire [2:0] n381_ref;
  wire [2:0] n381_dut;
  wire n910_ref;
  wire n910_dut;
  wire n803_ref;
  wire n803_dut;
  wire n356_ref;
  wire n356_dut;
  wire [7:0] n013_ref;
  wire [7:0] n013_dut;
  wire n433_ref;
  wire n433_dut;
  wire n071_ref;
  wire n071_dut;
  wire n989_ref;
  wire n989_dut;
  wire n971_ref;
  wire n971_dut;
  wire n637_ref;
  wire n637_dut;
  wire n705_ref;
  wire n705_dut;

  RefModule good1 (.clk(clk), .n408(n408), .n426(n426), .n429(n429), .n518(n518), .n577(n577), .n657(n657), .n597(n597), .n342(n342), .n203(n203), .n307(n307), .n269(n269), .n837(n837), .n074(n074), .n161(n161), .n221(n221), .n186(n186), .n243(n243), .n563(n563), .n849(n849), .n080(n080), .n162(n162), .n918(n918), .n410(n410), .n665(n665), .n557(n557), .n164(n164), .n919(n919), .n882(n882), .n496(n496), .n829(n829), .n169(n169), .n288(n288), .n817(n817), .n997(n997), .n542(n542), .n651(n651), .n488(n488), .n033(n033), .n010(n010), .n189(n189), .n370(n370), .n825(n825), .n319(n319), .n933(n933), .n464(n464), .n549(n549), .n841(n841), .n407(n407), .n545(n545), .n021(n021), .n523(n523), .n336(n336), .n585(n585), .n263(n263_ref), .n450(n450_ref), .n083(n083_ref), .n838(n838_ref), .n372(n372_ref), .n743(n743_ref), .n202(n202_ref), .n766(n766_ref), .n782(n782_ref), .n423(n423_ref), .n469(n469_ref), .n937(n937_ref), .n405(n405_ref), .n713(n713_ref), .n607(n607_ref), .n763(n763_ref), .n017(n017_ref), .n400(n400_ref), .n944(n944_ref), .n723(n723_ref), .n363(n363_ref), .n873(n873_ref), .n840(n840_ref), .n150(n150_ref), .n897(n897_ref), .n151(n151_ref), .n987(n987_ref), .n798(n798_ref), .n909(n909_ref), .n979(n979_ref), .n040(n040_ref), .n466(n466_ref), .n772(n772_ref), .n104(n104_ref), .n362(n362_ref), .n379(n379_ref), .n238(n238_ref), .n167(n167_ref), .n077(n077_ref), .n190(n190_ref), .n845(n845_ref), .n674(n674_ref), .n252(n252_ref), .n746(n746_ref), .n533(n533_ref), .n956(n956_ref), .n482(n482_ref), .n047(n047_ref), .n936(n936_ref), .n658(n658_ref), .n951(n951_ref), .n854(n854_ref), .n381(n381_ref), .n910(n910_ref), .n803(n803_ref), .n356(n356_ref), .n013(n013_ref), .n433(n433_ref), .n071(n071_ref), .n989(n989_ref), .n971(n971_ref), .n637(n637_ref), .n705(n705_ref));
  TopModule top_module1 (.clk(clk), .n408(n408), .n426(n426), .n429(n429), .n518(n518), .n577(n577), .n657(n657), .n597(n597), .n342(n342), .n203(n203), .n307(n307), .n269(n269), .n837(n837), .n074(n074), .n161(n161), .n221(n221), .n186(n186), .n243(n243), .n563(n563), .n849(n849), .n080(n080), .n162(n162), .n918(n918), .n410(n410), .n665(n665), .n557(n557), .n164(n164), .n919(n919), .n882(n882), .n496(n496), .n829(n829), .n169(n169), .n288(n288), .n817(n817), .n997(n997), .n542(n542), .n651(n651), .n488(n488), .n033(n033), .n010(n010), .n189(n189), .n370(n370), .n825(n825), .n319(n319), .n933(n933), .n464(n464), .n549(n549), .n841(n841), .n407(n407), .n545(n545), .n021(n021), .n523(n523), .n336(n336), .n585(n585), .n263(n263_dut), .n450(n450_dut), .n083(n083_dut), .n838(n838_dut), .n372(n372_dut), .n743(n743_dut), .n202(n202_dut), .n766(n766_dut), .n782(n782_dut), .n423(n423_dut), .n469(n469_dut), .n937(n937_dut), .n405(n405_dut), .n713(n713_dut), .n607(n607_dut), .n763(n763_dut), .n017(n017_dut), .n400(n400_dut), .n944(n944_dut), .n723(n723_dut), .n363(n363_dut), .n873(n873_dut), .n840(n840_dut), .n150(n150_dut), .n897(n897_dut), .n151(n151_dut), .n987(n987_dut), .n798(n798_dut), .n909(n909_dut), .n979(n979_dut), .n040(n040_dut), .n466(n466_dut), .n772(n772_dut), .n104(n104_dut), .n362(n362_dut), .n379(n379_dut), .n238(n238_dut), .n167(n167_dut), .n077(n077_dut), .n190(n190_dut), .n845(n845_dut), .n674(n674_dut), .n252(n252_dut), .n746(n746_dut), .n533(n533_dut), .n956(n956_dut), .n482(n482_dut), .n047(n047_dut), .n936(n936_dut), .n658(n658_dut), .n951(n951_dut), .n854(n854_dut), .n381(n381_dut), .n910(n910_dut), .n803(n803_dut), .n356(n356_dut), .n013(n013_dut), .n433(n433_dut), .n071(n071_dut), .n989(n989_dut), .n971(n971_dut), .n637(n637_dut), .n705(n705_dut));

  initial begin
    n408 = $random(sd);
    n426 = $random(sd);
    n429 = $random(sd);
    n518 = $random(sd);
    n577 = $random(sd);
    n657 = 1'b1;
    n597 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n342 = $random(sd);
    n203 = $random(sd);
    n307 = 1'b1;
    n269 = $random(sd);
    n837 = $random(sd);
    n074 = $random(sd);
    n161 = $random(sd);
    n221 = $random(sd);
    n186 = $random(sd);
    n243 = $random(sd);
    n563 = 1'b1;
    n849 = {$random(sd), $random(sd)};
    n080 = $random(sd);
    n162 = $random(sd);
    n918 = $random(sd);
    n410 = $random(sd);
    n665 = $random(sd);
    n557 = $random(sd);
    n164 = $random(sd);
    n919 = $random(sd);
    n882 = $random(sd);
    n496 = $random(sd);
    n829 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n169 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n288 = $random(sd);
    n817 = $random(sd);
    n997 = $random(sd);
    n542 = $random(sd);
    n651 = $random(sd);
    n488 = 1'b0;
    n033 = 1'b1;
    n010 = 1'b1;
    n189 = $random(sd);
    n370 = $random(sd);
    n825 = $random(sd);
    n319 = $random(sd);
    n933 = 1'b1;
    n464 = $random(sd);
    n549 = 1'b1;
    n841 = $random(sd);
    n407 = $random(sd);
    n545 = $random(sd);
    n021 = $random(sd);
    n523 = 1'b0;
    n336 = $random(sd);
    n585 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n408 <= $random(sd);
      n426 <= $random(sd);
      n429 <= $random(sd);
      n518 <= $random(sd);
      n577 <= $random(sd);
      n657 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n597 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n342 <= $random(sd);
      n203 <= $random(sd);
      n307 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n269 <= $random(sd);
      n837 <= $random(sd);
      n074 <= $random(sd);
      n161 <= $random(sd);
      n221 <= $random(sd);
      n186 <= $random(sd);
      n243 <= $random(sd);
      n563 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n849 <= {$random(sd), $random(sd)};
      n080 <= $random(sd);
      n162 <= $random(sd);
      n918 <= $random(sd);
      n410 <= $random(sd);
      n665 <= $random(sd);
      n557 <= $random(sd);
      n164 <= $random(sd);
      n919 <= $random(sd);
      n882 <= $random(sd);
      n496 <= $random(sd);
      n829 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n169 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n288 <= $random(sd);
      n817 <= $random(sd);
      n997 <= $random(sd);
      n542 <= $random(sd);
      n651 <= $random(sd);
      n488 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n033 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n010 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n189 <= $random(sd);
      n370 <= $random(sd);
      n825 <= $random(sd);
      n319 <= $random(sd);
      n933 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n464 <= $random(sd);
      n549 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n841 <= $random(sd);
      n407 <= $random(sd);
      n545 <= $random(sd);
      n021 <= $random(sd);
      n523 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n336 <= $random(sd);
      n585 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n263 = 0, et_n263 = 0;
  integer err_n450 = 0, et_n450 = 0;
  integer err_n083 = 0, et_n083 = 0;
  integer err_n838 = 0, et_n838 = 0;
  integer err_n372 = 0, et_n372 = 0;
  integer err_n743 = 0, et_n743 = 0;
  integer err_n202 = 0, et_n202 = 0;
  integer err_n766 = 0, et_n766 = 0;
  integer err_n782 = 0, et_n782 = 0;
  integer err_n423 = 0, et_n423 = 0;
  integer err_n469 = 0, et_n469 = 0;
  integer err_n937 = 0, et_n937 = 0;
  integer err_n405 = 0, et_n405 = 0;
  integer err_n713 = 0, et_n713 = 0;
  integer err_n607 = 0, et_n607 = 0;
  integer err_n763 = 0, et_n763 = 0;
  integer err_n017 = 0, et_n017 = 0;
  integer err_n400 = 0, et_n400 = 0;
  integer err_n944 = 0, et_n944 = 0;
  integer err_n723 = 0, et_n723 = 0;
  integer err_n363 = 0, et_n363 = 0;
  integer err_n873 = 0, et_n873 = 0;
  integer err_n840 = 0, et_n840 = 0;
  integer err_n150 = 0, et_n150 = 0;
  integer err_n897 = 0, et_n897 = 0;
  integer err_n151 = 0, et_n151 = 0;
  integer err_n987 = 0, et_n987 = 0;
  integer err_n798 = 0, et_n798 = 0;
  integer err_n909 = 0, et_n909 = 0;
  integer err_n979 = 0, et_n979 = 0;
  integer err_n040 = 0, et_n040 = 0;
  integer err_n466 = 0, et_n466 = 0;
  integer err_n772 = 0, et_n772 = 0;
  integer err_n104 = 0, et_n104 = 0;
  integer err_n362 = 0, et_n362 = 0;
  integer err_n379 = 0, et_n379 = 0;
  integer err_n238 = 0, et_n238 = 0;
  integer err_n167 = 0, et_n167 = 0;
  integer err_n077 = 0, et_n077 = 0;
  integer err_n190 = 0, et_n190 = 0;
  integer err_n845 = 0, et_n845 = 0;
  integer err_n674 = 0, et_n674 = 0;
  integer err_n252 = 0, et_n252 = 0;
  integer err_n746 = 0, et_n746 = 0;
  integer err_n533 = 0, et_n533 = 0;
  integer err_n956 = 0, et_n956 = 0;
  integer err_n482 = 0, et_n482 = 0;
  integer err_n047 = 0, et_n047 = 0;
  integer err_n936 = 0, et_n936 = 0;
  integer err_n658 = 0, et_n658 = 0;
  integer err_n951 = 0, et_n951 = 0;
  integer err_n854 = 0, et_n854 = 0;
  integer err_n381 = 0, et_n381 = 0;
  integer err_n910 = 0, et_n910 = 0;
  integer err_n803 = 0, et_n803 = 0;
  integer err_n356 = 0, et_n356 = 0;
  integer err_n013 = 0, et_n013 = 0;
  integer err_n433 = 0, et_n433 = 0;
  integer err_n071 = 0, et_n071 = 0;
  integer err_n989 = 0, et_n989 = 0;
  integer err_n971 = 0, et_n971 = 0;
  integer err_n637 = 0, et_n637 = 0;
  integer err_n705 = 0, et_n705 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n263_ref !== (n263_ref ^ n263_dut ^ n263_ref)) begin
      if (err_n263 == 0) et_n263 = $time;
      err_n263 = err_n263 + 1;
      bad = 1;
    end
    if (n450_ref !== (n450_ref ^ n450_dut ^ n450_ref)) begin
      if (err_n450 == 0) et_n450 = $time;
      err_n450 = err_n450 + 1;
      bad = 1;
    end
    if (n083_ref !== (n083_ref ^ n083_dut ^ n083_ref)) begin
      if (err_n083 == 0) et_n083 = $time;
      err_n083 = err_n083 + 1;
      bad = 1;
    end
    if (n838_ref !== (n838_ref ^ n838_dut ^ n838_ref)) begin
      if (err_n838 == 0) et_n838 = $time;
      err_n838 = err_n838 + 1;
      bad = 1;
    end
    if (n372_ref !== (n372_ref ^ n372_dut ^ n372_ref)) begin
      if (err_n372 == 0) et_n372 = $time;
      err_n372 = err_n372 + 1;
      bad = 1;
    end
    if (n743_ref !== (n743_ref ^ n743_dut ^ n743_ref)) begin
      if (err_n743 == 0) et_n743 = $time;
      err_n743 = err_n743 + 1;
      bad = 1;
    end
    if (n202_ref !== (n202_ref ^ n202_dut ^ n202_ref)) begin
      if (err_n202 == 0) et_n202 = $time;
      err_n202 = err_n202 + 1;
      bad = 1;
    end
    if (n766_ref !== (n766_ref ^ n766_dut ^ n766_ref)) begin
      if (err_n766 == 0) et_n766 = $time;
      err_n766 = err_n766 + 1;
      bad = 1;
    end
    if (n782_ref !== (n782_ref ^ n782_dut ^ n782_ref)) begin
      if (err_n782 == 0) et_n782 = $time;
      err_n782 = err_n782 + 1;
      bad = 1;
    end
    if (n423_ref !== (n423_ref ^ n423_dut ^ n423_ref)) begin
      if (err_n423 == 0) et_n423 = $time;
      err_n423 = err_n423 + 1;
      bad = 1;
    end
    if (n469_ref !== (n469_ref ^ n469_dut ^ n469_ref)) begin
      if (err_n469 == 0) et_n469 = $time;
      err_n469 = err_n469 + 1;
      bad = 1;
    end
    if (n937_ref !== (n937_ref ^ n937_dut ^ n937_ref)) begin
      if (err_n937 == 0) et_n937 = $time;
      err_n937 = err_n937 + 1;
      bad = 1;
    end
    if (n405_ref !== (n405_ref ^ n405_dut ^ n405_ref)) begin
      if (err_n405 == 0) et_n405 = $time;
      err_n405 = err_n405 + 1;
      bad = 1;
    end
    if (n713_ref !== (n713_ref ^ n713_dut ^ n713_ref)) begin
      if (err_n713 == 0) et_n713 = $time;
      err_n713 = err_n713 + 1;
      bad = 1;
    end
    if (n607_ref !== (n607_ref ^ n607_dut ^ n607_ref)) begin
      if (err_n607 == 0) et_n607 = $time;
      err_n607 = err_n607 + 1;
      bad = 1;
    end
    if (n763_ref !== (n763_ref ^ n763_dut ^ n763_ref)) begin
      if (err_n763 == 0) et_n763 = $time;
      err_n763 = err_n763 + 1;
      bad = 1;
    end
    if (n017_ref !== (n017_ref ^ n017_dut ^ n017_ref)) begin
      if (err_n017 == 0) et_n017 = $time;
      err_n017 = err_n017 + 1;
      bad = 1;
    end
    if (n400_ref !== (n400_ref ^ n400_dut ^ n400_ref)) begin
      if (err_n400 == 0) et_n400 = $time;
      err_n400 = err_n400 + 1;
      bad = 1;
    end
    if (n944_ref !== (n944_ref ^ n944_dut ^ n944_ref)) begin
      if (err_n944 == 0) et_n944 = $time;
      err_n944 = err_n944 + 1;
      bad = 1;
    end
    if (n723_ref !== (n723_ref ^ n723_dut ^ n723_ref)) begin
      if (err_n723 == 0) et_n723 = $time;
      err_n723 = err_n723 + 1;
      bad = 1;
    end
    if (n363_ref !== (n363_ref ^ n363_dut ^ n363_ref)) begin
      if (err_n363 == 0) et_n363 = $time;
      err_n363 = err_n363 + 1;
      bad = 1;
    end
    if (n873_ref !== (n873_ref ^ n873_dut ^ n873_ref)) begin
      if (err_n873 == 0) et_n873 = $time;
      err_n873 = err_n873 + 1;
      bad = 1;
    end
    if (n840_ref !== (n840_ref ^ n840_dut ^ n840_ref)) begin
      if (err_n840 == 0) et_n840 = $time;
      err_n840 = err_n840 + 1;
      bad = 1;
    end
    if (n150_ref !== (n150_ref ^ n150_dut ^ n150_ref)) begin
      if (err_n150 == 0) et_n150 = $time;
      err_n150 = err_n150 + 1;
      bad = 1;
    end
    if (n897_ref !== (n897_ref ^ n897_dut ^ n897_ref)) begin
      if (err_n897 == 0) et_n897 = $time;
      err_n897 = err_n897 + 1;
      bad = 1;
    end
    if (n151_ref !== (n151_ref ^ n151_dut ^ n151_ref)) begin
      if (err_n151 == 0) et_n151 = $time;
      err_n151 = err_n151 + 1;
      bad = 1;
    end
    if (n987_ref !== (n987_ref ^ n987_dut ^ n987_ref)) begin
      if (err_n987 == 0) et_n987 = $time;
      err_n987 = err_n987 + 1;
      bad = 1;
    end
    if (n798_ref !== (n798_ref ^ n798_dut ^ n798_ref)) begin
      if (err_n798 == 0) et_n798 = $time;
      err_n798 = err_n798 + 1;
      bad = 1;
    end
    if (n909_ref !== (n909_ref ^ n909_dut ^ n909_ref)) begin
      if (err_n909 == 0) et_n909 = $time;
      err_n909 = err_n909 + 1;
      bad = 1;
    end
    if (n979_ref !== (n979_ref ^ n979_dut ^ n979_ref)) begin
      if (err_n979 == 0) et_n979 = $time;
      err_n979 = err_n979 + 1;
      bad = 1;
    end
    if (n040_ref !== (n040_ref ^ n040_dut ^ n040_ref)) begin
      if (err_n040 == 0) et_n040 = $time;
      err_n040 = err_n040 + 1;
      bad = 1;
    end
    if (n466_ref !== (n466_ref ^ n466_dut ^ n466_ref)) begin
      if (err_n466 == 0) et_n466 = $time;
      err_n466 = err_n466 + 1;
      bad = 1;
    end
    if (n772_ref !== (n772_ref ^ n772_dut ^ n772_ref)) begin
      if (err_n772 == 0) et_n772 = $time;
      err_n772 = err_n772 + 1;
      bad = 1;
    end
    if (n104_ref !== (n104_ref ^ n104_dut ^ n104_ref)) begin
      if (err_n104 == 0) et_n104 = $time;
      err_n104 = err_n104 + 1;
      bad = 1;
    end
    if (n362_ref !== (n362_ref ^ n362_dut ^ n362_ref)) begin
      if (err_n362 == 0) et_n362 = $time;
      err_n362 = err_n362 + 1;
      bad = 1;
    end
    if (n379_ref !== (n379_ref ^ n379_dut ^ n379_ref)) begin
      if (err_n379 == 0) et_n379 = $time;
      err_n379 = err_n379 + 1;
      bad = 1;
    end
    if (n238_ref !== (n238_ref ^ n238_dut ^ n238_ref)) begin
      if (err_n238 == 0) et_n238 = $time;
      err_n238 = err_n238 + 1;
      bad = 1;
    end
    if (n167_ref !== (n167_ref ^ n167_dut ^ n167_ref)) begin
      if (err_n167 == 0) et_n167 = $time;
      err_n167 = err_n167 + 1;
      bad = 1;
    end
    if (n077_ref !== (n077_ref ^ n077_dut ^ n077_ref)) begin
      if (err_n077 == 0) et_n077 = $time;
      err_n077 = err_n077 + 1;
      bad = 1;
    end
    if (n190_ref !== (n190_ref ^ n190_dut ^ n190_ref)) begin
      if (err_n190 == 0) et_n190 = $time;
      err_n190 = err_n190 + 1;
      bad = 1;
    end
    if (n845_ref !== (n845_ref ^ n845_dut ^ n845_ref)) begin
      if (err_n845 == 0) et_n845 = $time;
      err_n845 = err_n845 + 1;
      bad = 1;
    end
    if (n674_ref !== (n674_ref ^ n674_dut ^ n674_ref)) begin
      if (err_n674 == 0) et_n674 = $time;
      err_n674 = err_n674 + 1;
      bad = 1;
    end
    if (n252_ref !== (n252_ref ^ n252_dut ^ n252_ref)) begin
      if (err_n252 == 0) et_n252 = $time;
      err_n252 = err_n252 + 1;
      bad = 1;
    end
    if (n746_ref !== (n746_ref ^ n746_dut ^ n746_ref)) begin
      if (err_n746 == 0) et_n746 = $time;
      err_n746 = err_n746 + 1;
      bad = 1;
    end
    if (n533_ref !== (n533_ref ^ n533_dut ^ n533_ref)) begin
      if (err_n533 == 0) et_n533 = $time;
      err_n533 = err_n533 + 1;
      bad = 1;
    end
    if (n956_ref !== (n956_ref ^ n956_dut ^ n956_ref)) begin
      if (err_n956 == 0) et_n956 = $time;
      err_n956 = err_n956 + 1;
      bad = 1;
    end
    if (n482_ref !== (n482_ref ^ n482_dut ^ n482_ref)) begin
      if (err_n482 == 0) et_n482 = $time;
      err_n482 = err_n482 + 1;
      bad = 1;
    end
    if (n047_ref !== (n047_ref ^ n047_dut ^ n047_ref)) begin
      if (err_n047 == 0) et_n047 = $time;
      err_n047 = err_n047 + 1;
      bad = 1;
    end
    if (n936_ref !== (n936_ref ^ n936_dut ^ n936_ref)) begin
      if (err_n936 == 0) et_n936 = $time;
      err_n936 = err_n936 + 1;
      bad = 1;
    end
    if (n658_ref !== (n658_ref ^ n658_dut ^ n658_ref)) begin
      if (err_n658 == 0) et_n658 = $time;
      err_n658 = err_n658 + 1;
      bad = 1;
    end
    if (n951_ref !== (n951_ref ^ n951_dut ^ n951_ref)) begin
      if (err_n951 == 0) et_n951 = $time;
      err_n951 = err_n951 + 1;
      bad = 1;
    end
    if (n854_ref !== (n854_ref ^ n854_dut ^ n854_ref)) begin
      if (err_n854 == 0) et_n854 = $time;
      err_n854 = err_n854 + 1;
      bad = 1;
    end
    if (n381_ref !== (n381_ref ^ n381_dut ^ n381_ref)) begin
      if (err_n381 == 0) et_n381 = $time;
      err_n381 = err_n381 + 1;
      bad = 1;
    end
    if (n910_ref !== (n910_ref ^ n910_dut ^ n910_ref)) begin
      if (err_n910 == 0) et_n910 = $time;
      err_n910 = err_n910 + 1;
      bad = 1;
    end
    if (n803_ref !== (n803_ref ^ n803_dut ^ n803_ref)) begin
      if (err_n803 == 0) et_n803 = $time;
      err_n803 = err_n803 + 1;
      bad = 1;
    end
    if (n356_ref !== (n356_ref ^ n356_dut ^ n356_ref)) begin
      if (err_n356 == 0) et_n356 = $time;
      err_n356 = err_n356 + 1;
      bad = 1;
    end
    if (n013_ref !== (n013_ref ^ n013_dut ^ n013_ref)) begin
      if (err_n013 == 0) et_n013 = $time;
      err_n013 = err_n013 + 1;
      bad = 1;
    end
    if (n433_ref !== (n433_ref ^ n433_dut ^ n433_ref)) begin
      if (err_n433 == 0) et_n433 = $time;
      err_n433 = err_n433 + 1;
      bad = 1;
    end
    if (n071_ref !== (n071_ref ^ n071_dut ^ n071_ref)) begin
      if (err_n071 == 0) et_n071 = $time;
      err_n071 = err_n071 + 1;
      bad = 1;
    end
    if (n989_ref !== (n989_ref ^ n989_dut ^ n989_ref)) begin
      if (err_n989 == 0) et_n989 = $time;
      err_n989 = err_n989 + 1;
      bad = 1;
    end
    if (n971_ref !== (n971_ref ^ n971_dut ^ n971_ref)) begin
      if (err_n971 == 0) et_n971 = $time;
      err_n971 = err_n971 + 1;
      bad = 1;
    end
    if (n637_ref !== (n637_ref ^ n637_dut ^ n637_ref)) begin
      if (err_n637 == 0) et_n637 = $time;
      err_n637 = err_n637 + 1;
      bad = 1;
    end
    if (n705_ref !== (n705_ref ^ n705_dut ^ n705_ref)) begin
      if (err_n705 == 0) et_n705 = $time;
      err_n705 = err_n705 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n263) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n263", err_n263, et_n263);
    if (err_n450) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n450", err_n450, et_n450);
    if (err_n083) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n083", err_n083, et_n083);
    if (err_n838) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n838", err_n838, et_n838);
    if (err_n372) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n372", err_n372, et_n372);
    if (err_n743) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n743", err_n743, et_n743);
    if (err_n202) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n202", err_n202, et_n202);
    if (err_n766) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n766", err_n766, et_n766);
    if (err_n782) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n782", err_n782, et_n782);
    if (err_n423) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n423", err_n423, et_n423);
    if (err_n469) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n469", err_n469, et_n469);
    if (err_n937) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n937", err_n937, et_n937);
    if (err_n405) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n405", err_n405, et_n405);
    if (err_n713) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n713", err_n713, et_n713);
    if (err_n607) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n607", err_n607, et_n607);
    if (err_n763) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n763", err_n763, et_n763);
    if (err_n017) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n017", err_n017, et_n017);
    if (err_n400) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n400", err_n400, et_n400);
    if (err_n944) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n944", err_n944, et_n944);
    if (err_n723) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n723", err_n723, et_n723);
    if (err_n363) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n363", err_n363, et_n363);
    if (err_n873) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n873", err_n873, et_n873);
    if (err_n840) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n840", err_n840, et_n840);
    if (err_n150) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n150", err_n150, et_n150);
    if (err_n897) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n897", err_n897, et_n897);
    if (err_n151) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n151", err_n151, et_n151);
    if (err_n987) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n987", err_n987, et_n987);
    if (err_n798) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n798", err_n798, et_n798);
    if (err_n909) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n909", err_n909, et_n909);
    if (err_n979) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n979", err_n979, et_n979);
    if (err_n040) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n040", err_n040, et_n040);
    if (err_n466) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n466", err_n466, et_n466);
    if (err_n772) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n772", err_n772, et_n772);
    if (err_n104) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n104", err_n104, et_n104);
    if (err_n362) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n362", err_n362, et_n362);
    if (err_n379) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n379", err_n379, et_n379);
    if (err_n238) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n238", err_n238, et_n238);
    if (err_n167) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n167", err_n167, et_n167);
    if (err_n077) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n077", err_n077, et_n077);
    if (err_n190) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n190", err_n190, et_n190);
    if (err_n845) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n845", err_n845, et_n845);
    if (err_n674) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n674", err_n674, et_n674);
    if (err_n252) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n252", err_n252, et_n252);
    if (err_n746) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n746", err_n746, et_n746);
    if (err_n533) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n533", err_n533, et_n533);
    if (err_n956) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n956", err_n956, et_n956);
    if (err_n482) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n482", err_n482, et_n482);
    if (err_n047) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n047", err_n047, et_n047);
    if (err_n936) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n936", err_n936, et_n936);
    if (err_n658) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n658", err_n658, et_n658);
    if (err_n951) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n951", err_n951, et_n951);
    if (err_n854) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n854", err_n854, et_n854);
    if (err_n381) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n381", err_n381, et_n381);
    if (err_n910) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n910", err_n910, et_n910);
    if (err_n803) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n803", err_n803, et_n803);
    if (err_n356) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n356", err_n356, et_n356);
    if (err_n013) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n013", err_n013, et_n013);
    if (err_n433) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n433", err_n433, et_n433);
    if (err_n071) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n071", err_n071, et_n071);
    if (err_n989) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n989", err_n989, et_n989);
    if (err_n971) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n971", err_n971, et_n971);
    if (err_n637) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n637", err_n637, et_n637);
    if (err_n705) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n705", err_n705, et_n705);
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
