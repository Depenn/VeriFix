`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n395;
  reg [1023:0] n540;
  reg n519;
  reg n170;
  reg [15:0] n817;
  reg [7:0] n992;
  reg [2:0] n494;
  reg [7:0] n570;
  reg n135;
  reg n412;
  reg n946;
  reg n966;
  reg n274;
  reg n308;
  reg n014;
  reg [99:0] n190;
  reg n013;
  reg [511:0] n018;
  reg n529;
  reg n556;
  reg n847;
  reg [5:0] n750;
  reg n452;
  reg n414;
  reg [15:0] n957;
  reg n859;
  reg [7:0] n144;
  reg [3:0] n151;
  reg [255:0] n141;
  reg n146;
  reg n323;
  reg [31:0] n350;
  reg [3:0] n918;
  reg n724;
  reg [2:0] n121;
  reg n674;
  reg [3:0] n910;
  reg n505;
  reg [9:0] n006;
  reg n919;
  reg n206;
  reg n960;
  reg [1:0] n120;
  reg n869;
  reg [3:0] n840;
  reg n860;
  reg n417;
  reg n711;
  reg n297;
  reg n371;
  reg [3:0] n874;
  reg [1:0] n450;
  reg n318;
  reg n090;
  wire [99:0] n583_ref;
  wire [99:0] n583_dut;
  wire [2:0] n963_ref;
  wire [2:0] n963_dut;
  wire n481_ref;
  wire n481_dut;
  wire [3:0] n714_ref;
  wire [3:0] n714_dut;
  wire n682_ref;
  wire n682_dut;
  wire [7:0] n136_ref;
  wire [7:0] n136_dut;
  wire n921_ref;
  wire n921_dut;
  wire n438_ref;
  wire n438_dut;
  wire n554_ref;
  wire n554_dut;
  wire n705_ref;
  wire n705_dut;
  wire n434_ref;
  wire n434_dut;
  wire n028_ref;
  wire n028_dut;
  wire n571_ref;
  wire n571_dut;
  wire n771_ref;
  wire n771_dut;
  wire [7:0] n788_ref;
  wire [7:0] n788_dut;
  wire [3:0] n962_ref;
  wire [3:0] n962_dut;
  wire [99:0] n900_ref;
  wire [99:0] n900_dut;
  wire n011_ref;
  wire n011_dut;
  wire n884_ref;
  wire n884_dut;
  wire [7:0] n312_ref;
  wire [7:0] n312_dut;
  wire [1:0] n845_ref;
  wire [1:0] n845_dut;
  wire [2:0] n198_ref;
  wire [2:0] n198_dut;
  wire n207_ref;
  wire n207_dut;
  wire n868_ref;
  wire n868_dut;
  wire n263_ref;
  wire n263_dut;
  wire n885_ref;
  wire n885_dut;
  wire n926_ref;
  wire n926_dut;
  wire [511:0] n161_ref;
  wire [511:0] n161_dut;
  wire n341_ref;
  wire n341_dut;
  wire n049_ref;
  wire n049_dut;
  wire n233_ref;
  wire n233_dut;
  wire n604_ref;
  wire n604_dut;
  wire [31:0] n052_ref;
  wire [31:0] n052_dut;
  wire [7:0] n743_ref;
  wire [7:0] n743_dut;
  wire n409_ref;
  wire n409_dut;
  wire [3:0] n958_ref;
  wire [3:0] n958_dut;
  wire [4:0] n193_ref;
  wire [4:0] n193_dut;
  wire [24:0] n600_ref;
  wire [24:0] n600_dut;
  wire n117_ref;
  wire n117_dut;
  wire n956_ref;
  wire n956_dut;
  wire n342_ref;
  wire n342_dut;
  wire n293_ref;
  wire n293_dut;
  wire n029_ref;
  wire n029_dut;
  wire n269_ref;
  wire n269_dut;
  wire n314_ref;
  wire n314_dut;
  wire n959_ref;
  wire n959_dut;
  wire n780_ref;
  wire n780_dut;
  wire [15:0] n197_ref;
  wire [15:0] n197_dut;
  wire n779_ref;
  wire n779_dut;
  wire n186_ref;
  wire n186_dut;
  wire n367_ref;
  wire n367_dut;
  wire [99:0] n360_ref;
  wire [99:0] n360_dut;
  wire n515_ref;
  wire n515_dut;
  wire [31:0] n107_ref;
  wire [31:0] n107_dut;
  wire [31:0] n629_ref;
  wire [31:0] n629_dut;
  wire n632_ref;
  wire n632_dut;
  wire n878_ref;
  wire n878_dut;
  wire n444_ref;
  wire n444_dut;
  wire n422_ref;
  wire n422_dut;
  wire n510_ref;
  wire n510_dut;
  wire [9:0] n666_ref;
  wire [9:0] n666_dut;

  RefModule good1 (.clk(clk), .n395(n395), .n540(n540), .n519(n519), .n170(n170), .n817(n817), .n992(n992), .n494(n494), .n570(n570), .n135(n135), .n412(n412), .n946(n946), .n966(n966), .n274(n274), .n308(n308), .n014(n014), .n190(n190), .n013(n013), .n018(n018), .n529(n529), .n556(n556), .n847(n847), .n750(n750), .n452(n452), .n414(n414), .n957(n957), .n859(n859), .n144(n144), .n151(n151), .n141(n141), .n146(n146), .n323(n323), .n350(n350), .n918(n918), .n724(n724), .n121(n121), .n674(n674), .n910(n910), .n505(n505), .n006(n006), .n919(n919), .n206(n206), .n960(n960), .n120(n120), .n869(n869), .n840(n840), .n860(n860), .n417(n417), .n711(n711), .n297(n297), .n371(n371), .n874(n874), .n450(n450), .n318(n318), .n090(n090), .n583(n583_ref), .n963(n963_ref), .n481(n481_ref), .n714(n714_ref), .n682(n682_ref), .n136(n136_ref), .n921(n921_ref), .n438(n438_ref), .n554(n554_ref), .n705(n705_ref), .n434(n434_ref), .n028(n028_ref), .n571(n571_ref), .n771(n771_ref), .n788(n788_ref), .n962(n962_ref), .n900(n900_ref), .n011(n011_ref), .n884(n884_ref), .n312(n312_ref), .n845(n845_ref), .n198(n198_ref), .n207(n207_ref), .n868(n868_ref), .n263(n263_ref), .n885(n885_ref), .n926(n926_ref), .n161(n161_ref), .n341(n341_ref), .n049(n049_ref), .n233(n233_ref), .n604(n604_ref), .n052(n052_ref), .n743(n743_ref), .n409(n409_ref), .n958(n958_ref), .n193(n193_ref), .n600(n600_ref), .n117(n117_ref), .n956(n956_ref), .n342(n342_ref), .n293(n293_ref), .n029(n029_ref), .n269(n269_ref), .n314(n314_ref), .n959(n959_ref), .n780(n780_ref), .n197(n197_ref), .n779(n779_ref), .n186(n186_ref), .n367(n367_ref), .n360(n360_ref), .n515(n515_ref), .n107(n107_ref), .n629(n629_ref), .n632(n632_ref), .n878(n878_ref), .n444(n444_ref), .n422(n422_ref), .n510(n510_ref), .n666(n666_ref));
  TopModule top_module1 (.clk(clk), .n395(n395), .n540(n540), .n519(n519), .n170(n170), .n817(n817), .n992(n992), .n494(n494), .n570(n570), .n135(n135), .n412(n412), .n946(n946), .n966(n966), .n274(n274), .n308(n308), .n014(n014), .n190(n190), .n013(n013), .n018(n018), .n529(n529), .n556(n556), .n847(n847), .n750(n750), .n452(n452), .n414(n414), .n957(n957), .n859(n859), .n144(n144), .n151(n151), .n141(n141), .n146(n146), .n323(n323), .n350(n350), .n918(n918), .n724(n724), .n121(n121), .n674(n674), .n910(n910), .n505(n505), .n006(n006), .n919(n919), .n206(n206), .n960(n960), .n120(n120), .n869(n869), .n840(n840), .n860(n860), .n417(n417), .n711(n711), .n297(n297), .n371(n371), .n874(n874), .n450(n450), .n318(n318), .n090(n090), .n583(n583_dut), .n963(n963_dut), .n481(n481_dut), .n714(n714_dut), .n682(n682_dut), .n136(n136_dut), .n921(n921_dut), .n438(n438_dut), .n554(n554_dut), .n705(n705_dut), .n434(n434_dut), .n028(n028_dut), .n571(n571_dut), .n771(n771_dut), .n788(n788_dut), .n962(n962_dut), .n900(n900_dut), .n011(n011_dut), .n884(n884_dut), .n312(n312_dut), .n845(n845_dut), .n198(n198_dut), .n207(n207_dut), .n868(n868_dut), .n263(n263_dut), .n885(n885_dut), .n926(n926_dut), .n161(n161_dut), .n341(n341_dut), .n049(n049_dut), .n233(n233_dut), .n604(n604_dut), .n052(n052_dut), .n743(n743_dut), .n409(n409_dut), .n958(n958_dut), .n193(n193_dut), .n600(n600_dut), .n117(n117_dut), .n956(n956_dut), .n342(n342_dut), .n293(n293_dut), .n029(n029_dut), .n269(n269_dut), .n314(n314_dut), .n959(n959_dut), .n780(n780_dut), .n197(n197_dut), .n779(n779_dut), .n186(n186_dut), .n367(n367_dut), .n360(n360_dut), .n515(n515_dut), .n107(n107_dut), .n629(n629_dut), .n632(n632_dut), .n878(n878_dut), .n444(n444_dut), .n422(n422_dut), .n510(n510_dut), .n666(n666_dut));

  initial begin
    n395 = $random(sd);
    n540 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n519 = 1'b1;
    n170 = 1'b1;
    n817 = $random(sd);
    n992 = $random(sd);
    n494 = $random(sd);
    n570 = $random(sd);
    n135 = 1'b1;
    n412 = $random(sd);
    n946 = $random(sd);
    n966 = $random(sd);
    n274 = 1'b1;
    n308 = $random(sd);
    n014 = $random(sd);
    n190 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n013 = $random(sd);
    n018 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n529 = $random(sd);
    n556 = $random(sd);
    n847 = 1'b1;
    n750 = $random(sd);
    n452 = $random(sd);
    n414 = $random(sd);
    n957 = $random(sd);
    n859 = $random(sd);
    n144 = $random(sd);
    n151 = $random(sd);
    n141 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n146 = $random(sd);
    n323 = 1'b1;
    n350 = $random(sd);
    n918 = $random(sd);
    n724 = $random(sd);
    n121 = $random(sd);
    n674 = $random(sd);
    n910 = $random(sd);
    n505 = $random(sd);
    n006 = $random(sd);
    n919 = $random(sd);
    n206 = $random(sd);
    n960 = $random(sd);
    n120 = $random(sd);
    n869 = $random(sd);
    n840 = $random(sd);
    n860 = $random(sd);
    n417 = $random(sd);
    n711 = $random(sd);
    n297 = $random(sd);
    n371 = $random(sd);
    n874 = $random(sd);
    n450 = $random(sd);
    n318 = 1'b1;
    n090 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n395 <= $random(sd);
      n540 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n519 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n170 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n817 <= $random(sd);
      n992 <= $random(sd);
      n494 <= $random(sd);
      n570 <= $random(sd);
      n135 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n412 <= $random(sd);
      n946 <= $random(sd);
      n966 <= $random(sd);
      n274 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n308 <= $random(sd);
      n014 <= $random(sd);
      n190 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n013 <= $random(sd);
      n018 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n529 <= $random(sd);
      n556 <= $random(sd);
      n847 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n750 <= $random(sd);
      n452 <= $random(sd);
      n414 <= $random(sd);
      n957 <= $random(sd);
      n859 <= $random(sd);
      n144 <= $random(sd);
      n151 <= $random(sd);
      n141 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n146 <= $random(sd);
      n323 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n350 <= $random(sd);
      n918 <= $random(sd);
      n724 <= $random(sd);
      n121 <= $random(sd);
      n674 <= $random(sd);
      n910 <= $random(sd);
      n505 <= $random(sd);
      n006 <= $random(sd);
      n919 <= $random(sd);
      n206 <= $random(sd);
      n960 <= $random(sd);
      n120 <= $random(sd);
      n869 <= $random(sd);
      n840 <= $random(sd);
      n860 <= $random(sd);
      n417 <= $random(sd);
      n711 <= $random(sd);
      n297 <= $random(sd);
      n371 <= $random(sd);
      n874 <= $random(sd);
      n450 <= $random(sd);
      n318 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n090 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n583 = 0, et_n583 = 0;
  integer err_n963 = 0, et_n963 = 0;
  integer err_n481 = 0, et_n481 = 0;
  integer err_n714 = 0, et_n714 = 0;
  integer err_n682 = 0, et_n682 = 0;
  integer err_n136 = 0, et_n136 = 0;
  integer err_n921 = 0, et_n921 = 0;
  integer err_n438 = 0, et_n438 = 0;
  integer err_n554 = 0, et_n554 = 0;
  integer err_n705 = 0, et_n705 = 0;
  integer err_n434 = 0, et_n434 = 0;
  integer err_n028 = 0, et_n028 = 0;
  integer err_n571 = 0, et_n571 = 0;
  integer err_n771 = 0, et_n771 = 0;
  integer err_n788 = 0, et_n788 = 0;
  integer err_n962 = 0, et_n962 = 0;
  integer err_n900 = 0, et_n900 = 0;
  integer err_n011 = 0, et_n011 = 0;
  integer err_n884 = 0, et_n884 = 0;
  integer err_n312 = 0, et_n312 = 0;
  integer err_n845 = 0, et_n845 = 0;
  integer err_n198 = 0, et_n198 = 0;
  integer err_n207 = 0, et_n207 = 0;
  integer err_n868 = 0, et_n868 = 0;
  integer err_n263 = 0, et_n263 = 0;
  integer err_n885 = 0, et_n885 = 0;
  integer err_n926 = 0, et_n926 = 0;
  integer err_n161 = 0, et_n161 = 0;
  integer err_n341 = 0, et_n341 = 0;
  integer err_n049 = 0, et_n049 = 0;
  integer err_n233 = 0, et_n233 = 0;
  integer err_n604 = 0, et_n604 = 0;
  integer err_n052 = 0, et_n052 = 0;
  integer err_n743 = 0, et_n743 = 0;
  integer err_n409 = 0, et_n409 = 0;
  integer err_n958 = 0, et_n958 = 0;
  integer err_n193 = 0, et_n193 = 0;
  integer err_n600 = 0, et_n600 = 0;
  integer err_n117 = 0, et_n117 = 0;
  integer err_n956 = 0, et_n956 = 0;
  integer err_n342 = 0, et_n342 = 0;
  integer err_n293 = 0, et_n293 = 0;
  integer err_n029 = 0, et_n029 = 0;
  integer err_n269 = 0, et_n269 = 0;
  integer err_n314 = 0, et_n314 = 0;
  integer err_n959 = 0, et_n959 = 0;
  integer err_n780 = 0, et_n780 = 0;
  integer err_n197 = 0, et_n197 = 0;
  integer err_n779 = 0, et_n779 = 0;
  integer err_n186 = 0, et_n186 = 0;
  integer err_n367 = 0, et_n367 = 0;
  integer err_n360 = 0, et_n360 = 0;
  integer err_n515 = 0, et_n515 = 0;
  integer err_n107 = 0, et_n107 = 0;
  integer err_n629 = 0, et_n629 = 0;
  integer err_n632 = 0, et_n632 = 0;
  integer err_n878 = 0, et_n878 = 0;
  integer err_n444 = 0, et_n444 = 0;
  integer err_n422 = 0, et_n422 = 0;
  integer err_n510 = 0, et_n510 = 0;
  integer err_n666 = 0, et_n666 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n583_ref !== (n583_ref ^ n583_dut ^ n583_ref)) begin
      if (err_n583 == 0) et_n583 = $time;
      err_n583 = err_n583 + 1;
      bad = 1;
    end
    if (n963_ref !== (n963_ref ^ n963_dut ^ n963_ref)) begin
      if (err_n963 == 0) et_n963 = $time;
      err_n963 = err_n963 + 1;
      bad = 1;
    end
    if (n481_ref !== (n481_ref ^ n481_dut ^ n481_ref)) begin
      if (err_n481 == 0) et_n481 = $time;
      err_n481 = err_n481 + 1;
      bad = 1;
    end
    if (n714_ref !== (n714_ref ^ n714_dut ^ n714_ref)) begin
      if (err_n714 == 0) et_n714 = $time;
      err_n714 = err_n714 + 1;
      bad = 1;
    end
    if (n682_ref !== (n682_ref ^ n682_dut ^ n682_ref)) begin
      if (err_n682 == 0) et_n682 = $time;
      err_n682 = err_n682 + 1;
      bad = 1;
    end
    if (n136_ref !== (n136_ref ^ n136_dut ^ n136_ref)) begin
      if (err_n136 == 0) et_n136 = $time;
      err_n136 = err_n136 + 1;
      bad = 1;
    end
    if (n921_ref !== (n921_ref ^ n921_dut ^ n921_ref)) begin
      if (err_n921 == 0) et_n921 = $time;
      err_n921 = err_n921 + 1;
      bad = 1;
    end
    if (n438_ref !== (n438_ref ^ n438_dut ^ n438_ref)) begin
      if (err_n438 == 0) et_n438 = $time;
      err_n438 = err_n438 + 1;
      bad = 1;
    end
    if (n554_ref !== (n554_ref ^ n554_dut ^ n554_ref)) begin
      if (err_n554 == 0) et_n554 = $time;
      err_n554 = err_n554 + 1;
      bad = 1;
    end
    if (n705_ref !== (n705_ref ^ n705_dut ^ n705_ref)) begin
      if (err_n705 == 0) et_n705 = $time;
      err_n705 = err_n705 + 1;
      bad = 1;
    end
    if (n434_ref !== (n434_ref ^ n434_dut ^ n434_ref)) begin
      if (err_n434 == 0) et_n434 = $time;
      err_n434 = err_n434 + 1;
      bad = 1;
    end
    if (n028_ref !== (n028_ref ^ n028_dut ^ n028_ref)) begin
      if (err_n028 == 0) et_n028 = $time;
      err_n028 = err_n028 + 1;
      bad = 1;
    end
    if (n571_ref !== (n571_ref ^ n571_dut ^ n571_ref)) begin
      if (err_n571 == 0) et_n571 = $time;
      err_n571 = err_n571 + 1;
      bad = 1;
    end
    if (n771_ref !== (n771_ref ^ n771_dut ^ n771_ref)) begin
      if (err_n771 == 0) et_n771 = $time;
      err_n771 = err_n771 + 1;
      bad = 1;
    end
    if (n788_ref !== (n788_ref ^ n788_dut ^ n788_ref)) begin
      if (err_n788 == 0) et_n788 = $time;
      err_n788 = err_n788 + 1;
      bad = 1;
    end
    if (n962_ref !== (n962_ref ^ n962_dut ^ n962_ref)) begin
      if (err_n962 == 0) et_n962 = $time;
      err_n962 = err_n962 + 1;
      bad = 1;
    end
    if (n900_ref !== (n900_ref ^ n900_dut ^ n900_ref)) begin
      if (err_n900 == 0) et_n900 = $time;
      err_n900 = err_n900 + 1;
      bad = 1;
    end
    if (n011_ref !== (n011_ref ^ n011_dut ^ n011_ref)) begin
      if (err_n011 == 0) et_n011 = $time;
      err_n011 = err_n011 + 1;
      bad = 1;
    end
    if (n884_ref !== (n884_ref ^ n884_dut ^ n884_ref)) begin
      if (err_n884 == 0) et_n884 = $time;
      err_n884 = err_n884 + 1;
      bad = 1;
    end
    if (n312_ref !== (n312_ref ^ n312_dut ^ n312_ref)) begin
      if (err_n312 == 0) et_n312 = $time;
      err_n312 = err_n312 + 1;
      bad = 1;
    end
    if (n845_ref !== (n845_ref ^ n845_dut ^ n845_ref)) begin
      if (err_n845 == 0) et_n845 = $time;
      err_n845 = err_n845 + 1;
      bad = 1;
    end
    if (n198_ref !== (n198_ref ^ n198_dut ^ n198_ref)) begin
      if (err_n198 == 0) et_n198 = $time;
      err_n198 = err_n198 + 1;
      bad = 1;
    end
    if (n207_ref !== (n207_ref ^ n207_dut ^ n207_ref)) begin
      if (err_n207 == 0) et_n207 = $time;
      err_n207 = err_n207 + 1;
      bad = 1;
    end
    if (n868_ref !== (n868_ref ^ n868_dut ^ n868_ref)) begin
      if (err_n868 == 0) et_n868 = $time;
      err_n868 = err_n868 + 1;
      bad = 1;
    end
    if (n263_ref !== (n263_ref ^ n263_dut ^ n263_ref)) begin
      if (err_n263 == 0) et_n263 = $time;
      err_n263 = err_n263 + 1;
      bad = 1;
    end
    if (n885_ref !== (n885_ref ^ n885_dut ^ n885_ref)) begin
      if (err_n885 == 0) et_n885 = $time;
      err_n885 = err_n885 + 1;
      bad = 1;
    end
    if (n926_ref !== (n926_ref ^ n926_dut ^ n926_ref)) begin
      if (err_n926 == 0) et_n926 = $time;
      err_n926 = err_n926 + 1;
      bad = 1;
    end
    if (n161_ref !== (n161_ref ^ n161_dut ^ n161_ref)) begin
      if (err_n161 == 0) et_n161 = $time;
      err_n161 = err_n161 + 1;
      bad = 1;
    end
    if (n341_ref !== (n341_ref ^ n341_dut ^ n341_ref)) begin
      if (err_n341 == 0) et_n341 = $time;
      err_n341 = err_n341 + 1;
      bad = 1;
    end
    if (n049_ref !== (n049_ref ^ n049_dut ^ n049_ref)) begin
      if (err_n049 == 0) et_n049 = $time;
      err_n049 = err_n049 + 1;
      bad = 1;
    end
    if (n233_ref !== (n233_ref ^ n233_dut ^ n233_ref)) begin
      if (err_n233 == 0) et_n233 = $time;
      err_n233 = err_n233 + 1;
      bad = 1;
    end
    if (n604_ref !== (n604_ref ^ n604_dut ^ n604_ref)) begin
      if (err_n604 == 0) et_n604 = $time;
      err_n604 = err_n604 + 1;
      bad = 1;
    end
    if (n052_ref !== (n052_ref ^ n052_dut ^ n052_ref)) begin
      if (err_n052 == 0) et_n052 = $time;
      err_n052 = err_n052 + 1;
      bad = 1;
    end
    if (n743_ref !== (n743_ref ^ n743_dut ^ n743_ref)) begin
      if (err_n743 == 0) et_n743 = $time;
      err_n743 = err_n743 + 1;
      bad = 1;
    end
    if (n409_ref !== (n409_ref ^ n409_dut ^ n409_ref)) begin
      if (err_n409 == 0) et_n409 = $time;
      err_n409 = err_n409 + 1;
      bad = 1;
    end
    if (n958_ref !== (n958_ref ^ n958_dut ^ n958_ref)) begin
      if (err_n958 == 0) et_n958 = $time;
      err_n958 = err_n958 + 1;
      bad = 1;
    end
    if (n193_ref !== (n193_ref ^ n193_dut ^ n193_ref)) begin
      if (err_n193 == 0) et_n193 = $time;
      err_n193 = err_n193 + 1;
      bad = 1;
    end
    if (n600_ref !== (n600_ref ^ n600_dut ^ n600_ref)) begin
      if (err_n600 == 0) et_n600 = $time;
      err_n600 = err_n600 + 1;
      bad = 1;
    end
    if (n117_ref !== (n117_ref ^ n117_dut ^ n117_ref)) begin
      if (err_n117 == 0) et_n117 = $time;
      err_n117 = err_n117 + 1;
      bad = 1;
    end
    if (n956_ref !== (n956_ref ^ n956_dut ^ n956_ref)) begin
      if (err_n956 == 0) et_n956 = $time;
      err_n956 = err_n956 + 1;
      bad = 1;
    end
    if (n342_ref !== (n342_ref ^ n342_dut ^ n342_ref)) begin
      if (err_n342 == 0) et_n342 = $time;
      err_n342 = err_n342 + 1;
      bad = 1;
    end
    if (n293_ref !== (n293_ref ^ n293_dut ^ n293_ref)) begin
      if (err_n293 == 0) et_n293 = $time;
      err_n293 = err_n293 + 1;
      bad = 1;
    end
    if (n029_ref !== (n029_ref ^ n029_dut ^ n029_ref)) begin
      if (err_n029 == 0) et_n029 = $time;
      err_n029 = err_n029 + 1;
      bad = 1;
    end
    if (n269_ref !== (n269_ref ^ n269_dut ^ n269_ref)) begin
      if (err_n269 == 0) et_n269 = $time;
      err_n269 = err_n269 + 1;
      bad = 1;
    end
    if (n314_ref !== (n314_ref ^ n314_dut ^ n314_ref)) begin
      if (err_n314 == 0) et_n314 = $time;
      err_n314 = err_n314 + 1;
      bad = 1;
    end
    if (n959_ref !== (n959_ref ^ n959_dut ^ n959_ref)) begin
      if (err_n959 == 0) et_n959 = $time;
      err_n959 = err_n959 + 1;
      bad = 1;
    end
    if (n780_ref !== (n780_ref ^ n780_dut ^ n780_ref)) begin
      if (err_n780 == 0) et_n780 = $time;
      err_n780 = err_n780 + 1;
      bad = 1;
    end
    if (n197_ref !== (n197_ref ^ n197_dut ^ n197_ref)) begin
      if (err_n197 == 0) et_n197 = $time;
      err_n197 = err_n197 + 1;
      bad = 1;
    end
    if (n779_ref !== (n779_ref ^ n779_dut ^ n779_ref)) begin
      if (err_n779 == 0) et_n779 = $time;
      err_n779 = err_n779 + 1;
      bad = 1;
    end
    if (n186_ref !== (n186_ref ^ n186_dut ^ n186_ref)) begin
      if (err_n186 == 0) et_n186 = $time;
      err_n186 = err_n186 + 1;
      bad = 1;
    end
    if (n367_ref !== (n367_ref ^ n367_dut ^ n367_ref)) begin
      if (err_n367 == 0) et_n367 = $time;
      err_n367 = err_n367 + 1;
      bad = 1;
    end
    if (n360_ref !== (n360_ref ^ n360_dut ^ n360_ref)) begin
      if (err_n360 == 0) et_n360 = $time;
      err_n360 = err_n360 + 1;
      bad = 1;
    end
    if (n515_ref !== (n515_ref ^ n515_dut ^ n515_ref)) begin
      if (err_n515 == 0) et_n515 = $time;
      err_n515 = err_n515 + 1;
      bad = 1;
    end
    if (n107_ref !== (n107_ref ^ n107_dut ^ n107_ref)) begin
      if (err_n107 == 0) et_n107 = $time;
      err_n107 = err_n107 + 1;
      bad = 1;
    end
    if (n629_ref !== (n629_ref ^ n629_dut ^ n629_ref)) begin
      if (err_n629 == 0) et_n629 = $time;
      err_n629 = err_n629 + 1;
      bad = 1;
    end
    if (n632_ref !== (n632_ref ^ n632_dut ^ n632_ref)) begin
      if (err_n632 == 0) et_n632 = $time;
      err_n632 = err_n632 + 1;
      bad = 1;
    end
    if (n878_ref !== (n878_ref ^ n878_dut ^ n878_ref)) begin
      if (err_n878 == 0) et_n878 = $time;
      err_n878 = err_n878 + 1;
      bad = 1;
    end
    if (n444_ref !== (n444_ref ^ n444_dut ^ n444_ref)) begin
      if (err_n444 == 0) et_n444 = $time;
      err_n444 = err_n444 + 1;
      bad = 1;
    end
    if (n422_ref !== (n422_ref ^ n422_dut ^ n422_ref)) begin
      if (err_n422 == 0) et_n422 = $time;
      err_n422 = err_n422 + 1;
      bad = 1;
    end
    if (n510_ref !== (n510_ref ^ n510_dut ^ n510_ref)) begin
      if (err_n510 == 0) et_n510 = $time;
      err_n510 = err_n510 + 1;
      bad = 1;
    end
    if (n666_ref !== (n666_ref ^ n666_dut ^ n666_ref)) begin
      if (err_n666 == 0) et_n666 = $time;
      err_n666 = err_n666 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n583) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n583", err_n583, et_n583);
    if (err_n963) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n963", err_n963, et_n963);
    if (err_n481) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n481", err_n481, et_n481);
    if (err_n714) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n714", err_n714, et_n714);
    if (err_n682) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n682", err_n682, et_n682);
    if (err_n136) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n136", err_n136, et_n136);
    if (err_n921) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n921", err_n921, et_n921);
    if (err_n438) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n438", err_n438, et_n438);
    if (err_n554) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n554", err_n554, et_n554);
    if (err_n705) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n705", err_n705, et_n705);
    if (err_n434) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n434", err_n434, et_n434);
    if (err_n028) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n028", err_n028, et_n028);
    if (err_n571) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n571", err_n571, et_n571);
    if (err_n771) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n771", err_n771, et_n771);
    if (err_n788) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n788", err_n788, et_n788);
    if (err_n962) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n962", err_n962, et_n962);
    if (err_n900) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n900", err_n900, et_n900);
    if (err_n011) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n011", err_n011, et_n011);
    if (err_n884) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n884", err_n884, et_n884);
    if (err_n312) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n312", err_n312, et_n312);
    if (err_n845) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n845", err_n845, et_n845);
    if (err_n198) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n198", err_n198, et_n198);
    if (err_n207) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n207", err_n207, et_n207);
    if (err_n868) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n868", err_n868, et_n868);
    if (err_n263) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n263", err_n263, et_n263);
    if (err_n885) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n885", err_n885, et_n885);
    if (err_n926) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n926", err_n926, et_n926);
    if (err_n161) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n161", err_n161, et_n161);
    if (err_n341) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n341", err_n341, et_n341);
    if (err_n049) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n049", err_n049, et_n049);
    if (err_n233) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n233", err_n233, et_n233);
    if (err_n604) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n604", err_n604, et_n604);
    if (err_n052) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n052", err_n052, et_n052);
    if (err_n743) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n743", err_n743, et_n743);
    if (err_n409) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n409", err_n409, et_n409);
    if (err_n958) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n958", err_n958, et_n958);
    if (err_n193) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n193", err_n193, et_n193);
    if (err_n600) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n600", err_n600, et_n600);
    if (err_n117) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n117", err_n117, et_n117);
    if (err_n956) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n956", err_n956, et_n956);
    if (err_n342) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n342", err_n342, et_n342);
    if (err_n293) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n293", err_n293, et_n293);
    if (err_n029) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n029", err_n029, et_n029);
    if (err_n269) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n269", err_n269, et_n269);
    if (err_n314) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n314", err_n314, et_n314);
    if (err_n959) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n959", err_n959, et_n959);
    if (err_n780) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n780", err_n780, et_n780);
    if (err_n197) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n197", err_n197, et_n197);
    if (err_n779) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n779", err_n779, et_n779);
    if (err_n186) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n186", err_n186, et_n186);
    if (err_n367) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n367", err_n367, et_n367);
    if (err_n360) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n360", err_n360, et_n360);
    if (err_n515) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n515", err_n515, et_n515);
    if (err_n107) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n107", err_n107, et_n107);
    if (err_n629) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n629", err_n629, et_n629);
    if (err_n632) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n632", err_n632, et_n632);
    if (err_n878) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n878", err_n878, et_n878);
    if (err_n444) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n444", err_n444, et_n444);
    if (err_n422) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n422", err_n422, et_n422);
    if (err_n510) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n510", err_n510, et_n510);
    if (err_n666) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n666", err_n666, et_n666);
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
