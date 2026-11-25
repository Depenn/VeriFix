`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n715;
  reg [254:0] n034;
  reg n012;
  reg [3:0] n789;
  reg n624;
  reg n905;
  reg n823;
  reg n974;
  reg n337;
  reg n539;
  reg [3:0] n598;
  reg n146;
  reg [1023:0] n452;
  reg n933;
  reg n066;
  reg [2:0] n565;
  reg [7:0] n662;
  reg [7:0] n293;
  reg [99:0] n997;
  reg n257;
  reg n397;
  reg n950;
  reg [2:0] n282;
  reg n171;
  reg n602;
  reg n039;
  reg n027;
  reg [3:0] n298;
  reg n187;
  reg n135;
  reg n661;
  reg n897;
  reg [7:0] n890;
  reg [63:0] n604;
  reg n734;
  reg n049;
  reg [255:0] n439;
  reg n629;
  reg n574;
  reg n504;
  reg n193;
  reg n253;
  reg n987;
  reg n151;
  reg [1:0] n776;
  reg n378;
  reg n783;
  reg [31:0] n807;
  reg n844;
  reg n081;
  reg n838;
  reg n299;
  reg n196;
  reg n768;
  reg n742;
  reg n495;
  reg n434;
  reg n839;
  reg n937;
  reg n076;
  reg n707;
  reg n559;
  wire n143_ref;
  wire n143_dut;
  wire [3:0] n420_ref;
  wire [3:0] n420_dut;
  wire n492_ref;
  wire n492_dut;
  wire n938_ref;
  wire n938_dut;
  wire [31:0] n400_ref;
  wire [31:0] n400_dut;
  wire n633_ref;
  wire n633_dut;
  wire [7:0] n239_ref;
  wire [7:0] n239_dut;
  wire n640_ref;
  wire n640_dut;
  wire [1:0] n386_ref;
  wire [1:0] n386_dut;
  wire n237_ref;
  wire n237_dut;
  wire n179_ref;
  wire n179_dut;
  wire n877_ref;
  wire n877_dut;
  wire n562_ref;
  wire n562_dut;
  wire n650_ref;
  wire n650_dut;
  wire n725_ref;
  wire n725_dut;
  wire n425_ref;
  wire n425_dut;
  wire n882_ref;
  wire n882_dut;
  wire n963_ref;
  wire n963_dut;
  wire n857_ref;
  wire n857_dut;
  wire [63:0] n757_ref;
  wire [63:0] n757_dut;
  wire n931_ref;
  wire n931_dut;
  wire [3:0] n462_ref;
  wire [3:0] n462_dut;
  wire n904_ref;
  wire n904_dut;
  wire n416_ref;
  wire n416_dut;
  wire n089_ref;
  wire n089_dut;
  wire n382_ref;
  wire n382_dut;
  wire n320_ref;
  wire n320_dut;
  wire [9:0] n484_ref;
  wire [9:0] n484_dut;
  wire [2:0] n756_ref;
  wire [2:0] n756_dut;
  wire n307_ref;
  wire n307_dut;
  wire n487_ref;
  wire n487_dut;
  wire n909_ref;
  wire n909_dut;
  wire n935_ref;
  wire n935_dut;
  wire [7:0] n508_ref;
  wire [7:0] n508_dut;
  wire n706_ref;
  wire n706_dut;
  wire n775_ref;
  wire n775_dut;
  wire [3:0] n681_ref;
  wire [3:0] n681_dut;
  wire n485_ref;
  wire n485_dut;
  wire n159_ref;
  wire n159_dut;
  wire [31:0] n294_ref;
  wire [31:0] n294_dut;
  wire [3:0] n861_ref;
  wire [3:0] n861_dut;
  wire n412_ref;
  wire n412_dut;
  wire [31:0] n860_ref;
  wire [31:0] n860_dut;
  wire n965_ref;
  wire n965_dut;
  wire n277_ref;
  wire n277_dut;
  wire n684_ref;
  wire n684_dut;
  wire n395_ref;
  wire n395_dut;
  wire [7:0] n313_ref;
  wire [7:0] n313_dut;
  wire n796_ref;
  wire n796_dut;
  wire n846_ref;
  wire n846_dut;
  wire [3:0] n618_ref;
  wire [3:0] n618_dut;
  wire n073_ref;
  wire n073_dut;
  wire n295_ref;
  wire n295_dut;
  wire n659_ref;
  wire n659_dut;
  wire n088_ref;
  wire n088_dut;
  wire n075_ref;
  wire n075_dut;
  wire n430_ref;
  wire n430_dut;
  wire [3:0] n096_ref;
  wire [3:0] n096_dut;
  wire n292_ref;
  wire n292_dut;
  wire n719_ref;
  wire n719_dut;
  wire n317_ref;
  wire n317_dut;
  wire n603_ref;
  wire n603_dut;
  wire n276_ref;
  wire n276_dut;
  wire [3:0] n804_ref;
  wire [3:0] n804_dut;

  RefModule good1 (.clk(clk), .n715(n715), .n034(n034), .n012(n012), .n789(n789), .n624(n624), .n905(n905), .n823(n823), .n974(n974), .n337(n337), .n539(n539), .n598(n598), .n146(n146), .n452(n452), .n933(n933), .n066(n066), .n565(n565), .n662(n662), .n293(n293), .n997(n997), .n257(n257), .n397(n397), .n950(n950), .n282(n282), .n171(n171), .n602(n602), .n039(n039), .n027(n027), .n298(n298), .n187(n187), .n135(n135), .n661(n661), .n897(n897), .n890(n890), .n604(n604), .n734(n734), .n049(n049), .n439(n439), .n629(n629), .n574(n574), .n504(n504), .n193(n193), .n253(n253), .n987(n987), .n151(n151), .n776(n776), .n378(n378), .n783(n783), .n807(n807), .n844(n844), .n081(n081), .n838(n838), .n299(n299), .n196(n196), .n768(n768), .n742(n742), .n495(n495), .n434(n434), .n839(n839), .n937(n937), .n076(n076), .n707(n707), .n559(n559), .n143(n143_ref), .n420(n420_ref), .n492(n492_ref), .n938(n938_ref), .n400(n400_ref), .n633(n633_ref), .n239(n239_ref), .n640(n640_ref), .n386(n386_ref), .n237(n237_ref), .n179(n179_ref), .n877(n877_ref), .n562(n562_ref), .n650(n650_ref), .n725(n725_ref), .n425(n425_ref), .n882(n882_ref), .n963(n963_ref), .n857(n857_ref), .n757(n757_ref), .n931(n931_ref), .n462(n462_ref), .n904(n904_ref), .n416(n416_ref), .n089(n089_ref), .n382(n382_ref), .n320(n320_ref), .n484(n484_ref), .n756(n756_ref), .n307(n307_ref), .n487(n487_ref), .n909(n909_ref), .n935(n935_ref), .n508(n508_ref), .n706(n706_ref), .n775(n775_ref), .n681(n681_ref), .n485(n485_ref), .n159(n159_ref), .n294(n294_ref), .n861(n861_ref), .n412(n412_ref), .n860(n860_ref), .n965(n965_ref), .n277(n277_ref), .n684(n684_ref), .n395(n395_ref), .n313(n313_ref), .n796(n796_ref), .n846(n846_ref), .n618(n618_ref), .n073(n073_ref), .n295(n295_ref), .n659(n659_ref), .n088(n088_ref), .n075(n075_ref), .n430(n430_ref), .n096(n096_ref), .n292(n292_ref), .n719(n719_ref), .n317(n317_ref), .n603(n603_ref), .n276(n276_ref), .n804(n804_ref));
  TopModule top_module1 (.clk(clk), .n715(n715), .n034(n034), .n012(n012), .n789(n789), .n624(n624), .n905(n905), .n823(n823), .n974(n974), .n337(n337), .n539(n539), .n598(n598), .n146(n146), .n452(n452), .n933(n933), .n066(n066), .n565(n565), .n662(n662), .n293(n293), .n997(n997), .n257(n257), .n397(n397), .n950(n950), .n282(n282), .n171(n171), .n602(n602), .n039(n039), .n027(n027), .n298(n298), .n187(n187), .n135(n135), .n661(n661), .n897(n897), .n890(n890), .n604(n604), .n734(n734), .n049(n049), .n439(n439), .n629(n629), .n574(n574), .n504(n504), .n193(n193), .n253(n253), .n987(n987), .n151(n151), .n776(n776), .n378(n378), .n783(n783), .n807(n807), .n844(n844), .n081(n081), .n838(n838), .n299(n299), .n196(n196), .n768(n768), .n742(n742), .n495(n495), .n434(n434), .n839(n839), .n937(n937), .n076(n076), .n707(n707), .n559(n559), .n143(n143_dut), .n420(n420_dut), .n492(n492_dut), .n938(n938_dut), .n400(n400_dut), .n633(n633_dut), .n239(n239_dut), .n640(n640_dut), .n386(n386_dut), .n237(n237_dut), .n179(n179_dut), .n877(n877_dut), .n562(n562_dut), .n650(n650_dut), .n725(n725_dut), .n425(n425_dut), .n882(n882_dut), .n963(n963_dut), .n857(n857_dut), .n757(n757_dut), .n931(n931_dut), .n462(n462_dut), .n904(n904_dut), .n416(n416_dut), .n089(n089_dut), .n382(n382_dut), .n320(n320_dut), .n484(n484_dut), .n756(n756_dut), .n307(n307_dut), .n487(n487_dut), .n909(n909_dut), .n935(n935_dut), .n508(n508_dut), .n706(n706_dut), .n775(n775_dut), .n681(n681_dut), .n485(n485_dut), .n159(n159_dut), .n294(n294_dut), .n861(n861_dut), .n412(n412_dut), .n860(n860_dut), .n965(n965_dut), .n277(n277_dut), .n684(n684_dut), .n395(n395_dut), .n313(n313_dut), .n796(n796_dut), .n846(n846_dut), .n618(n618_dut), .n073(n073_dut), .n295(n295_dut), .n659(n659_dut), .n088(n088_dut), .n075(n075_dut), .n430(n430_dut), .n096(n096_dut), .n292(n292_dut), .n719(n719_dut), .n317(n317_dut), .n603(n603_dut), .n276(n276_dut), .n804(n804_dut));

  initial begin
    n715 = 1'b1;
    n034 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n012 = $random(sd);
    n789 = $random(sd);
    n624 = 1'b1;
    n905 = $random(sd);
    n823 = $random(sd);
    n974 = $random(sd);
    n337 = 1'b1;
    n539 = 1'b1;
    n598 = $random(sd);
    n146 = $random(sd);
    n452 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n933 = $random(sd);
    n066 = $random(sd);
    n565 = $random(sd);
    n662 = $random(sd);
    n293 = $random(sd);
    n997 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n257 = $random(sd);
    n397 = $random(sd);
    n950 = $random(sd);
    n282 = $random(sd);
    n171 = $random(sd);
    n602 = $random(sd);
    n039 = $random(sd);
    n027 = 1'b1;
    n298 = $random(sd);
    n187 = $random(sd);
    n135 = $random(sd);
    n661 = $random(sd);
    n897 = 1'b1;
    n890 = $random(sd);
    n604 = {$random(sd), $random(sd)};
    n734 = $random(sd);
    n049 = $random(sd);
    n439 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n629 = $random(sd);
    n574 = $random(sd);
    n504 = $random(sd);
    n193 = $random(sd);
    n253 = $random(sd);
    n987 = $random(sd);
    n151 = $random(sd);
    n776 = $random(sd);
    n378 = $random(sd);
    n783 = 1'b1;
    n807 = $random(sd);
    n844 = 1'b1;
    n081 = $random(sd);
    n838 = 1'b1;
    n299 = 1'b1;
    n196 = $random(sd);
    n768 = $random(sd);
    n742 = $random(sd);
    n495 = $random(sd);
    n434 = $random(sd);
    n839 = $random(sd);
    n937 = $random(sd);
    n076 = $random(sd);
    n707 = $random(sd);
    n559 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n715 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n034 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n012 <= $random(sd);
      n789 <= $random(sd);
      n624 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n905 <= $random(sd);
      n823 <= $random(sd);
      n974 <= $random(sd);
      n337 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n539 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n598 <= $random(sd);
      n146 <= $random(sd);
      n452 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n933 <= $random(sd);
      n066 <= $random(sd);
      n565 <= $random(sd);
      n662 <= $random(sd);
      n293 <= $random(sd);
      n997 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n257 <= $random(sd);
      n397 <= $random(sd);
      n950 <= $random(sd);
      n282 <= $random(sd);
      n171 <= $random(sd);
      n602 <= $random(sd);
      n039 <= $random(sd);
      n027 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n298 <= $random(sd);
      n187 <= $random(sd);
      n135 <= $random(sd);
      n661 <= $random(sd);
      n897 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n890 <= $random(sd);
      n604 <= {$random(sd), $random(sd)};
      n734 <= $random(sd);
      n049 <= $random(sd);
      n439 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n629 <= $random(sd);
      n574 <= $random(sd);
      n504 <= $random(sd);
      n193 <= $random(sd);
      n253 <= $random(sd);
      n987 <= $random(sd);
      n151 <= $random(sd);
      n776 <= $random(sd);
      n378 <= $random(sd);
      n783 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n807 <= $random(sd);
      n844 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n081 <= $random(sd);
      n838 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n299 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n196 <= $random(sd);
      n768 <= $random(sd);
      n742 <= $random(sd);
      n495 <= $random(sd);
      n434 <= $random(sd);
      n839 <= $random(sd);
      n937 <= $random(sd);
      n076 <= $random(sd);
      n707 <= $random(sd);
      n559 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n143 = 0, et_n143 = 0;
  integer err_n420 = 0, et_n420 = 0;
  integer err_n492 = 0, et_n492 = 0;
  integer err_n938 = 0, et_n938 = 0;
  integer err_n400 = 0, et_n400 = 0;
  integer err_n633 = 0, et_n633 = 0;
  integer err_n239 = 0, et_n239 = 0;
  integer err_n640 = 0, et_n640 = 0;
  integer err_n386 = 0, et_n386 = 0;
  integer err_n237 = 0, et_n237 = 0;
  integer err_n179 = 0, et_n179 = 0;
  integer err_n877 = 0, et_n877 = 0;
  integer err_n562 = 0, et_n562 = 0;
  integer err_n650 = 0, et_n650 = 0;
  integer err_n725 = 0, et_n725 = 0;
  integer err_n425 = 0, et_n425 = 0;
  integer err_n882 = 0, et_n882 = 0;
  integer err_n963 = 0, et_n963 = 0;
  integer err_n857 = 0, et_n857 = 0;
  integer err_n757 = 0, et_n757 = 0;
  integer err_n931 = 0, et_n931 = 0;
  integer err_n462 = 0, et_n462 = 0;
  integer err_n904 = 0, et_n904 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n089 = 0, et_n089 = 0;
  integer err_n382 = 0, et_n382 = 0;
  integer err_n320 = 0, et_n320 = 0;
  integer err_n484 = 0, et_n484 = 0;
  integer err_n756 = 0, et_n756 = 0;
  integer err_n307 = 0, et_n307 = 0;
  integer err_n487 = 0, et_n487 = 0;
  integer err_n909 = 0, et_n909 = 0;
  integer err_n935 = 0, et_n935 = 0;
  integer err_n508 = 0, et_n508 = 0;
  integer err_n706 = 0, et_n706 = 0;
  integer err_n775 = 0, et_n775 = 0;
  integer err_n681 = 0, et_n681 = 0;
  integer err_n485 = 0, et_n485 = 0;
  integer err_n159 = 0, et_n159 = 0;
  integer err_n294 = 0, et_n294 = 0;
  integer err_n861 = 0, et_n861 = 0;
  integer err_n412 = 0, et_n412 = 0;
  integer err_n860 = 0, et_n860 = 0;
  integer err_n965 = 0, et_n965 = 0;
  integer err_n277 = 0, et_n277 = 0;
  integer err_n684 = 0, et_n684 = 0;
  integer err_n395 = 0, et_n395 = 0;
  integer err_n313 = 0, et_n313 = 0;
  integer err_n796 = 0, et_n796 = 0;
  integer err_n846 = 0, et_n846 = 0;
  integer err_n618 = 0, et_n618 = 0;
  integer err_n073 = 0, et_n073 = 0;
  integer err_n295 = 0, et_n295 = 0;
  integer err_n659 = 0, et_n659 = 0;
  integer err_n088 = 0, et_n088 = 0;
  integer err_n075 = 0, et_n075 = 0;
  integer err_n430 = 0, et_n430 = 0;
  integer err_n096 = 0, et_n096 = 0;
  integer err_n292 = 0, et_n292 = 0;
  integer err_n719 = 0, et_n719 = 0;
  integer err_n317 = 0, et_n317 = 0;
  integer err_n603 = 0, et_n603 = 0;
  integer err_n276 = 0, et_n276 = 0;
  integer err_n804 = 0, et_n804 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n143_ref !== (n143_ref ^ n143_dut ^ n143_ref)) begin
      if (err_n143 == 0) et_n143 = $time;
      err_n143 = err_n143 + 1;
      bad = 1;
    end
    if (n420_ref !== (n420_ref ^ n420_dut ^ n420_ref)) begin
      if (err_n420 == 0) et_n420 = $time;
      err_n420 = err_n420 + 1;
      bad = 1;
    end
    if (n492_ref !== (n492_ref ^ n492_dut ^ n492_ref)) begin
      if (err_n492 == 0) et_n492 = $time;
      err_n492 = err_n492 + 1;
      bad = 1;
    end
    if (n938_ref !== (n938_ref ^ n938_dut ^ n938_ref)) begin
      if (err_n938 == 0) et_n938 = $time;
      err_n938 = err_n938 + 1;
      bad = 1;
    end
    if (n400_ref !== (n400_ref ^ n400_dut ^ n400_ref)) begin
      if (err_n400 == 0) et_n400 = $time;
      err_n400 = err_n400 + 1;
      bad = 1;
    end
    if (n633_ref !== (n633_ref ^ n633_dut ^ n633_ref)) begin
      if (err_n633 == 0) et_n633 = $time;
      err_n633 = err_n633 + 1;
      bad = 1;
    end
    if (n239_ref !== (n239_ref ^ n239_dut ^ n239_ref)) begin
      if (err_n239 == 0) et_n239 = $time;
      err_n239 = err_n239 + 1;
      bad = 1;
    end
    if (n640_ref !== (n640_ref ^ n640_dut ^ n640_ref)) begin
      if (err_n640 == 0) et_n640 = $time;
      err_n640 = err_n640 + 1;
      bad = 1;
    end
    if (n386_ref !== (n386_ref ^ n386_dut ^ n386_ref)) begin
      if (err_n386 == 0) et_n386 = $time;
      err_n386 = err_n386 + 1;
      bad = 1;
    end
    if (n237_ref !== (n237_ref ^ n237_dut ^ n237_ref)) begin
      if (err_n237 == 0) et_n237 = $time;
      err_n237 = err_n237 + 1;
      bad = 1;
    end
    if (n179_ref !== (n179_ref ^ n179_dut ^ n179_ref)) begin
      if (err_n179 == 0) et_n179 = $time;
      err_n179 = err_n179 + 1;
      bad = 1;
    end
    if (n877_ref !== (n877_ref ^ n877_dut ^ n877_ref)) begin
      if (err_n877 == 0) et_n877 = $time;
      err_n877 = err_n877 + 1;
      bad = 1;
    end
    if (n562_ref !== (n562_ref ^ n562_dut ^ n562_ref)) begin
      if (err_n562 == 0) et_n562 = $time;
      err_n562 = err_n562 + 1;
      bad = 1;
    end
    if (n650_ref !== (n650_ref ^ n650_dut ^ n650_ref)) begin
      if (err_n650 == 0) et_n650 = $time;
      err_n650 = err_n650 + 1;
      bad = 1;
    end
    if (n725_ref !== (n725_ref ^ n725_dut ^ n725_ref)) begin
      if (err_n725 == 0) et_n725 = $time;
      err_n725 = err_n725 + 1;
      bad = 1;
    end
    if (n425_ref !== (n425_ref ^ n425_dut ^ n425_ref)) begin
      if (err_n425 == 0) et_n425 = $time;
      err_n425 = err_n425 + 1;
      bad = 1;
    end
    if (n882_ref !== (n882_ref ^ n882_dut ^ n882_ref)) begin
      if (err_n882 == 0) et_n882 = $time;
      err_n882 = err_n882 + 1;
      bad = 1;
    end
    if (n963_ref !== (n963_ref ^ n963_dut ^ n963_ref)) begin
      if (err_n963 == 0) et_n963 = $time;
      err_n963 = err_n963 + 1;
      bad = 1;
    end
    if (n857_ref !== (n857_ref ^ n857_dut ^ n857_ref)) begin
      if (err_n857 == 0) et_n857 = $time;
      err_n857 = err_n857 + 1;
      bad = 1;
    end
    if (n757_ref !== (n757_ref ^ n757_dut ^ n757_ref)) begin
      if (err_n757 == 0) et_n757 = $time;
      err_n757 = err_n757 + 1;
      bad = 1;
    end
    if (n931_ref !== (n931_ref ^ n931_dut ^ n931_ref)) begin
      if (err_n931 == 0) et_n931 = $time;
      err_n931 = err_n931 + 1;
      bad = 1;
    end
    if (n462_ref !== (n462_ref ^ n462_dut ^ n462_ref)) begin
      if (err_n462 == 0) et_n462 = $time;
      err_n462 = err_n462 + 1;
      bad = 1;
    end
    if (n904_ref !== (n904_ref ^ n904_dut ^ n904_ref)) begin
      if (err_n904 == 0) et_n904 = $time;
      err_n904 = err_n904 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n089_ref !== (n089_ref ^ n089_dut ^ n089_ref)) begin
      if (err_n089 == 0) et_n089 = $time;
      err_n089 = err_n089 + 1;
      bad = 1;
    end
    if (n382_ref !== (n382_ref ^ n382_dut ^ n382_ref)) begin
      if (err_n382 == 0) et_n382 = $time;
      err_n382 = err_n382 + 1;
      bad = 1;
    end
    if (n320_ref !== (n320_ref ^ n320_dut ^ n320_ref)) begin
      if (err_n320 == 0) et_n320 = $time;
      err_n320 = err_n320 + 1;
      bad = 1;
    end
    if (n484_ref !== (n484_ref ^ n484_dut ^ n484_ref)) begin
      if (err_n484 == 0) et_n484 = $time;
      err_n484 = err_n484 + 1;
      bad = 1;
    end
    if (n756_ref !== (n756_ref ^ n756_dut ^ n756_ref)) begin
      if (err_n756 == 0) et_n756 = $time;
      err_n756 = err_n756 + 1;
      bad = 1;
    end
    if (n307_ref !== (n307_ref ^ n307_dut ^ n307_ref)) begin
      if (err_n307 == 0) et_n307 = $time;
      err_n307 = err_n307 + 1;
      bad = 1;
    end
    if (n487_ref !== (n487_ref ^ n487_dut ^ n487_ref)) begin
      if (err_n487 == 0) et_n487 = $time;
      err_n487 = err_n487 + 1;
      bad = 1;
    end
    if (n909_ref !== (n909_ref ^ n909_dut ^ n909_ref)) begin
      if (err_n909 == 0) et_n909 = $time;
      err_n909 = err_n909 + 1;
      bad = 1;
    end
    if (n935_ref !== (n935_ref ^ n935_dut ^ n935_ref)) begin
      if (err_n935 == 0) et_n935 = $time;
      err_n935 = err_n935 + 1;
      bad = 1;
    end
    if (n508_ref !== (n508_ref ^ n508_dut ^ n508_ref)) begin
      if (err_n508 == 0) et_n508 = $time;
      err_n508 = err_n508 + 1;
      bad = 1;
    end
    if (n706_ref !== (n706_ref ^ n706_dut ^ n706_ref)) begin
      if (err_n706 == 0) et_n706 = $time;
      err_n706 = err_n706 + 1;
      bad = 1;
    end
    if (n775_ref !== (n775_ref ^ n775_dut ^ n775_ref)) begin
      if (err_n775 == 0) et_n775 = $time;
      err_n775 = err_n775 + 1;
      bad = 1;
    end
    if (n681_ref !== (n681_ref ^ n681_dut ^ n681_ref)) begin
      if (err_n681 == 0) et_n681 = $time;
      err_n681 = err_n681 + 1;
      bad = 1;
    end
    if (n485_ref !== (n485_ref ^ n485_dut ^ n485_ref)) begin
      if (err_n485 == 0) et_n485 = $time;
      err_n485 = err_n485 + 1;
      bad = 1;
    end
    if (n159_ref !== (n159_ref ^ n159_dut ^ n159_ref)) begin
      if (err_n159 == 0) et_n159 = $time;
      err_n159 = err_n159 + 1;
      bad = 1;
    end
    if (n294_ref !== (n294_ref ^ n294_dut ^ n294_ref)) begin
      if (err_n294 == 0) et_n294 = $time;
      err_n294 = err_n294 + 1;
      bad = 1;
    end
    if (n861_ref !== (n861_ref ^ n861_dut ^ n861_ref)) begin
      if (err_n861 == 0) et_n861 = $time;
      err_n861 = err_n861 + 1;
      bad = 1;
    end
    if (n412_ref !== (n412_ref ^ n412_dut ^ n412_ref)) begin
      if (err_n412 == 0) et_n412 = $time;
      err_n412 = err_n412 + 1;
      bad = 1;
    end
    if (n860_ref !== (n860_ref ^ n860_dut ^ n860_ref)) begin
      if (err_n860 == 0) et_n860 = $time;
      err_n860 = err_n860 + 1;
      bad = 1;
    end
    if (n965_ref !== (n965_ref ^ n965_dut ^ n965_ref)) begin
      if (err_n965 == 0) et_n965 = $time;
      err_n965 = err_n965 + 1;
      bad = 1;
    end
    if (n277_ref !== (n277_ref ^ n277_dut ^ n277_ref)) begin
      if (err_n277 == 0) et_n277 = $time;
      err_n277 = err_n277 + 1;
      bad = 1;
    end
    if (n684_ref !== (n684_ref ^ n684_dut ^ n684_ref)) begin
      if (err_n684 == 0) et_n684 = $time;
      err_n684 = err_n684 + 1;
      bad = 1;
    end
    if (n395_ref !== (n395_ref ^ n395_dut ^ n395_ref)) begin
      if (err_n395 == 0) et_n395 = $time;
      err_n395 = err_n395 + 1;
      bad = 1;
    end
    if (n313_ref !== (n313_ref ^ n313_dut ^ n313_ref)) begin
      if (err_n313 == 0) et_n313 = $time;
      err_n313 = err_n313 + 1;
      bad = 1;
    end
    if (n796_ref !== (n796_ref ^ n796_dut ^ n796_ref)) begin
      if (err_n796 == 0) et_n796 = $time;
      err_n796 = err_n796 + 1;
      bad = 1;
    end
    if (n846_ref !== (n846_ref ^ n846_dut ^ n846_ref)) begin
      if (err_n846 == 0) et_n846 = $time;
      err_n846 = err_n846 + 1;
      bad = 1;
    end
    if (n618_ref !== (n618_ref ^ n618_dut ^ n618_ref)) begin
      if (err_n618 == 0) et_n618 = $time;
      err_n618 = err_n618 + 1;
      bad = 1;
    end
    if (n073_ref !== (n073_ref ^ n073_dut ^ n073_ref)) begin
      if (err_n073 == 0) et_n073 = $time;
      err_n073 = err_n073 + 1;
      bad = 1;
    end
    if (n295_ref !== (n295_ref ^ n295_dut ^ n295_ref)) begin
      if (err_n295 == 0) et_n295 = $time;
      err_n295 = err_n295 + 1;
      bad = 1;
    end
    if (n659_ref !== (n659_ref ^ n659_dut ^ n659_ref)) begin
      if (err_n659 == 0) et_n659 = $time;
      err_n659 = err_n659 + 1;
      bad = 1;
    end
    if (n088_ref !== (n088_ref ^ n088_dut ^ n088_ref)) begin
      if (err_n088 == 0) et_n088 = $time;
      err_n088 = err_n088 + 1;
      bad = 1;
    end
    if (n075_ref !== (n075_ref ^ n075_dut ^ n075_ref)) begin
      if (err_n075 == 0) et_n075 = $time;
      err_n075 = err_n075 + 1;
      bad = 1;
    end
    if (n430_ref !== (n430_ref ^ n430_dut ^ n430_ref)) begin
      if (err_n430 == 0) et_n430 = $time;
      err_n430 = err_n430 + 1;
      bad = 1;
    end
    if (n096_ref !== (n096_ref ^ n096_dut ^ n096_ref)) begin
      if (err_n096 == 0) et_n096 = $time;
      err_n096 = err_n096 + 1;
      bad = 1;
    end
    if (n292_ref !== (n292_ref ^ n292_dut ^ n292_ref)) begin
      if (err_n292 == 0) et_n292 = $time;
      err_n292 = err_n292 + 1;
      bad = 1;
    end
    if (n719_ref !== (n719_ref ^ n719_dut ^ n719_ref)) begin
      if (err_n719 == 0) et_n719 = $time;
      err_n719 = err_n719 + 1;
      bad = 1;
    end
    if (n317_ref !== (n317_ref ^ n317_dut ^ n317_ref)) begin
      if (err_n317 == 0) et_n317 = $time;
      err_n317 = err_n317 + 1;
      bad = 1;
    end
    if (n603_ref !== (n603_ref ^ n603_dut ^ n603_ref)) begin
      if (err_n603 == 0) et_n603 = $time;
      err_n603 = err_n603 + 1;
      bad = 1;
    end
    if (n276_ref !== (n276_ref ^ n276_dut ^ n276_ref)) begin
      if (err_n276 == 0) et_n276 = $time;
      err_n276 = err_n276 + 1;
      bad = 1;
    end
    if (n804_ref !== (n804_ref ^ n804_dut ^ n804_ref)) begin
      if (err_n804 == 0) et_n804 = $time;
      err_n804 = err_n804 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n143) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n143", err_n143, et_n143);
    if (err_n420) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n420", err_n420, et_n420);
    if (err_n492) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n492", err_n492, et_n492);
    if (err_n938) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n938", err_n938, et_n938);
    if (err_n400) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n400", err_n400, et_n400);
    if (err_n633) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n633", err_n633, et_n633);
    if (err_n239) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n239", err_n239, et_n239);
    if (err_n640) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n640", err_n640, et_n640);
    if (err_n386) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n386", err_n386, et_n386);
    if (err_n237) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n237", err_n237, et_n237);
    if (err_n179) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n179", err_n179, et_n179);
    if (err_n877) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n877", err_n877, et_n877);
    if (err_n562) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n562", err_n562, et_n562);
    if (err_n650) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n650", err_n650, et_n650);
    if (err_n725) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n725", err_n725, et_n725);
    if (err_n425) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n425", err_n425, et_n425);
    if (err_n882) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n882", err_n882, et_n882);
    if (err_n963) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n963", err_n963, et_n963);
    if (err_n857) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n857", err_n857, et_n857);
    if (err_n757) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n757", err_n757, et_n757);
    if (err_n931) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n931", err_n931, et_n931);
    if (err_n462) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n462", err_n462, et_n462);
    if (err_n904) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n904", err_n904, et_n904);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n089) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n089", err_n089, et_n089);
    if (err_n382) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n382", err_n382, et_n382);
    if (err_n320) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n320", err_n320, et_n320);
    if (err_n484) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n484", err_n484, et_n484);
    if (err_n756) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n756", err_n756, et_n756);
    if (err_n307) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n307", err_n307, et_n307);
    if (err_n487) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n487", err_n487, et_n487);
    if (err_n909) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n909", err_n909, et_n909);
    if (err_n935) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n935", err_n935, et_n935);
    if (err_n508) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n508", err_n508, et_n508);
    if (err_n706) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n706", err_n706, et_n706);
    if (err_n775) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n775", err_n775, et_n775);
    if (err_n681) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n681", err_n681, et_n681);
    if (err_n485) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n485", err_n485, et_n485);
    if (err_n159) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n159", err_n159, et_n159);
    if (err_n294) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n294", err_n294, et_n294);
    if (err_n861) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n861", err_n861, et_n861);
    if (err_n412) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n412", err_n412, et_n412);
    if (err_n860) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n860", err_n860, et_n860);
    if (err_n965) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n965", err_n965, et_n965);
    if (err_n277) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n277", err_n277, et_n277);
    if (err_n684) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n684", err_n684, et_n684);
    if (err_n395) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n395", err_n395, et_n395);
    if (err_n313) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n313", err_n313, et_n313);
    if (err_n796) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n796", err_n796, et_n796);
    if (err_n846) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n846", err_n846, et_n846);
    if (err_n618) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n618", err_n618, et_n618);
    if (err_n073) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n073", err_n073, et_n073);
    if (err_n295) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n295", err_n295, et_n295);
    if (err_n659) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n659", err_n659, et_n659);
    if (err_n088) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n088", err_n088, et_n088);
    if (err_n075) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n075", err_n075, et_n075);
    if (err_n430) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n430", err_n430, et_n430);
    if (err_n096) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n096", err_n096, et_n096);
    if (err_n292) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n292", err_n292, et_n292);
    if (err_n719) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n719", err_n719, et_n719);
    if (err_n317) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n317", err_n317, et_n317);
    if (err_n603) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n603", err_n603, et_n603);
    if (err_n276) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n276", err_n276, et_n276);
    if (err_n804) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n804", err_n804, et_n804);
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
