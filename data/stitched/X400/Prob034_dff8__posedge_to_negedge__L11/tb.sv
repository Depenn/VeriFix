`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n032;
  reg n035;
  reg n404;
  reg [15:0] n867;
  reg n529;
  reg n542;
  reg [7:0] n785;
  reg n055;
  reg [7:0] n730;
  reg n796;
  reg [99:0] n921;
  reg n327;
  reg [7:0] n114;
  reg n346;
  reg [3:0] n043;
  reg [7:0] n769;
  reg n022;
  reg [3:0] n664;
  reg [31:0] n876;
  reg n703;
  reg [15:0] n225;
  reg n173;
  reg n423;
  reg n583;
  reg n428;
  reg n528;
  reg n686;
  reg n213;
  reg n589;
  reg n947;
  reg n303;
  reg n419;
  reg n011;
  reg n652;
  reg [99:0] n930;
  reg n465;
  reg n614;
  reg n901;
  reg [3:0] n523;
  reg n384;
  reg n845;
  reg [9:0] n418;
  reg n750;
  reg n476;
  reg n717;
  reg n239;
  reg [1:0] n642;
  reg n984;
  reg n405;
  reg n891;
  reg [99:0] n276;
  reg n560;
  reg n923;
  reg n938;
  reg [5:0] n242;
  reg n357;
  reg n293;
  wire n580_ref;
  wire n580_dut;
  wire [15:0] n962_ref;
  wire [15:0] n962_dut;
  wire [1:0] n887_ref;
  wire [1:0] n887_dut;
  wire n086_ref;
  wire n086_dut;
  wire n416_ref;
  wire n416_dut;
  wire n090_ref;
  wire n090_dut;
  wire [7:0] n364_ref;
  wire [7:0] n364_dut;
  wire n464_ref;
  wire n464_dut;
  wire n774_ref;
  wire n774_dut;
  wire [7:0] n792_ref;
  wire [7:0] n792_dut;
  wire n682_ref;
  wire n682_dut;
  wire [31:0] n939_ref;
  wire [31:0] n939_dut;
  wire n810_ref;
  wire n810_dut;
  wire n767_ref;
  wire n767_dut;
  wire n908_ref;
  wire n908_dut;
  wire [3:0] n617_ref;
  wire [3:0] n617_dut;
  wire n518_ref;
  wire n518_dut;
  wire n020_ref;
  wire n020_dut;
  wire n840_ref;
  wire n840_dut;
  wire n064_ref;
  wire n064_dut;
  wire n875_ref;
  wire n875_dut;
  wire n691_ref;
  wire n691_dut;
  wire n044_ref;
  wire n044_dut;
  wire n291_ref;
  wire n291_dut;
  wire [99:0] n612_ref;
  wire [99:0] n612_dut;
  wire n918_ref;
  wire n918_dut;
  wire n899_ref;
  wire n899_dut;
  wire [3:0] n574_ref;
  wire [3:0] n574_dut;
  wire n348_ref;
  wire n348_dut;
  wire n146_ref;
  wire n146_dut;
  wire n934_ref;
  wire n934_dut;
  wire n128_ref;
  wire n128_dut;
  wire n342_ref;
  wire n342_dut;
  wire [31:0] n052_ref;
  wire [31:0] n052_dut;
  wire [7:0] n401_ref;
  wire [7:0] n401_dut;
  wire n337_ref;
  wire n337_dut;
  wire n443_ref;
  wire n443_dut;
  wire n174_ref;
  wire n174_dut;
  wire n228_ref;
  wire n228_dut;
  wire [7:0] n152_ref;
  wire [7:0] n152_dut;
  wire n727_ref;
  wire n727_dut;
  wire n526_ref;
  wire n526_dut;
  wire [3:0] n083_ref;
  wire [3:0] n083_dut;
  wire n130_ref;
  wire n130_dut;
  wire [3:1] n940_ref;
  wire [3:1] n940_dut;
  wire [24:0] n818_ref;
  wire [24:0] n818_dut;
  wire n359_ref;
  wire n359_dut;
  wire n724_ref;
  wire n724_dut;
  wire n633_ref;
  wire n633_dut;
  wire [2:0] n260_ref;
  wire [2:0] n260_dut;
  wire [31:0] n495_ref;
  wire [31:0] n495_dut;
  wire [7:0] n569_ref;
  wire [7:0] n569_dut;
  wire n819_ref;
  wire n819_dut;
  wire n236_ref;
  wire n236_dut;
  wire n544_ref;
  wire n544_dut;
  wire n949_ref;
  wire n949_dut;
  wire [3:0] n169_ref;
  wire [3:0] n169_dut;
  wire n204_ref;
  wire n204_dut;
  wire n207_ref;
  wire n207_dut;
  wire [7:0] n474_ref;
  wire [7:0] n474_dut;

  RefModule good1 (.clk(clk), .n032(n032), .n035(n035), .n404(n404), .n867(n867), .n529(n529), .n542(n542), .n785(n785), .n055(n055), .n730(n730), .n796(n796), .n921(n921), .n327(n327), .n114(n114), .n346(n346), .n043(n043), .n769(n769), .n022(n022), .n664(n664), .n876(n876), .n703(n703), .n225(n225), .n173(n173), .n423(n423), .n583(n583), .n428(n428), .n528(n528), .n686(n686), .n213(n213), .n589(n589), .n947(n947), .n303(n303), .n419(n419), .n011(n011), .n652(n652), .n930(n930), .n465(n465), .n614(n614), .n901(n901), .n523(n523), .n384(n384), .n845(n845), .n418(n418), .n750(n750), .n476(n476), .n717(n717), .n239(n239), .n642(n642), .n984(n984), .n405(n405), .n891(n891), .n276(n276), .n560(n560), .n923(n923), .n938(n938), .n242(n242), .n357(n357), .n293(n293), .n580(n580_ref), .n962(n962_ref), .n887(n887_ref), .n086(n086_ref), .n416(n416_ref), .n090(n090_ref), .n364(n364_ref), .n464(n464_ref), .n774(n774_ref), .n792(n792_ref), .n682(n682_ref), .n939(n939_ref), .n810(n810_ref), .n767(n767_ref), .n908(n908_ref), .n617(n617_ref), .n518(n518_ref), .n020(n020_ref), .n840(n840_ref), .n064(n064_ref), .n875(n875_ref), .n691(n691_ref), .n044(n044_ref), .n291(n291_ref), .n612(n612_ref), .n918(n918_ref), .n899(n899_ref), .n574(n574_ref), .n348(n348_ref), .n146(n146_ref), .n934(n934_ref), .n128(n128_ref), .n342(n342_ref), .n052(n052_ref), .n401(n401_ref), .n337(n337_ref), .n443(n443_ref), .n174(n174_ref), .n228(n228_ref), .n152(n152_ref), .n727(n727_ref), .n526(n526_ref), .n083(n083_ref), .n130(n130_ref), .n940(n940_ref), .n818(n818_ref), .n359(n359_ref), .n724(n724_ref), .n633(n633_ref), .n260(n260_ref), .n495(n495_ref), .n569(n569_ref), .n819(n819_ref), .n236(n236_ref), .n544(n544_ref), .n949(n949_ref), .n169(n169_ref), .n204(n204_ref), .n207(n207_ref), .n474(n474_ref));
  TopModule top_module1 (.clk(clk), .n032(n032), .n035(n035), .n404(n404), .n867(n867), .n529(n529), .n542(n542), .n785(n785), .n055(n055), .n730(n730), .n796(n796), .n921(n921), .n327(n327), .n114(n114), .n346(n346), .n043(n043), .n769(n769), .n022(n022), .n664(n664), .n876(n876), .n703(n703), .n225(n225), .n173(n173), .n423(n423), .n583(n583), .n428(n428), .n528(n528), .n686(n686), .n213(n213), .n589(n589), .n947(n947), .n303(n303), .n419(n419), .n011(n011), .n652(n652), .n930(n930), .n465(n465), .n614(n614), .n901(n901), .n523(n523), .n384(n384), .n845(n845), .n418(n418), .n750(n750), .n476(n476), .n717(n717), .n239(n239), .n642(n642), .n984(n984), .n405(n405), .n891(n891), .n276(n276), .n560(n560), .n923(n923), .n938(n938), .n242(n242), .n357(n357), .n293(n293), .n580(n580_dut), .n962(n962_dut), .n887(n887_dut), .n086(n086_dut), .n416(n416_dut), .n090(n090_dut), .n364(n364_dut), .n464(n464_dut), .n774(n774_dut), .n792(n792_dut), .n682(n682_dut), .n939(n939_dut), .n810(n810_dut), .n767(n767_dut), .n908(n908_dut), .n617(n617_dut), .n518(n518_dut), .n020(n020_dut), .n840(n840_dut), .n064(n064_dut), .n875(n875_dut), .n691(n691_dut), .n044(n044_dut), .n291(n291_dut), .n612(n612_dut), .n918(n918_dut), .n899(n899_dut), .n574(n574_dut), .n348(n348_dut), .n146(n146_dut), .n934(n934_dut), .n128(n128_dut), .n342(n342_dut), .n052(n052_dut), .n401(n401_dut), .n337(n337_dut), .n443(n443_dut), .n174(n174_dut), .n228(n228_dut), .n152(n152_dut), .n727(n727_dut), .n526(n526_dut), .n083(n083_dut), .n130(n130_dut), .n940(n940_dut), .n818(n818_dut), .n359(n359_dut), .n724(n724_dut), .n633(n633_dut), .n260(n260_dut), .n495(n495_dut), .n569(n569_dut), .n819(n819_dut), .n236(n236_dut), .n544(n544_dut), .n949(n949_dut), .n169(n169_dut), .n204(n204_dut), .n207(n207_dut), .n474(n474_dut));

  initial begin
    n032 = $random(sd);
    n035 = $random(sd);
    n404 = $random(sd);
    n867 = $random(sd);
    n529 = $random(sd);
    n542 = 1'b1;
    n785 = $random(sd);
    n055 = 1'b1;
    n730 = $random(sd);
    n796 = $random(sd);
    n921 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n327 = $random(sd);
    n114 = $random(sd);
    n346 = 1'b1;
    n043 = $random(sd);
    n769 = $random(sd);
    n022 = $random(sd);
    n664 = $random(sd);
    n876 = $random(sd);
    n703 = $random(sd);
    n225 = $random(sd);
    n173 = $random(sd);
    n423 = $random(sd);
    n583 = $random(sd);
    n428 = $random(sd);
    n528 = $random(sd);
    n686 = 1'b1;
    n213 = $random(sd);
    n589 = $random(sd);
    n947 = $random(sd);
    n303 = $random(sd);
    n419 = 1'b1;
    n011 = $random(sd);
    n652 = $random(sd);
    n930 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n465 = 1'b1;
    n614 = 1'b1;
    n901 = $random(sd);
    n523 = $random(sd);
    n384 = $random(sd);
    n845 = $random(sd);
    n418 = $random(sd);
    n750 = 1'b1;
    n476 = $random(sd);
    n717 = $random(sd);
    n239 = $random(sd);
    n642 = $random(sd);
    n984 = $random(sd);
    n405 = $random(sd);
    n891 = $random(sd);
    n276 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n560 = 1'b1;
    n923 = $random(sd);
    n938 = $random(sd);
    n242 = $random(sd);
    n357 = 1'b1;
    n293 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n032 <= $random(sd);
      n035 <= $random(sd);
      n404 <= $random(sd);
      n867 <= $random(sd);
      n529 <= $random(sd);
      n542 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n785 <= $random(sd);
      n055 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n730 <= $random(sd);
      n796 <= $random(sd);
      n921 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n327 <= $random(sd);
      n114 <= $random(sd);
      n346 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n043 <= $random(sd);
      n769 <= $random(sd);
      n022 <= $random(sd);
      n664 <= $random(sd);
      n876 <= $random(sd);
      n703 <= $random(sd);
      n225 <= $random(sd);
      n173 <= $random(sd);
      n423 <= $random(sd);
      n583 <= $random(sd);
      n428 <= $random(sd);
      n528 <= $random(sd);
      n686 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n213 <= $random(sd);
      n589 <= $random(sd);
      n947 <= $random(sd);
      n303 <= $random(sd);
      n419 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n011 <= $random(sd);
      n652 <= $random(sd);
      n930 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n465 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n614 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n901 <= $random(sd);
      n523 <= $random(sd);
      n384 <= $random(sd);
      n845 <= $random(sd);
      n418 <= $random(sd);
      n750 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n476 <= $random(sd);
      n717 <= $random(sd);
      n239 <= $random(sd);
      n642 <= $random(sd);
      n984 <= $random(sd);
      n405 <= $random(sd);
      n891 <= $random(sd);
      n276 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n560 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n923 <= $random(sd);
      n938 <= $random(sd);
      n242 <= $random(sd);
      n357 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n293 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n580 = 0, et_n580 = 0;
  integer err_n962 = 0, et_n962 = 0;
  integer err_n887 = 0, et_n887 = 0;
  integer err_n086 = 0, et_n086 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n090 = 0, et_n090 = 0;
  integer err_n364 = 0, et_n364 = 0;
  integer err_n464 = 0, et_n464 = 0;
  integer err_n774 = 0, et_n774 = 0;
  integer err_n792 = 0, et_n792 = 0;
  integer err_n682 = 0, et_n682 = 0;
  integer err_n939 = 0, et_n939 = 0;
  integer err_n810 = 0, et_n810 = 0;
  integer err_n767 = 0, et_n767 = 0;
  integer err_n908 = 0, et_n908 = 0;
  integer err_n617 = 0, et_n617 = 0;
  integer err_n518 = 0, et_n518 = 0;
  integer err_n020 = 0, et_n020 = 0;
  integer err_n840 = 0, et_n840 = 0;
  integer err_n064 = 0, et_n064 = 0;
  integer err_n875 = 0, et_n875 = 0;
  integer err_n691 = 0, et_n691 = 0;
  integer err_n044 = 0, et_n044 = 0;
  integer err_n291 = 0, et_n291 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n918 = 0, et_n918 = 0;
  integer err_n899 = 0, et_n899 = 0;
  integer err_n574 = 0, et_n574 = 0;
  integer err_n348 = 0, et_n348 = 0;
  integer err_n146 = 0, et_n146 = 0;
  integer err_n934 = 0, et_n934 = 0;
  integer err_n128 = 0, et_n128 = 0;
  integer err_n342 = 0, et_n342 = 0;
  integer err_n052 = 0, et_n052 = 0;
  integer err_n401 = 0, et_n401 = 0;
  integer err_n337 = 0, et_n337 = 0;
  integer err_n443 = 0, et_n443 = 0;
  integer err_n174 = 0, et_n174 = 0;
  integer err_n228 = 0, et_n228 = 0;
  integer err_n152 = 0, et_n152 = 0;
  integer err_n727 = 0, et_n727 = 0;
  integer err_n526 = 0, et_n526 = 0;
  integer err_n083 = 0, et_n083 = 0;
  integer err_n130 = 0, et_n130 = 0;
  integer err_n940 = 0, et_n940 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n359 = 0, et_n359 = 0;
  integer err_n724 = 0, et_n724 = 0;
  integer err_n633 = 0, et_n633 = 0;
  integer err_n260 = 0, et_n260 = 0;
  integer err_n495 = 0, et_n495 = 0;
  integer err_n569 = 0, et_n569 = 0;
  integer err_n819 = 0, et_n819 = 0;
  integer err_n236 = 0, et_n236 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n949 = 0, et_n949 = 0;
  integer err_n169 = 0, et_n169 = 0;
  integer err_n204 = 0, et_n204 = 0;
  integer err_n207 = 0, et_n207 = 0;
  integer err_n474 = 0, et_n474 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n580_ref !== (n580_ref ^ n580_dut ^ n580_ref)) begin
      if (err_n580 == 0) et_n580 = $time;
      err_n580 = err_n580 + 1;
      bad = 1;
    end
    if (n962_ref !== (n962_ref ^ n962_dut ^ n962_ref)) begin
      if (err_n962 == 0) et_n962 = $time;
      err_n962 = err_n962 + 1;
      bad = 1;
    end
    if (n887_ref !== (n887_ref ^ n887_dut ^ n887_ref)) begin
      if (err_n887 == 0) et_n887 = $time;
      err_n887 = err_n887 + 1;
      bad = 1;
    end
    if (n086_ref !== (n086_ref ^ n086_dut ^ n086_ref)) begin
      if (err_n086 == 0) et_n086 = $time;
      err_n086 = err_n086 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n090_ref !== (n090_ref ^ n090_dut ^ n090_ref)) begin
      if (err_n090 == 0) et_n090 = $time;
      err_n090 = err_n090 + 1;
      bad = 1;
    end
    if (n364_ref !== (n364_ref ^ n364_dut ^ n364_ref)) begin
      if (err_n364 == 0) et_n364 = $time;
      err_n364 = err_n364 + 1;
      bad = 1;
    end
    if (n464_ref !== (n464_ref ^ n464_dut ^ n464_ref)) begin
      if (err_n464 == 0) et_n464 = $time;
      err_n464 = err_n464 + 1;
      bad = 1;
    end
    if (n774_ref !== (n774_ref ^ n774_dut ^ n774_ref)) begin
      if (err_n774 == 0) et_n774 = $time;
      err_n774 = err_n774 + 1;
      bad = 1;
    end
    if (n792_ref !== (n792_ref ^ n792_dut ^ n792_ref)) begin
      if (err_n792 == 0) et_n792 = $time;
      err_n792 = err_n792 + 1;
      bad = 1;
    end
    if (n682_ref !== (n682_ref ^ n682_dut ^ n682_ref)) begin
      if (err_n682 == 0) et_n682 = $time;
      err_n682 = err_n682 + 1;
      bad = 1;
    end
    if (n939_ref !== (n939_ref ^ n939_dut ^ n939_ref)) begin
      if (err_n939 == 0) et_n939 = $time;
      err_n939 = err_n939 + 1;
      bad = 1;
    end
    if (n810_ref !== (n810_ref ^ n810_dut ^ n810_ref)) begin
      if (err_n810 == 0) et_n810 = $time;
      err_n810 = err_n810 + 1;
      bad = 1;
    end
    if (n767_ref !== (n767_ref ^ n767_dut ^ n767_ref)) begin
      if (err_n767 == 0) et_n767 = $time;
      err_n767 = err_n767 + 1;
      bad = 1;
    end
    if (n908_ref !== (n908_ref ^ n908_dut ^ n908_ref)) begin
      if (err_n908 == 0) et_n908 = $time;
      err_n908 = err_n908 + 1;
      bad = 1;
    end
    if (n617_ref !== (n617_ref ^ n617_dut ^ n617_ref)) begin
      if (err_n617 == 0) et_n617 = $time;
      err_n617 = err_n617 + 1;
      bad = 1;
    end
    if (n518_ref !== (n518_ref ^ n518_dut ^ n518_ref)) begin
      if (err_n518 == 0) et_n518 = $time;
      err_n518 = err_n518 + 1;
      bad = 1;
    end
    if (n020_ref !== (n020_ref ^ n020_dut ^ n020_ref)) begin
      if (err_n020 == 0) et_n020 = $time;
      err_n020 = err_n020 + 1;
      bad = 1;
    end
    if (n840_ref !== (n840_ref ^ n840_dut ^ n840_ref)) begin
      if (err_n840 == 0) et_n840 = $time;
      err_n840 = err_n840 + 1;
      bad = 1;
    end
    if (n064_ref !== (n064_ref ^ n064_dut ^ n064_ref)) begin
      if (err_n064 == 0) et_n064 = $time;
      err_n064 = err_n064 + 1;
      bad = 1;
    end
    if (n875_ref !== (n875_ref ^ n875_dut ^ n875_ref)) begin
      if (err_n875 == 0) et_n875 = $time;
      err_n875 = err_n875 + 1;
      bad = 1;
    end
    if (n691_ref !== (n691_ref ^ n691_dut ^ n691_ref)) begin
      if (err_n691 == 0) et_n691 = $time;
      err_n691 = err_n691 + 1;
      bad = 1;
    end
    if (n044_ref !== (n044_ref ^ n044_dut ^ n044_ref)) begin
      if (err_n044 == 0) et_n044 = $time;
      err_n044 = err_n044 + 1;
      bad = 1;
    end
    if (n291_ref !== (n291_ref ^ n291_dut ^ n291_ref)) begin
      if (err_n291 == 0) et_n291 = $time;
      err_n291 = err_n291 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n918_ref !== (n918_ref ^ n918_dut ^ n918_ref)) begin
      if (err_n918 == 0) et_n918 = $time;
      err_n918 = err_n918 + 1;
      bad = 1;
    end
    if (n899_ref !== (n899_ref ^ n899_dut ^ n899_ref)) begin
      if (err_n899 == 0) et_n899 = $time;
      err_n899 = err_n899 + 1;
      bad = 1;
    end
    if (n574_ref !== (n574_ref ^ n574_dut ^ n574_ref)) begin
      if (err_n574 == 0) et_n574 = $time;
      err_n574 = err_n574 + 1;
      bad = 1;
    end
    if (n348_ref !== (n348_ref ^ n348_dut ^ n348_ref)) begin
      if (err_n348 == 0) et_n348 = $time;
      err_n348 = err_n348 + 1;
      bad = 1;
    end
    if (n146_ref !== (n146_ref ^ n146_dut ^ n146_ref)) begin
      if (err_n146 == 0) et_n146 = $time;
      err_n146 = err_n146 + 1;
      bad = 1;
    end
    if (n934_ref !== (n934_ref ^ n934_dut ^ n934_ref)) begin
      if (err_n934 == 0) et_n934 = $time;
      err_n934 = err_n934 + 1;
      bad = 1;
    end
    if (n128_ref !== (n128_ref ^ n128_dut ^ n128_ref)) begin
      if (err_n128 == 0) et_n128 = $time;
      err_n128 = err_n128 + 1;
      bad = 1;
    end
    if (n342_ref !== (n342_ref ^ n342_dut ^ n342_ref)) begin
      if (err_n342 == 0) et_n342 = $time;
      err_n342 = err_n342 + 1;
      bad = 1;
    end
    if (n052_ref !== (n052_ref ^ n052_dut ^ n052_ref)) begin
      if (err_n052 == 0) et_n052 = $time;
      err_n052 = err_n052 + 1;
      bad = 1;
    end
    if (n401_ref !== (n401_ref ^ n401_dut ^ n401_ref)) begin
      if (err_n401 == 0) et_n401 = $time;
      err_n401 = err_n401 + 1;
      bad = 1;
    end
    if (n337_ref !== (n337_ref ^ n337_dut ^ n337_ref)) begin
      if (err_n337 == 0) et_n337 = $time;
      err_n337 = err_n337 + 1;
      bad = 1;
    end
    if (n443_ref !== (n443_ref ^ n443_dut ^ n443_ref)) begin
      if (err_n443 == 0) et_n443 = $time;
      err_n443 = err_n443 + 1;
      bad = 1;
    end
    if (n174_ref !== (n174_ref ^ n174_dut ^ n174_ref)) begin
      if (err_n174 == 0) et_n174 = $time;
      err_n174 = err_n174 + 1;
      bad = 1;
    end
    if (n228_ref !== (n228_ref ^ n228_dut ^ n228_ref)) begin
      if (err_n228 == 0) et_n228 = $time;
      err_n228 = err_n228 + 1;
      bad = 1;
    end
    if (n152_ref !== (n152_ref ^ n152_dut ^ n152_ref)) begin
      if (err_n152 == 0) et_n152 = $time;
      err_n152 = err_n152 + 1;
      bad = 1;
    end
    if (n727_ref !== (n727_ref ^ n727_dut ^ n727_ref)) begin
      if (err_n727 == 0) et_n727 = $time;
      err_n727 = err_n727 + 1;
      bad = 1;
    end
    if (n526_ref !== (n526_ref ^ n526_dut ^ n526_ref)) begin
      if (err_n526 == 0) et_n526 = $time;
      err_n526 = err_n526 + 1;
      bad = 1;
    end
    if (n083_ref !== (n083_ref ^ n083_dut ^ n083_ref)) begin
      if (err_n083 == 0) et_n083 = $time;
      err_n083 = err_n083 + 1;
      bad = 1;
    end
    if (n130_ref !== (n130_ref ^ n130_dut ^ n130_ref)) begin
      if (err_n130 == 0) et_n130 = $time;
      err_n130 = err_n130 + 1;
      bad = 1;
    end
    if (n940_ref !== (n940_ref ^ n940_dut ^ n940_ref)) begin
      if (err_n940 == 0) et_n940 = $time;
      err_n940 = err_n940 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n359_ref !== (n359_ref ^ n359_dut ^ n359_ref)) begin
      if (err_n359 == 0) et_n359 = $time;
      err_n359 = err_n359 + 1;
      bad = 1;
    end
    if (n724_ref !== (n724_ref ^ n724_dut ^ n724_ref)) begin
      if (err_n724 == 0) et_n724 = $time;
      err_n724 = err_n724 + 1;
      bad = 1;
    end
    if (n633_ref !== (n633_ref ^ n633_dut ^ n633_ref)) begin
      if (err_n633 == 0) et_n633 = $time;
      err_n633 = err_n633 + 1;
      bad = 1;
    end
    if (n260_ref !== (n260_ref ^ n260_dut ^ n260_ref)) begin
      if (err_n260 == 0) et_n260 = $time;
      err_n260 = err_n260 + 1;
      bad = 1;
    end
    if (n495_ref !== (n495_ref ^ n495_dut ^ n495_ref)) begin
      if (err_n495 == 0) et_n495 = $time;
      err_n495 = err_n495 + 1;
      bad = 1;
    end
    if (n569_ref !== (n569_ref ^ n569_dut ^ n569_ref)) begin
      if (err_n569 == 0) et_n569 = $time;
      err_n569 = err_n569 + 1;
      bad = 1;
    end
    if (n819_ref !== (n819_ref ^ n819_dut ^ n819_ref)) begin
      if (err_n819 == 0) et_n819 = $time;
      err_n819 = err_n819 + 1;
      bad = 1;
    end
    if (n236_ref !== (n236_ref ^ n236_dut ^ n236_ref)) begin
      if (err_n236 == 0) et_n236 = $time;
      err_n236 = err_n236 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n949_ref !== (n949_ref ^ n949_dut ^ n949_ref)) begin
      if (err_n949 == 0) et_n949 = $time;
      err_n949 = err_n949 + 1;
      bad = 1;
    end
    if (n169_ref !== (n169_ref ^ n169_dut ^ n169_ref)) begin
      if (err_n169 == 0) et_n169 = $time;
      err_n169 = err_n169 + 1;
      bad = 1;
    end
    if (n204_ref !== (n204_ref ^ n204_dut ^ n204_ref)) begin
      if (err_n204 == 0) et_n204 = $time;
      err_n204 = err_n204 + 1;
      bad = 1;
    end
    if (n207_ref !== (n207_ref ^ n207_dut ^ n207_ref)) begin
      if (err_n207 == 0) et_n207 = $time;
      err_n207 = err_n207 + 1;
      bad = 1;
    end
    if (n474_ref !== (n474_ref ^ n474_dut ^ n474_ref)) begin
      if (err_n474 == 0) et_n474 = $time;
      err_n474 = err_n474 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n580) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n580", err_n580, et_n580);
    if (err_n962) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n962", err_n962, et_n962);
    if (err_n887) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n887", err_n887, et_n887);
    if (err_n086) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n086", err_n086, et_n086);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n090) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n090", err_n090, et_n090);
    if (err_n364) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n364", err_n364, et_n364);
    if (err_n464) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n464", err_n464, et_n464);
    if (err_n774) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n774", err_n774, et_n774);
    if (err_n792) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n792", err_n792, et_n792);
    if (err_n682) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n682", err_n682, et_n682);
    if (err_n939) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n939", err_n939, et_n939);
    if (err_n810) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n810", err_n810, et_n810);
    if (err_n767) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n767", err_n767, et_n767);
    if (err_n908) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n908", err_n908, et_n908);
    if (err_n617) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n617", err_n617, et_n617);
    if (err_n518) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n518", err_n518, et_n518);
    if (err_n020) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n020", err_n020, et_n020);
    if (err_n840) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n840", err_n840, et_n840);
    if (err_n064) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n064", err_n064, et_n064);
    if (err_n875) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n875", err_n875, et_n875);
    if (err_n691) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n691", err_n691, et_n691);
    if (err_n044) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n044", err_n044, et_n044);
    if (err_n291) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n291", err_n291, et_n291);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n918) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n918", err_n918, et_n918);
    if (err_n899) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n899", err_n899, et_n899);
    if (err_n574) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n574", err_n574, et_n574);
    if (err_n348) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n348", err_n348, et_n348);
    if (err_n146) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n146", err_n146, et_n146);
    if (err_n934) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n934", err_n934, et_n934);
    if (err_n128) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n128", err_n128, et_n128);
    if (err_n342) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n342", err_n342, et_n342);
    if (err_n052) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n052", err_n052, et_n052);
    if (err_n401) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n401", err_n401, et_n401);
    if (err_n337) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n337", err_n337, et_n337);
    if (err_n443) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n443", err_n443, et_n443);
    if (err_n174) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n174", err_n174, et_n174);
    if (err_n228) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n228", err_n228, et_n228);
    if (err_n152) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n152", err_n152, et_n152);
    if (err_n727) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n727", err_n727, et_n727);
    if (err_n526) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n526", err_n526, et_n526);
    if (err_n083) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n083", err_n083, et_n083);
    if (err_n130) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n130", err_n130, et_n130);
    if (err_n940) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n940", err_n940, et_n940);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n359) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n359", err_n359, et_n359);
    if (err_n724) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n724", err_n724, et_n724);
    if (err_n633) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n633", err_n633, et_n633);
    if (err_n260) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n260", err_n260, et_n260);
    if (err_n495) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n495", err_n495, et_n495);
    if (err_n569) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n569", err_n569, et_n569);
    if (err_n819) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n819", err_n819, et_n819);
    if (err_n236) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n236", err_n236, et_n236);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n949) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n949", err_n949, et_n949);
    if (err_n169) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n169", err_n169, et_n169);
    if (err_n204) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n204", err_n204, et_n204);
    if (err_n207) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n207", err_n207, et_n207);
    if (err_n474) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n474", err_n474, et_n474);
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
