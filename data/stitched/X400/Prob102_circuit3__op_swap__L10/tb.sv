`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n316;
  reg n160;
  reg n307;
  reg n317;
  reg n057;
  reg n108;
  reg n968;
  reg [1023:0] n427;
  reg n266;
  reg n804;
  reg [7:0] n167;
  reg n689;
  reg [31:0] n420;
  reg n494;
  reg n905;
  reg n046;
  reg n894;
  reg n919;
  reg [9:0] n064;
  reg [3:0] n068;
  reg n587;
  reg n381;
  reg n119;
  reg n701;
  reg n765;
  reg n595;
  reg [99:0] n614;
  reg n621;
  reg n600;
  reg n942;
  reg [7:0] n810;
  reg [2:0] n101;
  reg n332;
  reg n161;
  reg n502;
  reg n008;
  reg n670;
  reg n925;
  reg n859;
  reg n152;
  reg n041;
  reg n472;
  reg n295;
  reg n282;
  reg n363;
  reg [7:0] n241;
  reg n760;
  reg n359;
  reg [2:0] n725;
  reg n668;
  reg n428;
  reg [31:0] n705;
  reg n666;
  reg n921;
  reg n072;
  reg n270;
  reg n230;
  reg n235;
  reg n031;
  reg n444;
  reg [99:0] n018;
  reg n990;
  wire [3:0] n879_ref;
  wire [3:0] n879_dut;
  wire [2:0] n527_ref;
  wire [2:0] n527_dut;
  wire [7:0] n294_ref;
  wire [7:0] n294_dut;
  wire n204_ref;
  wire n204_dut;
  wire n380_ref;
  wire n380_dut;
  wire n333_ref;
  wire n333_dut;
  wire n059_ref;
  wire n059_dut;
  wire n131_ref;
  wire n131_dut;
  wire n918_ref;
  wire n918_dut;
  wire n957_ref;
  wire n957_dut;
  wire n350_ref;
  wire n350_dut;
  wire n639_ref;
  wire n639_dut;
  wire n412_ref;
  wire n412_dut;
  wire n721_ref;
  wire n721_dut;
  wire [31:0] n775_ref;
  wire [31:0] n775_dut;
  wire n612_ref;
  wire n612_dut;
  wire n150_ref;
  wire n150_dut;
  wire n684_ref;
  wire n684_dut;
  wire n308_ref;
  wire n308_dut;
  wire [99:0] n927_ref;
  wire [99:0] n927_dut;
  wire n628_ref;
  wire n628_dut;
  wire n011_ref;
  wire n011_dut;
  wire n645_ref;
  wire n645_dut;
  wire [2:0] n817_ref;
  wire [2:0] n817_dut;
  wire n892_ref;
  wire n892_dut;
  wire n325_ref;
  wire n325_dut;
  wire [7:0] n637_ref;
  wire [7:0] n637_dut;
  wire [4:0] n125_ref;
  wire [4:0] n125_dut;
  wire n816_ref;
  wire n816_dut;
  wire [31:0] n249_ref;
  wire [31:0] n249_dut;
  wire n407_ref;
  wire n407_dut;
  wire [24:0] n136_ref;
  wire [24:0] n136_dut;
  wire n416_ref;
  wire n416_dut;
  wire [3:1] n410_ref;
  wire [3:1] n410_dut;
  wire [3:0] n065_ref;
  wire [3:0] n065_dut;
  wire n386_ref;
  wire n386_dut;
  wire n729_ref;
  wire n729_dut;
  wire [3:0] n993_ref;
  wire [3:0] n993_dut;
  wire n253_ref;
  wire n253_dut;
  wire n801_ref;
  wire n801_dut;
  wire n379_ref;
  wire n379_dut;
  wire n737_ref;
  wire n737_dut;
  wire n638_ref;
  wire n638_dut;
  wire [1:0] n469_ref;
  wire [1:0] n469_dut;
  wire n601_ref;
  wire n601_dut;
  wire n149_ref;
  wire n149_dut;
  wire [15:0] n026_ref;
  wire [15:0] n026_dut;
  wire [7:0] n762_ref;
  wire [7:0] n762_dut;
  wire n675_ref;
  wire n675_dut;
  wire [1:0] n171_ref;
  wire [1:0] n171_dut;
  wire n454_ref;
  wire n454_dut;
  wire [31:0] n342_ref;
  wire [31:0] n342_dut;
  wire [7:0] n610_ref;
  wire [7:0] n610_dut;
  wire n650_ref;
  wire n650_dut;
  wire n130_ref;
  wire n130_dut;
  wire n793_ref;
  wire n793_dut;
  wire n818_ref;
  wire n818_dut;
  wire n773_ref;
  wire n773_dut;
  wire n641_ref;
  wire n641_dut;
  wire n889_ref;
  wire n889_dut;
  wire n522_ref;
  wire n522_dut;
  wire n559_ref;
  wire n559_dut;

  RefModule good1 (.clk(clk), .n316(n316), .n160(n160), .n307(n307), .n317(n317), .n057(n057), .n108(n108), .n968(n968), .n427(n427), .n266(n266), .n804(n804), .n167(n167), .n689(n689), .n420(n420), .n494(n494), .n905(n905), .n046(n046), .n894(n894), .n919(n919), .n064(n064), .n068(n068), .n587(n587), .n381(n381), .n119(n119), .n701(n701), .n765(n765), .n595(n595), .n614(n614), .n621(n621), .n600(n600), .n942(n942), .n810(n810), .n101(n101), .n332(n332), .n161(n161), .n502(n502), .n008(n008), .n670(n670), .n925(n925), .n859(n859), .n152(n152), .n041(n041), .n472(n472), .n295(n295), .n282(n282), .n363(n363), .n241(n241), .n760(n760), .n359(n359), .n725(n725), .n668(n668), .n428(n428), .n705(n705), .n666(n666), .n921(n921), .n072(n072), .n270(n270), .n230(n230), .n235(n235), .n031(n031), .n444(n444), .n018(n018), .n990(n990), .n879(n879_ref), .n527(n527_ref), .n294(n294_ref), .n204(n204_ref), .n380(n380_ref), .n333(n333_ref), .n059(n059_ref), .n131(n131_ref), .n918(n918_ref), .n957(n957_ref), .n350(n350_ref), .n639(n639_ref), .n412(n412_ref), .n721(n721_ref), .n775(n775_ref), .n612(n612_ref), .n150(n150_ref), .n684(n684_ref), .n308(n308_ref), .n927(n927_ref), .n628(n628_ref), .n011(n011_ref), .n645(n645_ref), .n817(n817_ref), .n892(n892_ref), .n325(n325_ref), .n637(n637_ref), .n125(n125_ref), .n816(n816_ref), .n249(n249_ref), .n407(n407_ref), .n136(n136_ref), .n416(n416_ref), .n410(n410_ref), .n065(n065_ref), .n386(n386_ref), .n729(n729_ref), .n993(n993_ref), .n253(n253_ref), .n801(n801_ref), .n379(n379_ref), .n737(n737_ref), .n638(n638_ref), .n469(n469_ref), .n601(n601_ref), .n149(n149_ref), .n026(n026_ref), .n762(n762_ref), .n675(n675_ref), .n171(n171_ref), .n454(n454_ref), .n342(n342_ref), .n610(n610_ref), .n650(n650_ref), .n130(n130_ref), .n793(n793_ref), .n818(n818_ref), .n773(n773_ref), .n641(n641_ref), .n889(n889_ref), .n522(n522_ref), .n559(n559_ref));
  TopModule top_module1 (.clk(clk), .n316(n316), .n160(n160), .n307(n307), .n317(n317), .n057(n057), .n108(n108), .n968(n968), .n427(n427), .n266(n266), .n804(n804), .n167(n167), .n689(n689), .n420(n420), .n494(n494), .n905(n905), .n046(n046), .n894(n894), .n919(n919), .n064(n064), .n068(n068), .n587(n587), .n381(n381), .n119(n119), .n701(n701), .n765(n765), .n595(n595), .n614(n614), .n621(n621), .n600(n600), .n942(n942), .n810(n810), .n101(n101), .n332(n332), .n161(n161), .n502(n502), .n008(n008), .n670(n670), .n925(n925), .n859(n859), .n152(n152), .n041(n041), .n472(n472), .n295(n295), .n282(n282), .n363(n363), .n241(n241), .n760(n760), .n359(n359), .n725(n725), .n668(n668), .n428(n428), .n705(n705), .n666(n666), .n921(n921), .n072(n072), .n270(n270), .n230(n230), .n235(n235), .n031(n031), .n444(n444), .n018(n018), .n990(n990), .n879(n879_dut), .n527(n527_dut), .n294(n294_dut), .n204(n204_dut), .n380(n380_dut), .n333(n333_dut), .n059(n059_dut), .n131(n131_dut), .n918(n918_dut), .n957(n957_dut), .n350(n350_dut), .n639(n639_dut), .n412(n412_dut), .n721(n721_dut), .n775(n775_dut), .n612(n612_dut), .n150(n150_dut), .n684(n684_dut), .n308(n308_dut), .n927(n927_dut), .n628(n628_dut), .n011(n011_dut), .n645(n645_dut), .n817(n817_dut), .n892(n892_dut), .n325(n325_dut), .n637(n637_dut), .n125(n125_dut), .n816(n816_dut), .n249(n249_dut), .n407(n407_dut), .n136(n136_dut), .n416(n416_dut), .n410(n410_dut), .n065(n065_dut), .n386(n386_dut), .n729(n729_dut), .n993(n993_dut), .n253(n253_dut), .n801(n801_dut), .n379(n379_dut), .n737(n737_dut), .n638(n638_dut), .n469(n469_dut), .n601(n601_dut), .n149(n149_dut), .n026(n026_dut), .n762(n762_dut), .n675(n675_dut), .n171(n171_dut), .n454(n454_dut), .n342(n342_dut), .n610(n610_dut), .n650(n650_dut), .n130(n130_dut), .n793(n793_dut), .n818(n818_dut), .n773(n773_dut), .n641(n641_dut), .n889(n889_dut), .n522(n522_dut), .n559(n559_dut));

  initial begin
    n316 = $random(sd);
    n160 = $random(sd);
    n307 = $random(sd);
    n317 = $random(sd);
    n057 = $random(sd);
    n108 = $random(sd);
    n968 = $random(sd);
    n427 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n266 = 1'b1;
    n804 = 1'b1;
    n167 = $random(sd);
    n689 = $random(sd);
    n420 = $random(sd);
    n494 = $random(sd);
    n905 = 1'b1;
    n046 = 1'b1;
    n894 = $random(sd);
    n919 = $random(sd);
    n064 = $random(sd);
    n068 = $random(sd);
    n587 = $random(sd);
    n381 = $random(sd);
    n119 = $random(sd);
    n701 = 1'b1;
    n765 = $random(sd);
    n595 = 1'b0;
    n614 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n621 = $random(sd);
    n600 = $random(sd);
    n942 = $random(sd);
    n810 = $random(sd);
    n101 = $random(sd);
    n332 = $random(sd);
    n161 = 1'b1;
    n502 = $random(sd);
    n008 = $random(sd);
    n670 = $random(sd);
    n925 = $random(sd);
    n859 = $random(sd);
    n152 = $random(sd);
    n041 = $random(sd);
    n472 = $random(sd);
    n295 = $random(sd);
    n282 = $random(sd);
    n363 = $random(sd);
    n241 = $random(sd);
    n760 = $random(sd);
    n359 = 1'b1;
    n725 = $random(sd);
    n668 = $random(sd);
    n428 = $random(sd);
    n705 = $random(sd);
    n666 = $random(sd);
    n921 = $random(sd);
    n072 = $random(sd);
    n270 = $random(sd);
    n230 = $random(sd);
    n235 = $random(sd);
    n031 = $random(sd);
    n444 = $random(sd);
    n018 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n990 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n316 <= $random(sd);
      n160 <= $random(sd);
      n307 <= $random(sd);
      n317 <= $random(sd);
      n057 <= $random(sd);
      n108 <= $random(sd);
      n968 <= $random(sd);
      n427 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n266 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n804 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n167 <= $random(sd);
      n689 <= $random(sd);
      n420 <= $random(sd);
      n494 <= $random(sd);
      n905 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n046 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n894 <= $random(sd);
      n919 <= $random(sd);
      n064 <= $random(sd);
      n068 <= $random(sd);
      n587 <= $random(sd);
      n381 <= $random(sd);
      n119 <= $random(sd);
      n701 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n765 <= $random(sd);
      n595 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n614 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n621 <= $random(sd);
      n600 <= $random(sd);
      n942 <= $random(sd);
      n810 <= $random(sd);
      n101 <= $random(sd);
      n332 <= $random(sd);
      n161 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n502 <= $random(sd);
      n008 <= $random(sd);
      n670 <= $random(sd);
      n925 <= $random(sd);
      n859 <= $random(sd);
      n152 <= $random(sd);
      n041 <= $random(sd);
      n472 <= $random(sd);
      n295 <= $random(sd);
      n282 <= $random(sd);
      n363 <= $random(sd);
      n241 <= $random(sd);
      n760 <= $random(sd);
      n359 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n725 <= $random(sd);
      n668 <= $random(sd);
      n428 <= $random(sd);
      n705 <= $random(sd);
      n666 <= $random(sd);
      n921 <= $random(sd);
      n072 <= $random(sd);
      n270 <= $random(sd);
      n230 <= $random(sd);
      n235 <= $random(sd);
      n031 <= $random(sd);
      n444 <= $random(sd);
      n018 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n990 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n879 = 0, et_n879 = 0;
  integer err_n527 = 0, et_n527 = 0;
  integer err_n294 = 0, et_n294 = 0;
  integer err_n204 = 0, et_n204 = 0;
  integer err_n380 = 0, et_n380 = 0;
  integer err_n333 = 0, et_n333 = 0;
  integer err_n059 = 0, et_n059 = 0;
  integer err_n131 = 0, et_n131 = 0;
  integer err_n918 = 0, et_n918 = 0;
  integer err_n957 = 0, et_n957 = 0;
  integer err_n350 = 0, et_n350 = 0;
  integer err_n639 = 0, et_n639 = 0;
  integer err_n412 = 0, et_n412 = 0;
  integer err_n721 = 0, et_n721 = 0;
  integer err_n775 = 0, et_n775 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n150 = 0, et_n150 = 0;
  integer err_n684 = 0, et_n684 = 0;
  integer err_n308 = 0, et_n308 = 0;
  integer err_n927 = 0, et_n927 = 0;
  integer err_n628 = 0, et_n628 = 0;
  integer err_n011 = 0, et_n011 = 0;
  integer err_n645 = 0, et_n645 = 0;
  integer err_n817 = 0, et_n817 = 0;
  integer err_n892 = 0, et_n892 = 0;
  integer err_n325 = 0, et_n325 = 0;
  integer err_n637 = 0, et_n637 = 0;
  integer err_n125 = 0, et_n125 = 0;
  integer err_n816 = 0, et_n816 = 0;
  integer err_n249 = 0, et_n249 = 0;
  integer err_n407 = 0, et_n407 = 0;
  integer err_n136 = 0, et_n136 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n410 = 0, et_n410 = 0;
  integer err_n065 = 0, et_n065 = 0;
  integer err_n386 = 0, et_n386 = 0;
  integer err_n729 = 0, et_n729 = 0;
  integer err_n993 = 0, et_n993 = 0;
  integer err_n253 = 0, et_n253 = 0;
  integer err_n801 = 0, et_n801 = 0;
  integer err_n379 = 0, et_n379 = 0;
  integer err_n737 = 0, et_n737 = 0;
  integer err_n638 = 0, et_n638 = 0;
  integer err_n469 = 0, et_n469 = 0;
  integer err_n601 = 0, et_n601 = 0;
  integer err_n149 = 0, et_n149 = 0;
  integer err_n026 = 0, et_n026 = 0;
  integer err_n762 = 0, et_n762 = 0;
  integer err_n675 = 0, et_n675 = 0;
  integer err_n171 = 0, et_n171 = 0;
  integer err_n454 = 0, et_n454 = 0;
  integer err_n342 = 0, et_n342 = 0;
  integer err_n610 = 0, et_n610 = 0;
  integer err_n650 = 0, et_n650 = 0;
  integer err_n130 = 0, et_n130 = 0;
  integer err_n793 = 0, et_n793 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n773 = 0, et_n773 = 0;
  integer err_n641 = 0, et_n641 = 0;
  integer err_n889 = 0, et_n889 = 0;
  integer err_n522 = 0, et_n522 = 0;
  integer err_n559 = 0, et_n559 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n879_ref !== (n879_ref ^ n879_dut ^ n879_ref)) begin
      if (err_n879 == 0) et_n879 = $time;
      err_n879 = err_n879 + 1;
      bad = 1;
    end
    if (n527_ref !== (n527_ref ^ n527_dut ^ n527_ref)) begin
      if (err_n527 == 0) et_n527 = $time;
      err_n527 = err_n527 + 1;
      bad = 1;
    end
    if (n294_ref !== (n294_ref ^ n294_dut ^ n294_ref)) begin
      if (err_n294 == 0) et_n294 = $time;
      err_n294 = err_n294 + 1;
      bad = 1;
    end
    if (n204_ref !== (n204_ref ^ n204_dut ^ n204_ref)) begin
      if (err_n204 == 0) et_n204 = $time;
      err_n204 = err_n204 + 1;
      bad = 1;
    end
    if (n380_ref !== (n380_ref ^ n380_dut ^ n380_ref)) begin
      if (err_n380 == 0) et_n380 = $time;
      err_n380 = err_n380 + 1;
      bad = 1;
    end
    if (n333_ref !== (n333_ref ^ n333_dut ^ n333_ref)) begin
      if (err_n333 == 0) et_n333 = $time;
      err_n333 = err_n333 + 1;
      bad = 1;
    end
    if (n059_ref !== (n059_ref ^ n059_dut ^ n059_ref)) begin
      if (err_n059 == 0) et_n059 = $time;
      err_n059 = err_n059 + 1;
      bad = 1;
    end
    if (n131_ref !== (n131_ref ^ n131_dut ^ n131_ref)) begin
      if (err_n131 == 0) et_n131 = $time;
      err_n131 = err_n131 + 1;
      bad = 1;
    end
    if (n918_ref !== (n918_ref ^ n918_dut ^ n918_ref)) begin
      if (err_n918 == 0) et_n918 = $time;
      err_n918 = err_n918 + 1;
      bad = 1;
    end
    if (n957_ref !== (n957_ref ^ n957_dut ^ n957_ref)) begin
      if (err_n957 == 0) et_n957 = $time;
      err_n957 = err_n957 + 1;
      bad = 1;
    end
    if (n350_ref !== (n350_ref ^ n350_dut ^ n350_ref)) begin
      if (err_n350 == 0) et_n350 = $time;
      err_n350 = err_n350 + 1;
      bad = 1;
    end
    if (n639_ref !== (n639_ref ^ n639_dut ^ n639_ref)) begin
      if (err_n639 == 0) et_n639 = $time;
      err_n639 = err_n639 + 1;
      bad = 1;
    end
    if (n412_ref !== (n412_ref ^ n412_dut ^ n412_ref)) begin
      if (err_n412 == 0) et_n412 = $time;
      err_n412 = err_n412 + 1;
      bad = 1;
    end
    if (n721_ref !== (n721_ref ^ n721_dut ^ n721_ref)) begin
      if (err_n721 == 0) et_n721 = $time;
      err_n721 = err_n721 + 1;
      bad = 1;
    end
    if (n775_ref !== (n775_ref ^ n775_dut ^ n775_ref)) begin
      if (err_n775 == 0) et_n775 = $time;
      err_n775 = err_n775 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n150_ref !== (n150_ref ^ n150_dut ^ n150_ref)) begin
      if (err_n150 == 0) et_n150 = $time;
      err_n150 = err_n150 + 1;
      bad = 1;
    end
    if (n684_ref !== (n684_ref ^ n684_dut ^ n684_ref)) begin
      if (err_n684 == 0) et_n684 = $time;
      err_n684 = err_n684 + 1;
      bad = 1;
    end
    if (n308_ref !== (n308_ref ^ n308_dut ^ n308_ref)) begin
      if (err_n308 == 0) et_n308 = $time;
      err_n308 = err_n308 + 1;
      bad = 1;
    end
    if (n927_ref !== (n927_ref ^ n927_dut ^ n927_ref)) begin
      if (err_n927 == 0) et_n927 = $time;
      err_n927 = err_n927 + 1;
      bad = 1;
    end
    if (n628_ref !== (n628_ref ^ n628_dut ^ n628_ref)) begin
      if (err_n628 == 0) et_n628 = $time;
      err_n628 = err_n628 + 1;
      bad = 1;
    end
    if (n011_ref !== (n011_ref ^ n011_dut ^ n011_ref)) begin
      if (err_n011 == 0) et_n011 = $time;
      err_n011 = err_n011 + 1;
      bad = 1;
    end
    if (n645_ref !== (n645_ref ^ n645_dut ^ n645_ref)) begin
      if (err_n645 == 0) et_n645 = $time;
      err_n645 = err_n645 + 1;
      bad = 1;
    end
    if (n817_ref !== (n817_ref ^ n817_dut ^ n817_ref)) begin
      if (err_n817 == 0) et_n817 = $time;
      err_n817 = err_n817 + 1;
      bad = 1;
    end
    if (n892_ref !== (n892_ref ^ n892_dut ^ n892_ref)) begin
      if (err_n892 == 0) et_n892 = $time;
      err_n892 = err_n892 + 1;
      bad = 1;
    end
    if (n325_ref !== (n325_ref ^ n325_dut ^ n325_ref)) begin
      if (err_n325 == 0) et_n325 = $time;
      err_n325 = err_n325 + 1;
      bad = 1;
    end
    if (n637_ref !== (n637_ref ^ n637_dut ^ n637_ref)) begin
      if (err_n637 == 0) et_n637 = $time;
      err_n637 = err_n637 + 1;
      bad = 1;
    end
    if (n125_ref !== (n125_ref ^ n125_dut ^ n125_ref)) begin
      if (err_n125 == 0) et_n125 = $time;
      err_n125 = err_n125 + 1;
      bad = 1;
    end
    if (n816_ref !== (n816_ref ^ n816_dut ^ n816_ref)) begin
      if (err_n816 == 0) et_n816 = $time;
      err_n816 = err_n816 + 1;
      bad = 1;
    end
    if (n249_ref !== (n249_ref ^ n249_dut ^ n249_ref)) begin
      if (err_n249 == 0) et_n249 = $time;
      err_n249 = err_n249 + 1;
      bad = 1;
    end
    if (n407_ref !== (n407_ref ^ n407_dut ^ n407_ref)) begin
      if (err_n407 == 0) et_n407 = $time;
      err_n407 = err_n407 + 1;
      bad = 1;
    end
    if (n136_ref !== (n136_ref ^ n136_dut ^ n136_ref)) begin
      if (err_n136 == 0) et_n136 = $time;
      err_n136 = err_n136 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n410_ref !== (n410_ref ^ n410_dut ^ n410_ref)) begin
      if (err_n410 == 0) et_n410 = $time;
      err_n410 = err_n410 + 1;
      bad = 1;
    end
    if (n065_ref !== (n065_ref ^ n065_dut ^ n065_ref)) begin
      if (err_n065 == 0) et_n065 = $time;
      err_n065 = err_n065 + 1;
      bad = 1;
    end
    if (n386_ref !== (n386_ref ^ n386_dut ^ n386_ref)) begin
      if (err_n386 == 0) et_n386 = $time;
      err_n386 = err_n386 + 1;
      bad = 1;
    end
    if (n729_ref !== (n729_ref ^ n729_dut ^ n729_ref)) begin
      if (err_n729 == 0) et_n729 = $time;
      err_n729 = err_n729 + 1;
      bad = 1;
    end
    if (n993_ref !== (n993_ref ^ n993_dut ^ n993_ref)) begin
      if (err_n993 == 0) et_n993 = $time;
      err_n993 = err_n993 + 1;
      bad = 1;
    end
    if (n253_ref !== (n253_ref ^ n253_dut ^ n253_ref)) begin
      if (err_n253 == 0) et_n253 = $time;
      err_n253 = err_n253 + 1;
      bad = 1;
    end
    if (n801_ref !== (n801_ref ^ n801_dut ^ n801_ref)) begin
      if (err_n801 == 0) et_n801 = $time;
      err_n801 = err_n801 + 1;
      bad = 1;
    end
    if (n379_ref !== (n379_ref ^ n379_dut ^ n379_ref)) begin
      if (err_n379 == 0) et_n379 = $time;
      err_n379 = err_n379 + 1;
      bad = 1;
    end
    if (n737_ref !== (n737_ref ^ n737_dut ^ n737_ref)) begin
      if (err_n737 == 0) et_n737 = $time;
      err_n737 = err_n737 + 1;
      bad = 1;
    end
    if (n638_ref !== (n638_ref ^ n638_dut ^ n638_ref)) begin
      if (err_n638 == 0) et_n638 = $time;
      err_n638 = err_n638 + 1;
      bad = 1;
    end
    if (n469_ref !== (n469_ref ^ n469_dut ^ n469_ref)) begin
      if (err_n469 == 0) et_n469 = $time;
      err_n469 = err_n469 + 1;
      bad = 1;
    end
    if (n601_ref !== (n601_ref ^ n601_dut ^ n601_ref)) begin
      if (err_n601 == 0) et_n601 = $time;
      err_n601 = err_n601 + 1;
      bad = 1;
    end
    if (n149_ref !== (n149_ref ^ n149_dut ^ n149_ref)) begin
      if (err_n149 == 0) et_n149 = $time;
      err_n149 = err_n149 + 1;
      bad = 1;
    end
    if (n026_ref !== (n026_ref ^ n026_dut ^ n026_ref)) begin
      if (err_n026 == 0) et_n026 = $time;
      err_n026 = err_n026 + 1;
      bad = 1;
    end
    if (n762_ref !== (n762_ref ^ n762_dut ^ n762_ref)) begin
      if (err_n762 == 0) et_n762 = $time;
      err_n762 = err_n762 + 1;
      bad = 1;
    end
    if (n675_ref !== (n675_ref ^ n675_dut ^ n675_ref)) begin
      if (err_n675 == 0) et_n675 = $time;
      err_n675 = err_n675 + 1;
      bad = 1;
    end
    if (n171_ref !== (n171_ref ^ n171_dut ^ n171_ref)) begin
      if (err_n171 == 0) et_n171 = $time;
      err_n171 = err_n171 + 1;
      bad = 1;
    end
    if (n454_ref !== (n454_ref ^ n454_dut ^ n454_ref)) begin
      if (err_n454 == 0) et_n454 = $time;
      err_n454 = err_n454 + 1;
      bad = 1;
    end
    if (n342_ref !== (n342_ref ^ n342_dut ^ n342_ref)) begin
      if (err_n342 == 0) et_n342 = $time;
      err_n342 = err_n342 + 1;
      bad = 1;
    end
    if (n610_ref !== (n610_ref ^ n610_dut ^ n610_ref)) begin
      if (err_n610 == 0) et_n610 = $time;
      err_n610 = err_n610 + 1;
      bad = 1;
    end
    if (n650_ref !== (n650_ref ^ n650_dut ^ n650_ref)) begin
      if (err_n650 == 0) et_n650 = $time;
      err_n650 = err_n650 + 1;
      bad = 1;
    end
    if (n130_ref !== (n130_ref ^ n130_dut ^ n130_ref)) begin
      if (err_n130 == 0) et_n130 = $time;
      err_n130 = err_n130 + 1;
      bad = 1;
    end
    if (n793_ref !== (n793_ref ^ n793_dut ^ n793_ref)) begin
      if (err_n793 == 0) et_n793 = $time;
      err_n793 = err_n793 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n773_ref !== (n773_ref ^ n773_dut ^ n773_ref)) begin
      if (err_n773 == 0) et_n773 = $time;
      err_n773 = err_n773 + 1;
      bad = 1;
    end
    if (n641_ref !== (n641_ref ^ n641_dut ^ n641_ref)) begin
      if (err_n641 == 0) et_n641 = $time;
      err_n641 = err_n641 + 1;
      bad = 1;
    end
    if (n889_ref !== (n889_ref ^ n889_dut ^ n889_ref)) begin
      if (err_n889 == 0) et_n889 = $time;
      err_n889 = err_n889 + 1;
      bad = 1;
    end
    if (n522_ref !== (n522_ref ^ n522_dut ^ n522_ref)) begin
      if (err_n522 == 0) et_n522 = $time;
      err_n522 = err_n522 + 1;
      bad = 1;
    end
    if (n559_ref !== (n559_ref ^ n559_dut ^ n559_ref)) begin
      if (err_n559 == 0) et_n559 = $time;
      err_n559 = err_n559 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n879) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n879", err_n879, et_n879);
    if (err_n527) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n527", err_n527, et_n527);
    if (err_n294) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n294", err_n294, et_n294);
    if (err_n204) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n204", err_n204, et_n204);
    if (err_n380) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n380", err_n380, et_n380);
    if (err_n333) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n333", err_n333, et_n333);
    if (err_n059) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n059", err_n059, et_n059);
    if (err_n131) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n131", err_n131, et_n131);
    if (err_n918) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n918", err_n918, et_n918);
    if (err_n957) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n957", err_n957, et_n957);
    if (err_n350) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n350", err_n350, et_n350);
    if (err_n639) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n639", err_n639, et_n639);
    if (err_n412) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n412", err_n412, et_n412);
    if (err_n721) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n721", err_n721, et_n721);
    if (err_n775) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n775", err_n775, et_n775);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n150) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n150", err_n150, et_n150);
    if (err_n684) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n684", err_n684, et_n684);
    if (err_n308) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n308", err_n308, et_n308);
    if (err_n927) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n927", err_n927, et_n927);
    if (err_n628) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n628", err_n628, et_n628);
    if (err_n011) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n011", err_n011, et_n011);
    if (err_n645) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n645", err_n645, et_n645);
    if (err_n817) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n817", err_n817, et_n817);
    if (err_n892) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n892", err_n892, et_n892);
    if (err_n325) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n325", err_n325, et_n325);
    if (err_n637) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n637", err_n637, et_n637);
    if (err_n125) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n125", err_n125, et_n125);
    if (err_n816) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n816", err_n816, et_n816);
    if (err_n249) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n249", err_n249, et_n249);
    if (err_n407) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n407", err_n407, et_n407);
    if (err_n136) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n136", err_n136, et_n136);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n410) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n410", err_n410, et_n410);
    if (err_n065) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n065", err_n065, et_n065);
    if (err_n386) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n386", err_n386, et_n386);
    if (err_n729) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n729", err_n729, et_n729);
    if (err_n993) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n993", err_n993, et_n993);
    if (err_n253) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n253", err_n253, et_n253);
    if (err_n801) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n801", err_n801, et_n801);
    if (err_n379) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n379", err_n379, et_n379);
    if (err_n737) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n737", err_n737, et_n737);
    if (err_n638) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n638", err_n638, et_n638);
    if (err_n469) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n469", err_n469, et_n469);
    if (err_n601) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n601", err_n601, et_n601);
    if (err_n149) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n149", err_n149, et_n149);
    if (err_n026) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n026", err_n026, et_n026);
    if (err_n762) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n762", err_n762, et_n762);
    if (err_n675) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n675", err_n675, et_n675);
    if (err_n171) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n171", err_n171, et_n171);
    if (err_n454) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n454", err_n454, et_n454);
    if (err_n342) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n342", err_n342, et_n342);
    if (err_n610) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n610", err_n610, et_n610);
    if (err_n650) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n650", err_n650, et_n650);
    if (err_n130) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n130", err_n130, et_n130);
    if (err_n793) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n793", err_n793, et_n793);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n773) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n773", err_n773, et_n773);
    if (err_n641) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n641", err_n641, et_n641);
    if (err_n889) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n889", err_n889, et_n889);
    if (err_n522) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n522", err_n522, et_n522);
    if (err_n559) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n559", err_n559, et_n559);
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
