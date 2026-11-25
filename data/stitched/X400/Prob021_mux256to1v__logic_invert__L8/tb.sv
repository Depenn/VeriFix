`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n978;
  reg n595;
  reg n386;
  reg n365;
  reg [5:0] n302;
  reg n521;
  reg n607;
  reg [7:0] n463;
  reg n092;
  reg n873;
  reg n120;
  reg n625;
  reg [3:0] n659;
  reg [31:0] n488;
  reg n406;
  reg n759;
  reg n911;
  reg [99:0] n173;
  reg n458;
  reg [99:0] n438;
  reg n408;
  reg [7:0] n095;
  reg [99:0] n954;
  reg n465;
  reg [99:0] n707;
  reg [511:0] n683;
  reg n206;
  reg n283;
  reg n887;
  reg [7:0] n257;
  reg n345;
  reg n274;
  reg n771;
  reg n101;
  reg [3:0] n532;
  reg [4:0] n340;
  reg n842;
  reg [99:0] n444;
  reg n287;
  reg n660;
  reg [4:0] n769;
  reg [15:0] n300;
  reg [4:0] n217;
  reg n312;
  reg n691;
  reg n901;
  reg [9:0] n931;
  reg n945;
  reg [7:0] n846;
  reg n601;
  reg [7:0] n677;
  reg [1:0] n443;
  reg n126;
  reg [4:0] n698;
  reg [7:0] n639;
  reg [5:0] n640;
  reg [1023:0] n322;
  reg n008;
  reg n326;
  reg [4:0] n876;
  reg n509;
  reg [4:0] n108;
  reg n082;
  wire [4:0] n547_ref;
  wire [4:0] n547_dut;
  wire [3:0] n619_ref;
  wire [3:0] n619_dut;
  wire n781_ref;
  wire n781_dut;
  wire n308_ref;
  wire n308_dut;
  wire [7:0] n105_ref;
  wire [7:0] n105_dut;
  wire n298_ref;
  wire n298_dut;
  wire n990_ref;
  wire n990_dut;
  wire n349_ref;
  wire n349_dut;
  wire n672_ref;
  wire n672_dut;
  wire [7:0] n541_ref;
  wire [7:0] n541_dut;
  wire [31:0] n439_ref;
  wire [31:0] n439_dut;
  wire n094_ref;
  wire n094_dut;
  wire [7:0] n812_ref;
  wire [7:0] n812_dut;
  wire [15:0] n467_ref;
  wire [15:0] n467_dut;
  wire [31:0] n716_ref;
  wire [31:0] n716_dut;
  wire [7:0] n027_ref;
  wire [7:0] n027_dut;
  wire [9:0] n153_ref;
  wire [9:0] n153_dut;
  wire n814_ref;
  wire n814_dut;
  wire n520_ref;
  wire n520_dut;
  wire n040_ref;
  wire n040_dut;
  wire n148_ref;
  wire n148_dut;
  wire [99:0] n966_ref;
  wire [99:0] n966_dut;
  wire [99:0] n703_ref;
  wire [99:0] n703_dut;
  wire [99:0] n025_ref;
  wire [99:0] n025_dut;
  wire n354_ref;
  wire n354_dut;
  wire n563_ref;
  wire n563_dut;
  wire n152_ref;
  wire n152_dut;
  wire [3:0] n394_ref;
  wire [3:0] n394_dut;
  wire n985_ref;
  wire n985_dut;
  wire n947_ref;
  wire n947_dut;
  wire [3:0] n282_ref;
  wire [3:0] n282_dut;
  wire n373_ref;
  wire n373_dut;
  wire n883_ref;
  wire n883_dut;
  wire [7:0] n516_ref;
  wire [7:0] n516_dut;
  wire [3:1] n628_ref;
  wire [3:1] n628_dut;
  wire n311_ref;
  wire n311_dut;
  wire [7:0] n044_ref;
  wire [7:0] n044_dut;
  wire [7:0] n484_ref;
  wire [7:0] n484_dut;
  wire [7:0] n714_ref;
  wire [7:0] n714_dut;
  wire [99:0] n292_ref;
  wire [99:0] n292_dut;
  wire n986_ref;
  wire n986_dut;
  wire [3:0] n053_ref;
  wire [3:0] n053_dut;
  wire n149_ref;
  wire n149_dut;
  wire [15:0] n782_ref;
  wire [15:0] n782_dut;
  wire [31:0] n155_ref;
  wire [31:0] n155_dut;
  wire [99:0] n269_ref;
  wire [99:0] n269_dut;
  wire n793_ref;
  wire n793_dut;
  wire [1:0] n432_ref;
  wire [1:0] n432_dut;
  wire n787_ref;
  wire n787_dut;
  wire n544_ref;
  wire n544_dut;
  wire [511:0] n818_ref;
  wire [511:0] n818_dut;
  wire n425_ref;
  wire n425_dut;
  wire [2:0] n145_ref;
  wire [2:0] n145_dut;
  wire n776_ref;
  wire n776_dut;

  RefModule good1 (.clk(clk), .n978(n978), .n595(n595), .n386(n386), .n365(n365), .n302(n302), .n521(n521), .n607(n607), .n463(n463), .n092(n092), .n873(n873), .n120(n120), .n625(n625), .n659(n659), .n488(n488), .n406(n406), .n759(n759), .n911(n911), .n173(n173), .n458(n458), .n438(n438), .n408(n408), .n095(n095), .n954(n954), .n465(n465), .n707(n707), .n683(n683), .n206(n206), .n283(n283), .n887(n887), .n257(n257), .n345(n345), .n274(n274), .n771(n771), .n101(n101), .n532(n532), .n340(n340), .n842(n842), .n444(n444), .n287(n287), .n660(n660), .n769(n769), .n300(n300), .n217(n217), .n312(n312), .n691(n691), .n901(n901), .n931(n931), .n945(n945), .n846(n846), .n601(n601), .n677(n677), .n443(n443), .n126(n126), .n698(n698), .n639(n639), .n640(n640), .n322(n322), .n008(n008), .n326(n326), .n876(n876), .n509(n509), .n108(n108), .n082(n082), .n547(n547_ref), .n619(n619_ref), .n781(n781_ref), .n308(n308_ref), .n105(n105_ref), .n298(n298_ref), .n990(n990_ref), .n349(n349_ref), .n672(n672_ref), .n541(n541_ref), .n439(n439_ref), .n094(n094_ref), .n812(n812_ref), .n467(n467_ref), .n716(n716_ref), .n027(n027_ref), .n153(n153_ref), .n814(n814_ref), .n520(n520_ref), .n040(n040_ref), .n148(n148_ref), .n966(n966_ref), .n703(n703_ref), .n025(n025_ref), .n354(n354_ref), .n563(n563_ref), .n152(n152_ref), .n394(n394_ref), .n985(n985_ref), .n947(n947_ref), .n282(n282_ref), .n373(n373_ref), .n883(n883_ref), .n516(n516_ref), .n628(n628_ref), .n311(n311_ref), .n044(n044_ref), .n484(n484_ref), .n714(n714_ref), .n292(n292_ref), .n986(n986_ref), .n053(n053_ref), .n149(n149_ref), .n782(n782_ref), .n155(n155_ref), .n269(n269_ref), .n793(n793_ref), .n432(n432_ref), .n787(n787_ref), .n544(n544_ref), .n818(n818_ref), .n425(n425_ref), .n145(n145_ref), .n776(n776_ref));
  TopModule top_module1 (.clk(clk), .n978(n978), .n595(n595), .n386(n386), .n365(n365), .n302(n302), .n521(n521), .n607(n607), .n463(n463), .n092(n092), .n873(n873), .n120(n120), .n625(n625), .n659(n659), .n488(n488), .n406(n406), .n759(n759), .n911(n911), .n173(n173), .n458(n458), .n438(n438), .n408(n408), .n095(n095), .n954(n954), .n465(n465), .n707(n707), .n683(n683), .n206(n206), .n283(n283), .n887(n887), .n257(n257), .n345(n345), .n274(n274), .n771(n771), .n101(n101), .n532(n532), .n340(n340), .n842(n842), .n444(n444), .n287(n287), .n660(n660), .n769(n769), .n300(n300), .n217(n217), .n312(n312), .n691(n691), .n901(n901), .n931(n931), .n945(n945), .n846(n846), .n601(n601), .n677(n677), .n443(n443), .n126(n126), .n698(n698), .n639(n639), .n640(n640), .n322(n322), .n008(n008), .n326(n326), .n876(n876), .n509(n509), .n108(n108), .n082(n082), .n547(n547_dut), .n619(n619_dut), .n781(n781_dut), .n308(n308_dut), .n105(n105_dut), .n298(n298_dut), .n990(n990_dut), .n349(n349_dut), .n672(n672_dut), .n541(n541_dut), .n439(n439_dut), .n094(n094_dut), .n812(n812_dut), .n467(n467_dut), .n716(n716_dut), .n027(n027_dut), .n153(n153_dut), .n814(n814_dut), .n520(n520_dut), .n040(n040_dut), .n148(n148_dut), .n966(n966_dut), .n703(n703_dut), .n025(n025_dut), .n354(n354_dut), .n563(n563_dut), .n152(n152_dut), .n394(n394_dut), .n985(n985_dut), .n947(n947_dut), .n282(n282_dut), .n373(n373_dut), .n883(n883_dut), .n516(n516_dut), .n628(n628_dut), .n311(n311_dut), .n044(n044_dut), .n484(n484_dut), .n714(n714_dut), .n292(n292_dut), .n986(n986_dut), .n053(n053_dut), .n149(n149_dut), .n782(n782_dut), .n155(n155_dut), .n269(n269_dut), .n793(n793_dut), .n432(n432_dut), .n787(n787_dut), .n544(n544_dut), .n818(n818_dut), .n425(n425_dut), .n145(n145_dut), .n776(n776_dut));

  initial begin
    n978 = $random(sd);
    n595 = 1'b0;
    n386 = $random(sd);
    n365 = $random(sd);
    n302 = $random(sd);
    n521 = 1'b1;
    n607 = 1'b1;
    n463 = $random(sd);
    n092 = $random(sd);
    n873 = 1'b1;
    n120 = $random(sd);
    n625 = 1'b1;
    n659 = $random(sd);
    n488 = $random(sd);
    n406 = $random(sd);
    n759 = $random(sd);
    n911 = $random(sd);
    n173 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n458 = $random(sd);
    n438 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n408 = $random(sd);
    n095 = $random(sd);
    n954 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n465 = $random(sd);
    n707 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n683 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n206 = 1'b1;
    n283 = 1'b1;
    n887 = $random(sd);
    n257 = $random(sd);
    n345 = 1'b1;
    n274 = $random(sd);
    n771 = 1'b1;
    n101 = 1'b1;
    n532 = $random(sd);
    n340 = $random(sd);
    n842 = 1'b1;
    n444 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n287 = 1'b1;
    n660 = $random(sd);
    n769 = $random(sd);
    n300 = $random(sd);
    n217 = $random(sd);
    n312 = $random(sd);
    n691 = $random(sd);
    n901 = $random(sd);
    n931 = $random(sd);
    n945 = $random(sd);
    n846 = $random(sd);
    n601 = 1'b1;
    n677 = $random(sd);
    n443 = $random(sd);
    n126 = $random(sd);
    n698 = $random(sd);
    n639 = $random(sd);
    n640 = $random(sd);
    n322 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n008 = $random(sd);
    n326 = 1'b1;
    n876 = $random(sd);
    n509 = $random(sd);
    n108 = $random(sd);
    n082 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n978 <= $random(sd);
      n595 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n386 <= $random(sd);
      n365 <= $random(sd);
      n302 <= $random(sd);
      n521 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n607 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n463 <= $random(sd);
      n092 <= $random(sd);
      n873 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n120 <= $random(sd);
      n625 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n659 <= $random(sd);
      n488 <= $random(sd);
      n406 <= $random(sd);
      n759 <= $random(sd);
      n911 <= $random(sd);
      n173 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n458 <= $random(sd);
      n438 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n408 <= $random(sd);
      n095 <= $random(sd);
      n954 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n465 <= $random(sd);
      n707 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n683 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n206 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n283 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n887 <= $random(sd);
      n257 <= $random(sd);
      n345 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n274 <= $random(sd);
      n771 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n101 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n532 <= $random(sd);
      n340 <= $random(sd);
      n842 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n444 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n287 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n660 <= $random(sd);
      n769 <= $random(sd);
      n300 <= $random(sd);
      n217 <= $random(sd);
      n312 <= $random(sd);
      n691 <= $random(sd);
      n901 <= $random(sd);
      n931 <= $random(sd);
      n945 <= $random(sd);
      n846 <= $random(sd);
      n601 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n677 <= $random(sd);
      n443 <= $random(sd);
      n126 <= $random(sd);
      n698 <= $random(sd);
      n639 <= $random(sd);
      n640 <= $random(sd);
      n322 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n008 <= $random(sd);
      n326 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n876 <= $random(sd);
      n509 <= $random(sd);
      n108 <= $random(sd);
      n082 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n547 = 0, et_n547 = 0;
  integer err_n619 = 0, et_n619 = 0;
  integer err_n781 = 0, et_n781 = 0;
  integer err_n308 = 0, et_n308 = 0;
  integer err_n105 = 0, et_n105 = 0;
  integer err_n298 = 0, et_n298 = 0;
  integer err_n990 = 0, et_n990 = 0;
  integer err_n349 = 0, et_n349 = 0;
  integer err_n672 = 0, et_n672 = 0;
  integer err_n541 = 0, et_n541 = 0;
  integer err_n439 = 0, et_n439 = 0;
  integer err_n094 = 0, et_n094 = 0;
  integer err_n812 = 0, et_n812 = 0;
  integer err_n467 = 0, et_n467 = 0;
  integer err_n716 = 0, et_n716 = 0;
  integer err_n027 = 0, et_n027 = 0;
  integer err_n153 = 0, et_n153 = 0;
  integer err_n814 = 0, et_n814 = 0;
  integer err_n520 = 0, et_n520 = 0;
  integer err_n040 = 0, et_n040 = 0;
  integer err_n148 = 0, et_n148 = 0;
  integer err_n966 = 0, et_n966 = 0;
  integer err_n703 = 0, et_n703 = 0;
  integer err_n025 = 0, et_n025 = 0;
  integer err_n354 = 0, et_n354 = 0;
  integer err_n563 = 0, et_n563 = 0;
  integer err_n152 = 0, et_n152 = 0;
  integer err_n394 = 0, et_n394 = 0;
  integer err_n985 = 0, et_n985 = 0;
  integer err_n947 = 0, et_n947 = 0;
  integer err_n282 = 0, et_n282 = 0;
  integer err_n373 = 0, et_n373 = 0;
  integer err_n883 = 0, et_n883 = 0;
  integer err_n516 = 0, et_n516 = 0;
  integer err_n628 = 0, et_n628 = 0;
  integer err_n311 = 0, et_n311 = 0;
  integer err_n044 = 0, et_n044 = 0;
  integer err_n484 = 0, et_n484 = 0;
  integer err_n714 = 0, et_n714 = 0;
  integer err_n292 = 0, et_n292 = 0;
  integer err_n986 = 0, et_n986 = 0;
  integer err_n053 = 0, et_n053 = 0;
  integer err_n149 = 0, et_n149 = 0;
  integer err_n782 = 0, et_n782 = 0;
  integer err_n155 = 0, et_n155 = 0;
  integer err_n269 = 0, et_n269 = 0;
  integer err_n793 = 0, et_n793 = 0;
  integer err_n432 = 0, et_n432 = 0;
  integer err_n787 = 0, et_n787 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n425 = 0, et_n425 = 0;
  integer err_n145 = 0, et_n145 = 0;
  integer err_n776 = 0, et_n776 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n547_ref !== (n547_ref ^ n547_dut ^ n547_ref)) begin
      if (err_n547 == 0) et_n547 = $time;
      err_n547 = err_n547 + 1;
      bad = 1;
    end
    if (n619_ref !== (n619_ref ^ n619_dut ^ n619_ref)) begin
      if (err_n619 == 0) et_n619 = $time;
      err_n619 = err_n619 + 1;
      bad = 1;
    end
    if (n781_ref !== (n781_ref ^ n781_dut ^ n781_ref)) begin
      if (err_n781 == 0) et_n781 = $time;
      err_n781 = err_n781 + 1;
      bad = 1;
    end
    if (n308_ref !== (n308_ref ^ n308_dut ^ n308_ref)) begin
      if (err_n308 == 0) et_n308 = $time;
      err_n308 = err_n308 + 1;
      bad = 1;
    end
    if (n105_ref !== (n105_ref ^ n105_dut ^ n105_ref)) begin
      if (err_n105 == 0) et_n105 = $time;
      err_n105 = err_n105 + 1;
      bad = 1;
    end
    if (n298_ref !== (n298_ref ^ n298_dut ^ n298_ref)) begin
      if (err_n298 == 0) et_n298 = $time;
      err_n298 = err_n298 + 1;
      bad = 1;
    end
    if (n990_ref !== (n990_ref ^ n990_dut ^ n990_ref)) begin
      if (err_n990 == 0) et_n990 = $time;
      err_n990 = err_n990 + 1;
      bad = 1;
    end
    if (n349_ref !== (n349_ref ^ n349_dut ^ n349_ref)) begin
      if (err_n349 == 0) et_n349 = $time;
      err_n349 = err_n349 + 1;
      bad = 1;
    end
    if (n672_ref !== (n672_ref ^ n672_dut ^ n672_ref)) begin
      if (err_n672 == 0) et_n672 = $time;
      err_n672 = err_n672 + 1;
      bad = 1;
    end
    if (n541_ref !== (n541_ref ^ n541_dut ^ n541_ref)) begin
      if (err_n541 == 0) et_n541 = $time;
      err_n541 = err_n541 + 1;
      bad = 1;
    end
    if (n439_ref !== (n439_ref ^ n439_dut ^ n439_ref)) begin
      if (err_n439 == 0) et_n439 = $time;
      err_n439 = err_n439 + 1;
      bad = 1;
    end
    if (n094_ref !== (n094_ref ^ n094_dut ^ n094_ref)) begin
      if (err_n094 == 0) et_n094 = $time;
      err_n094 = err_n094 + 1;
      bad = 1;
    end
    if (n812_ref !== (n812_ref ^ n812_dut ^ n812_ref)) begin
      if (err_n812 == 0) et_n812 = $time;
      err_n812 = err_n812 + 1;
      bad = 1;
    end
    if (n467_ref !== (n467_ref ^ n467_dut ^ n467_ref)) begin
      if (err_n467 == 0) et_n467 = $time;
      err_n467 = err_n467 + 1;
      bad = 1;
    end
    if (n716_ref !== (n716_ref ^ n716_dut ^ n716_ref)) begin
      if (err_n716 == 0) et_n716 = $time;
      err_n716 = err_n716 + 1;
      bad = 1;
    end
    if (n027_ref !== (n027_ref ^ n027_dut ^ n027_ref)) begin
      if (err_n027 == 0) et_n027 = $time;
      err_n027 = err_n027 + 1;
      bad = 1;
    end
    if (n153_ref !== (n153_ref ^ n153_dut ^ n153_ref)) begin
      if (err_n153 == 0) et_n153 = $time;
      err_n153 = err_n153 + 1;
      bad = 1;
    end
    if (n814_ref !== (n814_ref ^ n814_dut ^ n814_ref)) begin
      if (err_n814 == 0) et_n814 = $time;
      err_n814 = err_n814 + 1;
      bad = 1;
    end
    if (n520_ref !== (n520_ref ^ n520_dut ^ n520_ref)) begin
      if (err_n520 == 0) et_n520 = $time;
      err_n520 = err_n520 + 1;
      bad = 1;
    end
    if (n040_ref !== (n040_ref ^ n040_dut ^ n040_ref)) begin
      if (err_n040 == 0) et_n040 = $time;
      err_n040 = err_n040 + 1;
      bad = 1;
    end
    if (n148_ref !== (n148_ref ^ n148_dut ^ n148_ref)) begin
      if (err_n148 == 0) et_n148 = $time;
      err_n148 = err_n148 + 1;
      bad = 1;
    end
    if (n966_ref !== (n966_ref ^ n966_dut ^ n966_ref)) begin
      if (err_n966 == 0) et_n966 = $time;
      err_n966 = err_n966 + 1;
      bad = 1;
    end
    if (n703_ref !== (n703_ref ^ n703_dut ^ n703_ref)) begin
      if (err_n703 == 0) et_n703 = $time;
      err_n703 = err_n703 + 1;
      bad = 1;
    end
    if (n025_ref !== (n025_ref ^ n025_dut ^ n025_ref)) begin
      if (err_n025 == 0) et_n025 = $time;
      err_n025 = err_n025 + 1;
      bad = 1;
    end
    if (n354_ref !== (n354_ref ^ n354_dut ^ n354_ref)) begin
      if (err_n354 == 0) et_n354 = $time;
      err_n354 = err_n354 + 1;
      bad = 1;
    end
    if (n563_ref !== (n563_ref ^ n563_dut ^ n563_ref)) begin
      if (err_n563 == 0) et_n563 = $time;
      err_n563 = err_n563 + 1;
      bad = 1;
    end
    if (n152_ref !== (n152_ref ^ n152_dut ^ n152_ref)) begin
      if (err_n152 == 0) et_n152 = $time;
      err_n152 = err_n152 + 1;
      bad = 1;
    end
    if (n394_ref !== (n394_ref ^ n394_dut ^ n394_ref)) begin
      if (err_n394 == 0) et_n394 = $time;
      err_n394 = err_n394 + 1;
      bad = 1;
    end
    if (n985_ref !== (n985_ref ^ n985_dut ^ n985_ref)) begin
      if (err_n985 == 0) et_n985 = $time;
      err_n985 = err_n985 + 1;
      bad = 1;
    end
    if (n947_ref !== (n947_ref ^ n947_dut ^ n947_ref)) begin
      if (err_n947 == 0) et_n947 = $time;
      err_n947 = err_n947 + 1;
      bad = 1;
    end
    if (n282_ref !== (n282_ref ^ n282_dut ^ n282_ref)) begin
      if (err_n282 == 0) et_n282 = $time;
      err_n282 = err_n282 + 1;
      bad = 1;
    end
    if (n373_ref !== (n373_ref ^ n373_dut ^ n373_ref)) begin
      if (err_n373 == 0) et_n373 = $time;
      err_n373 = err_n373 + 1;
      bad = 1;
    end
    if (n883_ref !== (n883_ref ^ n883_dut ^ n883_ref)) begin
      if (err_n883 == 0) et_n883 = $time;
      err_n883 = err_n883 + 1;
      bad = 1;
    end
    if (n516_ref !== (n516_ref ^ n516_dut ^ n516_ref)) begin
      if (err_n516 == 0) et_n516 = $time;
      err_n516 = err_n516 + 1;
      bad = 1;
    end
    if (n628_ref !== (n628_ref ^ n628_dut ^ n628_ref)) begin
      if (err_n628 == 0) et_n628 = $time;
      err_n628 = err_n628 + 1;
      bad = 1;
    end
    if (n311_ref !== (n311_ref ^ n311_dut ^ n311_ref)) begin
      if (err_n311 == 0) et_n311 = $time;
      err_n311 = err_n311 + 1;
      bad = 1;
    end
    if (n044_ref !== (n044_ref ^ n044_dut ^ n044_ref)) begin
      if (err_n044 == 0) et_n044 = $time;
      err_n044 = err_n044 + 1;
      bad = 1;
    end
    if (n484_ref !== (n484_ref ^ n484_dut ^ n484_ref)) begin
      if (err_n484 == 0) et_n484 = $time;
      err_n484 = err_n484 + 1;
      bad = 1;
    end
    if (n714_ref !== (n714_ref ^ n714_dut ^ n714_ref)) begin
      if (err_n714 == 0) et_n714 = $time;
      err_n714 = err_n714 + 1;
      bad = 1;
    end
    if (n292_ref !== (n292_ref ^ n292_dut ^ n292_ref)) begin
      if (err_n292 == 0) et_n292 = $time;
      err_n292 = err_n292 + 1;
      bad = 1;
    end
    if (n986_ref !== (n986_ref ^ n986_dut ^ n986_ref)) begin
      if (err_n986 == 0) et_n986 = $time;
      err_n986 = err_n986 + 1;
      bad = 1;
    end
    if (n053_ref !== (n053_ref ^ n053_dut ^ n053_ref)) begin
      if (err_n053 == 0) et_n053 = $time;
      err_n053 = err_n053 + 1;
      bad = 1;
    end
    if (n149_ref !== (n149_ref ^ n149_dut ^ n149_ref)) begin
      if (err_n149 == 0) et_n149 = $time;
      err_n149 = err_n149 + 1;
      bad = 1;
    end
    if (n782_ref !== (n782_ref ^ n782_dut ^ n782_ref)) begin
      if (err_n782 == 0) et_n782 = $time;
      err_n782 = err_n782 + 1;
      bad = 1;
    end
    if (n155_ref !== (n155_ref ^ n155_dut ^ n155_ref)) begin
      if (err_n155 == 0) et_n155 = $time;
      err_n155 = err_n155 + 1;
      bad = 1;
    end
    if (n269_ref !== (n269_ref ^ n269_dut ^ n269_ref)) begin
      if (err_n269 == 0) et_n269 = $time;
      err_n269 = err_n269 + 1;
      bad = 1;
    end
    if (n793_ref !== (n793_ref ^ n793_dut ^ n793_ref)) begin
      if (err_n793 == 0) et_n793 = $time;
      err_n793 = err_n793 + 1;
      bad = 1;
    end
    if (n432_ref !== (n432_ref ^ n432_dut ^ n432_ref)) begin
      if (err_n432 == 0) et_n432 = $time;
      err_n432 = err_n432 + 1;
      bad = 1;
    end
    if (n787_ref !== (n787_ref ^ n787_dut ^ n787_ref)) begin
      if (err_n787 == 0) et_n787 = $time;
      err_n787 = err_n787 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n425_ref !== (n425_ref ^ n425_dut ^ n425_ref)) begin
      if (err_n425 == 0) et_n425 = $time;
      err_n425 = err_n425 + 1;
      bad = 1;
    end
    if (n145_ref !== (n145_ref ^ n145_dut ^ n145_ref)) begin
      if (err_n145 == 0) et_n145 = $time;
      err_n145 = err_n145 + 1;
      bad = 1;
    end
    if (n776_ref !== (n776_ref ^ n776_dut ^ n776_ref)) begin
      if (err_n776 == 0) et_n776 = $time;
      err_n776 = err_n776 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n547) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n547", err_n547, et_n547);
    if (err_n619) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n619", err_n619, et_n619);
    if (err_n781) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n781", err_n781, et_n781);
    if (err_n308) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n308", err_n308, et_n308);
    if (err_n105) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n105", err_n105, et_n105);
    if (err_n298) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n298", err_n298, et_n298);
    if (err_n990) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n990", err_n990, et_n990);
    if (err_n349) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n349", err_n349, et_n349);
    if (err_n672) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n672", err_n672, et_n672);
    if (err_n541) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n541", err_n541, et_n541);
    if (err_n439) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n439", err_n439, et_n439);
    if (err_n094) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n094", err_n094, et_n094);
    if (err_n812) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n812", err_n812, et_n812);
    if (err_n467) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n467", err_n467, et_n467);
    if (err_n716) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n716", err_n716, et_n716);
    if (err_n027) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n027", err_n027, et_n027);
    if (err_n153) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n153", err_n153, et_n153);
    if (err_n814) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n814", err_n814, et_n814);
    if (err_n520) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n520", err_n520, et_n520);
    if (err_n040) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n040", err_n040, et_n040);
    if (err_n148) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n148", err_n148, et_n148);
    if (err_n966) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n966", err_n966, et_n966);
    if (err_n703) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n703", err_n703, et_n703);
    if (err_n025) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n025", err_n025, et_n025);
    if (err_n354) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n354", err_n354, et_n354);
    if (err_n563) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n563", err_n563, et_n563);
    if (err_n152) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n152", err_n152, et_n152);
    if (err_n394) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n394", err_n394, et_n394);
    if (err_n985) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n985", err_n985, et_n985);
    if (err_n947) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n947", err_n947, et_n947);
    if (err_n282) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n282", err_n282, et_n282);
    if (err_n373) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n373", err_n373, et_n373);
    if (err_n883) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n883", err_n883, et_n883);
    if (err_n516) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n516", err_n516, et_n516);
    if (err_n628) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n628", err_n628, et_n628);
    if (err_n311) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n311", err_n311, et_n311);
    if (err_n044) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n044", err_n044, et_n044);
    if (err_n484) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n484", err_n484, et_n484);
    if (err_n714) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n714", err_n714, et_n714);
    if (err_n292) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n292", err_n292, et_n292);
    if (err_n986) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n986", err_n986, et_n986);
    if (err_n053) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n053", err_n053, et_n053);
    if (err_n149) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n149", err_n149, et_n149);
    if (err_n782) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n782", err_n782, et_n782);
    if (err_n155) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n155", err_n155, et_n155);
    if (err_n269) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n269", err_n269, et_n269);
    if (err_n793) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n793", err_n793, et_n793);
    if (err_n432) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n432", err_n432, et_n432);
    if (err_n787) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n787", err_n787, et_n787);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n425) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n425", err_n425, et_n425);
    if (err_n145) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n145", err_n145, et_n145);
    if (err_n776) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n776", err_n776, et_n776);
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
