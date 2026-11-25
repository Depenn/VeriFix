`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n213;
  reg [2:0] n093;
  reg [15:0] n105;
  reg [7:0] n090;
  reg n823;
  reg n337;
  reg n285;
  reg [15:0] n325;
  reg n456;
  reg n104;
  reg [15:0] n260;
  reg n322;
  reg n525;
  reg n682;
  reg n483;
  reg [7:0] n326;
  reg n946;
  reg n231;
  reg n066;
  reg n123;
  reg n942;
  reg n353;
  reg [15:0] n377;
  reg n016;
  reg [3:0] n915;
  reg [255:0] n838;
  reg n496;
  reg n037;
  reg [3:0] n629;
  reg [7:0] n847;
  reg n546;
  reg n438;
  reg [99:0] n499;
  reg n263;
  reg [7:0] n721;
  reg n404;
  reg n405;
  reg n972;
  reg n658;
  reg n478;
  reg [15:0] n697;
  reg n482;
  reg [7:0] n533;
  reg n112;
  reg n538;
  reg [15:0] n473;
  reg [2:0] n882;
  reg n947;
  reg n575;
  reg [2:0] n165;
  reg n354;
  reg n448;
  reg [99:0] n352;
  reg [3:0] n553;
  reg n893;
  reg n888;
  reg n783;
  reg n427;
  wire n045_ref;
  wire n045_dut;
  wire [4:0] n890_ref;
  wire [4:0] n890_dut;
  wire n157_ref;
  wire n157_dut;
  wire [1:0] n680_ref;
  wire [1:0] n680_dut;
  wire n453_ref;
  wire n453_dut;
  wire n668_ref;
  wire n668_dut;
  wire n287_ref;
  wire n287_dut;
  wire [7:0] n612_ref;
  wire [7:0] n612_dut;
  wire n555_ref;
  wire n555_dut;
  wire [3:0] n028_ref;
  wire [3:0] n028_dut;
  wire n226_ref;
  wire n226_dut;
  wire n461_ref;
  wire n461_dut;
  wire n114_ref;
  wire n114_dut;
  wire n484_ref;
  wire n484_dut;
  wire n216_ref;
  wire n216_dut;
  wire n476_ref;
  wire n476_dut;
  wire [31:0] n076_ref;
  wire [31:0] n076_dut;
  wire n173_ref;
  wire n173_dut;
  wire n011_ref;
  wire n011_dut;
  wire [1:0] n143_ref;
  wire [1:0] n143_dut;
  wire n534_ref;
  wire n534_dut;
  wire [99:0] n422_ref;
  wire [99:0] n422_dut;
  wire n595_ref;
  wire n595_dut;
  wire [15:0] n184_ref;
  wire [15:0] n184_dut;
  wire n937_ref;
  wire n937_dut;
  wire n562_ref;
  wire n562_dut;
  wire n060_ref;
  wire n060_dut;
  wire n878_ref;
  wire n878_dut;
  wire n416_ref;
  wire n416_dut;
  wire n551_ref;
  wire n551_dut;
  wire n307_ref;
  wire n307_dut;
  wire n709_ref;
  wire n709_dut;
  wire n492_ref;
  wire n492_dut;
  wire n366_ref;
  wire n366_dut;
  wire n989_ref;
  wire n989_dut;
  wire [2:0] n390_ref;
  wire [2:0] n390_dut;
  wire n964_ref;
  wire n964_dut;
  wire n455_ref;
  wire n455_dut;
  wire n726_ref;
  wire n726_dut;
  wire n703_ref;
  wire n703_dut;
  wire [3:0] n578_ref;
  wire [3:0] n578_dut;
  wire [15:0] n500_ref;
  wire [15:0] n500_dut;
  wire n328_ref;
  wire n328_dut;
  wire n598_ref;
  wire n598_dut;
  wire n333_ref;
  wire n333_dut;
  wire n259_ref;
  wire n259_dut;
  wire n179_ref;
  wire n179_dut;
  wire [7:0] n723_ref;
  wire [7:0] n723_dut;
  wire n841_ref;
  wire n841_dut;

  RefModule good1 (.clk(clk), .n213(n213), .n093(n093), .n105(n105), .n090(n090), .n823(n823), .n337(n337), .n285(n285), .n325(n325), .n456(n456), .n104(n104), .n260(n260), .n322(n322), .n525(n525), .n682(n682), .n483(n483), .n326(n326), .n946(n946), .n231(n231), .n066(n066), .n123(n123), .n942(n942), .n353(n353), .n377(n377), .n016(n016), .n915(n915), .n838(n838), .n496(n496), .n037(n037), .n629(n629), .n847(n847), .n546(n546), .n438(n438), .n499(n499), .n263(n263), .n721(n721), .n404(n404), .n405(n405), .n972(n972), .n658(n658), .n478(n478), .n697(n697), .n482(n482), .n533(n533), .n112(n112), .n538(n538), .n473(n473), .n882(n882), .n947(n947), .n575(n575), .n165(n165), .n354(n354), .n448(n448), .n352(n352), .n553(n553), .n893(n893), .n888(n888), .n783(n783), .n427(n427), .n045(n045_ref), .n890(n890_ref), .n157(n157_ref), .n680(n680_ref), .n453(n453_ref), .n668(n668_ref), .n287(n287_ref), .n612(n612_ref), .n555(n555_ref), .n028(n028_ref), .n226(n226_ref), .n461(n461_ref), .n114(n114_ref), .n484(n484_ref), .n216(n216_ref), .n476(n476_ref), .n076(n076_ref), .n173(n173_ref), .n011(n011_ref), .n143(n143_ref), .n534(n534_ref), .n422(n422_ref), .n595(n595_ref), .n184(n184_ref), .n937(n937_ref), .n562(n562_ref), .n060(n060_ref), .n878(n878_ref), .n416(n416_ref), .n551(n551_ref), .n307(n307_ref), .n709(n709_ref), .n492(n492_ref), .n366(n366_ref), .n989(n989_ref), .n390(n390_ref), .n964(n964_ref), .n455(n455_ref), .n726(n726_ref), .n703(n703_ref), .n578(n578_ref), .n500(n500_ref), .n328(n328_ref), .n598(n598_ref), .n333(n333_ref), .n259(n259_ref), .n179(n179_ref), .n723(n723_ref), .n841(n841_ref));
  TopModule top_module1 (.clk(clk), .n213(n213), .n093(n093), .n105(n105), .n090(n090), .n823(n823), .n337(n337), .n285(n285), .n325(n325), .n456(n456), .n104(n104), .n260(n260), .n322(n322), .n525(n525), .n682(n682), .n483(n483), .n326(n326), .n946(n946), .n231(n231), .n066(n066), .n123(n123), .n942(n942), .n353(n353), .n377(n377), .n016(n016), .n915(n915), .n838(n838), .n496(n496), .n037(n037), .n629(n629), .n847(n847), .n546(n546), .n438(n438), .n499(n499), .n263(n263), .n721(n721), .n404(n404), .n405(n405), .n972(n972), .n658(n658), .n478(n478), .n697(n697), .n482(n482), .n533(n533), .n112(n112), .n538(n538), .n473(n473), .n882(n882), .n947(n947), .n575(n575), .n165(n165), .n354(n354), .n448(n448), .n352(n352), .n553(n553), .n893(n893), .n888(n888), .n783(n783), .n427(n427), .n045(n045_dut), .n890(n890_dut), .n157(n157_dut), .n680(n680_dut), .n453(n453_dut), .n668(n668_dut), .n287(n287_dut), .n612(n612_dut), .n555(n555_dut), .n028(n028_dut), .n226(n226_dut), .n461(n461_dut), .n114(n114_dut), .n484(n484_dut), .n216(n216_dut), .n476(n476_dut), .n076(n076_dut), .n173(n173_dut), .n011(n011_dut), .n143(n143_dut), .n534(n534_dut), .n422(n422_dut), .n595(n595_dut), .n184(n184_dut), .n937(n937_dut), .n562(n562_dut), .n060(n060_dut), .n878(n878_dut), .n416(n416_dut), .n551(n551_dut), .n307(n307_dut), .n709(n709_dut), .n492(n492_dut), .n366(n366_dut), .n989(n989_dut), .n390(n390_dut), .n964(n964_dut), .n455(n455_dut), .n726(n726_dut), .n703(n703_dut), .n578(n578_dut), .n500(n500_dut), .n328(n328_dut), .n598(n598_dut), .n333(n333_dut), .n259(n259_dut), .n179(n179_dut), .n723(n723_dut), .n841(n841_dut));

  initial begin
    n213 = 1'b1;
    n093 = $random(sd);
    n105 = $random(sd);
    n090 = $random(sd);
    n823 = $random(sd);
    n337 = $random(sd);
    n285 = $random(sd);
    n325 = $random(sd);
    n456 = $random(sd);
    n104 = $random(sd);
    n260 = $random(sd);
    n322 = 1'b1;
    n525 = $random(sd);
    n682 = $random(sd);
    n483 = $random(sd);
    n326 = $random(sd);
    n946 = $random(sd);
    n231 = $random(sd);
    n066 = $random(sd);
    n123 = $random(sd);
    n942 = $random(sd);
    n353 = $random(sd);
    n377 = $random(sd);
    n016 = $random(sd);
    n915 = $random(sd);
    n838 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n496 = 1'b1;
    n037 = 1'b1;
    n629 = $random(sd);
    n847 = $random(sd);
    n546 = 1'b1;
    n438 = $random(sd);
    n499 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n263 = $random(sd);
    n721 = $random(sd);
    n404 = $random(sd);
    n405 = 1'b1;
    n972 = 1'b1;
    n658 = $random(sd);
    n478 = $random(sd);
    n697 = $random(sd);
    n482 = 1'b1;
    n533 = $random(sd);
    n112 = $random(sd);
    n538 = 1'b1;
    n473 = $random(sd);
    n882 = $random(sd);
    n947 = 1'b1;
    n575 = $random(sd);
    n165 = $random(sd);
    n354 = $random(sd);
    n448 = $random(sd);
    n352 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n553 = $random(sd);
    n893 = 1'b0;
    n888 = $random(sd);
    n783 = $random(sd);
    n427 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n213 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n093 <= $random(sd);
      n105 <= $random(sd);
      n090 <= $random(sd);
      n823 <= $random(sd);
      n337 <= $random(sd);
      n285 <= $random(sd);
      n325 <= $random(sd);
      n456 <= $random(sd);
      n104 <= $random(sd);
      n260 <= $random(sd);
      n322 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n525 <= $random(sd);
      n682 <= $random(sd);
      n483 <= $random(sd);
      n326 <= $random(sd);
      n946 <= $random(sd);
      n231 <= $random(sd);
      n066 <= $random(sd);
      n123 <= $random(sd);
      n942 <= $random(sd);
      n353 <= $random(sd);
      n377 <= $random(sd);
      n016 <= $random(sd);
      n915 <= $random(sd);
      n838 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n496 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n037 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n629 <= $random(sd);
      n847 <= $random(sd);
      n546 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n438 <= $random(sd);
      n499 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n263 <= $random(sd);
      n721 <= $random(sd);
      n404 <= $random(sd);
      n405 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n972 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n658 <= $random(sd);
      n478 <= $random(sd);
      n697 <= $random(sd);
      n482 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n533 <= $random(sd);
      n112 <= $random(sd);
      n538 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n473 <= $random(sd);
      n882 <= $random(sd);
      n947 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n575 <= $random(sd);
      n165 <= $random(sd);
      n354 <= $random(sd);
      n448 <= $random(sd);
      n352 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n553 <= $random(sd);
      n893 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n888 <= $random(sd);
      n783 <= $random(sd);
      n427 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n045 = 0, et_n045 = 0;
  integer err_n890 = 0, et_n890 = 0;
  integer err_n157 = 0, et_n157 = 0;
  integer err_n680 = 0, et_n680 = 0;
  integer err_n453 = 0, et_n453 = 0;
  integer err_n668 = 0, et_n668 = 0;
  integer err_n287 = 0, et_n287 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n555 = 0, et_n555 = 0;
  integer err_n028 = 0, et_n028 = 0;
  integer err_n226 = 0, et_n226 = 0;
  integer err_n461 = 0, et_n461 = 0;
  integer err_n114 = 0, et_n114 = 0;
  integer err_n484 = 0, et_n484 = 0;
  integer err_n216 = 0, et_n216 = 0;
  integer err_n476 = 0, et_n476 = 0;
  integer err_n076 = 0, et_n076 = 0;
  integer err_n173 = 0, et_n173 = 0;
  integer err_n011 = 0, et_n011 = 0;
  integer err_n143 = 0, et_n143 = 0;
  integer err_n534 = 0, et_n534 = 0;
  integer err_n422 = 0, et_n422 = 0;
  integer err_n595 = 0, et_n595 = 0;
  integer err_n184 = 0, et_n184 = 0;
  integer err_n937 = 0, et_n937 = 0;
  integer err_n562 = 0, et_n562 = 0;
  integer err_n060 = 0, et_n060 = 0;
  integer err_n878 = 0, et_n878 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n551 = 0, et_n551 = 0;
  integer err_n307 = 0, et_n307 = 0;
  integer err_n709 = 0, et_n709 = 0;
  integer err_n492 = 0, et_n492 = 0;
  integer err_n366 = 0, et_n366 = 0;
  integer err_n989 = 0, et_n989 = 0;
  integer err_n390 = 0, et_n390 = 0;
  integer err_n964 = 0, et_n964 = 0;
  integer err_n455 = 0, et_n455 = 0;
  integer err_n726 = 0, et_n726 = 0;
  integer err_n703 = 0, et_n703 = 0;
  integer err_n578 = 0, et_n578 = 0;
  integer err_n500 = 0, et_n500 = 0;
  integer err_n328 = 0, et_n328 = 0;
  integer err_n598 = 0, et_n598 = 0;
  integer err_n333 = 0, et_n333 = 0;
  integer err_n259 = 0, et_n259 = 0;
  integer err_n179 = 0, et_n179 = 0;
  integer err_n723 = 0, et_n723 = 0;
  integer err_n841 = 0, et_n841 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n045_ref !== (n045_ref ^ n045_dut ^ n045_ref)) begin
      if (err_n045 == 0) et_n045 = $time;
      err_n045 = err_n045 + 1;
      bad = 1;
    end
    if (n890_ref !== (n890_ref ^ n890_dut ^ n890_ref)) begin
      if (err_n890 == 0) et_n890 = $time;
      err_n890 = err_n890 + 1;
      bad = 1;
    end
    if (n157_ref !== (n157_ref ^ n157_dut ^ n157_ref)) begin
      if (err_n157 == 0) et_n157 = $time;
      err_n157 = err_n157 + 1;
      bad = 1;
    end
    if (n680_ref !== (n680_ref ^ n680_dut ^ n680_ref)) begin
      if (err_n680 == 0) et_n680 = $time;
      err_n680 = err_n680 + 1;
      bad = 1;
    end
    if (n453_ref !== (n453_ref ^ n453_dut ^ n453_ref)) begin
      if (err_n453 == 0) et_n453 = $time;
      err_n453 = err_n453 + 1;
      bad = 1;
    end
    if (n668_ref !== (n668_ref ^ n668_dut ^ n668_ref)) begin
      if (err_n668 == 0) et_n668 = $time;
      err_n668 = err_n668 + 1;
      bad = 1;
    end
    if (n287_ref !== (n287_ref ^ n287_dut ^ n287_ref)) begin
      if (err_n287 == 0) et_n287 = $time;
      err_n287 = err_n287 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n555_ref !== (n555_ref ^ n555_dut ^ n555_ref)) begin
      if (err_n555 == 0) et_n555 = $time;
      err_n555 = err_n555 + 1;
      bad = 1;
    end
    if (n028_ref !== (n028_ref ^ n028_dut ^ n028_ref)) begin
      if (err_n028 == 0) et_n028 = $time;
      err_n028 = err_n028 + 1;
      bad = 1;
    end
    if (n226_ref !== (n226_ref ^ n226_dut ^ n226_ref)) begin
      if (err_n226 == 0) et_n226 = $time;
      err_n226 = err_n226 + 1;
      bad = 1;
    end
    if (n461_ref !== (n461_ref ^ n461_dut ^ n461_ref)) begin
      if (err_n461 == 0) et_n461 = $time;
      err_n461 = err_n461 + 1;
      bad = 1;
    end
    if (n114_ref !== (n114_ref ^ n114_dut ^ n114_ref)) begin
      if (err_n114 == 0) et_n114 = $time;
      err_n114 = err_n114 + 1;
      bad = 1;
    end
    if (n484_ref !== (n484_ref ^ n484_dut ^ n484_ref)) begin
      if (err_n484 == 0) et_n484 = $time;
      err_n484 = err_n484 + 1;
      bad = 1;
    end
    if (n216_ref !== (n216_ref ^ n216_dut ^ n216_ref)) begin
      if (err_n216 == 0) et_n216 = $time;
      err_n216 = err_n216 + 1;
      bad = 1;
    end
    if (n476_ref !== (n476_ref ^ n476_dut ^ n476_ref)) begin
      if (err_n476 == 0) et_n476 = $time;
      err_n476 = err_n476 + 1;
      bad = 1;
    end
    if (n076_ref !== (n076_ref ^ n076_dut ^ n076_ref)) begin
      if (err_n076 == 0) et_n076 = $time;
      err_n076 = err_n076 + 1;
      bad = 1;
    end
    if (n173_ref !== (n173_ref ^ n173_dut ^ n173_ref)) begin
      if (err_n173 == 0) et_n173 = $time;
      err_n173 = err_n173 + 1;
      bad = 1;
    end
    if (n011_ref !== (n011_ref ^ n011_dut ^ n011_ref)) begin
      if (err_n011 == 0) et_n011 = $time;
      err_n011 = err_n011 + 1;
      bad = 1;
    end
    if (n143_ref !== (n143_ref ^ n143_dut ^ n143_ref)) begin
      if (err_n143 == 0) et_n143 = $time;
      err_n143 = err_n143 + 1;
      bad = 1;
    end
    if (n534_ref !== (n534_ref ^ n534_dut ^ n534_ref)) begin
      if (err_n534 == 0) et_n534 = $time;
      err_n534 = err_n534 + 1;
      bad = 1;
    end
    if (n422_ref !== (n422_ref ^ n422_dut ^ n422_ref)) begin
      if (err_n422 == 0) et_n422 = $time;
      err_n422 = err_n422 + 1;
      bad = 1;
    end
    if (n595_ref !== (n595_ref ^ n595_dut ^ n595_ref)) begin
      if (err_n595 == 0) et_n595 = $time;
      err_n595 = err_n595 + 1;
      bad = 1;
    end
    if (n184_ref !== (n184_ref ^ n184_dut ^ n184_ref)) begin
      if (err_n184 == 0) et_n184 = $time;
      err_n184 = err_n184 + 1;
      bad = 1;
    end
    if (n937_ref !== (n937_ref ^ n937_dut ^ n937_ref)) begin
      if (err_n937 == 0) et_n937 = $time;
      err_n937 = err_n937 + 1;
      bad = 1;
    end
    if (n562_ref !== (n562_ref ^ n562_dut ^ n562_ref)) begin
      if (err_n562 == 0) et_n562 = $time;
      err_n562 = err_n562 + 1;
      bad = 1;
    end
    if (n060_ref !== (n060_ref ^ n060_dut ^ n060_ref)) begin
      if (err_n060 == 0) et_n060 = $time;
      err_n060 = err_n060 + 1;
      bad = 1;
    end
    if (n878_ref !== (n878_ref ^ n878_dut ^ n878_ref)) begin
      if (err_n878 == 0) et_n878 = $time;
      err_n878 = err_n878 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n551_ref !== (n551_ref ^ n551_dut ^ n551_ref)) begin
      if (err_n551 == 0) et_n551 = $time;
      err_n551 = err_n551 + 1;
      bad = 1;
    end
    if (n307_ref !== (n307_ref ^ n307_dut ^ n307_ref)) begin
      if (err_n307 == 0) et_n307 = $time;
      err_n307 = err_n307 + 1;
      bad = 1;
    end
    if (n709_ref !== (n709_ref ^ n709_dut ^ n709_ref)) begin
      if (err_n709 == 0) et_n709 = $time;
      err_n709 = err_n709 + 1;
      bad = 1;
    end
    if (n492_ref !== (n492_ref ^ n492_dut ^ n492_ref)) begin
      if (err_n492 == 0) et_n492 = $time;
      err_n492 = err_n492 + 1;
      bad = 1;
    end
    if (n366_ref !== (n366_ref ^ n366_dut ^ n366_ref)) begin
      if (err_n366 == 0) et_n366 = $time;
      err_n366 = err_n366 + 1;
      bad = 1;
    end
    if (n989_ref !== (n989_ref ^ n989_dut ^ n989_ref)) begin
      if (err_n989 == 0) et_n989 = $time;
      err_n989 = err_n989 + 1;
      bad = 1;
    end
    if (n390_ref !== (n390_ref ^ n390_dut ^ n390_ref)) begin
      if (err_n390 == 0) et_n390 = $time;
      err_n390 = err_n390 + 1;
      bad = 1;
    end
    if (n964_ref !== (n964_ref ^ n964_dut ^ n964_ref)) begin
      if (err_n964 == 0) et_n964 = $time;
      err_n964 = err_n964 + 1;
      bad = 1;
    end
    if (n455_ref !== (n455_ref ^ n455_dut ^ n455_ref)) begin
      if (err_n455 == 0) et_n455 = $time;
      err_n455 = err_n455 + 1;
      bad = 1;
    end
    if (n726_ref !== (n726_ref ^ n726_dut ^ n726_ref)) begin
      if (err_n726 == 0) et_n726 = $time;
      err_n726 = err_n726 + 1;
      bad = 1;
    end
    if (n703_ref !== (n703_ref ^ n703_dut ^ n703_ref)) begin
      if (err_n703 == 0) et_n703 = $time;
      err_n703 = err_n703 + 1;
      bad = 1;
    end
    if (n578_ref !== (n578_ref ^ n578_dut ^ n578_ref)) begin
      if (err_n578 == 0) et_n578 = $time;
      err_n578 = err_n578 + 1;
      bad = 1;
    end
    if (n500_ref !== (n500_ref ^ n500_dut ^ n500_ref)) begin
      if (err_n500 == 0) et_n500 = $time;
      err_n500 = err_n500 + 1;
      bad = 1;
    end
    if (n328_ref !== (n328_ref ^ n328_dut ^ n328_ref)) begin
      if (err_n328 == 0) et_n328 = $time;
      err_n328 = err_n328 + 1;
      bad = 1;
    end
    if (n598_ref !== (n598_ref ^ n598_dut ^ n598_ref)) begin
      if (err_n598 == 0) et_n598 = $time;
      err_n598 = err_n598 + 1;
      bad = 1;
    end
    if (n333_ref !== (n333_ref ^ n333_dut ^ n333_ref)) begin
      if (err_n333 == 0) et_n333 = $time;
      err_n333 = err_n333 + 1;
      bad = 1;
    end
    if (n259_ref !== (n259_ref ^ n259_dut ^ n259_ref)) begin
      if (err_n259 == 0) et_n259 = $time;
      err_n259 = err_n259 + 1;
      bad = 1;
    end
    if (n179_ref !== (n179_ref ^ n179_dut ^ n179_ref)) begin
      if (err_n179 == 0) et_n179 = $time;
      err_n179 = err_n179 + 1;
      bad = 1;
    end
    if (n723_ref !== (n723_ref ^ n723_dut ^ n723_ref)) begin
      if (err_n723 == 0) et_n723 = $time;
      err_n723 = err_n723 + 1;
      bad = 1;
    end
    if (n841_ref !== (n841_ref ^ n841_dut ^ n841_ref)) begin
      if (err_n841 == 0) et_n841 = $time;
      err_n841 = err_n841 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n045) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n045", err_n045, et_n045);
    if (err_n890) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n890", err_n890, et_n890);
    if (err_n157) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n157", err_n157, et_n157);
    if (err_n680) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n680", err_n680, et_n680);
    if (err_n453) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n453", err_n453, et_n453);
    if (err_n668) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n668", err_n668, et_n668);
    if (err_n287) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n287", err_n287, et_n287);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n555) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n555", err_n555, et_n555);
    if (err_n028) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n028", err_n028, et_n028);
    if (err_n226) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n226", err_n226, et_n226);
    if (err_n461) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n461", err_n461, et_n461);
    if (err_n114) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n114", err_n114, et_n114);
    if (err_n484) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n484", err_n484, et_n484);
    if (err_n216) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n216", err_n216, et_n216);
    if (err_n476) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n476", err_n476, et_n476);
    if (err_n076) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n076", err_n076, et_n076);
    if (err_n173) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n173", err_n173, et_n173);
    if (err_n011) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n011", err_n011, et_n011);
    if (err_n143) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n143", err_n143, et_n143);
    if (err_n534) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n534", err_n534, et_n534);
    if (err_n422) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n422", err_n422, et_n422);
    if (err_n595) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n595", err_n595, et_n595);
    if (err_n184) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n184", err_n184, et_n184);
    if (err_n937) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n937", err_n937, et_n937);
    if (err_n562) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n562", err_n562, et_n562);
    if (err_n060) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n060", err_n060, et_n060);
    if (err_n878) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n878", err_n878, et_n878);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n551) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n551", err_n551, et_n551);
    if (err_n307) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n307", err_n307, et_n307);
    if (err_n709) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n709", err_n709, et_n709);
    if (err_n492) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n492", err_n492, et_n492);
    if (err_n366) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n366", err_n366, et_n366);
    if (err_n989) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n989", err_n989, et_n989);
    if (err_n390) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n390", err_n390, et_n390);
    if (err_n964) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n964", err_n964, et_n964);
    if (err_n455) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n455", err_n455, et_n455);
    if (err_n726) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n726", err_n726, et_n726);
    if (err_n703) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n703", err_n703, et_n703);
    if (err_n578) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n578", err_n578, et_n578);
    if (err_n500) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n500", err_n500, et_n500);
    if (err_n328) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n328", err_n328, et_n328);
    if (err_n598) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n598", err_n598, et_n598);
    if (err_n333) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n333", err_n333, et_n333);
    if (err_n259) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n259", err_n259, et_n259);
    if (err_n179) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n179", err_n179, et_n179);
    if (err_n723) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n723", err_n723, et_n723);
    if (err_n841) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n841", err_n841, et_n841);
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
