`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [255:0] n251;
  reg [15:0] n466;
  reg [1023:0] n908;
  reg n427;
  reg [3:0] n412;
  reg n426;
  reg [31:0] n561;
  reg [3:0] n584;
  reg n939;
  reg n009;
  reg [15:0] n114;
  reg [7:0] n022;
  reg [15:0] n628;
  reg n273;
  reg n345;
  reg [1:0] n347;
  reg n632;
  reg [15:0] n842;
  reg [15:0] n624;
  reg n357;
  reg n316;
  reg n580;
  reg n170;
  reg [2:0] n139;
  reg n381;
  reg [15:0] n289;
  reg [7:0] n676;
  reg n652;
  reg n338;
  reg [15:0] n894;
  reg n496;
  reg n680;
  reg n295;
  reg n755;
  reg n376;
  reg [3:0] n960;
  reg n651;
  reg n456;
  reg [15:0] n925;
  reg [1:0] n510;
  reg n313;
  reg n591;
  reg n821;
  reg [99:0] n880;
  reg [1:0] n725;
  reg [511:0] n553;
  reg n588;
  reg [31:0] n568;
  reg n913;
  reg [7:0] n604;
  reg n382;
  reg [3:0] n715;
  reg n147;
  reg n025;
  reg [7:0] n773;
  reg n567;
  reg n089;
  reg [3:0] n817;
  reg n488;
  reg [15:0] n362;
  reg [1:0] n981;
  reg n485;
  reg n285;
  reg [99:0] n517;
  reg n181;
  reg n714;
  wire [3:0] n203_ref;
  wire [3:0] n203_dut;
  wire n354_ref;
  wire n354_dut;
  wire n087_ref;
  wire n087_dut;
  wire n439_ref;
  wire n439_dut;
  wire n109_ref;
  wire n109_dut;
  wire n184_ref;
  wire n184_dut;
  wire n434_ref;
  wire n434_dut;
  wire n136_ref;
  wire n136_dut;
  wire [31:0] n811_ref;
  wire [31:0] n811_dut;
  wire n476_ref;
  wire n476_dut;
  wire n629_ref;
  wire n629_dut;
  wire n694_ref;
  wire n694_dut;
  wire n737_ref;
  wire n737_dut;
  wire n387_ref;
  wire n387_dut;
  wire n155_ref;
  wire n155_dut;
  wire [99:0] n613_ref;
  wire [99:0] n613_dut;
  wire [3:0] n830_ref;
  wire [3:0] n830_dut;
  wire [99:0] n287_ref;
  wire [99:0] n287_dut;
  wire n320_ref;
  wire n320_dut;
  wire n549_ref;
  wire n549_dut;
  wire n520_ref;
  wire n520_dut;
  wire n148_ref;
  wire n148_dut;
  wire n987_ref;
  wire n987_dut;
  wire n091_ref;
  wire n091_dut;
  wire [3:0] n641_ref;
  wire [3:0] n641_dut;
  wire [9:0] n698_ref;
  wire [9:0] n698_dut;
  wire [24:0] n703_ref;
  wire [24:0] n703_dut;
  wire n713_ref;
  wire n713_dut;
  wire n065_ref;
  wire n065_dut;
  wire n918_ref;
  wire n918_dut;
  wire [1:0] n882_ref;
  wire [1:0] n882_dut;
  wire n980_ref;
  wire n980_dut;
  wire n041_ref;
  wire n041_dut;
  wire n717_ref;
  wire n717_dut;
  wire [3:0] n716_ref;
  wire [3:0] n716_dut;
  wire [7:0] n177_ref;
  wire [7:0] n177_dut;
  wire n531_ref;
  wire n531_dut;
  wire n912_ref;
  wire n912_dut;
  wire n638_ref;
  wire n638_dut;
  wire n786_ref;
  wire n786_dut;
  wire n826_ref;
  wire n826_dut;
  wire [1:0] n200_ref;
  wire [1:0] n200_dut;
  wire [3:0] n370_ref;
  wire [3:0] n370_dut;
  wire [31:0] n254_ref;
  wire [31:0] n254_dut;
  wire n219_ref;
  wire n219_dut;
  wire n955_ref;
  wire n955_dut;
  wire n647_ref;
  wire n647_dut;
  wire n356_ref;
  wire n356_dut;
  wire [2:0] n101_ref;
  wire [2:0] n101_dut;
  wire [3:0] n429_ref;
  wire [3:0] n429_dut;
  wire n470_ref;
  wire n470_dut;
  wire n529_ref;
  wire n529_dut;
  wire n781_ref;
  wire n781_dut;
  wire [15:0] n750_ref;
  wire [15:0] n750_dut;
  wire [99:0] n422_ref;
  wire [99:0] n422_dut;
  wire n780_ref;
  wire n780_dut;
  wire [511:0] n224_ref;
  wire [511:0] n224_dut;
  wire n189_ref;
  wire n189_dut;
  wire n317_ref;
  wire n317_dut;
  wire [3:0] n537_ref;
  wire [3:0] n537_dut;
  wire n753_ref;
  wire n753_dut;

  RefModule good1 (.clk(clk), .n251(n251), .n466(n466), .n908(n908), .n427(n427), .n412(n412), .n426(n426), .n561(n561), .n584(n584), .n939(n939), .n009(n009), .n114(n114), .n022(n022), .n628(n628), .n273(n273), .n345(n345), .n347(n347), .n632(n632), .n842(n842), .n624(n624), .n357(n357), .n316(n316), .n580(n580), .n170(n170), .n139(n139), .n381(n381), .n289(n289), .n676(n676), .n652(n652), .n338(n338), .n894(n894), .n496(n496), .n680(n680), .n295(n295), .n755(n755), .n376(n376), .n960(n960), .n651(n651), .n456(n456), .n925(n925), .n510(n510), .n313(n313), .n591(n591), .n821(n821), .n880(n880), .n725(n725), .n553(n553), .n588(n588), .n568(n568), .n913(n913), .n604(n604), .n382(n382), .n715(n715), .n147(n147), .n025(n025), .n773(n773), .n567(n567), .n089(n089), .n817(n817), .n488(n488), .n362(n362), .n981(n981), .n485(n485), .n285(n285), .n517(n517), .n181(n181), .n714(n714), .n203(n203_ref), .n354(n354_ref), .n087(n087_ref), .n439(n439_ref), .n109(n109_ref), .n184(n184_ref), .n434(n434_ref), .n136(n136_ref), .n811(n811_ref), .n476(n476_ref), .n629(n629_ref), .n694(n694_ref), .n737(n737_ref), .n387(n387_ref), .n155(n155_ref), .n613(n613_ref), .n830(n830_ref), .n287(n287_ref), .n320(n320_ref), .n549(n549_ref), .n520(n520_ref), .n148(n148_ref), .n987(n987_ref), .n091(n091_ref), .n641(n641_ref), .n698(n698_ref), .n703(n703_ref), .n713(n713_ref), .n065(n065_ref), .n918(n918_ref), .n882(n882_ref), .n980(n980_ref), .n041(n041_ref), .n717(n717_ref), .n716(n716_ref), .n177(n177_ref), .n531(n531_ref), .n912(n912_ref), .n638(n638_ref), .n786(n786_ref), .n826(n826_ref), .n200(n200_ref), .n370(n370_ref), .n254(n254_ref), .n219(n219_ref), .n955(n955_ref), .n647(n647_ref), .n356(n356_ref), .n101(n101_ref), .n429(n429_ref), .n470(n470_ref), .n529(n529_ref), .n781(n781_ref), .n750(n750_ref), .n422(n422_ref), .n780(n780_ref), .n224(n224_ref), .n189(n189_ref), .n317(n317_ref), .n537(n537_ref), .n753(n753_ref));
  TopModule top_module1 (.clk(clk), .n251(n251), .n466(n466), .n908(n908), .n427(n427), .n412(n412), .n426(n426), .n561(n561), .n584(n584), .n939(n939), .n009(n009), .n114(n114), .n022(n022), .n628(n628), .n273(n273), .n345(n345), .n347(n347), .n632(n632), .n842(n842), .n624(n624), .n357(n357), .n316(n316), .n580(n580), .n170(n170), .n139(n139), .n381(n381), .n289(n289), .n676(n676), .n652(n652), .n338(n338), .n894(n894), .n496(n496), .n680(n680), .n295(n295), .n755(n755), .n376(n376), .n960(n960), .n651(n651), .n456(n456), .n925(n925), .n510(n510), .n313(n313), .n591(n591), .n821(n821), .n880(n880), .n725(n725), .n553(n553), .n588(n588), .n568(n568), .n913(n913), .n604(n604), .n382(n382), .n715(n715), .n147(n147), .n025(n025), .n773(n773), .n567(n567), .n089(n089), .n817(n817), .n488(n488), .n362(n362), .n981(n981), .n485(n485), .n285(n285), .n517(n517), .n181(n181), .n714(n714), .n203(n203_dut), .n354(n354_dut), .n087(n087_dut), .n439(n439_dut), .n109(n109_dut), .n184(n184_dut), .n434(n434_dut), .n136(n136_dut), .n811(n811_dut), .n476(n476_dut), .n629(n629_dut), .n694(n694_dut), .n737(n737_dut), .n387(n387_dut), .n155(n155_dut), .n613(n613_dut), .n830(n830_dut), .n287(n287_dut), .n320(n320_dut), .n549(n549_dut), .n520(n520_dut), .n148(n148_dut), .n987(n987_dut), .n091(n091_dut), .n641(n641_dut), .n698(n698_dut), .n703(n703_dut), .n713(n713_dut), .n065(n065_dut), .n918(n918_dut), .n882(n882_dut), .n980(n980_dut), .n041(n041_dut), .n717(n717_dut), .n716(n716_dut), .n177(n177_dut), .n531(n531_dut), .n912(n912_dut), .n638(n638_dut), .n786(n786_dut), .n826(n826_dut), .n200(n200_dut), .n370(n370_dut), .n254(n254_dut), .n219(n219_dut), .n955(n955_dut), .n647(n647_dut), .n356(n356_dut), .n101(n101_dut), .n429(n429_dut), .n470(n470_dut), .n529(n529_dut), .n781(n781_dut), .n750(n750_dut), .n422(n422_dut), .n780(n780_dut), .n224(n224_dut), .n189(n189_dut), .n317(n317_dut), .n537(n537_dut), .n753(n753_dut));

  initial begin
    n251 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n466 = $random(sd);
    n908 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n427 = $random(sd);
    n412 = $random(sd);
    n426 = $random(sd);
    n561 = $random(sd);
    n584 = $random(sd);
    n939 = $random(sd);
    n009 = $random(sd);
    n114 = $random(sd);
    n022 = $random(sd);
    n628 = $random(sd);
    n273 = $random(sd);
    n345 = $random(sd);
    n347 = $random(sd);
    n632 = $random(sd);
    n842 = $random(sd);
    n624 = $random(sd);
    n357 = $random(sd);
    n316 = 1'b1;
    n580 = $random(sd);
    n170 = $random(sd);
    n139 = $random(sd);
    n381 = $random(sd);
    n289 = $random(sd);
    n676 = $random(sd);
    n652 = $random(sd);
    n338 = $random(sd);
    n894 = $random(sd);
    n496 = 1'b1;
    n680 = $random(sd);
    n295 = $random(sd);
    n755 = $random(sd);
    n376 = $random(sd);
    n960 = $random(sd);
    n651 = $random(sd);
    n456 = 1'b1;
    n925 = $random(sd);
    n510 = $random(sd);
    n313 = 1'b1;
    n591 = $random(sd);
    n821 = $random(sd);
    n880 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n725 = $random(sd);
    n553 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n588 = 1'b1;
    n568 = $random(sd);
    n913 = $random(sd);
    n604 = $random(sd);
    n382 = 1'b1;
    n715 = $random(sd);
    n147 = $random(sd);
    n025 = $random(sd);
    n773 = $random(sd);
    n567 = $random(sd);
    n089 = $random(sd);
    n817 = $random(sd);
    n488 = 1'b1;
    n362 = $random(sd);
    n981 = $random(sd);
    n485 = 1'b1;
    n285 = $random(sd);
    n517 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n181 = $random(sd);
    n714 = 1'b0;
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n251 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n466 <= $random(sd);
      n908 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n427 <= $random(sd);
      n412 <= $random(sd);
      n426 <= $random(sd);
      n561 <= $random(sd);
      n584 <= $random(sd);
      n939 <= $random(sd);
      n009 <= $random(sd);
      n114 <= $random(sd);
      n022 <= $random(sd);
      n628 <= $random(sd);
      n273 <= $random(sd);
      n345 <= $random(sd);
      n347 <= $random(sd);
      n632 <= $random(sd);
      n842 <= $random(sd);
      n624 <= $random(sd);
      n357 <= $random(sd);
      n316 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n580 <= $random(sd);
      n170 <= $random(sd);
      n139 <= $random(sd);
      n381 <= $random(sd);
      n289 <= $random(sd);
      n676 <= $random(sd);
      n652 <= $random(sd);
      n338 <= $random(sd);
      n894 <= $random(sd);
      n496 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n680 <= $random(sd);
      n295 <= $random(sd);
      n755 <= $random(sd);
      n376 <= $random(sd);
      n960 <= $random(sd);
      n651 <= $random(sd);
      n456 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n925 <= $random(sd);
      n510 <= $random(sd);
      n313 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n591 <= $random(sd);
      n821 <= $random(sd);
      n880 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n725 <= $random(sd);
      n553 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n588 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n568 <= $random(sd);
      n913 <= $random(sd);
      n604 <= $random(sd);
      n382 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n715 <= $random(sd);
      n147 <= $random(sd);
      n025 <= $random(sd);
      n773 <= $random(sd);
      n567 <= $random(sd);
      n089 <= $random(sd);
      n817 <= $random(sd);
      n488 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n362 <= $random(sd);
      n981 <= $random(sd);
      n485 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n285 <= $random(sd);
      n517 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n181 <= $random(sd);
      n714 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n203 = 0, et_n203 = 0;
  integer err_n354 = 0, et_n354 = 0;
  integer err_n087 = 0, et_n087 = 0;
  integer err_n439 = 0, et_n439 = 0;
  integer err_n109 = 0, et_n109 = 0;
  integer err_n184 = 0, et_n184 = 0;
  integer err_n434 = 0, et_n434 = 0;
  integer err_n136 = 0, et_n136 = 0;
  integer err_n811 = 0, et_n811 = 0;
  integer err_n476 = 0, et_n476 = 0;
  integer err_n629 = 0, et_n629 = 0;
  integer err_n694 = 0, et_n694 = 0;
  integer err_n737 = 0, et_n737 = 0;
  integer err_n387 = 0, et_n387 = 0;
  integer err_n155 = 0, et_n155 = 0;
  integer err_n613 = 0, et_n613 = 0;
  integer err_n830 = 0, et_n830 = 0;
  integer err_n287 = 0, et_n287 = 0;
  integer err_n320 = 0, et_n320 = 0;
  integer err_n549 = 0, et_n549 = 0;
  integer err_n520 = 0, et_n520 = 0;
  integer err_n148 = 0, et_n148 = 0;
  integer err_n987 = 0, et_n987 = 0;
  integer err_n091 = 0, et_n091 = 0;
  integer err_n641 = 0, et_n641 = 0;
  integer err_n698 = 0, et_n698 = 0;
  integer err_n703 = 0, et_n703 = 0;
  integer err_n713 = 0, et_n713 = 0;
  integer err_n065 = 0, et_n065 = 0;
  integer err_n918 = 0, et_n918 = 0;
  integer err_n882 = 0, et_n882 = 0;
  integer err_n980 = 0, et_n980 = 0;
  integer err_n041 = 0, et_n041 = 0;
  integer err_n717 = 0, et_n717 = 0;
  integer err_n716 = 0, et_n716 = 0;
  integer err_n177 = 0, et_n177 = 0;
  integer err_n531 = 0, et_n531 = 0;
  integer err_n912 = 0, et_n912 = 0;
  integer err_n638 = 0, et_n638 = 0;
  integer err_n786 = 0, et_n786 = 0;
  integer err_n826 = 0, et_n826 = 0;
  integer err_n200 = 0, et_n200 = 0;
  integer err_n370 = 0, et_n370 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n219 = 0, et_n219 = 0;
  integer err_n955 = 0, et_n955 = 0;
  integer err_n647 = 0, et_n647 = 0;
  integer err_n356 = 0, et_n356 = 0;
  integer err_n101 = 0, et_n101 = 0;
  integer err_n429 = 0, et_n429 = 0;
  integer err_n470 = 0, et_n470 = 0;
  integer err_n529 = 0, et_n529 = 0;
  integer err_n781 = 0, et_n781 = 0;
  integer err_n750 = 0, et_n750 = 0;
  integer err_n422 = 0, et_n422 = 0;
  integer err_n780 = 0, et_n780 = 0;
  integer err_n224 = 0, et_n224 = 0;
  integer err_n189 = 0, et_n189 = 0;
  integer err_n317 = 0, et_n317 = 0;
  integer err_n537 = 0, et_n537 = 0;
  integer err_n753 = 0, et_n753 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n203_ref !== (n203_ref ^ n203_dut ^ n203_ref)) begin
      if (err_n203 == 0) et_n203 = $time;
      err_n203 = err_n203 + 1;
      bad = 1;
    end
    if (n354_ref !== (n354_ref ^ n354_dut ^ n354_ref)) begin
      if (err_n354 == 0) et_n354 = $time;
      err_n354 = err_n354 + 1;
      bad = 1;
    end
    if (n087_ref !== (n087_ref ^ n087_dut ^ n087_ref)) begin
      if (err_n087 == 0) et_n087 = $time;
      err_n087 = err_n087 + 1;
      bad = 1;
    end
    if (n439_ref !== (n439_ref ^ n439_dut ^ n439_ref)) begin
      if (err_n439 == 0) et_n439 = $time;
      err_n439 = err_n439 + 1;
      bad = 1;
    end
    if (n109_ref !== (n109_ref ^ n109_dut ^ n109_ref)) begin
      if (err_n109 == 0) et_n109 = $time;
      err_n109 = err_n109 + 1;
      bad = 1;
    end
    if (n184_ref !== (n184_ref ^ n184_dut ^ n184_ref)) begin
      if (err_n184 == 0) et_n184 = $time;
      err_n184 = err_n184 + 1;
      bad = 1;
    end
    if (n434_ref !== (n434_ref ^ n434_dut ^ n434_ref)) begin
      if (err_n434 == 0) et_n434 = $time;
      err_n434 = err_n434 + 1;
      bad = 1;
    end
    if (n136_ref !== (n136_ref ^ n136_dut ^ n136_ref)) begin
      if (err_n136 == 0) et_n136 = $time;
      err_n136 = err_n136 + 1;
      bad = 1;
    end
    if (n811_ref !== (n811_ref ^ n811_dut ^ n811_ref)) begin
      if (err_n811 == 0) et_n811 = $time;
      err_n811 = err_n811 + 1;
      bad = 1;
    end
    if (n476_ref !== (n476_ref ^ n476_dut ^ n476_ref)) begin
      if (err_n476 == 0) et_n476 = $time;
      err_n476 = err_n476 + 1;
      bad = 1;
    end
    if (n629_ref !== (n629_ref ^ n629_dut ^ n629_ref)) begin
      if (err_n629 == 0) et_n629 = $time;
      err_n629 = err_n629 + 1;
      bad = 1;
    end
    if (n694_ref !== (n694_ref ^ n694_dut ^ n694_ref)) begin
      if (err_n694 == 0) et_n694 = $time;
      err_n694 = err_n694 + 1;
      bad = 1;
    end
    if (n737_ref !== (n737_ref ^ n737_dut ^ n737_ref)) begin
      if (err_n737 == 0) et_n737 = $time;
      err_n737 = err_n737 + 1;
      bad = 1;
    end
    if (n387_ref !== (n387_ref ^ n387_dut ^ n387_ref)) begin
      if (err_n387 == 0) et_n387 = $time;
      err_n387 = err_n387 + 1;
      bad = 1;
    end
    if (n155_ref !== (n155_ref ^ n155_dut ^ n155_ref)) begin
      if (err_n155 == 0) et_n155 = $time;
      err_n155 = err_n155 + 1;
      bad = 1;
    end
    if (n613_ref !== (n613_ref ^ n613_dut ^ n613_ref)) begin
      if (err_n613 == 0) et_n613 = $time;
      err_n613 = err_n613 + 1;
      bad = 1;
    end
    if (n830_ref !== (n830_ref ^ n830_dut ^ n830_ref)) begin
      if (err_n830 == 0) et_n830 = $time;
      err_n830 = err_n830 + 1;
      bad = 1;
    end
    if (n287_ref !== (n287_ref ^ n287_dut ^ n287_ref)) begin
      if (err_n287 == 0) et_n287 = $time;
      err_n287 = err_n287 + 1;
      bad = 1;
    end
    if (n320_ref !== (n320_ref ^ n320_dut ^ n320_ref)) begin
      if (err_n320 == 0) et_n320 = $time;
      err_n320 = err_n320 + 1;
      bad = 1;
    end
    if (n549_ref !== (n549_ref ^ n549_dut ^ n549_ref)) begin
      if (err_n549 == 0) et_n549 = $time;
      err_n549 = err_n549 + 1;
      bad = 1;
    end
    if (n520_ref !== (n520_ref ^ n520_dut ^ n520_ref)) begin
      if (err_n520 == 0) et_n520 = $time;
      err_n520 = err_n520 + 1;
      bad = 1;
    end
    if (n148_ref !== (n148_ref ^ n148_dut ^ n148_ref)) begin
      if (err_n148 == 0) et_n148 = $time;
      err_n148 = err_n148 + 1;
      bad = 1;
    end
    if (n987_ref !== (n987_ref ^ n987_dut ^ n987_ref)) begin
      if (err_n987 == 0) et_n987 = $time;
      err_n987 = err_n987 + 1;
      bad = 1;
    end
    if (n091_ref !== (n091_ref ^ n091_dut ^ n091_ref)) begin
      if (err_n091 == 0) et_n091 = $time;
      err_n091 = err_n091 + 1;
      bad = 1;
    end
    if (n641_ref !== (n641_ref ^ n641_dut ^ n641_ref)) begin
      if (err_n641 == 0) et_n641 = $time;
      err_n641 = err_n641 + 1;
      bad = 1;
    end
    if (n698_ref !== (n698_ref ^ n698_dut ^ n698_ref)) begin
      if (err_n698 == 0) et_n698 = $time;
      err_n698 = err_n698 + 1;
      bad = 1;
    end
    if (n703_ref !== (n703_ref ^ n703_dut ^ n703_ref)) begin
      if (err_n703 == 0) et_n703 = $time;
      err_n703 = err_n703 + 1;
      bad = 1;
    end
    if (n713_ref !== (n713_ref ^ n713_dut ^ n713_ref)) begin
      if (err_n713 == 0) et_n713 = $time;
      err_n713 = err_n713 + 1;
      bad = 1;
    end
    if (n065_ref !== (n065_ref ^ n065_dut ^ n065_ref)) begin
      if (err_n065 == 0) et_n065 = $time;
      err_n065 = err_n065 + 1;
      bad = 1;
    end
    if (n918_ref !== (n918_ref ^ n918_dut ^ n918_ref)) begin
      if (err_n918 == 0) et_n918 = $time;
      err_n918 = err_n918 + 1;
      bad = 1;
    end
    if (n882_ref !== (n882_ref ^ n882_dut ^ n882_ref)) begin
      if (err_n882 == 0) et_n882 = $time;
      err_n882 = err_n882 + 1;
      bad = 1;
    end
    if (n980_ref !== (n980_ref ^ n980_dut ^ n980_ref)) begin
      if (err_n980 == 0) et_n980 = $time;
      err_n980 = err_n980 + 1;
      bad = 1;
    end
    if (n041_ref !== (n041_ref ^ n041_dut ^ n041_ref)) begin
      if (err_n041 == 0) et_n041 = $time;
      err_n041 = err_n041 + 1;
      bad = 1;
    end
    if (n717_ref !== (n717_ref ^ n717_dut ^ n717_ref)) begin
      if (err_n717 == 0) et_n717 = $time;
      err_n717 = err_n717 + 1;
      bad = 1;
    end
    if (n716_ref !== (n716_ref ^ n716_dut ^ n716_ref)) begin
      if (err_n716 == 0) et_n716 = $time;
      err_n716 = err_n716 + 1;
      bad = 1;
    end
    if (n177_ref !== (n177_ref ^ n177_dut ^ n177_ref)) begin
      if (err_n177 == 0) et_n177 = $time;
      err_n177 = err_n177 + 1;
      bad = 1;
    end
    if (n531_ref !== (n531_ref ^ n531_dut ^ n531_ref)) begin
      if (err_n531 == 0) et_n531 = $time;
      err_n531 = err_n531 + 1;
      bad = 1;
    end
    if (n912_ref !== (n912_ref ^ n912_dut ^ n912_ref)) begin
      if (err_n912 == 0) et_n912 = $time;
      err_n912 = err_n912 + 1;
      bad = 1;
    end
    if (n638_ref !== (n638_ref ^ n638_dut ^ n638_ref)) begin
      if (err_n638 == 0) et_n638 = $time;
      err_n638 = err_n638 + 1;
      bad = 1;
    end
    if (n786_ref !== (n786_ref ^ n786_dut ^ n786_ref)) begin
      if (err_n786 == 0) et_n786 = $time;
      err_n786 = err_n786 + 1;
      bad = 1;
    end
    if (n826_ref !== (n826_ref ^ n826_dut ^ n826_ref)) begin
      if (err_n826 == 0) et_n826 = $time;
      err_n826 = err_n826 + 1;
      bad = 1;
    end
    if (n200_ref !== (n200_ref ^ n200_dut ^ n200_ref)) begin
      if (err_n200 == 0) et_n200 = $time;
      err_n200 = err_n200 + 1;
      bad = 1;
    end
    if (n370_ref !== (n370_ref ^ n370_dut ^ n370_ref)) begin
      if (err_n370 == 0) et_n370 = $time;
      err_n370 = err_n370 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n219_ref !== (n219_ref ^ n219_dut ^ n219_ref)) begin
      if (err_n219 == 0) et_n219 = $time;
      err_n219 = err_n219 + 1;
      bad = 1;
    end
    if (n955_ref !== (n955_ref ^ n955_dut ^ n955_ref)) begin
      if (err_n955 == 0) et_n955 = $time;
      err_n955 = err_n955 + 1;
      bad = 1;
    end
    if (n647_ref !== (n647_ref ^ n647_dut ^ n647_ref)) begin
      if (err_n647 == 0) et_n647 = $time;
      err_n647 = err_n647 + 1;
      bad = 1;
    end
    if (n356_ref !== (n356_ref ^ n356_dut ^ n356_ref)) begin
      if (err_n356 == 0) et_n356 = $time;
      err_n356 = err_n356 + 1;
      bad = 1;
    end
    if (n101_ref !== (n101_ref ^ n101_dut ^ n101_ref)) begin
      if (err_n101 == 0) et_n101 = $time;
      err_n101 = err_n101 + 1;
      bad = 1;
    end
    if (n429_ref !== (n429_ref ^ n429_dut ^ n429_ref)) begin
      if (err_n429 == 0) et_n429 = $time;
      err_n429 = err_n429 + 1;
      bad = 1;
    end
    if (n470_ref !== (n470_ref ^ n470_dut ^ n470_ref)) begin
      if (err_n470 == 0) et_n470 = $time;
      err_n470 = err_n470 + 1;
      bad = 1;
    end
    if (n529_ref !== (n529_ref ^ n529_dut ^ n529_ref)) begin
      if (err_n529 == 0) et_n529 = $time;
      err_n529 = err_n529 + 1;
      bad = 1;
    end
    if (n781_ref !== (n781_ref ^ n781_dut ^ n781_ref)) begin
      if (err_n781 == 0) et_n781 = $time;
      err_n781 = err_n781 + 1;
      bad = 1;
    end
    if (n750_ref !== (n750_ref ^ n750_dut ^ n750_ref)) begin
      if (err_n750 == 0) et_n750 = $time;
      err_n750 = err_n750 + 1;
      bad = 1;
    end
    if (n422_ref !== (n422_ref ^ n422_dut ^ n422_ref)) begin
      if (err_n422 == 0) et_n422 = $time;
      err_n422 = err_n422 + 1;
      bad = 1;
    end
    if (n780_ref !== (n780_ref ^ n780_dut ^ n780_ref)) begin
      if (err_n780 == 0) et_n780 = $time;
      err_n780 = err_n780 + 1;
      bad = 1;
    end
    if (n224_ref !== (n224_ref ^ n224_dut ^ n224_ref)) begin
      if (err_n224 == 0) et_n224 = $time;
      err_n224 = err_n224 + 1;
      bad = 1;
    end
    if (n189_ref !== (n189_ref ^ n189_dut ^ n189_ref)) begin
      if (err_n189 == 0) et_n189 = $time;
      err_n189 = err_n189 + 1;
      bad = 1;
    end
    if (n317_ref !== (n317_ref ^ n317_dut ^ n317_ref)) begin
      if (err_n317 == 0) et_n317 = $time;
      err_n317 = err_n317 + 1;
      bad = 1;
    end
    if (n537_ref !== (n537_ref ^ n537_dut ^ n537_ref)) begin
      if (err_n537 == 0) et_n537 = $time;
      err_n537 = err_n537 + 1;
      bad = 1;
    end
    if (n753_ref !== (n753_ref ^ n753_dut ^ n753_ref)) begin
      if (err_n753 == 0) et_n753 = $time;
      err_n753 = err_n753 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n203) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n203", err_n203, et_n203);
    if (err_n354) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n354", err_n354, et_n354);
    if (err_n087) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n087", err_n087, et_n087);
    if (err_n439) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n439", err_n439, et_n439);
    if (err_n109) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n109", err_n109, et_n109);
    if (err_n184) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n184", err_n184, et_n184);
    if (err_n434) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n434", err_n434, et_n434);
    if (err_n136) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n136", err_n136, et_n136);
    if (err_n811) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n811", err_n811, et_n811);
    if (err_n476) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n476", err_n476, et_n476);
    if (err_n629) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n629", err_n629, et_n629);
    if (err_n694) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n694", err_n694, et_n694);
    if (err_n737) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n737", err_n737, et_n737);
    if (err_n387) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n387", err_n387, et_n387);
    if (err_n155) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n155", err_n155, et_n155);
    if (err_n613) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n613", err_n613, et_n613);
    if (err_n830) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n830", err_n830, et_n830);
    if (err_n287) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n287", err_n287, et_n287);
    if (err_n320) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n320", err_n320, et_n320);
    if (err_n549) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n549", err_n549, et_n549);
    if (err_n520) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n520", err_n520, et_n520);
    if (err_n148) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n148", err_n148, et_n148);
    if (err_n987) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n987", err_n987, et_n987);
    if (err_n091) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n091", err_n091, et_n091);
    if (err_n641) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n641", err_n641, et_n641);
    if (err_n698) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n698", err_n698, et_n698);
    if (err_n703) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n703", err_n703, et_n703);
    if (err_n713) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n713", err_n713, et_n713);
    if (err_n065) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n065", err_n065, et_n065);
    if (err_n918) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n918", err_n918, et_n918);
    if (err_n882) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n882", err_n882, et_n882);
    if (err_n980) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n980", err_n980, et_n980);
    if (err_n041) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n041", err_n041, et_n041);
    if (err_n717) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n717", err_n717, et_n717);
    if (err_n716) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n716", err_n716, et_n716);
    if (err_n177) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n177", err_n177, et_n177);
    if (err_n531) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n531", err_n531, et_n531);
    if (err_n912) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n912", err_n912, et_n912);
    if (err_n638) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n638", err_n638, et_n638);
    if (err_n786) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n786", err_n786, et_n786);
    if (err_n826) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n826", err_n826, et_n826);
    if (err_n200) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n200", err_n200, et_n200);
    if (err_n370) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n370", err_n370, et_n370);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n219) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n219", err_n219, et_n219);
    if (err_n955) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n955", err_n955, et_n955);
    if (err_n647) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n647", err_n647, et_n647);
    if (err_n356) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n356", err_n356, et_n356);
    if (err_n101) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n101", err_n101, et_n101);
    if (err_n429) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n429", err_n429, et_n429);
    if (err_n470) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n470", err_n470, et_n470);
    if (err_n529) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n529", err_n529, et_n529);
    if (err_n781) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n781", err_n781, et_n781);
    if (err_n750) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n750", err_n750, et_n750);
    if (err_n422) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n422", err_n422, et_n422);
    if (err_n780) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n780", err_n780, et_n780);
    if (err_n224) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n224", err_n224, et_n224);
    if (err_n189) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n189", err_n189, et_n189);
    if (err_n317) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n317", err_n317, et_n317);
    if (err_n537) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n537", err_n537, et_n537);
    if (err_n753) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n753", err_n753, et_n753);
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
