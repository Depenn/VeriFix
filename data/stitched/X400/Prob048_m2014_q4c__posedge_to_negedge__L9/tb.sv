`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n673;
  reg n663;
  reg n023;
  reg [3:0] n470;
  reg [2:0] n137;
  reg [15:0] n502;
  reg [31:0] n763;
  reg [99:0] n165;
  reg n723;
  reg n006;
  reg n493;
  reg n382;
  reg n171;
  reg [3:0] n515;
  reg n662;
  reg n076;
  reg [15:0] n996;
  reg [15:0] n236;
  reg n180;
  reg [3:0] n308;
  reg [99:0] n979;
  reg [15:0] n173;
  reg n654;
  reg n012;
  reg [3:0] n758;
  reg [255:0] n332;
  reg n268;
  reg n079;
  reg n205;
  reg n210;
  reg n897;
  reg n213;
  reg [3:0] n732;
  reg [15:0] n306;
  reg n136;
  reg [7:0] n998;
  reg n827;
  reg n163;
  reg n770;
  reg [1:0] n316;
  reg [15:0] n421;
  reg n614;
  reg n423;
  reg n566;
  reg n202;
  reg [7:0] n155;
  reg [99:0] n260;
  reg [15:0] n462;
  reg n232;
  reg n591;
  reg n184;
  reg n846;
  reg n527;
  reg [15:0] n558;
  reg [5:0] n455;
  reg [2:0] n262;
  reg [3:0] n312;
  reg [511:0] n947;
  reg n943;
  reg [15:0] n167;
  reg [15:0] n682;
  reg n737;
  reg n529;
  reg n862;
  wire [3:0] n240_ref;
  wire [3:0] n240_dut;
  wire n667_ref;
  wire n667_dut;
  wire n448_ref;
  wire n448_dut;
  wire n067_ref;
  wire n067_dut;
  wire n191_ref;
  wire n191_dut;
  wire [15:0] n287_ref;
  wire [15:0] n287_dut;
  wire [511:0] n553_ref;
  wire [511:0] n553_dut;
  wire [7:0] n704_ref;
  wire [7:0] n704_dut;
  wire n003_ref;
  wire n003_dut;
  wire n783_ref;
  wire n783_dut;
  wire n195_ref;
  wire n195_dut;
  wire n400_ref;
  wire n400_dut;
  wire n905_ref;
  wire n905_dut;
  wire n735_ref;
  wire n735_dut;
  wire [3:0] n415_ref;
  wire [3:0] n415_dut;
  wire n645_ref;
  wire n645_dut;
  wire n706_ref;
  wire n706_dut;
  wire [7:0] n013_ref;
  wire [7:0] n013_dut;
  wire [3:0] n070_ref;
  wire [3:0] n070_dut;
  wire n847_ref;
  wire n847_dut;
  wire n578_ref;
  wire n578_dut;
  wire n131_ref;
  wire n131_dut;
  wire [99:0] n280_ref;
  wire [99:0] n280_dut;
  wire n450_ref;
  wire n450_dut;
  wire n499_ref;
  wire n499_dut;
  wire n250_ref;
  wire n250_dut;
  wire n589_ref;
  wire n589_dut;
  wire n294_ref;
  wire n294_dut;
  wire n148_ref;
  wire n148_dut;
  wire [99:0] n244_ref;
  wire [99:0] n244_dut;
  wire n806_ref;
  wire n806_dut;
  wire n812_ref;
  wire n812_dut;
  wire n399_ref;
  wire n399_dut;
  wire n744_ref;
  wire n744_dut;
  wire n824_ref;
  wire n824_dut;
  wire n870_ref;
  wire n870_dut;
  wire [3:0] n878_ref;
  wire [3:0] n878_dut;
  wire n544_ref;
  wire n544_dut;
  wire [15:0] n565_ref;
  wire [15:0] n565_dut;
  wire n652_ref;
  wire n652_dut;
  wire [31:0] n394_ref;
  wire [31:0] n394_dut;
  wire [7:0] n657_ref;
  wire [7:0] n657_dut;
  wire n813_ref;
  wire n813_dut;
  wire [31:0] n485_ref;
  wire [31:0] n485_dut;
  wire n863_ref;
  wire n863_dut;
  wire n409_ref;
  wire n409_dut;
  wire n807_ref;
  wire n807_dut;
  wire n018_ref;
  wire n018_dut;
  wire n967_ref;
  wire n967_dut;
  wire n983_ref;
  wire n983_dut;
  wire n314_ref;
  wire n314_dut;
  wire n798_ref;
  wire n798_dut;
  wire [3:0] n705_ref;
  wire [3:0] n705_dut;
  wire [7:0] n669_ref;
  wire [7:0] n669_dut;
  wire n570_ref;
  wire n570_dut;
  wire n671_ref;
  wire n671_dut;

  RefModule good1 (.clk(clk), .n673(n673), .n663(n663), .n023(n023), .n470(n470), .n137(n137), .n502(n502), .n763(n763), .n165(n165), .n723(n723), .n006(n006), .n493(n493), .n382(n382), .n171(n171), .n515(n515), .n662(n662), .n076(n076), .n996(n996), .n236(n236), .n180(n180), .n308(n308), .n979(n979), .n173(n173), .n654(n654), .n012(n012), .n758(n758), .n332(n332), .n268(n268), .n079(n079), .n205(n205), .n210(n210), .n897(n897), .n213(n213), .n732(n732), .n306(n306), .n136(n136), .n998(n998), .n827(n827), .n163(n163), .n770(n770), .n316(n316), .n421(n421), .n614(n614), .n423(n423), .n566(n566), .n202(n202), .n155(n155), .n260(n260), .n462(n462), .n232(n232), .n591(n591), .n184(n184), .n846(n846), .n527(n527), .n558(n558), .n455(n455), .n262(n262), .n312(n312), .n947(n947), .n943(n943), .n167(n167), .n682(n682), .n737(n737), .n529(n529), .n862(n862), .n240(n240_ref), .n667(n667_ref), .n448(n448_ref), .n067(n067_ref), .n191(n191_ref), .n287(n287_ref), .n553(n553_ref), .n704(n704_ref), .n003(n003_ref), .n783(n783_ref), .n195(n195_ref), .n400(n400_ref), .n905(n905_ref), .n735(n735_ref), .n415(n415_ref), .n645(n645_ref), .n706(n706_ref), .n013(n013_ref), .n070(n070_ref), .n847(n847_ref), .n578(n578_ref), .n131(n131_ref), .n280(n280_ref), .n450(n450_ref), .n499(n499_ref), .n250(n250_ref), .n589(n589_ref), .n294(n294_ref), .n148(n148_ref), .n244(n244_ref), .n806(n806_ref), .n812(n812_ref), .n399(n399_ref), .n744(n744_ref), .n824(n824_ref), .n870(n870_ref), .n878(n878_ref), .n544(n544_ref), .n565(n565_ref), .n652(n652_ref), .n394(n394_ref), .n657(n657_ref), .n813(n813_ref), .n485(n485_ref), .n863(n863_ref), .n409(n409_ref), .n807(n807_ref), .n018(n018_ref), .n967(n967_ref), .n983(n983_ref), .n314(n314_ref), .n798(n798_ref), .n705(n705_ref), .n669(n669_ref), .n570(n570_ref), .n671(n671_ref));
  TopModule top_module1 (.clk(clk), .n673(n673), .n663(n663), .n023(n023), .n470(n470), .n137(n137), .n502(n502), .n763(n763), .n165(n165), .n723(n723), .n006(n006), .n493(n493), .n382(n382), .n171(n171), .n515(n515), .n662(n662), .n076(n076), .n996(n996), .n236(n236), .n180(n180), .n308(n308), .n979(n979), .n173(n173), .n654(n654), .n012(n012), .n758(n758), .n332(n332), .n268(n268), .n079(n079), .n205(n205), .n210(n210), .n897(n897), .n213(n213), .n732(n732), .n306(n306), .n136(n136), .n998(n998), .n827(n827), .n163(n163), .n770(n770), .n316(n316), .n421(n421), .n614(n614), .n423(n423), .n566(n566), .n202(n202), .n155(n155), .n260(n260), .n462(n462), .n232(n232), .n591(n591), .n184(n184), .n846(n846), .n527(n527), .n558(n558), .n455(n455), .n262(n262), .n312(n312), .n947(n947), .n943(n943), .n167(n167), .n682(n682), .n737(n737), .n529(n529), .n862(n862), .n240(n240_dut), .n667(n667_dut), .n448(n448_dut), .n067(n067_dut), .n191(n191_dut), .n287(n287_dut), .n553(n553_dut), .n704(n704_dut), .n003(n003_dut), .n783(n783_dut), .n195(n195_dut), .n400(n400_dut), .n905(n905_dut), .n735(n735_dut), .n415(n415_dut), .n645(n645_dut), .n706(n706_dut), .n013(n013_dut), .n070(n070_dut), .n847(n847_dut), .n578(n578_dut), .n131(n131_dut), .n280(n280_dut), .n450(n450_dut), .n499(n499_dut), .n250(n250_dut), .n589(n589_dut), .n294(n294_dut), .n148(n148_dut), .n244(n244_dut), .n806(n806_dut), .n812(n812_dut), .n399(n399_dut), .n744(n744_dut), .n824(n824_dut), .n870(n870_dut), .n878(n878_dut), .n544(n544_dut), .n565(n565_dut), .n652(n652_dut), .n394(n394_dut), .n657(n657_dut), .n813(n813_dut), .n485(n485_dut), .n863(n863_dut), .n409(n409_dut), .n807(n807_dut), .n018(n018_dut), .n967(n967_dut), .n983(n983_dut), .n314(n314_dut), .n798(n798_dut), .n705(n705_dut), .n669(n669_dut), .n570(n570_dut), .n671(n671_dut));

  initial begin
    n673 = $random(sd);
    n663 = 1'b1;
    n023 = 1'b1;
    n470 = $random(sd);
    n137 = $random(sd);
    n502 = $random(sd);
    n763 = $random(sd);
    n165 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n723 = $random(sd);
    n006 = $random(sd);
    n493 = $random(sd);
    n382 = $random(sd);
    n171 = $random(sd);
    n515 = $random(sd);
    n662 = 1'b1;
    n076 = $random(sd);
    n996 = $random(sd);
    n236 = $random(sd);
    n180 = $random(sd);
    n308 = $random(sd);
    n979 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n173 = $random(sd);
    n654 = $random(sd);
    n012 = $random(sd);
    n758 = $random(sd);
    n332 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n268 = $random(sd);
    n079 = $random(sd);
    n205 = 1'b1;
    n210 = $random(sd);
    n897 = $random(sd);
    n213 = $random(sd);
    n732 = $random(sd);
    n306 = $random(sd);
    n136 = 1'b1;
    n998 = $random(sd);
    n827 = 1'b1;
    n163 = $random(sd);
    n770 = 1'b1;
    n316 = $random(sd);
    n421 = $random(sd);
    n614 = $random(sd);
    n423 = $random(sd);
    n566 = $random(sd);
    n202 = $random(sd);
    n155 = $random(sd);
    n260 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n462 = $random(sd);
    n232 = $random(sd);
    n591 = $random(sd);
    n184 = 1'b1;
    n846 = $random(sd);
    n527 = $random(sd);
    n558 = $random(sd);
    n455 = $random(sd);
    n262 = $random(sd);
    n312 = $random(sd);
    n947 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n943 = $random(sd);
    n167 = $random(sd);
    n682 = $random(sd);
    n737 = 1'b1;
    n529 = $random(sd);
    n862 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n673 <= $random(sd);
      n663 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n023 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n470 <= $random(sd);
      n137 <= $random(sd);
      n502 <= $random(sd);
      n763 <= $random(sd);
      n165 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n723 <= $random(sd);
      n006 <= $random(sd);
      n493 <= $random(sd);
      n382 <= $random(sd);
      n171 <= $random(sd);
      n515 <= $random(sd);
      n662 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n076 <= $random(sd);
      n996 <= $random(sd);
      n236 <= $random(sd);
      n180 <= $random(sd);
      n308 <= $random(sd);
      n979 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n173 <= $random(sd);
      n654 <= $random(sd);
      n012 <= $random(sd);
      n758 <= $random(sd);
      n332 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n268 <= $random(sd);
      n079 <= $random(sd);
      n205 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n210 <= $random(sd);
      n897 <= $random(sd);
      n213 <= $random(sd);
      n732 <= $random(sd);
      n306 <= $random(sd);
      n136 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n998 <= $random(sd);
      n827 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n163 <= $random(sd);
      n770 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n316 <= $random(sd);
      n421 <= $random(sd);
      n614 <= $random(sd);
      n423 <= $random(sd);
      n566 <= $random(sd);
      n202 <= $random(sd);
      n155 <= $random(sd);
      n260 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n462 <= $random(sd);
      n232 <= $random(sd);
      n591 <= $random(sd);
      n184 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n846 <= $random(sd);
      n527 <= $random(sd);
      n558 <= $random(sd);
      n455 <= $random(sd);
      n262 <= $random(sd);
      n312 <= $random(sd);
      n947 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n943 <= $random(sd);
      n167 <= $random(sd);
      n682 <= $random(sd);
      n737 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n529 <= $random(sd);
      n862 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n240 = 0, et_n240 = 0;
  integer err_n667 = 0, et_n667 = 0;
  integer err_n448 = 0, et_n448 = 0;
  integer err_n067 = 0, et_n067 = 0;
  integer err_n191 = 0, et_n191 = 0;
  integer err_n287 = 0, et_n287 = 0;
  integer err_n553 = 0, et_n553 = 0;
  integer err_n704 = 0, et_n704 = 0;
  integer err_n003 = 0, et_n003 = 0;
  integer err_n783 = 0, et_n783 = 0;
  integer err_n195 = 0, et_n195 = 0;
  integer err_n400 = 0, et_n400 = 0;
  integer err_n905 = 0, et_n905 = 0;
  integer err_n735 = 0, et_n735 = 0;
  integer err_n415 = 0, et_n415 = 0;
  integer err_n645 = 0, et_n645 = 0;
  integer err_n706 = 0, et_n706 = 0;
  integer err_n013 = 0, et_n013 = 0;
  integer err_n070 = 0, et_n070 = 0;
  integer err_n847 = 0, et_n847 = 0;
  integer err_n578 = 0, et_n578 = 0;
  integer err_n131 = 0, et_n131 = 0;
  integer err_n280 = 0, et_n280 = 0;
  integer err_n450 = 0, et_n450 = 0;
  integer err_n499 = 0, et_n499 = 0;
  integer err_n250 = 0, et_n250 = 0;
  integer err_n589 = 0, et_n589 = 0;
  integer err_n294 = 0, et_n294 = 0;
  integer err_n148 = 0, et_n148 = 0;
  integer err_n244 = 0, et_n244 = 0;
  integer err_n806 = 0, et_n806 = 0;
  integer err_n812 = 0, et_n812 = 0;
  integer err_n399 = 0, et_n399 = 0;
  integer err_n744 = 0, et_n744 = 0;
  integer err_n824 = 0, et_n824 = 0;
  integer err_n870 = 0, et_n870 = 0;
  integer err_n878 = 0, et_n878 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n565 = 0, et_n565 = 0;
  integer err_n652 = 0, et_n652 = 0;
  integer err_n394 = 0, et_n394 = 0;
  integer err_n657 = 0, et_n657 = 0;
  integer err_n813 = 0, et_n813 = 0;
  integer err_n485 = 0, et_n485 = 0;
  integer err_n863 = 0, et_n863 = 0;
  integer err_n409 = 0, et_n409 = 0;
  integer err_n807 = 0, et_n807 = 0;
  integer err_n018 = 0, et_n018 = 0;
  integer err_n967 = 0, et_n967 = 0;
  integer err_n983 = 0, et_n983 = 0;
  integer err_n314 = 0, et_n314 = 0;
  integer err_n798 = 0, et_n798 = 0;
  integer err_n705 = 0, et_n705 = 0;
  integer err_n669 = 0, et_n669 = 0;
  integer err_n570 = 0, et_n570 = 0;
  integer err_n671 = 0, et_n671 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n240_ref !== (n240_ref ^ n240_dut ^ n240_ref)) begin
      if (err_n240 == 0) et_n240 = $time;
      err_n240 = err_n240 + 1;
      bad = 1;
    end
    if (n667_ref !== (n667_ref ^ n667_dut ^ n667_ref)) begin
      if (err_n667 == 0) et_n667 = $time;
      err_n667 = err_n667 + 1;
      bad = 1;
    end
    if (n448_ref !== (n448_ref ^ n448_dut ^ n448_ref)) begin
      if (err_n448 == 0) et_n448 = $time;
      err_n448 = err_n448 + 1;
      bad = 1;
    end
    if (n067_ref !== (n067_ref ^ n067_dut ^ n067_ref)) begin
      if (err_n067 == 0) et_n067 = $time;
      err_n067 = err_n067 + 1;
      bad = 1;
    end
    if (n191_ref !== (n191_ref ^ n191_dut ^ n191_ref)) begin
      if (err_n191 == 0) et_n191 = $time;
      err_n191 = err_n191 + 1;
      bad = 1;
    end
    if (n287_ref !== (n287_ref ^ n287_dut ^ n287_ref)) begin
      if (err_n287 == 0) et_n287 = $time;
      err_n287 = err_n287 + 1;
      bad = 1;
    end
    if (n553_ref !== (n553_ref ^ n553_dut ^ n553_ref)) begin
      if (err_n553 == 0) et_n553 = $time;
      err_n553 = err_n553 + 1;
      bad = 1;
    end
    if (n704_ref !== (n704_ref ^ n704_dut ^ n704_ref)) begin
      if (err_n704 == 0) et_n704 = $time;
      err_n704 = err_n704 + 1;
      bad = 1;
    end
    if (n003_ref !== (n003_ref ^ n003_dut ^ n003_ref)) begin
      if (err_n003 == 0) et_n003 = $time;
      err_n003 = err_n003 + 1;
      bad = 1;
    end
    if (n783_ref !== (n783_ref ^ n783_dut ^ n783_ref)) begin
      if (err_n783 == 0) et_n783 = $time;
      err_n783 = err_n783 + 1;
      bad = 1;
    end
    if (n195_ref !== (n195_ref ^ n195_dut ^ n195_ref)) begin
      if (err_n195 == 0) et_n195 = $time;
      err_n195 = err_n195 + 1;
      bad = 1;
    end
    if (n400_ref !== (n400_ref ^ n400_dut ^ n400_ref)) begin
      if (err_n400 == 0) et_n400 = $time;
      err_n400 = err_n400 + 1;
      bad = 1;
    end
    if (n905_ref !== (n905_ref ^ n905_dut ^ n905_ref)) begin
      if (err_n905 == 0) et_n905 = $time;
      err_n905 = err_n905 + 1;
      bad = 1;
    end
    if (n735_ref !== (n735_ref ^ n735_dut ^ n735_ref)) begin
      if (err_n735 == 0) et_n735 = $time;
      err_n735 = err_n735 + 1;
      bad = 1;
    end
    if (n415_ref !== (n415_ref ^ n415_dut ^ n415_ref)) begin
      if (err_n415 == 0) et_n415 = $time;
      err_n415 = err_n415 + 1;
      bad = 1;
    end
    if (n645_ref !== (n645_ref ^ n645_dut ^ n645_ref)) begin
      if (err_n645 == 0) et_n645 = $time;
      err_n645 = err_n645 + 1;
      bad = 1;
    end
    if (n706_ref !== (n706_ref ^ n706_dut ^ n706_ref)) begin
      if (err_n706 == 0) et_n706 = $time;
      err_n706 = err_n706 + 1;
      bad = 1;
    end
    if (n013_ref !== (n013_ref ^ n013_dut ^ n013_ref)) begin
      if (err_n013 == 0) et_n013 = $time;
      err_n013 = err_n013 + 1;
      bad = 1;
    end
    if (n070_ref !== (n070_ref ^ n070_dut ^ n070_ref)) begin
      if (err_n070 == 0) et_n070 = $time;
      err_n070 = err_n070 + 1;
      bad = 1;
    end
    if (n847_ref !== (n847_ref ^ n847_dut ^ n847_ref)) begin
      if (err_n847 == 0) et_n847 = $time;
      err_n847 = err_n847 + 1;
      bad = 1;
    end
    if (n578_ref !== (n578_ref ^ n578_dut ^ n578_ref)) begin
      if (err_n578 == 0) et_n578 = $time;
      err_n578 = err_n578 + 1;
      bad = 1;
    end
    if (n131_ref !== (n131_ref ^ n131_dut ^ n131_ref)) begin
      if (err_n131 == 0) et_n131 = $time;
      err_n131 = err_n131 + 1;
      bad = 1;
    end
    if (n280_ref !== (n280_ref ^ n280_dut ^ n280_ref)) begin
      if (err_n280 == 0) et_n280 = $time;
      err_n280 = err_n280 + 1;
      bad = 1;
    end
    if (n450_ref !== (n450_ref ^ n450_dut ^ n450_ref)) begin
      if (err_n450 == 0) et_n450 = $time;
      err_n450 = err_n450 + 1;
      bad = 1;
    end
    if (n499_ref !== (n499_ref ^ n499_dut ^ n499_ref)) begin
      if (err_n499 == 0) et_n499 = $time;
      err_n499 = err_n499 + 1;
      bad = 1;
    end
    if (n250_ref !== (n250_ref ^ n250_dut ^ n250_ref)) begin
      if (err_n250 == 0) et_n250 = $time;
      err_n250 = err_n250 + 1;
      bad = 1;
    end
    if (n589_ref !== (n589_ref ^ n589_dut ^ n589_ref)) begin
      if (err_n589 == 0) et_n589 = $time;
      err_n589 = err_n589 + 1;
      bad = 1;
    end
    if (n294_ref !== (n294_ref ^ n294_dut ^ n294_ref)) begin
      if (err_n294 == 0) et_n294 = $time;
      err_n294 = err_n294 + 1;
      bad = 1;
    end
    if (n148_ref !== (n148_ref ^ n148_dut ^ n148_ref)) begin
      if (err_n148 == 0) et_n148 = $time;
      err_n148 = err_n148 + 1;
      bad = 1;
    end
    if (n244_ref !== (n244_ref ^ n244_dut ^ n244_ref)) begin
      if (err_n244 == 0) et_n244 = $time;
      err_n244 = err_n244 + 1;
      bad = 1;
    end
    if (n806_ref !== (n806_ref ^ n806_dut ^ n806_ref)) begin
      if (err_n806 == 0) et_n806 = $time;
      err_n806 = err_n806 + 1;
      bad = 1;
    end
    if (n812_ref !== (n812_ref ^ n812_dut ^ n812_ref)) begin
      if (err_n812 == 0) et_n812 = $time;
      err_n812 = err_n812 + 1;
      bad = 1;
    end
    if (n399_ref !== (n399_ref ^ n399_dut ^ n399_ref)) begin
      if (err_n399 == 0) et_n399 = $time;
      err_n399 = err_n399 + 1;
      bad = 1;
    end
    if (n744_ref !== (n744_ref ^ n744_dut ^ n744_ref)) begin
      if (err_n744 == 0) et_n744 = $time;
      err_n744 = err_n744 + 1;
      bad = 1;
    end
    if (n824_ref !== (n824_ref ^ n824_dut ^ n824_ref)) begin
      if (err_n824 == 0) et_n824 = $time;
      err_n824 = err_n824 + 1;
      bad = 1;
    end
    if (n870_ref !== (n870_ref ^ n870_dut ^ n870_ref)) begin
      if (err_n870 == 0) et_n870 = $time;
      err_n870 = err_n870 + 1;
      bad = 1;
    end
    if (n878_ref !== (n878_ref ^ n878_dut ^ n878_ref)) begin
      if (err_n878 == 0) et_n878 = $time;
      err_n878 = err_n878 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n565_ref !== (n565_ref ^ n565_dut ^ n565_ref)) begin
      if (err_n565 == 0) et_n565 = $time;
      err_n565 = err_n565 + 1;
      bad = 1;
    end
    if (n652_ref !== (n652_ref ^ n652_dut ^ n652_ref)) begin
      if (err_n652 == 0) et_n652 = $time;
      err_n652 = err_n652 + 1;
      bad = 1;
    end
    if (n394_ref !== (n394_ref ^ n394_dut ^ n394_ref)) begin
      if (err_n394 == 0) et_n394 = $time;
      err_n394 = err_n394 + 1;
      bad = 1;
    end
    if (n657_ref !== (n657_ref ^ n657_dut ^ n657_ref)) begin
      if (err_n657 == 0) et_n657 = $time;
      err_n657 = err_n657 + 1;
      bad = 1;
    end
    if (n813_ref !== (n813_ref ^ n813_dut ^ n813_ref)) begin
      if (err_n813 == 0) et_n813 = $time;
      err_n813 = err_n813 + 1;
      bad = 1;
    end
    if (n485_ref !== (n485_ref ^ n485_dut ^ n485_ref)) begin
      if (err_n485 == 0) et_n485 = $time;
      err_n485 = err_n485 + 1;
      bad = 1;
    end
    if (n863_ref !== (n863_ref ^ n863_dut ^ n863_ref)) begin
      if (err_n863 == 0) et_n863 = $time;
      err_n863 = err_n863 + 1;
      bad = 1;
    end
    if (n409_ref !== (n409_ref ^ n409_dut ^ n409_ref)) begin
      if (err_n409 == 0) et_n409 = $time;
      err_n409 = err_n409 + 1;
      bad = 1;
    end
    if (n807_ref !== (n807_ref ^ n807_dut ^ n807_ref)) begin
      if (err_n807 == 0) et_n807 = $time;
      err_n807 = err_n807 + 1;
      bad = 1;
    end
    if (n018_ref !== (n018_ref ^ n018_dut ^ n018_ref)) begin
      if (err_n018 == 0) et_n018 = $time;
      err_n018 = err_n018 + 1;
      bad = 1;
    end
    if (n967_ref !== (n967_ref ^ n967_dut ^ n967_ref)) begin
      if (err_n967 == 0) et_n967 = $time;
      err_n967 = err_n967 + 1;
      bad = 1;
    end
    if (n983_ref !== (n983_ref ^ n983_dut ^ n983_ref)) begin
      if (err_n983 == 0) et_n983 = $time;
      err_n983 = err_n983 + 1;
      bad = 1;
    end
    if (n314_ref !== (n314_ref ^ n314_dut ^ n314_ref)) begin
      if (err_n314 == 0) et_n314 = $time;
      err_n314 = err_n314 + 1;
      bad = 1;
    end
    if (n798_ref !== (n798_ref ^ n798_dut ^ n798_ref)) begin
      if (err_n798 == 0) et_n798 = $time;
      err_n798 = err_n798 + 1;
      bad = 1;
    end
    if (n705_ref !== (n705_ref ^ n705_dut ^ n705_ref)) begin
      if (err_n705 == 0) et_n705 = $time;
      err_n705 = err_n705 + 1;
      bad = 1;
    end
    if (n669_ref !== (n669_ref ^ n669_dut ^ n669_ref)) begin
      if (err_n669 == 0) et_n669 = $time;
      err_n669 = err_n669 + 1;
      bad = 1;
    end
    if (n570_ref !== (n570_ref ^ n570_dut ^ n570_ref)) begin
      if (err_n570 == 0) et_n570 = $time;
      err_n570 = err_n570 + 1;
      bad = 1;
    end
    if (n671_ref !== (n671_ref ^ n671_dut ^ n671_ref)) begin
      if (err_n671 == 0) et_n671 = $time;
      err_n671 = err_n671 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n240) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n240", err_n240, et_n240);
    if (err_n667) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n667", err_n667, et_n667);
    if (err_n448) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n448", err_n448, et_n448);
    if (err_n067) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n067", err_n067, et_n067);
    if (err_n191) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n191", err_n191, et_n191);
    if (err_n287) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n287", err_n287, et_n287);
    if (err_n553) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n553", err_n553, et_n553);
    if (err_n704) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n704", err_n704, et_n704);
    if (err_n003) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n003", err_n003, et_n003);
    if (err_n783) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n783", err_n783, et_n783);
    if (err_n195) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n195", err_n195, et_n195);
    if (err_n400) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n400", err_n400, et_n400);
    if (err_n905) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n905", err_n905, et_n905);
    if (err_n735) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n735", err_n735, et_n735);
    if (err_n415) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n415", err_n415, et_n415);
    if (err_n645) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n645", err_n645, et_n645);
    if (err_n706) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n706", err_n706, et_n706);
    if (err_n013) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n013", err_n013, et_n013);
    if (err_n070) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n070", err_n070, et_n070);
    if (err_n847) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n847", err_n847, et_n847);
    if (err_n578) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n578", err_n578, et_n578);
    if (err_n131) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n131", err_n131, et_n131);
    if (err_n280) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n280", err_n280, et_n280);
    if (err_n450) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n450", err_n450, et_n450);
    if (err_n499) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n499", err_n499, et_n499);
    if (err_n250) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n250", err_n250, et_n250);
    if (err_n589) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n589", err_n589, et_n589);
    if (err_n294) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n294", err_n294, et_n294);
    if (err_n148) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n148", err_n148, et_n148);
    if (err_n244) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n244", err_n244, et_n244);
    if (err_n806) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n806", err_n806, et_n806);
    if (err_n812) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n812", err_n812, et_n812);
    if (err_n399) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n399", err_n399, et_n399);
    if (err_n744) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n744", err_n744, et_n744);
    if (err_n824) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n824", err_n824, et_n824);
    if (err_n870) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n870", err_n870, et_n870);
    if (err_n878) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n878", err_n878, et_n878);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n565) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n565", err_n565, et_n565);
    if (err_n652) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n652", err_n652, et_n652);
    if (err_n394) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n394", err_n394, et_n394);
    if (err_n657) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n657", err_n657, et_n657);
    if (err_n813) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n813", err_n813, et_n813);
    if (err_n485) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n485", err_n485, et_n485);
    if (err_n863) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n863", err_n863, et_n863);
    if (err_n409) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n409", err_n409, et_n409);
    if (err_n807) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n807", err_n807, et_n807);
    if (err_n018) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n018", err_n018, et_n018);
    if (err_n967) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n967", err_n967, et_n967);
    if (err_n983) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n983", err_n983, et_n983);
    if (err_n314) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n314", err_n314, et_n314);
    if (err_n798) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n798", err_n798, et_n798);
    if (err_n705) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n705", err_n705, et_n705);
    if (err_n669) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n669", err_n669, et_n669);
    if (err_n570) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n570", err_n570, et_n570);
    if (err_n671) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n671", err_n671, et_n671);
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
