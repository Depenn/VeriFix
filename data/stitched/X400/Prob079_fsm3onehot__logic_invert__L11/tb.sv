`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n359;
  reg [7:0] n691;
  reg n023;
  reg [254:0] n846;
  reg [4:0] n035;
  reg n363;
  reg [7:0] n774;
  reg n185;
  reg n860;
  reg n184;
  reg n458;
  reg [7:0] n497;
  reg [2:0] n285;
  reg n422;
  reg n702;
  reg n949;
  reg [4:0] n451;
  reg n350;
  reg n855;
  reg [15:0] n366;
  reg [7:0] n271;
  reg [3:0] n044;
  reg n533;
  reg n419;
  reg n962;
  reg n455;
  reg n195;
  reg n895;
  reg n540;
  reg [99:0] n771;
  reg n159;
  reg [31:0] n334;
  reg [4:0] n487;
  reg n535;
  reg n406;
  reg n851;
  reg n499;
  reg [3:0] n640;
  reg [4:0] n064;
  reg [4:0] n748;
  reg [5:0] n968;
  reg [4:0] n747;
  reg n899;
  reg n219;
  reg n390;
  reg n698;
  reg n017;
  reg n322;
  reg n079;
  reg n247;
  reg [7:0] n485;
  reg n246;
  reg [511:0] n646;
  reg n782;
  reg [63:0] n344;
  wire [7:0] n573_ref;
  wire [7:0] n573_dut;
  wire n773_ref;
  wire n773_dut;
  wire n029_ref;
  wire n029_dut;
  wire n477_ref;
  wire n477_dut;
  wire n340_ref;
  wire n340_dut;
  wire n812_ref;
  wire n812_dut;
  wire [7:0] n429_ref;
  wire [7:0] n429_dut;
  wire n424_ref;
  wire n424_dut;
  wire n817_ref;
  wire n817_dut;
  wire n612_ref;
  wire n612_dut;
  wire n303_ref;
  wire n303_dut;
  wire [3:0] n200_ref;
  wire [3:0] n200_dut;
  wire [7:0] n274_ref;
  wire [7:0] n274_dut;
  wire [3:0] n287_ref;
  wire [3:0] n287_dut;
  wire [7:0] n147_ref;
  wire [7:0] n147_dut;
  wire [63:0] n637_ref;
  wire [63:0] n637_dut;
  wire [31:0] n638_ref;
  wire [31:0] n638_dut;
  wire [4:0] n795_ref;
  wire [4:0] n795_dut;
  wire n891_ref;
  wire n891_dut;
  wire n082_ref;
  wire n082_dut;
  wire [7:0] n585_ref;
  wire [7:0] n585_dut;
  wire n167_ref;
  wire n167_dut;
  wire [99:0] n616_ref;
  wire [99:0] n616_dut;
  wire n193_ref;
  wire n193_dut;
  wire n925_ref;
  wire n925_dut;
  wire n766_ref;
  wire n766_dut;
  wire n589_ref;
  wire n589_dut;
  wire [3:0] n734_ref;
  wire [3:0] n734_dut;
  wire n801_ref;
  wire n801_dut;
  wire [7:0] n717_ref;
  wire [7:0] n717_dut;
  wire n456_ref;
  wire n456_dut;
  wire [7:0] n965_ref;
  wire [7:0] n965_dut;
  wire n803_ref;
  wire n803_dut;
  wire n554_ref;
  wire n554_dut;
  wire n286_ref;
  wire n286_dut;
  wire [7:0] n378_ref;
  wire [7:0] n378_dut;
  wire n364_ref;
  wire n364_dut;
  wire n154_ref;
  wire n154_dut;
  wire n956_ref;
  wire n956_dut;
  wire n433_ref;
  wire n433_dut;
  wire [511:0] n514_ref;
  wire [511:0] n514_dut;
  wire n512_ref;
  wire n512_dut;
  wire [7:0] n280_ref;
  wire [7:0] n280_dut;
  wire [3:0] n233_ref;
  wire [3:0] n233_dut;
  wire n818_ref;
  wire n818_dut;
  wire n712_ref;
  wire n712_dut;
  wire n072_ref;
  wire n072_dut;
  wire n631_ref;
  wire n631_dut;
  wire [1:0] n351_ref;
  wire [1:0] n351_dut;
  wire n810_ref;
  wire n810_dut;
  wire n245_ref;
  wire n245_dut;
  wire n115_ref;
  wire n115_dut;
  wire n188_ref;
  wire n188_dut;
  wire n605_ref;
  wire n605_dut;
  wire [7:0] n440_ref;
  wire [7:0] n440_dut;
  wire n031_ref;
  wire n031_dut;
  wire [1:0] n106_ref;
  wire [1:0] n106_dut;
  wire n339_ref;
  wire n339_dut;
  wire n759_ref;
  wire n759_dut;
  wire [7:0] n049_ref;
  wire [7:0] n049_dut;

  RefModule good1 (.clk(clk), .n359(n359), .n691(n691), .n023(n023), .n846(n846), .n035(n035), .n363(n363), .n774(n774), .n185(n185), .n860(n860), .n184(n184), .n458(n458), .n497(n497), .n285(n285), .n422(n422), .n702(n702), .n949(n949), .n451(n451), .n350(n350), .n855(n855), .n366(n366), .n271(n271), .n044(n044), .n533(n533), .n419(n419), .n962(n962), .n455(n455), .n195(n195), .n895(n895), .n540(n540), .n771(n771), .n159(n159), .n334(n334), .n487(n487), .n535(n535), .n406(n406), .n851(n851), .n499(n499), .n640(n640), .n064(n064), .n748(n748), .n968(n968), .n747(n747), .n899(n899), .n219(n219), .n390(n390), .n698(n698), .n017(n017), .n322(n322), .n079(n079), .n247(n247), .n485(n485), .n246(n246), .n646(n646), .n782(n782), .n344(n344), .n573(n573_ref), .n773(n773_ref), .n029(n029_ref), .n477(n477_ref), .n340(n340_ref), .n812(n812_ref), .n429(n429_ref), .n424(n424_ref), .n817(n817_ref), .n612(n612_ref), .n303(n303_ref), .n200(n200_ref), .n274(n274_ref), .n287(n287_ref), .n147(n147_ref), .n637(n637_ref), .n638(n638_ref), .n795(n795_ref), .n891(n891_ref), .n082(n082_ref), .n585(n585_ref), .n167(n167_ref), .n616(n616_ref), .n193(n193_ref), .n925(n925_ref), .n766(n766_ref), .n589(n589_ref), .n734(n734_ref), .n801(n801_ref), .n717(n717_ref), .n456(n456_ref), .n965(n965_ref), .n803(n803_ref), .n554(n554_ref), .n286(n286_ref), .n378(n378_ref), .n364(n364_ref), .n154(n154_ref), .n956(n956_ref), .n433(n433_ref), .n514(n514_ref), .n512(n512_ref), .n280(n280_ref), .n233(n233_ref), .n818(n818_ref), .n712(n712_ref), .n072(n072_ref), .n631(n631_ref), .n351(n351_ref), .n810(n810_ref), .n245(n245_ref), .n115(n115_ref), .n188(n188_ref), .n605(n605_ref), .n440(n440_ref), .n031(n031_ref), .n106(n106_ref), .n339(n339_ref), .n759(n759_ref), .n049(n049_ref));
  TopModule top_module1 (.clk(clk), .n359(n359), .n691(n691), .n023(n023), .n846(n846), .n035(n035), .n363(n363), .n774(n774), .n185(n185), .n860(n860), .n184(n184), .n458(n458), .n497(n497), .n285(n285), .n422(n422), .n702(n702), .n949(n949), .n451(n451), .n350(n350), .n855(n855), .n366(n366), .n271(n271), .n044(n044), .n533(n533), .n419(n419), .n962(n962), .n455(n455), .n195(n195), .n895(n895), .n540(n540), .n771(n771), .n159(n159), .n334(n334), .n487(n487), .n535(n535), .n406(n406), .n851(n851), .n499(n499), .n640(n640), .n064(n064), .n748(n748), .n968(n968), .n747(n747), .n899(n899), .n219(n219), .n390(n390), .n698(n698), .n017(n017), .n322(n322), .n079(n079), .n247(n247), .n485(n485), .n246(n246), .n646(n646), .n782(n782), .n344(n344), .n573(n573_dut), .n773(n773_dut), .n029(n029_dut), .n477(n477_dut), .n340(n340_dut), .n812(n812_dut), .n429(n429_dut), .n424(n424_dut), .n817(n817_dut), .n612(n612_dut), .n303(n303_dut), .n200(n200_dut), .n274(n274_dut), .n287(n287_dut), .n147(n147_dut), .n637(n637_dut), .n638(n638_dut), .n795(n795_dut), .n891(n891_dut), .n082(n082_dut), .n585(n585_dut), .n167(n167_dut), .n616(n616_dut), .n193(n193_dut), .n925(n925_dut), .n766(n766_dut), .n589(n589_dut), .n734(n734_dut), .n801(n801_dut), .n717(n717_dut), .n456(n456_dut), .n965(n965_dut), .n803(n803_dut), .n554(n554_dut), .n286(n286_dut), .n378(n378_dut), .n364(n364_dut), .n154(n154_dut), .n956(n956_dut), .n433(n433_dut), .n514(n514_dut), .n512(n512_dut), .n280(n280_dut), .n233(n233_dut), .n818(n818_dut), .n712(n712_dut), .n072(n072_dut), .n631(n631_dut), .n351(n351_dut), .n810(n810_dut), .n245(n245_dut), .n115(n115_dut), .n188(n188_dut), .n605(n605_dut), .n440(n440_dut), .n031(n031_dut), .n106(n106_dut), .n339(n339_dut), .n759(n759_dut), .n049(n049_dut));

  initial begin
    n359 = 1'b1;
    n691 = $random(sd);
    n023 = $random(sd);
    n846 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n035 = $random(sd);
    n363 = $random(sd);
    n774 = $random(sd);
    n185 = $random(sd);
    n860 = $random(sd);
    n184 = 1'b1;
    n458 = $random(sd);
    n497 = $random(sd);
    n285 = $random(sd);
    n422 = 1'b1;
    n702 = 1'b1;
    n949 = $random(sd);
    n451 = $random(sd);
    n350 = $random(sd);
    n855 = 1'b1;
    n366 = $random(sd);
    n271 = $random(sd);
    n044 = $random(sd);
    n533 = $random(sd);
    n419 = 1'b1;
    n962 = 1'b1;
    n455 = 1'b1;
    n195 = 1'b1;
    n895 = $random(sd);
    n540 = $random(sd);
    n771 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n159 = $random(sd);
    n334 = $random(sd);
    n487 = $random(sd);
    n535 = $random(sd);
    n406 = $random(sd);
    n851 = $random(sd);
    n499 = $random(sd);
    n640 = $random(sd);
    n064 = $random(sd);
    n748 = $random(sd);
    n968 = $random(sd);
    n747 = $random(sd);
    n899 = 1'b1;
    n219 = $random(sd);
    n390 = $random(sd);
    n698 = $random(sd);
    n017 = $random(sd);
    n322 = 1'b1;
    n079 = $random(sd);
    n247 = 1'b1;
    n485 = $random(sd);
    n246 = $random(sd);
    n646 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n782 = $random(sd);
    n344 = {$random(sd), $random(sd)};
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n359 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n691 <= $random(sd);
      n023 <= $random(sd);
      n846 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n035 <= $random(sd);
      n363 <= $random(sd);
      n774 <= $random(sd);
      n185 <= $random(sd);
      n860 <= $random(sd);
      n184 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n458 <= $random(sd);
      n497 <= $random(sd);
      n285 <= $random(sd);
      n422 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n702 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n949 <= $random(sd);
      n451 <= $random(sd);
      n350 <= $random(sd);
      n855 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n366 <= $random(sd);
      n271 <= $random(sd);
      n044 <= $random(sd);
      n533 <= $random(sd);
      n419 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n962 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n455 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n195 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n895 <= $random(sd);
      n540 <= $random(sd);
      n771 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n159 <= $random(sd);
      n334 <= $random(sd);
      n487 <= $random(sd);
      n535 <= $random(sd);
      n406 <= $random(sd);
      n851 <= $random(sd);
      n499 <= $random(sd);
      n640 <= $random(sd);
      n064 <= $random(sd);
      n748 <= $random(sd);
      n968 <= $random(sd);
      n747 <= $random(sd);
      n899 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n219 <= $random(sd);
      n390 <= $random(sd);
      n698 <= $random(sd);
      n017 <= $random(sd);
      n322 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n079 <= $random(sd);
      n247 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n485 <= $random(sd);
      n246 <= $random(sd);
      n646 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n782 <= $random(sd);
      n344 <= {$random(sd), $random(sd)};
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n573 = 0, et_n573 = 0;
  integer err_n773 = 0, et_n773 = 0;
  integer err_n029 = 0, et_n029 = 0;
  integer err_n477 = 0, et_n477 = 0;
  integer err_n340 = 0, et_n340 = 0;
  integer err_n812 = 0, et_n812 = 0;
  integer err_n429 = 0, et_n429 = 0;
  integer err_n424 = 0, et_n424 = 0;
  integer err_n817 = 0, et_n817 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n303 = 0, et_n303 = 0;
  integer err_n200 = 0, et_n200 = 0;
  integer err_n274 = 0, et_n274 = 0;
  integer err_n287 = 0, et_n287 = 0;
  integer err_n147 = 0, et_n147 = 0;
  integer err_n637 = 0, et_n637 = 0;
  integer err_n638 = 0, et_n638 = 0;
  integer err_n795 = 0, et_n795 = 0;
  integer err_n891 = 0, et_n891 = 0;
  integer err_n082 = 0, et_n082 = 0;
  integer err_n585 = 0, et_n585 = 0;
  integer err_n167 = 0, et_n167 = 0;
  integer err_n616 = 0, et_n616 = 0;
  integer err_n193 = 0, et_n193 = 0;
  integer err_n925 = 0, et_n925 = 0;
  integer err_n766 = 0, et_n766 = 0;
  integer err_n589 = 0, et_n589 = 0;
  integer err_n734 = 0, et_n734 = 0;
  integer err_n801 = 0, et_n801 = 0;
  integer err_n717 = 0, et_n717 = 0;
  integer err_n456 = 0, et_n456 = 0;
  integer err_n965 = 0, et_n965 = 0;
  integer err_n803 = 0, et_n803 = 0;
  integer err_n554 = 0, et_n554 = 0;
  integer err_n286 = 0, et_n286 = 0;
  integer err_n378 = 0, et_n378 = 0;
  integer err_n364 = 0, et_n364 = 0;
  integer err_n154 = 0, et_n154 = 0;
  integer err_n956 = 0, et_n956 = 0;
  integer err_n433 = 0, et_n433 = 0;
  integer err_n514 = 0, et_n514 = 0;
  integer err_n512 = 0, et_n512 = 0;
  integer err_n280 = 0, et_n280 = 0;
  integer err_n233 = 0, et_n233 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n712 = 0, et_n712 = 0;
  integer err_n072 = 0, et_n072 = 0;
  integer err_n631 = 0, et_n631 = 0;
  integer err_n351 = 0, et_n351 = 0;
  integer err_n810 = 0, et_n810 = 0;
  integer err_n245 = 0, et_n245 = 0;
  integer err_n115 = 0, et_n115 = 0;
  integer err_n188 = 0, et_n188 = 0;
  integer err_n605 = 0, et_n605 = 0;
  integer err_n440 = 0, et_n440 = 0;
  integer err_n031 = 0, et_n031 = 0;
  integer err_n106 = 0, et_n106 = 0;
  integer err_n339 = 0, et_n339 = 0;
  integer err_n759 = 0, et_n759 = 0;
  integer err_n049 = 0, et_n049 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n573_ref !== (n573_ref ^ n573_dut ^ n573_ref)) begin
      if (err_n573 == 0) et_n573 = $time;
      err_n573 = err_n573 + 1;
      bad = 1;
    end
    if (n773_ref !== (n773_ref ^ n773_dut ^ n773_ref)) begin
      if (err_n773 == 0) et_n773 = $time;
      err_n773 = err_n773 + 1;
      bad = 1;
    end
    if (n029_ref !== (n029_ref ^ n029_dut ^ n029_ref)) begin
      if (err_n029 == 0) et_n029 = $time;
      err_n029 = err_n029 + 1;
      bad = 1;
    end
    if (n477_ref !== (n477_ref ^ n477_dut ^ n477_ref)) begin
      if (err_n477 == 0) et_n477 = $time;
      err_n477 = err_n477 + 1;
      bad = 1;
    end
    if (n340_ref !== (n340_ref ^ n340_dut ^ n340_ref)) begin
      if (err_n340 == 0) et_n340 = $time;
      err_n340 = err_n340 + 1;
      bad = 1;
    end
    if (n812_ref !== (n812_ref ^ n812_dut ^ n812_ref)) begin
      if (err_n812 == 0) et_n812 = $time;
      err_n812 = err_n812 + 1;
      bad = 1;
    end
    if (n429_ref !== (n429_ref ^ n429_dut ^ n429_ref)) begin
      if (err_n429 == 0) et_n429 = $time;
      err_n429 = err_n429 + 1;
      bad = 1;
    end
    if (n424_ref !== (n424_ref ^ n424_dut ^ n424_ref)) begin
      if (err_n424 == 0) et_n424 = $time;
      err_n424 = err_n424 + 1;
      bad = 1;
    end
    if (n817_ref !== (n817_ref ^ n817_dut ^ n817_ref)) begin
      if (err_n817 == 0) et_n817 = $time;
      err_n817 = err_n817 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n303_ref !== (n303_ref ^ n303_dut ^ n303_ref)) begin
      if (err_n303 == 0) et_n303 = $time;
      err_n303 = err_n303 + 1;
      bad = 1;
    end
    if (n200_ref !== (n200_ref ^ n200_dut ^ n200_ref)) begin
      if (err_n200 == 0) et_n200 = $time;
      err_n200 = err_n200 + 1;
      bad = 1;
    end
    if (n274_ref !== (n274_ref ^ n274_dut ^ n274_ref)) begin
      if (err_n274 == 0) et_n274 = $time;
      err_n274 = err_n274 + 1;
      bad = 1;
    end
    if (n287_ref !== (n287_ref ^ n287_dut ^ n287_ref)) begin
      if (err_n287 == 0) et_n287 = $time;
      err_n287 = err_n287 + 1;
      bad = 1;
    end
    if (n147_ref !== (n147_ref ^ n147_dut ^ n147_ref)) begin
      if (err_n147 == 0) et_n147 = $time;
      err_n147 = err_n147 + 1;
      bad = 1;
    end
    if (n637_ref !== (n637_ref ^ n637_dut ^ n637_ref)) begin
      if (err_n637 == 0) et_n637 = $time;
      err_n637 = err_n637 + 1;
      bad = 1;
    end
    if (n638_ref !== (n638_ref ^ n638_dut ^ n638_ref)) begin
      if (err_n638 == 0) et_n638 = $time;
      err_n638 = err_n638 + 1;
      bad = 1;
    end
    if (n795_ref !== (n795_ref ^ n795_dut ^ n795_ref)) begin
      if (err_n795 == 0) et_n795 = $time;
      err_n795 = err_n795 + 1;
      bad = 1;
    end
    if (n891_ref !== (n891_ref ^ n891_dut ^ n891_ref)) begin
      if (err_n891 == 0) et_n891 = $time;
      err_n891 = err_n891 + 1;
      bad = 1;
    end
    if (n082_ref !== (n082_ref ^ n082_dut ^ n082_ref)) begin
      if (err_n082 == 0) et_n082 = $time;
      err_n082 = err_n082 + 1;
      bad = 1;
    end
    if (n585_ref !== (n585_ref ^ n585_dut ^ n585_ref)) begin
      if (err_n585 == 0) et_n585 = $time;
      err_n585 = err_n585 + 1;
      bad = 1;
    end
    if (n167_ref !== (n167_ref ^ n167_dut ^ n167_ref)) begin
      if (err_n167 == 0) et_n167 = $time;
      err_n167 = err_n167 + 1;
      bad = 1;
    end
    if (n616_ref !== (n616_ref ^ n616_dut ^ n616_ref)) begin
      if (err_n616 == 0) et_n616 = $time;
      err_n616 = err_n616 + 1;
      bad = 1;
    end
    if (n193_ref !== (n193_ref ^ n193_dut ^ n193_ref)) begin
      if (err_n193 == 0) et_n193 = $time;
      err_n193 = err_n193 + 1;
      bad = 1;
    end
    if (n925_ref !== (n925_ref ^ n925_dut ^ n925_ref)) begin
      if (err_n925 == 0) et_n925 = $time;
      err_n925 = err_n925 + 1;
      bad = 1;
    end
    if (n766_ref !== (n766_ref ^ n766_dut ^ n766_ref)) begin
      if (err_n766 == 0) et_n766 = $time;
      err_n766 = err_n766 + 1;
      bad = 1;
    end
    if (n589_ref !== (n589_ref ^ n589_dut ^ n589_ref)) begin
      if (err_n589 == 0) et_n589 = $time;
      err_n589 = err_n589 + 1;
      bad = 1;
    end
    if (n734_ref !== (n734_ref ^ n734_dut ^ n734_ref)) begin
      if (err_n734 == 0) et_n734 = $time;
      err_n734 = err_n734 + 1;
      bad = 1;
    end
    if (n801_ref !== (n801_ref ^ n801_dut ^ n801_ref)) begin
      if (err_n801 == 0) et_n801 = $time;
      err_n801 = err_n801 + 1;
      bad = 1;
    end
    if (n717_ref !== (n717_ref ^ n717_dut ^ n717_ref)) begin
      if (err_n717 == 0) et_n717 = $time;
      err_n717 = err_n717 + 1;
      bad = 1;
    end
    if (n456_ref !== (n456_ref ^ n456_dut ^ n456_ref)) begin
      if (err_n456 == 0) et_n456 = $time;
      err_n456 = err_n456 + 1;
      bad = 1;
    end
    if (n965_ref !== (n965_ref ^ n965_dut ^ n965_ref)) begin
      if (err_n965 == 0) et_n965 = $time;
      err_n965 = err_n965 + 1;
      bad = 1;
    end
    if (n803_ref !== (n803_ref ^ n803_dut ^ n803_ref)) begin
      if (err_n803 == 0) et_n803 = $time;
      err_n803 = err_n803 + 1;
      bad = 1;
    end
    if (n554_ref !== (n554_ref ^ n554_dut ^ n554_ref)) begin
      if (err_n554 == 0) et_n554 = $time;
      err_n554 = err_n554 + 1;
      bad = 1;
    end
    if (n286_ref !== (n286_ref ^ n286_dut ^ n286_ref)) begin
      if (err_n286 == 0) et_n286 = $time;
      err_n286 = err_n286 + 1;
      bad = 1;
    end
    if (n378_ref !== (n378_ref ^ n378_dut ^ n378_ref)) begin
      if (err_n378 == 0) et_n378 = $time;
      err_n378 = err_n378 + 1;
      bad = 1;
    end
    if (n364_ref !== (n364_ref ^ n364_dut ^ n364_ref)) begin
      if (err_n364 == 0) et_n364 = $time;
      err_n364 = err_n364 + 1;
      bad = 1;
    end
    if (n154_ref !== (n154_ref ^ n154_dut ^ n154_ref)) begin
      if (err_n154 == 0) et_n154 = $time;
      err_n154 = err_n154 + 1;
      bad = 1;
    end
    if (n956_ref !== (n956_ref ^ n956_dut ^ n956_ref)) begin
      if (err_n956 == 0) et_n956 = $time;
      err_n956 = err_n956 + 1;
      bad = 1;
    end
    if (n433_ref !== (n433_ref ^ n433_dut ^ n433_ref)) begin
      if (err_n433 == 0) et_n433 = $time;
      err_n433 = err_n433 + 1;
      bad = 1;
    end
    if (n514_ref !== (n514_ref ^ n514_dut ^ n514_ref)) begin
      if (err_n514 == 0) et_n514 = $time;
      err_n514 = err_n514 + 1;
      bad = 1;
    end
    if (n512_ref !== (n512_ref ^ n512_dut ^ n512_ref)) begin
      if (err_n512 == 0) et_n512 = $time;
      err_n512 = err_n512 + 1;
      bad = 1;
    end
    if (n280_ref !== (n280_ref ^ n280_dut ^ n280_ref)) begin
      if (err_n280 == 0) et_n280 = $time;
      err_n280 = err_n280 + 1;
      bad = 1;
    end
    if (n233_ref !== (n233_ref ^ n233_dut ^ n233_ref)) begin
      if (err_n233 == 0) et_n233 = $time;
      err_n233 = err_n233 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n712_ref !== (n712_ref ^ n712_dut ^ n712_ref)) begin
      if (err_n712 == 0) et_n712 = $time;
      err_n712 = err_n712 + 1;
      bad = 1;
    end
    if (n072_ref !== (n072_ref ^ n072_dut ^ n072_ref)) begin
      if (err_n072 == 0) et_n072 = $time;
      err_n072 = err_n072 + 1;
      bad = 1;
    end
    if (n631_ref !== (n631_ref ^ n631_dut ^ n631_ref)) begin
      if (err_n631 == 0) et_n631 = $time;
      err_n631 = err_n631 + 1;
      bad = 1;
    end
    if (n351_ref !== (n351_ref ^ n351_dut ^ n351_ref)) begin
      if (err_n351 == 0) et_n351 = $time;
      err_n351 = err_n351 + 1;
      bad = 1;
    end
    if (n810_ref !== (n810_ref ^ n810_dut ^ n810_ref)) begin
      if (err_n810 == 0) et_n810 = $time;
      err_n810 = err_n810 + 1;
      bad = 1;
    end
    if (n245_ref !== (n245_ref ^ n245_dut ^ n245_ref)) begin
      if (err_n245 == 0) et_n245 = $time;
      err_n245 = err_n245 + 1;
      bad = 1;
    end
    if (n115_ref !== (n115_ref ^ n115_dut ^ n115_ref)) begin
      if (err_n115 == 0) et_n115 = $time;
      err_n115 = err_n115 + 1;
      bad = 1;
    end
    if (n188_ref !== (n188_ref ^ n188_dut ^ n188_ref)) begin
      if (err_n188 == 0) et_n188 = $time;
      err_n188 = err_n188 + 1;
      bad = 1;
    end
    if (n605_ref !== (n605_ref ^ n605_dut ^ n605_ref)) begin
      if (err_n605 == 0) et_n605 = $time;
      err_n605 = err_n605 + 1;
      bad = 1;
    end
    if (n440_ref !== (n440_ref ^ n440_dut ^ n440_ref)) begin
      if (err_n440 == 0) et_n440 = $time;
      err_n440 = err_n440 + 1;
      bad = 1;
    end
    if (n031_ref !== (n031_ref ^ n031_dut ^ n031_ref)) begin
      if (err_n031 == 0) et_n031 = $time;
      err_n031 = err_n031 + 1;
      bad = 1;
    end
    if (n106_ref !== (n106_ref ^ n106_dut ^ n106_ref)) begin
      if (err_n106 == 0) et_n106 = $time;
      err_n106 = err_n106 + 1;
      bad = 1;
    end
    if (n339_ref !== (n339_ref ^ n339_dut ^ n339_ref)) begin
      if (err_n339 == 0) et_n339 = $time;
      err_n339 = err_n339 + 1;
      bad = 1;
    end
    if (n759_ref !== (n759_ref ^ n759_dut ^ n759_ref)) begin
      if (err_n759 == 0) et_n759 = $time;
      err_n759 = err_n759 + 1;
      bad = 1;
    end
    if (n049_ref !== (n049_ref ^ n049_dut ^ n049_ref)) begin
      if (err_n049 == 0) et_n049 = $time;
      err_n049 = err_n049 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n573) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n573", err_n573, et_n573);
    if (err_n773) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n773", err_n773, et_n773);
    if (err_n029) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n029", err_n029, et_n029);
    if (err_n477) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n477", err_n477, et_n477);
    if (err_n340) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n340", err_n340, et_n340);
    if (err_n812) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n812", err_n812, et_n812);
    if (err_n429) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n429", err_n429, et_n429);
    if (err_n424) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n424", err_n424, et_n424);
    if (err_n817) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n817", err_n817, et_n817);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n303) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n303", err_n303, et_n303);
    if (err_n200) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n200", err_n200, et_n200);
    if (err_n274) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n274", err_n274, et_n274);
    if (err_n287) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n287", err_n287, et_n287);
    if (err_n147) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n147", err_n147, et_n147);
    if (err_n637) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n637", err_n637, et_n637);
    if (err_n638) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n638", err_n638, et_n638);
    if (err_n795) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n795", err_n795, et_n795);
    if (err_n891) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n891", err_n891, et_n891);
    if (err_n082) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n082", err_n082, et_n082);
    if (err_n585) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n585", err_n585, et_n585);
    if (err_n167) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n167", err_n167, et_n167);
    if (err_n616) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n616", err_n616, et_n616);
    if (err_n193) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n193", err_n193, et_n193);
    if (err_n925) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n925", err_n925, et_n925);
    if (err_n766) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n766", err_n766, et_n766);
    if (err_n589) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n589", err_n589, et_n589);
    if (err_n734) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n734", err_n734, et_n734);
    if (err_n801) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n801", err_n801, et_n801);
    if (err_n717) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n717", err_n717, et_n717);
    if (err_n456) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n456", err_n456, et_n456);
    if (err_n965) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n965", err_n965, et_n965);
    if (err_n803) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n803", err_n803, et_n803);
    if (err_n554) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n554", err_n554, et_n554);
    if (err_n286) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n286", err_n286, et_n286);
    if (err_n378) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n378", err_n378, et_n378);
    if (err_n364) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n364", err_n364, et_n364);
    if (err_n154) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n154", err_n154, et_n154);
    if (err_n956) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n956", err_n956, et_n956);
    if (err_n433) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n433", err_n433, et_n433);
    if (err_n514) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n514", err_n514, et_n514);
    if (err_n512) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n512", err_n512, et_n512);
    if (err_n280) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n280", err_n280, et_n280);
    if (err_n233) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n233", err_n233, et_n233);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n712) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n712", err_n712, et_n712);
    if (err_n072) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n072", err_n072, et_n072);
    if (err_n631) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n631", err_n631, et_n631);
    if (err_n351) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n351", err_n351, et_n351);
    if (err_n810) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n810", err_n810, et_n810);
    if (err_n245) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n245", err_n245, et_n245);
    if (err_n115) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n115", err_n115, et_n115);
    if (err_n188) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n188", err_n188, et_n188);
    if (err_n605) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n605", err_n605, et_n605);
    if (err_n440) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n440", err_n440, et_n440);
    if (err_n031) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n031", err_n031, et_n031);
    if (err_n106) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n106", err_n106, et_n106);
    if (err_n339) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n339", err_n339, et_n339);
    if (err_n759) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n759", err_n759, et_n759);
    if (err_n049) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n049", err_n049, et_n049);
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
