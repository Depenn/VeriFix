`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [7:0] n381;
  reg [7:0] n225;
  reg n563;
  reg n350;
  reg [99:0] n407;
  reg n634;
  reg n382;
  reg [3:0] n331;
  reg n743;
  reg n935;
  reg [7:0] n500;
  reg n283;
  reg n007;
  reg [3:0] n793;
  reg n332;
  reg n068;
  reg n901;
  reg n906;
  reg [2:0] n256;
  reg [3:0] n992;
  reg [99:0] n973;
  reg n246;
  reg n881;
  reg [3:0] n371;
  reg n927;
  reg n344;
  reg [3:0] n447;
  reg n313;
  reg [2:0] n862;
  reg n388;
  reg n960;
  reg n622;
  reg n456;
  reg n269;
  reg [15:0] n601;
  reg n688;
  reg [7:0] n515;
  reg [4:0] n554;
  reg n556;
  reg n987;
  reg n724;
  reg n795;
  reg [5:0] n880;
  reg n091;
  reg [7:0] n490;
  reg [1:0] n908;
  reg n665;
  reg n465;
  reg n300;
  reg n429;
  reg [7:0] n345;
  wire n470_ref;
  wire n470_dut;
  wire [31:0] n565_ref;
  wire [31:0] n565_dut;
  wire n677_ref;
  wire n677_dut;
  wire [3:0] n792_ref;
  wire [3:0] n792_dut;
  wire n848_ref;
  wire n848_dut;
  wire [7:0] n157_ref;
  wire [7:0] n157_dut;
  wire n944_ref;
  wire n944_dut;
  wire [1:0] n865_ref;
  wire [1:0] n865_dut;
  wire n140_ref;
  wire n140_dut;
  wire n419_ref;
  wire n419_dut;
  wire n095_ref;
  wire n095_dut;
  wire [7:0] n432_ref;
  wire [7:0] n432_dut;
  wire [15:0] n477_ref;
  wire [15:0] n477_dut;
  wire n411_ref;
  wire n411_dut;
  wire [7:0] n536_ref;
  wire [7:0] n536_dut;
  wire [99:0] n657_ref;
  wire [99:0] n657_dut;
  wire n304_ref;
  wire n304_dut;
  wire n513_ref;
  wire n513_dut;
  wire [7:0] n136_ref;
  wire [7:0] n136_dut;
  wire n076_ref;
  wire n076_dut;
  wire n089_ref;
  wire n089_dut;
  wire [24:0] n399_ref;
  wire [24:0] n399_dut;
  wire n838_ref;
  wire n838_dut;
  wire n863_ref;
  wire n863_dut;
  wire n316_ref;
  wire n316_dut;
  wire [7:0] n800_ref;
  wire [7:0] n800_dut;
  wire n326_ref;
  wire n326_dut;
  wire n750_ref;
  wire n750_dut;
  wire [7:0] n997_ref;
  wire [7:0] n997_dut;
  wire n603_ref;
  wire n603_dut;
  wire n632_ref;
  wire n632_dut;
  wire n056_ref;
  wire n056_dut;
  wire n578_ref;
  wire n578_dut;
  wire [3:0] n259_ref;
  wire [3:0] n259_dut;
  wire n486_ref;
  wire n486_dut;
  wire n850_ref;
  wire n850_dut;
  wire n439_ref;
  wire n439_dut;
  wire [7:0] n322_ref;
  wire [7:0] n322_dut;
  wire n118_ref;
  wire n118_dut;
  wire n090_ref;
  wire n090_dut;
  wire [3:0] n989_ref;
  wire [3:0] n989_dut;
  wire [3:0] n260_ref;
  wire [3:0] n260_dut;
  wire [9:0] n815_ref;
  wire [9:0] n815_dut;
  wire [7:0] n591_ref;
  wire [7:0] n591_dut;
  wire [7:0] n976_ref;
  wire [7:0] n976_dut;
  wire [99:0] n587_ref;
  wire [99:0] n587_dut;
  wire n075_ref;
  wire n075_dut;
  wire [2:0] n265_ref;
  wire [2:0] n265_dut;
  wire n593_ref;
  wire n593_dut;
  wire [31:0] n054_ref;
  wire [31:0] n054_dut;
  wire n035_ref;
  wire n035_dut;
  wire n748_ref;
  wire n748_dut;
  wire n783_ref;
  wire n783_dut;
  wire n946_ref;
  wire n946_dut;
  wire [31:0] n119_ref;
  wire [31:0] n119_dut;
  wire [4:0] n697_ref;
  wire [4:0] n697_dut;
  wire n583_ref;
  wire n583_dut;
  wire n972_ref;
  wire n972_dut;
  wire n847_ref;
  wire n847_dut;
  wire [3:0] n670_ref;
  wire [3:0] n670_dut;
  wire n137_ref;
  wire n137_dut;
  wire [1:0] n485_ref;
  wire [1:0] n485_dut;
  wire n403_ref;
  wire n403_dut;
  wire n820_ref;
  wire n820_dut;

  RefModule good1 (.clk(clk), .n381(n381), .n225(n225), .n563(n563), .n350(n350), .n407(n407), .n634(n634), .n382(n382), .n331(n331), .n743(n743), .n935(n935), .n500(n500), .n283(n283), .n007(n007), .n793(n793), .n332(n332), .n068(n068), .n901(n901), .n906(n906), .n256(n256), .n992(n992), .n973(n973), .n246(n246), .n881(n881), .n371(n371), .n927(n927), .n344(n344), .n447(n447), .n313(n313), .n862(n862), .n388(n388), .n960(n960), .n622(n622), .n456(n456), .n269(n269), .n601(n601), .n688(n688), .n515(n515), .n554(n554), .n556(n556), .n987(n987), .n724(n724), .n795(n795), .n880(n880), .n091(n091), .n490(n490), .n908(n908), .n665(n665), .n465(n465), .n300(n300), .n429(n429), .n345(n345), .n470(n470_ref), .n565(n565_ref), .n677(n677_ref), .n792(n792_ref), .n848(n848_ref), .n157(n157_ref), .n944(n944_ref), .n865(n865_ref), .n140(n140_ref), .n419(n419_ref), .n095(n095_ref), .n432(n432_ref), .n477(n477_ref), .n411(n411_ref), .n536(n536_ref), .n657(n657_ref), .n304(n304_ref), .n513(n513_ref), .n136(n136_ref), .n076(n076_ref), .n089(n089_ref), .n399(n399_ref), .n838(n838_ref), .n863(n863_ref), .n316(n316_ref), .n800(n800_ref), .n326(n326_ref), .n750(n750_ref), .n997(n997_ref), .n603(n603_ref), .n632(n632_ref), .n056(n056_ref), .n578(n578_ref), .n259(n259_ref), .n486(n486_ref), .n850(n850_ref), .n439(n439_ref), .n322(n322_ref), .n118(n118_ref), .n090(n090_ref), .n989(n989_ref), .n260(n260_ref), .n815(n815_ref), .n591(n591_ref), .n976(n976_ref), .n587(n587_ref), .n075(n075_ref), .n265(n265_ref), .n593(n593_ref), .n054(n054_ref), .n035(n035_ref), .n748(n748_ref), .n783(n783_ref), .n946(n946_ref), .n119(n119_ref), .n697(n697_ref), .n583(n583_ref), .n972(n972_ref), .n847(n847_ref), .n670(n670_ref), .n137(n137_ref), .n485(n485_ref), .n403(n403_ref), .n820(n820_ref));
  TopModule top_module1 (.clk(clk), .n381(n381), .n225(n225), .n563(n563), .n350(n350), .n407(n407), .n634(n634), .n382(n382), .n331(n331), .n743(n743), .n935(n935), .n500(n500), .n283(n283), .n007(n007), .n793(n793), .n332(n332), .n068(n068), .n901(n901), .n906(n906), .n256(n256), .n992(n992), .n973(n973), .n246(n246), .n881(n881), .n371(n371), .n927(n927), .n344(n344), .n447(n447), .n313(n313), .n862(n862), .n388(n388), .n960(n960), .n622(n622), .n456(n456), .n269(n269), .n601(n601), .n688(n688), .n515(n515), .n554(n554), .n556(n556), .n987(n987), .n724(n724), .n795(n795), .n880(n880), .n091(n091), .n490(n490), .n908(n908), .n665(n665), .n465(n465), .n300(n300), .n429(n429), .n345(n345), .n470(n470_dut), .n565(n565_dut), .n677(n677_dut), .n792(n792_dut), .n848(n848_dut), .n157(n157_dut), .n944(n944_dut), .n865(n865_dut), .n140(n140_dut), .n419(n419_dut), .n095(n095_dut), .n432(n432_dut), .n477(n477_dut), .n411(n411_dut), .n536(n536_dut), .n657(n657_dut), .n304(n304_dut), .n513(n513_dut), .n136(n136_dut), .n076(n076_dut), .n089(n089_dut), .n399(n399_dut), .n838(n838_dut), .n863(n863_dut), .n316(n316_dut), .n800(n800_dut), .n326(n326_dut), .n750(n750_dut), .n997(n997_dut), .n603(n603_dut), .n632(n632_dut), .n056(n056_dut), .n578(n578_dut), .n259(n259_dut), .n486(n486_dut), .n850(n850_dut), .n439(n439_dut), .n322(n322_dut), .n118(n118_dut), .n090(n090_dut), .n989(n989_dut), .n260(n260_dut), .n815(n815_dut), .n591(n591_dut), .n976(n976_dut), .n587(n587_dut), .n075(n075_dut), .n265(n265_dut), .n593(n593_dut), .n054(n054_dut), .n035(n035_dut), .n748(n748_dut), .n783(n783_dut), .n946(n946_dut), .n119(n119_dut), .n697(n697_dut), .n583(n583_dut), .n972(n972_dut), .n847(n847_dut), .n670(n670_dut), .n137(n137_dut), .n485(n485_dut), .n403(n403_dut), .n820(n820_dut));

  initial begin
    n381 = $random(sd);
    n225 = $random(sd);
    n563 = $random(sd);
    n350 = $random(sd);
    n407 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n634 = $random(sd);
    n382 = $random(sd);
    n331 = $random(sd);
    n743 = $random(sd);
    n935 = $random(sd);
    n500 = $random(sd);
    n283 = $random(sd);
    n007 = $random(sd);
    n793 = $random(sd);
    n332 = $random(sd);
    n068 = $random(sd);
    n901 = $random(sd);
    n906 = 1'b0;
    n256 = $random(sd);
    n992 = $random(sd);
    n973 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n246 = $random(sd);
    n881 = $random(sd);
    n371 = $random(sd);
    n927 = 1'b1;
    n344 = $random(sd);
    n447 = $random(sd);
    n313 = $random(sd);
    n862 = $random(sd);
    n388 = $random(sd);
    n960 = $random(sd);
    n622 = 1'b1;
    n456 = $random(sd);
    n269 = 1'b1;
    n601 = $random(sd);
    n688 = $random(sd);
    n515 = $random(sd);
    n554 = $random(sd);
    n556 = $random(sd);
    n987 = 1'b1;
    n724 = 1'b1;
    n795 = $random(sd);
    n880 = $random(sd);
    n091 = 1'b1;
    n490 = $random(sd);
    n908 = $random(sd);
    n665 = $random(sd);
    n465 = $random(sd);
    n300 = $random(sd);
    n429 = $random(sd);
    n345 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n381 <= $random(sd);
      n225 <= $random(sd);
      n563 <= $random(sd);
      n350 <= $random(sd);
      n407 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n634 <= $random(sd);
      n382 <= $random(sd);
      n331 <= $random(sd);
      n743 <= $random(sd);
      n935 <= $random(sd);
      n500 <= $random(sd);
      n283 <= $random(sd);
      n007 <= $random(sd);
      n793 <= $random(sd);
      n332 <= $random(sd);
      n068 <= $random(sd);
      n901 <= $random(sd);
      n906 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n256 <= $random(sd);
      n992 <= $random(sd);
      n973 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n246 <= $random(sd);
      n881 <= $random(sd);
      n371 <= $random(sd);
      n927 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n344 <= $random(sd);
      n447 <= $random(sd);
      n313 <= $random(sd);
      n862 <= $random(sd);
      n388 <= $random(sd);
      n960 <= $random(sd);
      n622 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n456 <= $random(sd);
      n269 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n601 <= $random(sd);
      n688 <= $random(sd);
      n515 <= $random(sd);
      n554 <= $random(sd);
      n556 <= $random(sd);
      n987 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n724 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n795 <= $random(sd);
      n880 <= $random(sd);
      n091 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n490 <= $random(sd);
      n908 <= $random(sd);
      n665 <= $random(sd);
      n465 <= $random(sd);
      n300 <= $random(sd);
      n429 <= $random(sd);
      n345 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n470 = 0, et_n470 = 0;
  integer err_n565 = 0, et_n565 = 0;
  integer err_n677 = 0, et_n677 = 0;
  integer err_n792 = 0, et_n792 = 0;
  integer err_n848 = 0, et_n848 = 0;
  integer err_n157 = 0, et_n157 = 0;
  integer err_n944 = 0, et_n944 = 0;
  integer err_n865 = 0, et_n865 = 0;
  integer err_n140 = 0, et_n140 = 0;
  integer err_n419 = 0, et_n419 = 0;
  integer err_n095 = 0, et_n095 = 0;
  integer err_n432 = 0, et_n432 = 0;
  integer err_n477 = 0, et_n477 = 0;
  integer err_n411 = 0, et_n411 = 0;
  integer err_n536 = 0, et_n536 = 0;
  integer err_n657 = 0, et_n657 = 0;
  integer err_n304 = 0, et_n304 = 0;
  integer err_n513 = 0, et_n513 = 0;
  integer err_n136 = 0, et_n136 = 0;
  integer err_n076 = 0, et_n076 = 0;
  integer err_n089 = 0, et_n089 = 0;
  integer err_n399 = 0, et_n399 = 0;
  integer err_n838 = 0, et_n838 = 0;
  integer err_n863 = 0, et_n863 = 0;
  integer err_n316 = 0, et_n316 = 0;
  integer err_n800 = 0, et_n800 = 0;
  integer err_n326 = 0, et_n326 = 0;
  integer err_n750 = 0, et_n750 = 0;
  integer err_n997 = 0, et_n997 = 0;
  integer err_n603 = 0, et_n603 = 0;
  integer err_n632 = 0, et_n632 = 0;
  integer err_n056 = 0, et_n056 = 0;
  integer err_n578 = 0, et_n578 = 0;
  integer err_n259 = 0, et_n259 = 0;
  integer err_n486 = 0, et_n486 = 0;
  integer err_n850 = 0, et_n850 = 0;
  integer err_n439 = 0, et_n439 = 0;
  integer err_n322 = 0, et_n322 = 0;
  integer err_n118 = 0, et_n118 = 0;
  integer err_n090 = 0, et_n090 = 0;
  integer err_n989 = 0, et_n989 = 0;
  integer err_n260 = 0, et_n260 = 0;
  integer err_n815 = 0, et_n815 = 0;
  integer err_n591 = 0, et_n591 = 0;
  integer err_n976 = 0, et_n976 = 0;
  integer err_n587 = 0, et_n587 = 0;
  integer err_n075 = 0, et_n075 = 0;
  integer err_n265 = 0, et_n265 = 0;
  integer err_n593 = 0, et_n593 = 0;
  integer err_n054 = 0, et_n054 = 0;
  integer err_n035 = 0, et_n035 = 0;
  integer err_n748 = 0, et_n748 = 0;
  integer err_n783 = 0, et_n783 = 0;
  integer err_n946 = 0, et_n946 = 0;
  integer err_n119 = 0, et_n119 = 0;
  integer err_n697 = 0, et_n697 = 0;
  integer err_n583 = 0, et_n583 = 0;
  integer err_n972 = 0, et_n972 = 0;
  integer err_n847 = 0, et_n847 = 0;
  integer err_n670 = 0, et_n670 = 0;
  integer err_n137 = 0, et_n137 = 0;
  integer err_n485 = 0, et_n485 = 0;
  integer err_n403 = 0, et_n403 = 0;
  integer err_n820 = 0, et_n820 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n470_ref !== (n470_ref ^ n470_dut ^ n470_ref)) begin
      if (err_n470 == 0) et_n470 = $time;
      err_n470 = err_n470 + 1;
      bad = 1;
    end
    if (n565_ref !== (n565_ref ^ n565_dut ^ n565_ref)) begin
      if (err_n565 == 0) et_n565 = $time;
      err_n565 = err_n565 + 1;
      bad = 1;
    end
    if (n677_ref !== (n677_ref ^ n677_dut ^ n677_ref)) begin
      if (err_n677 == 0) et_n677 = $time;
      err_n677 = err_n677 + 1;
      bad = 1;
    end
    if (n792_ref !== (n792_ref ^ n792_dut ^ n792_ref)) begin
      if (err_n792 == 0) et_n792 = $time;
      err_n792 = err_n792 + 1;
      bad = 1;
    end
    if (n848_ref !== (n848_ref ^ n848_dut ^ n848_ref)) begin
      if (err_n848 == 0) et_n848 = $time;
      err_n848 = err_n848 + 1;
      bad = 1;
    end
    if (n157_ref !== (n157_ref ^ n157_dut ^ n157_ref)) begin
      if (err_n157 == 0) et_n157 = $time;
      err_n157 = err_n157 + 1;
      bad = 1;
    end
    if (n944_ref !== (n944_ref ^ n944_dut ^ n944_ref)) begin
      if (err_n944 == 0) et_n944 = $time;
      err_n944 = err_n944 + 1;
      bad = 1;
    end
    if (n865_ref !== (n865_ref ^ n865_dut ^ n865_ref)) begin
      if (err_n865 == 0) et_n865 = $time;
      err_n865 = err_n865 + 1;
      bad = 1;
    end
    if (n140_ref !== (n140_ref ^ n140_dut ^ n140_ref)) begin
      if (err_n140 == 0) et_n140 = $time;
      err_n140 = err_n140 + 1;
      bad = 1;
    end
    if (n419_ref !== (n419_ref ^ n419_dut ^ n419_ref)) begin
      if (err_n419 == 0) et_n419 = $time;
      err_n419 = err_n419 + 1;
      bad = 1;
    end
    if (n095_ref !== (n095_ref ^ n095_dut ^ n095_ref)) begin
      if (err_n095 == 0) et_n095 = $time;
      err_n095 = err_n095 + 1;
      bad = 1;
    end
    if (n432_ref !== (n432_ref ^ n432_dut ^ n432_ref)) begin
      if (err_n432 == 0) et_n432 = $time;
      err_n432 = err_n432 + 1;
      bad = 1;
    end
    if (n477_ref !== (n477_ref ^ n477_dut ^ n477_ref)) begin
      if (err_n477 == 0) et_n477 = $time;
      err_n477 = err_n477 + 1;
      bad = 1;
    end
    if (n411_ref !== (n411_ref ^ n411_dut ^ n411_ref)) begin
      if (err_n411 == 0) et_n411 = $time;
      err_n411 = err_n411 + 1;
      bad = 1;
    end
    if (n536_ref !== (n536_ref ^ n536_dut ^ n536_ref)) begin
      if (err_n536 == 0) et_n536 = $time;
      err_n536 = err_n536 + 1;
      bad = 1;
    end
    if (n657_ref !== (n657_ref ^ n657_dut ^ n657_ref)) begin
      if (err_n657 == 0) et_n657 = $time;
      err_n657 = err_n657 + 1;
      bad = 1;
    end
    if (n304_ref !== (n304_ref ^ n304_dut ^ n304_ref)) begin
      if (err_n304 == 0) et_n304 = $time;
      err_n304 = err_n304 + 1;
      bad = 1;
    end
    if (n513_ref !== (n513_ref ^ n513_dut ^ n513_ref)) begin
      if (err_n513 == 0) et_n513 = $time;
      err_n513 = err_n513 + 1;
      bad = 1;
    end
    if (n136_ref !== (n136_ref ^ n136_dut ^ n136_ref)) begin
      if (err_n136 == 0) et_n136 = $time;
      err_n136 = err_n136 + 1;
      bad = 1;
    end
    if (n076_ref !== (n076_ref ^ n076_dut ^ n076_ref)) begin
      if (err_n076 == 0) et_n076 = $time;
      err_n076 = err_n076 + 1;
      bad = 1;
    end
    if (n089_ref !== (n089_ref ^ n089_dut ^ n089_ref)) begin
      if (err_n089 == 0) et_n089 = $time;
      err_n089 = err_n089 + 1;
      bad = 1;
    end
    if (n399_ref !== (n399_ref ^ n399_dut ^ n399_ref)) begin
      if (err_n399 == 0) et_n399 = $time;
      err_n399 = err_n399 + 1;
      bad = 1;
    end
    if (n838_ref !== (n838_ref ^ n838_dut ^ n838_ref)) begin
      if (err_n838 == 0) et_n838 = $time;
      err_n838 = err_n838 + 1;
      bad = 1;
    end
    if (n863_ref !== (n863_ref ^ n863_dut ^ n863_ref)) begin
      if (err_n863 == 0) et_n863 = $time;
      err_n863 = err_n863 + 1;
      bad = 1;
    end
    if (n316_ref !== (n316_ref ^ n316_dut ^ n316_ref)) begin
      if (err_n316 == 0) et_n316 = $time;
      err_n316 = err_n316 + 1;
      bad = 1;
    end
    if (n800_ref !== (n800_ref ^ n800_dut ^ n800_ref)) begin
      if (err_n800 == 0) et_n800 = $time;
      err_n800 = err_n800 + 1;
      bad = 1;
    end
    if (n326_ref !== (n326_ref ^ n326_dut ^ n326_ref)) begin
      if (err_n326 == 0) et_n326 = $time;
      err_n326 = err_n326 + 1;
      bad = 1;
    end
    if (n750_ref !== (n750_ref ^ n750_dut ^ n750_ref)) begin
      if (err_n750 == 0) et_n750 = $time;
      err_n750 = err_n750 + 1;
      bad = 1;
    end
    if (n997_ref !== (n997_ref ^ n997_dut ^ n997_ref)) begin
      if (err_n997 == 0) et_n997 = $time;
      err_n997 = err_n997 + 1;
      bad = 1;
    end
    if (n603_ref !== (n603_ref ^ n603_dut ^ n603_ref)) begin
      if (err_n603 == 0) et_n603 = $time;
      err_n603 = err_n603 + 1;
      bad = 1;
    end
    if (n632_ref !== (n632_ref ^ n632_dut ^ n632_ref)) begin
      if (err_n632 == 0) et_n632 = $time;
      err_n632 = err_n632 + 1;
      bad = 1;
    end
    if (n056_ref !== (n056_ref ^ n056_dut ^ n056_ref)) begin
      if (err_n056 == 0) et_n056 = $time;
      err_n056 = err_n056 + 1;
      bad = 1;
    end
    if (n578_ref !== (n578_ref ^ n578_dut ^ n578_ref)) begin
      if (err_n578 == 0) et_n578 = $time;
      err_n578 = err_n578 + 1;
      bad = 1;
    end
    if (n259_ref !== (n259_ref ^ n259_dut ^ n259_ref)) begin
      if (err_n259 == 0) et_n259 = $time;
      err_n259 = err_n259 + 1;
      bad = 1;
    end
    if (n486_ref !== (n486_ref ^ n486_dut ^ n486_ref)) begin
      if (err_n486 == 0) et_n486 = $time;
      err_n486 = err_n486 + 1;
      bad = 1;
    end
    if (n850_ref !== (n850_ref ^ n850_dut ^ n850_ref)) begin
      if (err_n850 == 0) et_n850 = $time;
      err_n850 = err_n850 + 1;
      bad = 1;
    end
    if (n439_ref !== (n439_ref ^ n439_dut ^ n439_ref)) begin
      if (err_n439 == 0) et_n439 = $time;
      err_n439 = err_n439 + 1;
      bad = 1;
    end
    if (n322_ref !== (n322_ref ^ n322_dut ^ n322_ref)) begin
      if (err_n322 == 0) et_n322 = $time;
      err_n322 = err_n322 + 1;
      bad = 1;
    end
    if (n118_ref !== (n118_ref ^ n118_dut ^ n118_ref)) begin
      if (err_n118 == 0) et_n118 = $time;
      err_n118 = err_n118 + 1;
      bad = 1;
    end
    if (n090_ref !== (n090_ref ^ n090_dut ^ n090_ref)) begin
      if (err_n090 == 0) et_n090 = $time;
      err_n090 = err_n090 + 1;
      bad = 1;
    end
    if (n989_ref !== (n989_ref ^ n989_dut ^ n989_ref)) begin
      if (err_n989 == 0) et_n989 = $time;
      err_n989 = err_n989 + 1;
      bad = 1;
    end
    if (n260_ref !== (n260_ref ^ n260_dut ^ n260_ref)) begin
      if (err_n260 == 0) et_n260 = $time;
      err_n260 = err_n260 + 1;
      bad = 1;
    end
    if (n815_ref !== (n815_ref ^ n815_dut ^ n815_ref)) begin
      if (err_n815 == 0) et_n815 = $time;
      err_n815 = err_n815 + 1;
      bad = 1;
    end
    if (n591_ref !== (n591_ref ^ n591_dut ^ n591_ref)) begin
      if (err_n591 == 0) et_n591 = $time;
      err_n591 = err_n591 + 1;
      bad = 1;
    end
    if (n976_ref !== (n976_ref ^ n976_dut ^ n976_ref)) begin
      if (err_n976 == 0) et_n976 = $time;
      err_n976 = err_n976 + 1;
      bad = 1;
    end
    if (n587_ref !== (n587_ref ^ n587_dut ^ n587_ref)) begin
      if (err_n587 == 0) et_n587 = $time;
      err_n587 = err_n587 + 1;
      bad = 1;
    end
    if (n075_ref !== (n075_ref ^ n075_dut ^ n075_ref)) begin
      if (err_n075 == 0) et_n075 = $time;
      err_n075 = err_n075 + 1;
      bad = 1;
    end
    if (n265_ref !== (n265_ref ^ n265_dut ^ n265_ref)) begin
      if (err_n265 == 0) et_n265 = $time;
      err_n265 = err_n265 + 1;
      bad = 1;
    end
    if (n593_ref !== (n593_ref ^ n593_dut ^ n593_ref)) begin
      if (err_n593 == 0) et_n593 = $time;
      err_n593 = err_n593 + 1;
      bad = 1;
    end
    if (n054_ref !== (n054_ref ^ n054_dut ^ n054_ref)) begin
      if (err_n054 == 0) et_n054 = $time;
      err_n054 = err_n054 + 1;
      bad = 1;
    end
    if (n035_ref !== (n035_ref ^ n035_dut ^ n035_ref)) begin
      if (err_n035 == 0) et_n035 = $time;
      err_n035 = err_n035 + 1;
      bad = 1;
    end
    if (n748_ref !== (n748_ref ^ n748_dut ^ n748_ref)) begin
      if (err_n748 == 0) et_n748 = $time;
      err_n748 = err_n748 + 1;
      bad = 1;
    end
    if (n783_ref !== (n783_ref ^ n783_dut ^ n783_ref)) begin
      if (err_n783 == 0) et_n783 = $time;
      err_n783 = err_n783 + 1;
      bad = 1;
    end
    if (n946_ref !== (n946_ref ^ n946_dut ^ n946_ref)) begin
      if (err_n946 == 0) et_n946 = $time;
      err_n946 = err_n946 + 1;
      bad = 1;
    end
    if (n119_ref !== (n119_ref ^ n119_dut ^ n119_ref)) begin
      if (err_n119 == 0) et_n119 = $time;
      err_n119 = err_n119 + 1;
      bad = 1;
    end
    if (n697_ref !== (n697_ref ^ n697_dut ^ n697_ref)) begin
      if (err_n697 == 0) et_n697 = $time;
      err_n697 = err_n697 + 1;
      bad = 1;
    end
    if (n583_ref !== (n583_ref ^ n583_dut ^ n583_ref)) begin
      if (err_n583 == 0) et_n583 = $time;
      err_n583 = err_n583 + 1;
      bad = 1;
    end
    if (n972_ref !== (n972_ref ^ n972_dut ^ n972_ref)) begin
      if (err_n972 == 0) et_n972 = $time;
      err_n972 = err_n972 + 1;
      bad = 1;
    end
    if (n847_ref !== (n847_ref ^ n847_dut ^ n847_ref)) begin
      if (err_n847 == 0) et_n847 = $time;
      err_n847 = err_n847 + 1;
      bad = 1;
    end
    if (n670_ref !== (n670_ref ^ n670_dut ^ n670_ref)) begin
      if (err_n670 == 0) et_n670 = $time;
      err_n670 = err_n670 + 1;
      bad = 1;
    end
    if (n137_ref !== (n137_ref ^ n137_dut ^ n137_ref)) begin
      if (err_n137 == 0) et_n137 = $time;
      err_n137 = err_n137 + 1;
      bad = 1;
    end
    if (n485_ref !== (n485_ref ^ n485_dut ^ n485_ref)) begin
      if (err_n485 == 0) et_n485 = $time;
      err_n485 = err_n485 + 1;
      bad = 1;
    end
    if (n403_ref !== (n403_ref ^ n403_dut ^ n403_ref)) begin
      if (err_n403 == 0) et_n403 = $time;
      err_n403 = err_n403 + 1;
      bad = 1;
    end
    if (n820_ref !== (n820_ref ^ n820_dut ^ n820_ref)) begin
      if (err_n820 == 0) et_n820 = $time;
      err_n820 = err_n820 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n470) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n470", err_n470, et_n470);
    if (err_n565) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n565", err_n565, et_n565);
    if (err_n677) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n677", err_n677, et_n677);
    if (err_n792) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n792", err_n792, et_n792);
    if (err_n848) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n848", err_n848, et_n848);
    if (err_n157) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n157", err_n157, et_n157);
    if (err_n944) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n944", err_n944, et_n944);
    if (err_n865) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n865", err_n865, et_n865);
    if (err_n140) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n140", err_n140, et_n140);
    if (err_n419) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n419", err_n419, et_n419);
    if (err_n095) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n095", err_n095, et_n095);
    if (err_n432) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n432", err_n432, et_n432);
    if (err_n477) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n477", err_n477, et_n477);
    if (err_n411) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n411", err_n411, et_n411);
    if (err_n536) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n536", err_n536, et_n536);
    if (err_n657) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n657", err_n657, et_n657);
    if (err_n304) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n304", err_n304, et_n304);
    if (err_n513) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n513", err_n513, et_n513);
    if (err_n136) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n136", err_n136, et_n136);
    if (err_n076) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n076", err_n076, et_n076);
    if (err_n089) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n089", err_n089, et_n089);
    if (err_n399) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n399", err_n399, et_n399);
    if (err_n838) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n838", err_n838, et_n838);
    if (err_n863) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n863", err_n863, et_n863);
    if (err_n316) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n316", err_n316, et_n316);
    if (err_n800) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n800", err_n800, et_n800);
    if (err_n326) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n326", err_n326, et_n326);
    if (err_n750) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n750", err_n750, et_n750);
    if (err_n997) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n997", err_n997, et_n997);
    if (err_n603) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n603", err_n603, et_n603);
    if (err_n632) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n632", err_n632, et_n632);
    if (err_n056) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n056", err_n056, et_n056);
    if (err_n578) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n578", err_n578, et_n578);
    if (err_n259) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n259", err_n259, et_n259);
    if (err_n486) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n486", err_n486, et_n486);
    if (err_n850) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n850", err_n850, et_n850);
    if (err_n439) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n439", err_n439, et_n439);
    if (err_n322) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n322", err_n322, et_n322);
    if (err_n118) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n118", err_n118, et_n118);
    if (err_n090) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n090", err_n090, et_n090);
    if (err_n989) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n989", err_n989, et_n989);
    if (err_n260) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n260", err_n260, et_n260);
    if (err_n815) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n815", err_n815, et_n815);
    if (err_n591) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n591", err_n591, et_n591);
    if (err_n976) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n976", err_n976, et_n976);
    if (err_n587) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n587", err_n587, et_n587);
    if (err_n075) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n075", err_n075, et_n075);
    if (err_n265) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n265", err_n265, et_n265);
    if (err_n593) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n593", err_n593, et_n593);
    if (err_n054) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n054", err_n054, et_n054);
    if (err_n035) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n035", err_n035, et_n035);
    if (err_n748) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n748", err_n748, et_n748);
    if (err_n783) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n783", err_n783, et_n783);
    if (err_n946) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n946", err_n946, et_n946);
    if (err_n119) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n119", err_n119, et_n119);
    if (err_n697) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n697", err_n697, et_n697);
    if (err_n583) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n583", err_n583, et_n583);
    if (err_n972) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n972", err_n972, et_n972);
    if (err_n847) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n847", err_n847, et_n847);
    if (err_n670) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n670", err_n670, et_n670);
    if (err_n137) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n137", err_n137, et_n137);
    if (err_n485) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n485", err_n485, et_n485);
    if (err_n403) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n403", err_n403, et_n403);
    if (err_n820) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n820", err_n820, et_n820);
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
