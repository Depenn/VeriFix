`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n405;
  reg [15:0] n662;
  reg [99:0] n496;
  reg n492;
  reg [15:0] n278;
  reg n498;
  reg [99:0] n891;
  reg [15:0] n915;
  reg n759;
  reg n808;
  reg n786;
  reg n618;
  reg n439;
  reg n552;
  reg n056;
  reg n483;
  reg [15:0] n218;
  reg [3:0] n071;
  reg n128;
  reg n790;
  reg [3:0] n938;
  reg n533;
  reg n285;
  reg n804;
  reg [15:0] n277;
  reg [15:0] n117;
  reg [7:0] n006;
  reg n981;
  reg n961;
  reg n396;
  reg n656;
  reg [15:0] n706;
  reg [7:0] n368;
  reg n393;
  reg n693;
  reg n119;
  reg n067;
  reg n806;
  reg n764;
  reg n145;
  reg n500;
  reg n801;
  reg n943;
  reg n190;
  reg [3:0] n909;
  reg [15:0] n876;
  reg n575;
  reg n474;
  reg [31:0] n330;
  reg n059;
  reg n021;
  reg [15:0] n104;
  reg n917;
  reg [1:0] n610;
  reg [15:0] n264;
  reg n189;
  reg n225;
  reg n391;
  reg n803;
  reg [15:0] n667;
  reg n089;
  reg n023;
  reg n235;
  reg n770;
  reg n081;
  reg n077;
  reg n541;
  reg n905;
  reg [7:0] n724;
  reg n066;
  reg n872;
  reg n783;
  reg n195;
  reg n287;
  reg n697;
  reg [255:0] n967;
  reg n532;
  reg n453;
  reg n080;
  reg n545;
  wire [1:0] n120_ref;
  wire [1:0] n120_dut;
  wire n814_ref;
  wire n814_dut;
  wire n652_ref;
  wire n652_dut;
  wire n423_ref;
  wire n423_dut;
  wire n143_ref;
  wire n143_dut;
  wire n407_ref;
  wire n407_dut;
  wire n338_ref;
  wire n338_dut;
  wire [7:0] n395_ref;
  wire [7:0] n395_dut;
  wire n087_ref;
  wire n087_dut;
  wire [15:0] n447_ref;
  wire [15:0] n447_dut;
  wire n386_ref;
  wire n386_dut;
  wire [31:0] n463_ref;
  wire [31:0] n463_dut;
  wire [3:0] n001_ref;
  wire [3:0] n001_dut;
  wire n899_ref;
  wire n899_dut;
  wire [7:0] n403_ref;
  wire [7:0] n403_dut;
  wire [3:0] n799_ref;
  wire [3:0] n799_dut;
  wire [31:0] n429_ref;
  wire [31:0] n429_dut;
  wire n249_ref;
  wire n249_dut;
  wire [24:0] n010_ref;
  wire [24:0] n010_dut;
  wire n108_ref;
  wire n108_dut;
  wire [15:0] n703_ref;
  wire [15:0] n703_dut;
  wire [3:0] n592_ref;
  wire [3:0] n592_dut;
  wire n255_ref;
  wire n255_dut;
  wire n173_ref;
  wire n173_dut;
  wire n849_ref;
  wire n849_dut;
  wire n358_ref;
  wire n358_dut;
  wire [7:0] n098_ref;
  wire [7:0] n098_dut;
  wire n965_ref;
  wire n965_dut;
  wire [9:0] n361_ref;
  wire [9:0] n361_dut;
  wire [4:0] n507_ref;
  wire [4:0] n507_dut;
  wire n193_ref;
  wire n193_dut;
  wire [3:0] n372_ref;
  wire [3:0] n372_dut;
  wire n315_ref;
  wire n315_dut;
  wire n921_ref;
  wire n921_dut;
  wire n132_ref;
  wire n132_dut;
  wire n065_ref;
  wire n065_dut;
  wire n170_ref;
  wire n170_dut;
  wire n519_ref;
  wire n519_dut;
  wire [1:0] n229_ref;
  wire [1:0] n229_dut;
  wire n942_ref;
  wire n942_dut;
  wire [3:0] n886_ref;
  wire [3:0] n886_dut;
  wire n275_ref;
  wire n275_dut;
  wire [99:0] n990_ref;
  wire [99:0] n990_dut;
  wire [3:0] n038_ref;
  wire [3:0] n038_dut;
  wire n893_ref;
  wire n893_dut;
  wire n401_ref;
  wire n401_dut;
  wire [7:0] n070_ref;
  wire [7:0] n070_dut;
  wire n842_ref;
  wire n842_dut;
  wire n660_ref;
  wire n660_dut;
  wire [3:0] n925_ref;
  wire [3:0] n925_dut;
  wire [3:0] n438_ref;
  wire [3:0] n438_dut;
  wire [3:0] n685_ref;
  wire [3:0] n685_dut;
  wire n680_ref;
  wire n680_dut;
  wire n160_ref;
  wire n160_dut;
  wire [3:0] n861_ref;
  wire [3:0] n861_dut;

  RefModule good1 (.clk(clk), .n405(n405), .n662(n662), .n496(n496), .n492(n492), .n278(n278), .n498(n498), .n891(n891), .n915(n915), .n759(n759), .n808(n808), .n786(n786), .n618(n618), .n439(n439), .n552(n552), .n056(n056), .n483(n483), .n218(n218), .n071(n071), .n128(n128), .n790(n790), .n938(n938), .n533(n533), .n285(n285), .n804(n804), .n277(n277), .n117(n117), .n006(n006), .n981(n981), .n961(n961), .n396(n396), .n656(n656), .n706(n706), .n368(n368), .n393(n393), .n693(n693), .n119(n119), .n067(n067), .n806(n806), .n764(n764), .n145(n145), .n500(n500), .n801(n801), .n943(n943), .n190(n190), .n909(n909), .n876(n876), .n575(n575), .n474(n474), .n330(n330), .n059(n059), .n021(n021), .n104(n104), .n917(n917), .n610(n610), .n264(n264), .n189(n189), .n225(n225), .n391(n391), .n803(n803), .n667(n667), .n089(n089), .n023(n023), .n235(n235), .n770(n770), .n081(n081), .n077(n077), .n541(n541), .n905(n905), .n724(n724), .n066(n066), .n872(n872), .n783(n783), .n195(n195), .n287(n287), .n697(n697), .n967(n967), .n532(n532), .n453(n453), .n080(n080), .n545(n545), .n120(n120_ref), .n814(n814_ref), .n652(n652_ref), .n423(n423_ref), .n143(n143_ref), .n407(n407_ref), .n338(n338_ref), .n395(n395_ref), .n087(n087_ref), .n447(n447_ref), .n386(n386_ref), .n463(n463_ref), .n001(n001_ref), .n899(n899_ref), .n403(n403_ref), .n799(n799_ref), .n429(n429_ref), .n249(n249_ref), .n010(n010_ref), .n108(n108_ref), .n703(n703_ref), .n592(n592_ref), .n255(n255_ref), .n173(n173_ref), .n849(n849_ref), .n358(n358_ref), .n098(n098_ref), .n965(n965_ref), .n361(n361_ref), .n507(n507_ref), .n193(n193_ref), .n372(n372_ref), .n315(n315_ref), .n921(n921_ref), .n132(n132_ref), .n065(n065_ref), .n170(n170_ref), .n519(n519_ref), .n229(n229_ref), .n942(n942_ref), .n886(n886_ref), .n275(n275_ref), .n990(n990_ref), .n038(n038_ref), .n893(n893_ref), .n401(n401_ref), .n070(n070_ref), .n842(n842_ref), .n660(n660_ref), .n925(n925_ref), .n438(n438_ref), .n685(n685_ref), .n680(n680_ref), .n160(n160_ref), .n861(n861_ref));
  TopModule top_module1 (.clk(clk), .n405(n405), .n662(n662), .n496(n496), .n492(n492), .n278(n278), .n498(n498), .n891(n891), .n915(n915), .n759(n759), .n808(n808), .n786(n786), .n618(n618), .n439(n439), .n552(n552), .n056(n056), .n483(n483), .n218(n218), .n071(n071), .n128(n128), .n790(n790), .n938(n938), .n533(n533), .n285(n285), .n804(n804), .n277(n277), .n117(n117), .n006(n006), .n981(n981), .n961(n961), .n396(n396), .n656(n656), .n706(n706), .n368(n368), .n393(n393), .n693(n693), .n119(n119), .n067(n067), .n806(n806), .n764(n764), .n145(n145), .n500(n500), .n801(n801), .n943(n943), .n190(n190), .n909(n909), .n876(n876), .n575(n575), .n474(n474), .n330(n330), .n059(n059), .n021(n021), .n104(n104), .n917(n917), .n610(n610), .n264(n264), .n189(n189), .n225(n225), .n391(n391), .n803(n803), .n667(n667), .n089(n089), .n023(n023), .n235(n235), .n770(n770), .n081(n081), .n077(n077), .n541(n541), .n905(n905), .n724(n724), .n066(n066), .n872(n872), .n783(n783), .n195(n195), .n287(n287), .n697(n697), .n967(n967), .n532(n532), .n453(n453), .n080(n080), .n545(n545), .n120(n120_dut), .n814(n814_dut), .n652(n652_dut), .n423(n423_dut), .n143(n143_dut), .n407(n407_dut), .n338(n338_dut), .n395(n395_dut), .n087(n087_dut), .n447(n447_dut), .n386(n386_dut), .n463(n463_dut), .n001(n001_dut), .n899(n899_dut), .n403(n403_dut), .n799(n799_dut), .n429(n429_dut), .n249(n249_dut), .n010(n010_dut), .n108(n108_dut), .n703(n703_dut), .n592(n592_dut), .n255(n255_dut), .n173(n173_dut), .n849(n849_dut), .n358(n358_dut), .n098(n098_dut), .n965(n965_dut), .n361(n361_dut), .n507(n507_dut), .n193(n193_dut), .n372(n372_dut), .n315(n315_dut), .n921(n921_dut), .n132(n132_dut), .n065(n065_dut), .n170(n170_dut), .n519(n519_dut), .n229(n229_dut), .n942(n942_dut), .n886(n886_dut), .n275(n275_dut), .n990(n990_dut), .n038(n038_dut), .n893(n893_dut), .n401(n401_dut), .n070(n070_dut), .n842(n842_dut), .n660(n660_dut), .n925(n925_dut), .n438(n438_dut), .n685(n685_dut), .n680(n680_dut), .n160(n160_dut), .n861(n861_dut));

  initial begin
    n405 = $random(sd);
    n662 = $random(sd);
    n496 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n492 = $random(sd);
    n278 = $random(sd);
    n498 = $random(sd);
    n891 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n915 = $random(sd);
    n759 = $random(sd);
    n808 = 1'b1;
    n786 = $random(sd);
    n618 = $random(sd);
    n439 = $random(sd);
    n552 = $random(sd);
    n056 = $random(sd);
    n483 = 1'b1;
    n218 = $random(sd);
    n071 = $random(sd);
    n128 = $random(sd);
    n790 = $random(sd);
    n938 = $random(sd);
    n533 = $random(sd);
    n285 = 1'b1;
    n804 = $random(sd);
    n277 = $random(sd);
    n117 = $random(sd);
    n006 = $random(sd);
    n981 = $random(sd);
    n961 = $random(sd);
    n396 = $random(sd);
    n656 = $random(sd);
    n706 = $random(sd);
    n368 = $random(sd);
    n393 = $random(sd);
    n693 = $random(sd);
    n119 = $random(sd);
    n067 = $random(sd);
    n806 = 1'b1;
    n764 = $random(sd);
    n145 = $random(sd);
    n500 = 1'b1;
    n801 = 1'b1;
    n943 = $random(sd);
    n190 = 1'b1;
    n909 = $random(sd);
    n876 = $random(sd);
    n575 = 1'b1;
    n474 = $random(sd);
    n330 = $random(sd);
    n059 = $random(sd);
    n021 = $random(sd);
    n104 = $random(sd);
    n917 = $random(sd);
    n610 = $random(sd);
    n264 = $random(sd);
    n189 = 1'b1;
    n225 = 1'b1;
    n391 = $random(sd);
    n803 = $random(sd);
    n667 = $random(sd);
    n089 = $random(sd);
    n023 = 1'b1;
    n235 = $random(sd);
    n770 = $random(sd);
    n081 = 1'b1;
    n077 = 1'b1;
    n541 = $random(sd);
    n905 = $random(sd);
    n724 = $random(sd);
    n066 = $random(sd);
    n872 = $random(sd);
    n783 = $random(sd);
    n195 = $random(sd);
    n287 = $random(sd);
    n697 = 1'b1;
    n967 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n532 = $random(sd);
    n453 = 1'b0;
    n080 = $random(sd);
    n545 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n405 <= $random(sd);
      n662 <= $random(sd);
      n496 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n492 <= $random(sd);
      n278 <= $random(sd);
      n498 <= $random(sd);
      n891 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n915 <= $random(sd);
      n759 <= $random(sd);
      n808 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n786 <= $random(sd);
      n618 <= $random(sd);
      n439 <= $random(sd);
      n552 <= $random(sd);
      n056 <= $random(sd);
      n483 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n218 <= $random(sd);
      n071 <= $random(sd);
      n128 <= $random(sd);
      n790 <= $random(sd);
      n938 <= $random(sd);
      n533 <= $random(sd);
      n285 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n804 <= $random(sd);
      n277 <= $random(sd);
      n117 <= $random(sd);
      n006 <= $random(sd);
      n981 <= $random(sd);
      n961 <= $random(sd);
      n396 <= $random(sd);
      n656 <= $random(sd);
      n706 <= $random(sd);
      n368 <= $random(sd);
      n393 <= $random(sd);
      n693 <= $random(sd);
      n119 <= $random(sd);
      n067 <= $random(sd);
      n806 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n764 <= $random(sd);
      n145 <= $random(sd);
      n500 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n801 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n943 <= $random(sd);
      n190 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n909 <= $random(sd);
      n876 <= $random(sd);
      n575 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n474 <= $random(sd);
      n330 <= $random(sd);
      n059 <= $random(sd);
      n021 <= $random(sd);
      n104 <= $random(sd);
      n917 <= $random(sd);
      n610 <= $random(sd);
      n264 <= $random(sd);
      n189 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n225 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n391 <= $random(sd);
      n803 <= $random(sd);
      n667 <= $random(sd);
      n089 <= $random(sd);
      n023 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n235 <= $random(sd);
      n770 <= $random(sd);
      n081 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n077 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n541 <= $random(sd);
      n905 <= $random(sd);
      n724 <= $random(sd);
      n066 <= $random(sd);
      n872 <= $random(sd);
      n783 <= $random(sd);
      n195 <= $random(sd);
      n287 <= $random(sd);
      n697 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n967 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n532 <= $random(sd);
      n453 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n080 <= $random(sd);
      n545 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n120 = 0, et_n120 = 0;
  integer err_n814 = 0, et_n814 = 0;
  integer err_n652 = 0, et_n652 = 0;
  integer err_n423 = 0, et_n423 = 0;
  integer err_n143 = 0, et_n143 = 0;
  integer err_n407 = 0, et_n407 = 0;
  integer err_n338 = 0, et_n338 = 0;
  integer err_n395 = 0, et_n395 = 0;
  integer err_n087 = 0, et_n087 = 0;
  integer err_n447 = 0, et_n447 = 0;
  integer err_n386 = 0, et_n386 = 0;
  integer err_n463 = 0, et_n463 = 0;
  integer err_n001 = 0, et_n001 = 0;
  integer err_n899 = 0, et_n899 = 0;
  integer err_n403 = 0, et_n403 = 0;
  integer err_n799 = 0, et_n799 = 0;
  integer err_n429 = 0, et_n429 = 0;
  integer err_n249 = 0, et_n249 = 0;
  integer err_n010 = 0, et_n010 = 0;
  integer err_n108 = 0, et_n108 = 0;
  integer err_n703 = 0, et_n703 = 0;
  integer err_n592 = 0, et_n592 = 0;
  integer err_n255 = 0, et_n255 = 0;
  integer err_n173 = 0, et_n173 = 0;
  integer err_n849 = 0, et_n849 = 0;
  integer err_n358 = 0, et_n358 = 0;
  integer err_n098 = 0, et_n098 = 0;
  integer err_n965 = 0, et_n965 = 0;
  integer err_n361 = 0, et_n361 = 0;
  integer err_n507 = 0, et_n507 = 0;
  integer err_n193 = 0, et_n193 = 0;
  integer err_n372 = 0, et_n372 = 0;
  integer err_n315 = 0, et_n315 = 0;
  integer err_n921 = 0, et_n921 = 0;
  integer err_n132 = 0, et_n132 = 0;
  integer err_n065 = 0, et_n065 = 0;
  integer err_n170 = 0, et_n170 = 0;
  integer err_n519 = 0, et_n519 = 0;
  integer err_n229 = 0, et_n229 = 0;
  integer err_n942 = 0, et_n942 = 0;
  integer err_n886 = 0, et_n886 = 0;
  integer err_n275 = 0, et_n275 = 0;
  integer err_n990 = 0, et_n990 = 0;
  integer err_n038 = 0, et_n038 = 0;
  integer err_n893 = 0, et_n893 = 0;
  integer err_n401 = 0, et_n401 = 0;
  integer err_n070 = 0, et_n070 = 0;
  integer err_n842 = 0, et_n842 = 0;
  integer err_n660 = 0, et_n660 = 0;
  integer err_n925 = 0, et_n925 = 0;
  integer err_n438 = 0, et_n438 = 0;
  integer err_n685 = 0, et_n685 = 0;
  integer err_n680 = 0, et_n680 = 0;
  integer err_n160 = 0, et_n160 = 0;
  integer err_n861 = 0, et_n861 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n120_ref !== (n120_ref ^ n120_dut ^ n120_ref)) begin
      if (err_n120 == 0) et_n120 = $time;
      err_n120 = err_n120 + 1;
      bad = 1;
    end
    if (n814_ref !== (n814_ref ^ n814_dut ^ n814_ref)) begin
      if (err_n814 == 0) et_n814 = $time;
      err_n814 = err_n814 + 1;
      bad = 1;
    end
    if (n652_ref !== (n652_ref ^ n652_dut ^ n652_ref)) begin
      if (err_n652 == 0) et_n652 = $time;
      err_n652 = err_n652 + 1;
      bad = 1;
    end
    if (n423_ref !== (n423_ref ^ n423_dut ^ n423_ref)) begin
      if (err_n423 == 0) et_n423 = $time;
      err_n423 = err_n423 + 1;
      bad = 1;
    end
    if (n143_ref !== (n143_ref ^ n143_dut ^ n143_ref)) begin
      if (err_n143 == 0) et_n143 = $time;
      err_n143 = err_n143 + 1;
      bad = 1;
    end
    if (n407_ref !== (n407_ref ^ n407_dut ^ n407_ref)) begin
      if (err_n407 == 0) et_n407 = $time;
      err_n407 = err_n407 + 1;
      bad = 1;
    end
    if (n338_ref !== (n338_ref ^ n338_dut ^ n338_ref)) begin
      if (err_n338 == 0) et_n338 = $time;
      err_n338 = err_n338 + 1;
      bad = 1;
    end
    if (n395_ref !== (n395_ref ^ n395_dut ^ n395_ref)) begin
      if (err_n395 == 0) et_n395 = $time;
      err_n395 = err_n395 + 1;
      bad = 1;
    end
    if (n087_ref !== (n087_ref ^ n087_dut ^ n087_ref)) begin
      if (err_n087 == 0) et_n087 = $time;
      err_n087 = err_n087 + 1;
      bad = 1;
    end
    if (n447_ref !== (n447_ref ^ n447_dut ^ n447_ref)) begin
      if (err_n447 == 0) et_n447 = $time;
      err_n447 = err_n447 + 1;
      bad = 1;
    end
    if (n386_ref !== (n386_ref ^ n386_dut ^ n386_ref)) begin
      if (err_n386 == 0) et_n386 = $time;
      err_n386 = err_n386 + 1;
      bad = 1;
    end
    if (n463_ref !== (n463_ref ^ n463_dut ^ n463_ref)) begin
      if (err_n463 == 0) et_n463 = $time;
      err_n463 = err_n463 + 1;
      bad = 1;
    end
    if (n001_ref !== (n001_ref ^ n001_dut ^ n001_ref)) begin
      if (err_n001 == 0) et_n001 = $time;
      err_n001 = err_n001 + 1;
      bad = 1;
    end
    if (n899_ref !== (n899_ref ^ n899_dut ^ n899_ref)) begin
      if (err_n899 == 0) et_n899 = $time;
      err_n899 = err_n899 + 1;
      bad = 1;
    end
    if (n403_ref !== (n403_ref ^ n403_dut ^ n403_ref)) begin
      if (err_n403 == 0) et_n403 = $time;
      err_n403 = err_n403 + 1;
      bad = 1;
    end
    if (n799_ref !== (n799_ref ^ n799_dut ^ n799_ref)) begin
      if (err_n799 == 0) et_n799 = $time;
      err_n799 = err_n799 + 1;
      bad = 1;
    end
    if (n429_ref !== (n429_ref ^ n429_dut ^ n429_ref)) begin
      if (err_n429 == 0) et_n429 = $time;
      err_n429 = err_n429 + 1;
      bad = 1;
    end
    if (n249_ref !== (n249_ref ^ n249_dut ^ n249_ref)) begin
      if (err_n249 == 0) et_n249 = $time;
      err_n249 = err_n249 + 1;
      bad = 1;
    end
    if (n010_ref !== (n010_ref ^ n010_dut ^ n010_ref)) begin
      if (err_n010 == 0) et_n010 = $time;
      err_n010 = err_n010 + 1;
      bad = 1;
    end
    if (n108_ref !== (n108_ref ^ n108_dut ^ n108_ref)) begin
      if (err_n108 == 0) et_n108 = $time;
      err_n108 = err_n108 + 1;
      bad = 1;
    end
    if (n703_ref !== (n703_ref ^ n703_dut ^ n703_ref)) begin
      if (err_n703 == 0) et_n703 = $time;
      err_n703 = err_n703 + 1;
      bad = 1;
    end
    if (n592_ref !== (n592_ref ^ n592_dut ^ n592_ref)) begin
      if (err_n592 == 0) et_n592 = $time;
      err_n592 = err_n592 + 1;
      bad = 1;
    end
    if (n255_ref !== (n255_ref ^ n255_dut ^ n255_ref)) begin
      if (err_n255 == 0) et_n255 = $time;
      err_n255 = err_n255 + 1;
      bad = 1;
    end
    if (n173_ref !== (n173_ref ^ n173_dut ^ n173_ref)) begin
      if (err_n173 == 0) et_n173 = $time;
      err_n173 = err_n173 + 1;
      bad = 1;
    end
    if (n849_ref !== (n849_ref ^ n849_dut ^ n849_ref)) begin
      if (err_n849 == 0) et_n849 = $time;
      err_n849 = err_n849 + 1;
      bad = 1;
    end
    if (n358_ref !== (n358_ref ^ n358_dut ^ n358_ref)) begin
      if (err_n358 == 0) et_n358 = $time;
      err_n358 = err_n358 + 1;
      bad = 1;
    end
    if (n098_ref !== (n098_ref ^ n098_dut ^ n098_ref)) begin
      if (err_n098 == 0) et_n098 = $time;
      err_n098 = err_n098 + 1;
      bad = 1;
    end
    if (n965_ref !== (n965_ref ^ n965_dut ^ n965_ref)) begin
      if (err_n965 == 0) et_n965 = $time;
      err_n965 = err_n965 + 1;
      bad = 1;
    end
    if (n361_ref !== (n361_ref ^ n361_dut ^ n361_ref)) begin
      if (err_n361 == 0) et_n361 = $time;
      err_n361 = err_n361 + 1;
      bad = 1;
    end
    if (n507_ref !== (n507_ref ^ n507_dut ^ n507_ref)) begin
      if (err_n507 == 0) et_n507 = $time;
      err_n507 = err_n507 + 1;
      bad = 1;
    end
    if (n193_ref !== (n193_ref ^ n193_dut ^ n193_ref)) begin
      if (err_n193 == 0) et_n193 = $time;
      err_n193 = err_n193 + 1;
      bad = 1;
    end
    if (n372_ref !== (n372_ref ^ n372_dut ^ n372_ref)) begin
      if (err_n372 == 0) et_n372 = $time;
      err_n372 = err_n372 + 1;
      bad = 1;
    end
    if (n315_ref !== (n315_ref ^ n315_dut ^ n315_ref)) begin
      if (err_n315 == 0) et_n315 = $time;
      err_n315 = err_n315 + 1;
      bad = 1;
    end
    if (n921_ref !== (n921_ref ^ n921_dut ^ n921_ref)) begin
      if (err_n921 == 0) et_n921 = $time;
      err_n921 = err_n921 + 1;
      bad = 1;
    end
    if (n132_ref !== (n132_ref ^ n132_dut ^ n132_ref)) begin
      if (err_n132 == 0) et_n132 = $time;
      err_n132 = err_n132 + 1;
      bad = 1;
    end
    if (n065_ref !== (n065_ref ^ n065_dut ^ n065_ref)) begin
      if (err_n065 == 0) et_n065 = $time;
      err_n065 = err_n065 + 1;
      bad = 1;
    end
    if (n170_ref !== (n170_ref ^ n170_dut ^ n170_ref)) begin
      if (err_n170 == 0) et_n170 = $time;
      err_n170 = err_n170 + 1;
      bad = 1;
    end
    if (n519_ref !== (n519_ref ^ n519_dut ^ n519_ref)) begin
      if (err_n519 == 0) et_n519 = $time;
      err_n519 = err_n519 + 1;
      bad = 1;
    end
    if (n229_ref !== (n229_ref ^ n229_dut ^ n229_ref)) begin
      if (err_n229 == 0) et_n229 = $time;
      err_n229 = err_n229 + 1;
      bad = 1;
    end
    if (n942_ref !== (n942_ref ^ n942_dut ^ n942_ref)) begin
      if (err_n942 == 0) et_n942 = $time;
      err_n942 = err_n942 + 1;
      bad = 1;
    end
    if (n886_ref !== (n886_ref ^ n886_dut ^ n886_ref)) begin
      if (err_n886 == 0) et_n886 = $time;
      err_n886 = err_n886 + 1;
      bad = 1;
    end
    if (n275_ref !== (n275_ref ^ n275_dut ^ n275_ref)) begin
      if (err_n275 == 0) et_n275 = $time;
      err_n275 = err_n275 + 1;
      bad = 1;
    end
    if (n990_ref !== (n990_ref ^ n990_dut ^ n990_ref)) begin
      if (err_n990 == 0) et_n990 = $time;
      err_n990 = err_n990 + 1;
      bad = 1;
    end
    if (n038_ref !== (n038_ref ^ n038_dut ^ n038_ref)) begin
      if (err_n038 == 0) et_n038 = $time;
      err_n038 = err_n038 + 1;
      bad = 1;
    end
    if (n893_ref !== (n893_ref ^ n893_dut ^ n893_ref)) begin
      if (err_n893 == 0) et_n893 = $time;
      err_n893 = err_n893 + 1;
      bad = 1;
    end
    if (n401_ref !== (n401_ref ^ n401_dut ^ n401_ref)) begin
      if (err_n401 == 0) et_n401 = $time;
      err_n401 = err_n401 + 1;
      bad = 1;
    end
    if (n070_ref !== (n070_ref ^ n070_dut ^ n070_ref)) begin
      if (err_n070 == 0) et_n070 = $time;
      err_n070 = err_n070 + 1;
      bad = 1;
    end
    if (n842_ref !== (n842_ref ^ n842_dut ^ n842_ref)) begin
      if (err_n842 == 0) et_n842 = $time;
      err_n842 = err_n842 + 1;
      bad = 1;
    end
    if (n660_ref !== (n660_ref ^ n660_dut ^ n660_ref)) begin
      if (err_n660 == 0) et_n660 = $time;
      err_n660 = err_n660 + 1;
      bad = 1;
    end
    if (n925_ref !== (n925_ref ^ n925_dut ^ n925_ref)) begin
      if (err_n925 == 0) et_n925 = $time;
      err_n925 = err_n925 + 1;
      bad = 1;
    end
    if (n438_ref !== (n438_ref ^ n438_dut ^ n438_ref)) begin
      if (err_n438 == 0) et_n438 = $time;
      err_n438 = err_n438 + 1;
      bad = 1;
    end
    if (n685_ref !== (n685_ref ^ n685_dut ^ n685_ref)) begin
      if (err_n685 == 0) et_n685 = $time;
      err_n685 = err_n685 + 1;
      bad = 1;
    end
    if (n680_ref !== (n680_ref ^ n680_dut ^ n680_ref)) begin
      if (err_n680 == 0) et_n680 = $time;
      err_n680 = err_n680 + 1;
      bad = 1;
    end
    if (n160_ref !== (n160_ref ^ n160_dut ^ n160_ref)) begin
      if (err_n160 == 0) et_n160 = $time;
      err_n160 = err_n160 + 1;
      bad = 1;
    end
    if (n861_ref !== (n861_ref ^ n861_dut ^ n861_ref)) begin
      if (err_n861 == 0) et_n861 = $time;
      err_n861 = err_n861 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n120) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n120", err_n120, et_n120);
    if (err_n814) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n814", err_n814, et_n814);
    if (err_n652) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n652", err_n652, et_n652);
    if (err_n423) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n423", err_n423, et_n423);
    if (err_n143) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n143", err_n143, et_n143);
    if (err_n407) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n407", err_n407, et_n407);
    if (err_n338) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n338", err_n338, et_n338);
    if (err_n395) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n395", err_n395, et_n395);
    if (err_n087) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n087", err_n087, et_n087);
    if (err_n447) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n447", err_n447, et_n447);
    if (err_n386) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n386", err_n386, et_n386);
    if (err_n463) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n463", err_n463, et_n463);
    if (err_n001) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n001", err_n001, et_n001);
    if (err_n899) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n899", err_n899, et_n899);
    if (err_n403) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n403", err_n403, et_n403);
    if (err_n799) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n799", err_n799, et_n799);
    if (err_n429) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n429", err_n429, et_n429);
    if (err_n249) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n249", err_n249, et_n249);
    if (err_n010) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n010", err_n010, et_n010);
    if (err_n108) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n108", err_n108, et_n108);
    if (err_n703) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n703", err_n703, et_n703);
    if (err_n592) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n592", err_n592, et_n592);
    if (err_n255) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n255", err_n255, et_n255);
    if (err_n173) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n173", err_n173, et_n173);
    if (err_n849) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n849", err_n849, et_n849);
    if (err_n358) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n358", err_n358, et_n358);
    if (err_n098) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n098", err_n098, et_n098);
    if (err_n965) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n965", err_n965, et_n965);
    if (err_n361) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n361", err_n361, et_n361);
    if (err_n507) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n507", err_n507, et_n507);
    if (err_n193) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n193", err_n193, et_n193);
    if (err_n372) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n372", err_n372, et_n372);
    if (err_n315) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n315", err_n315, et_n315);
    if (err_n921) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n921", err_n921, et_n921);
    if (err_n132) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n132", err_n132, et_n132);
    if (err_n065) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n065", err_n065, et_n065);
    if (err_n170) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n170", err_n170, et_n170);
    if (err_n519) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n519", err_n519, et_n519);
    if (err_n229) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n229", err_n229, et_n229);
    if (err_n942) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n942", err_n942, et_n942);
    if (err_n886) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n886", err_n886, et_n886);
    if (err_n275) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n275", err_n275, et_n275);
    if (err_n990) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n990", err_n990, et_n990);
    if (err_n038) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n038", err_n038, et_n038);
    if (err_n893) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n893", err_n893, et_n893);
    if (err_n401) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n401", err_n401, et_n401);
    if (err_n070) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n070", err_n070, et_n070);
    if (err_n842) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n842", err_n842, et_n842);
    if (err_n660) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n660", err_n660, et_n660);
    if (err_n925) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n925", err_n925, et_n925);
    if (err_n438) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n438", err_n438, et_n438);
    if (err_n685) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n685", err_n685, et_n685);
    if (err_n680) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n680", err_n680, et_n680);
    if (err_n160) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n160", err_n160, et_n160);
    if (err_n861) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n861", err_n861, et_n861);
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
