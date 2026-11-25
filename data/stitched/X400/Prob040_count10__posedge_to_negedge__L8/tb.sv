`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [63:0] n768;
  reg n482;
  reg n786;
  reg n858;
  reg n216;
  reg n030;
  reg n567;
  reg n253;
  reg [15:0] n121;
  reg n712;
  reg n333;
  reg [4:0] n271;
  reg [254:0] n850;
  reg n535;
  reg n899;
  reg n007;
  reg n329;
  reg [9:0] n800;
  reg n120;
  reg [4:0] n153;
  reg [3:0] n785;
  reg n544;
  reg n252;
  reg n912;
  reg [31:0] n936;
  reg n368;
  reg n522;
  reg n711;
  reg n820;
  reg n743;
  reg [99:0] n817;
  reg n967;
  reg n822;
  reg n439;
  reg n671;
  reg [4:0] n846;
  reg n081;
  reg n716;
  reg [255:0] n017;
  reg n420;
  reg n919;
  reg n900;
  reg n332;
  reg [15:0] n553;
  reg n960;
  reg n619;
  reg n918;
  reg n308;
  reg [3:0] n744;
  reg n902;
  reg n262;
  reg [7:0] n806;
  reg n059;
  reg n267;
  reg n852;
  reg [3:0] n611;
  reg n872;
  reg [1:0] n254;
  reg n453;
  reg [7:0] n542;
  reg n802;
  reg n668;
  reg [2:0] n155;
  reg n157;
  wire n078_ref;
  wire n078_dut;
  wire [3:0] n805_ref;
  wire [3:0] n805_dut;
  wire n909_ref;
  wire n909_dut;
  wire [99:0] n622_ref;
  wire [99:0] n622_dut;
  wire n826_ref;
  wire n826_dut;
  wire [7:0] n577_ref;
  wire [7:0] n577_dut;
  wire [7:0] n985_ref;
  wire [7:0] n985_dut;
  wire [99:0] n051_ref;
  wire [99:0] n051_dut;
  wire [15:0] n281_ref;
  wire [15:0] n281_dut;
  wire [99:0] n592_ref;
  wire [99:0] n592_dut;
  wire n871_ref;
  wire n871_dut;
  wire n348_ref;
  wire n348_dut;
  wire n505_ref;
  wire n505_dut;
  wire [7:0] n675_ref;
  wire [7:0] n675_dut;
  wire n304_ref;
  wire n304_dut;
  wire n170_ref;
  wire n170_dut;
  wire n729_ref;
  wire n729_dut;
  wire [7:0] n013_ref;
  wire [7:0] n013_dut;
  wire [7:0] n854_ref;
  wire [7:0] n854_dut;
  wire n829_ref;
  wire n829_dut;
  wire n137_ref;
  wire n137_dut;
  wire n435_ref;
  wire n435_dut;
  wire n766_ref;
  wire n766_dut;
  wire [63:0] n633_ref;
  wire [63:0] n633_dut;
  wire [3:1] n094_ref;
  wire [3:1] n094_dut;
  wire n645_ref;
  wire n645_dut;
  wire [3:0] n238_ref;
  wire [3:0] n238_dut;
  wire n996_ref;
  wire n996_dut;
  wire [7:0] n006_ref;
  wire [7:0] n006_dut;
  wire n443_ref;
  wire n443_dut;
  wire n027_ref;
  wire n027_dut;
  wire n296_ref;
  wire n296_dut;
  wire [1:0] n249_ref;
  wire [1:0] n249_dut;
  wire n586_ref;
  wire n586_dut;
  wire n380_ref;
  wire n380_dut;
  wire [7:0] n683_ref;
  wire [7:0] n683_dut;
  wire n513_ref;
  wire n513_dut;
  wire [3:0] n416_ref;
  wire [3:0] n416_dut;
  wire n387_ref;
  wire n387_dut;
  wire n032_ref;
  wire n032_dut;
  wire n838_ref;
  wire n838_dut;
  wire n008_ref;
  wire n008_dut;
  wire n944_ref;
  wire n944_dut;
  wire [7:0] n788_ref;
  wire [7:0] n788_dut;
  wire n186_ref;
  wire n186_dut;
  wire n989_ref;
  wire n989_dut;
  wire [3:0] n673_ref;
  wire [3:0] n673_dut;
  wire [1:0] n205_ref;
  wire [1:0] n205_dut;
  wire n521_ref;
  wire n521_dut;
  wire n914_ref;
  wire n914_dut;
  wire [31:0] n783_ref;
  wire [31:0] n783_dut;
  wire n052_ref;
  wire n052_dut;
  wire [7:0] n450_ref;
  wire [7:0] n450_dut;
  wire [31:0] n168_ref;
  wire [31:0] n168_dut;
  wire [15:0] n547_ref;
  wire [15:0] n547_dut;
  wire n594_ref;
  wire n594_dut;
  wire [3:0] n775_ref;
  wire [3:0] n775_dut;
  wire [7:0] n935_ref;
  wire [7:0] n935_dut;
  wire [4:0] n823_ref;
  wire [4:0] n823_dut;
  wire [99:0] n873_ref;
  wire [99:0] n873_dut;
  wire [3:0] n581_ref;
  wire [3:0] n581_dut;

  RefModule good1 (.clk(clk), .n768(n768), .n482(n482), .n786(n786), .n858(n858), .n216(n216), .n030(n030), .n567(n567), .n253(n253), .n121(n121), .n712(n712), .n333(n333), .n271(n271), .n850(n850), .n535(n535), .n899(n899), .n007(n007), .n329(n329), .n800(n800), .n120(n120), .n153(n153), .n785(n785), .n544(n544), .n252(n252), .n912(n912), .n936(n936), .n368(n368), .n522(n522), .n711(n711), .n820(n820), .n743(n743), .n817(n817), .n967(n967), .n822(n822), .n439(n439), .n671(n671), .n846(n846), .n081(n081), .n716(n716), .n017(n017), .n420(n420), .n919(n919), .n900(n900), .n332(n332), .n553(n553), .n960(n960), .n619(n619), .n918(n918), .n308(n308), .n744(n744), .n902(n902), .n262(n262), .n806(n806), .n059(n059), .n267(n267), .n852(n852), .n611(n611), .n872(n872), .n254(n254), .n453(n453), .n542(n542), .n802(n802), .n668(n668), .n155(n155), .n157(n157), .n078(n078_ref), .n805(n805_ref), .n909(n909_ref), .n622(n622_ref), .n826(n826_ref), .n577(n577_ref), .n985(n985_ref), .n051(n051_ref), .n281(n281_ref), .n592(n592_ref), .n871(n871_ref), .n348(n348_ref), .n505(n505_ref), .n675(n675_ref), .n304(n304_ref), .n170(n170_ref), .n729(n729_ref), .n013(n013_ref), .n854(n854_ref), .n829(n829_ref), .n137(n137_ref), .n435(n435_ref), .n766(n766_ref), .n633(n633_ref), .n094(n094_ref), .n645(n645_ref), .n238(n238_ref), .n996(n996_ref), .n006(n006_ref), .n443(n443_ref), .n027(n027_ref), .n296(n296_ref), .n249(n249_ref), .n586(n586_ref), .n380(n380_ref), .n683(n683_ref), .n513(n513_ref), .n416(n416_ref), .n387(n387_ref), .n032(n032_ref), .n838(n838_ref), .n008(n008_ref), .n944(n944_ref), .n788(n788_ref), .n186(n186_ref), .n989(n989_ref), .n673(n673_ref), .n205(n205_ref), .n521(n521_ref), .n914(n914_ref), .n783(n783_ref), .n052(n052_ref), .n450(n450_ref), .n168(n168_ref), .n547(n547_ref), .n594(n594_ref), .n775(n775_ref), .n935(n935_ref), .n823(n823_ref), .n873(n873_ref), .n581(n581_ref));
  TopModule top_module1 (.clk(clk), .n768(n768), .n482(n482), .n786(n786), .n858(n858), .n216(n216), .n030(n030), .n567(n567), .n253(n253), .n121(n121), .n712(n712), .n333(n333), .n271(n271), .n850(n850), .n535(n535), .n899(n899), .n007(n007), .n329(n329), .n800(n800), .n120(n120), .n153(n153), .n785(n785), .n544(n544), .n252(n252), .n912(n912), .n936(n936), .n368(n368), .n522(n522), .n711(n711), .n820(n820), .n743(n743), .n817(n817), .n967(n967), .n822(n822), .n439(n439), .n671(n671), .n846(n846), .n081(n081), .n716(n716), .n017(n017), .n420(n420), .n919(n919), .n900(n900), .n332(n332), .n553(n553), .n960(n960), .n619(n619), .n918(n918), .n308(n308), .n744(n744), .n902(n902), .n262(n262), .n806(n806), .n059(n059), .n267(n267), .n852(n852), .n611(n611), .n872(n872), .n254(n254), .n453(n453), .n542(n542), .n802(n802), .n668(n668), .n155(n155), .n157(n157), .n078(n078_dut), .n805(n805_dut), .n909(n909_dut), .n622(n622_dut), .n826(n826_dut), .n577(n577_dut), .n985(n985_dut), .n051(n051_dut), .n281(n281_dut), .n592(n592_dut), .n871(n871_dut), .n348(n348_dut), .n505(n505_dut), .n675(n675_dut), .n304(n304_dut), .n170(n170_dut), .n729(n729_dut), .n013(n013_dut), .n854(n854_dut), .n829(n829_dut), .n137(n137_dut), .n435(n435_dut), .n766(n766_dut), .n633(n633_dut), .n094(n094_dut), .n645(n645_dut), .n238(n238_dut), .n996(n996_dut), .n006(n006_dut), .n443(n443_dut), .n027(n027_dut), .n296(n296_dut), .n249(n249_dut), .n586(n586_dut), .n380(n380_dut), .n683(n683_dut), .n513(n513_dut), .n416(n416_dut), .n387(n387_dut), .n032(n032_dut), .n838(n838_dut), .n008(n008_dut), .n944(n944_dut), .n788(n788_dut), .n186(n186_dut), .n989(n989_dut), .n673(n673_dut), .n205(n205_dut), .n521(n521_dut), .n914(n914_dut), .n783(n783_dut), .n052(n052_dut), .n450(n450_dut), .n168(n168_dut), .n547(n547_dut), .n594(n594_dut), .n775(n775_dut), .n935(n935_dut), .n823(n823_dut), .n873(n873_dut), .n581(n581_dut));

  initial begin
    n768 = {$random(sd), $random(sd)};
    n482 = $random(sd);
    n786 = $random(sd);
    n858 = 1'b1;
    n216 = $random(sd);
    n030 = $random(sd);
    n567 = $random(sd);
    n253 = $random(sd);
    n121 = $random(sd);
    n712 = $random(sd);
    n333 = $random(sd);
    n271 = $random(sd);
    n850 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n535 = $random(sd);
    n899 = $random(sd);
    n007 = $random(sd);
    n329 = $random(sd);
    n800 = $random(sd);
    n120 = $random(sd);
    n153 = $random(sd);
    n785 = $random(sd);
    n544 = $random(sd);
    n252 = 1'b1;
    n912 = $random(sd);
    n936 = $random(sd);
    n368 = 1'b1;
    n522 = $random(sd);
    n711 = 1'b1;
    n820 = $random(sd);
    n743 = $random(sd);
    n817 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n967 = $random(sd);
    n822 = $random(sd);
    n439 = 1'b1;
    n671 = 1'b1;
    n846 = $random(sd);
    n081 = $random(sd);
    n716 = $random(sd);
    n017 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n420 = 1'b1;
    n919 = $random(sd);
    n900 = $random(sd);
    n332 = $random(sd);
    n553 = $random(sd);
    n960 = $random(sd);
    n619 = $random(sd);
    n918 = $random(sd);
    n308 = $random(sd);
    n744 = $random(sd);
    n902 = $random(sd);
    n262 = $random(sd);
    n806 = $random(sd);
    n059 = 1'b1;
    n267 = $random(sd);
    n852 = $random(sd);
    n611 = $random(sd);
    n872 = 1'b1;
    n254 = $random(sd);
    n453 = $random(sd);
    n542 = $random(sd);
    n802 = 1'b1;
    n668 = $random(sd);
    n155 = $random(sd);
    n157 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n768 <= {$random(sd), $random(sd)};
      n482 <= $random(sd);
      n786 <= $random(sd);
      n858 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n216 <= $random(sd);
      n030 <= $random(sd);
      n567 <= $random(sd);
      n253 <= $random(sd);
      n121 <= $random(sd);
      n712 <= $random(sd);
      n333 <= $random(sd);
      n271 <= $random(sd);
      n850 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n535 <= $random(sd);
      n899 <= $random(sd);
      n007 <= $random(sd);
      n329 <= $random(sd);
      n800 <= $random(sd);
      n120 <= $random(sd);
      n153 <= $random(sd);
      n785 <= $random(sd);
      n544 <= $random(sd);
      n252 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n912 <= $random(sd);
      n936 <= $random(sd);
      n368 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n522 <= $random(sd);
      n711 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n820 <= $random(sd);
      n743 <= $random(sd);
      n817 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n967 <= $random(sd);
      n822 <= $random(sd);
      n439 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n671 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n846 <= $random(sd);
      n081 <= $random(sd);
      n716 <= $random(sd);
      n017 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n420 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n919 <= $random(sd);
      n900 <= $random(sd);
      n332 <= $random(sd);
      n553 <= $random(sd);
      n960 <= $random(sd);
      n619 <= $random(sd);
      n918 <= $random(sd);
      n308 <= $random(sd);
      n744 <= $random(sd);
      n902 <= $random(sd);
      n262 <= $random(sd);
      n806 <= $random(sd);
      n059 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n267 <= $random(sd);
      n852 <= $random(sd);
      n611 <= $random(sd);
      n872 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n254 <= $random(sd);
      n453 <= $random(sd);
      n542 <= $random(sd);
      n802 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n668 <= $random(sd);
      n155 <= $random(sd);
      n157 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n078 = 0, et_n078 = 0;
  integer err_n805 = 0, et_n805 = 0;
  integer err_n909 = 0, et_n909 = 0;
  integer err_n622 = 0, et_n622 = 0;
  integer err_n826 = 0, et_n826 = 0;
  integer err_n577 = 0, et_n577 = 0;
  integer err_n985 = 0, et_n985 = 0;
  integer err_n051 = 0, et_n051 = 0;
  integer err_n281 = 0, et_n281 = 0;
  integer err_n592 = 0, et_n592 = 0;
  integer err_n871 = 0, et_n871 = 0;
  integer err_n348 = 0, et_n348 = 0;
  integer err_n505 = 0, et_n505 = 0;
  integer err_n675 = 0, et_n675 = 0;
  integer err_n304 = 0, et_n304 = 0;
  integer err_n170 = 0, et_n170 = 0;
  integer err_n729 = 0, et_n729 = 0;
  integer err_n013 = 0, et_n013 = 0;
  integer err_n854 = 0, et_n854 = 0;
  integer err_n829 = 0, et_n829 = 0;
  integer err_n137 = 0, et_n137 = 0;
  integer err_n435 = 0, et_n435 = 0;
  integer err_n766 = 0, et_n766 = 0;
  integer err_n633 = 0, et_n633 = 0;
  integer err_n094 = 0, et_n094 = 0;
  integer err_n645 = 0, et_n645 = 0;
  integer err_n238 = 0, et_n238 = 0;
  integer err_n996 = 0, et_n996 = 0;
  integer err_n006 = 0, et_n006 = 0;
  integer err_n443 = 0, et_n443 = 0;
  integer err_n027 = 0, et_n027 = 0;
  integer err_n296 = 0, et_n296 = 0;
  integer err_n249 = 0, et_n249 = 0;
  integer err_n586 = 0, et_n586 = 0;
  integer err_n380 = 0, et_n380 = 0;
  integer err_n683 = 0, et_n683 = 0;
  integer err_n513 = 0, et_n513 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n387 = 0, et_n387 = 0;
  integer err_n032 = 0, et_n032 = 0;
  integer err_n838 = 0, et_n838 = 0;
  integer err_n008 = 0, et_n008 = 0;
  integer err_n944 = 0, et_n944 = 0;
  integer err_n788 = 0, et_n788 = 0;
  integer err_n186 = 0, et_n186 = 0;
  integer err_n989 = 0, et_n989 = 0;
  integer err_n673 = 0, et_n673 = 0;
  integer err_n205 = 0, et_n205 = 0;
  integer err_n521 = 0, et_n521 = 0;
  integer err_n914 = 0, et_n914 = 0;
  integer err_n783 = 0, et_n783 = 0;
  integer err_n052 = 0, et_n052 = 0;
  integer err_n450 = 0, et_n450 = 0;
  integer err_n168 = 0, et_n168 = 0;
  integer err_n547 = 0, et_n547 = 0;
  integer err_n594 = 0, et_n594 = 0;
  integer err_n775 = 0, et_n775 = 0;
  integer err_n935 = 0, et_n935 = 0;
  integer err_n823 = 0, et_n823 = 0;
  integer err_n873 = 0, et_n873 = 0;
  integer err_n581 = 0, et_n581 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n078_ref !== (n078_ref ^ n078_dut ^ n078_ref)) begin
      if (err_n078 == 0) et_n078 = $time;
      err_n078 = err_n078 + 1;
      bad = 1;
    end
    if (n805_ref !== (n805_ref ^ n805_dut ^ n805_ref)) begin
      if (err_n805 == 0) et_n805 = $time;
      err_n805 = err_n805 + 1;
      bad = 1;
    end
    if (n909_ref !== (n909_ref ^ n909_dut ^ n909_ref)) begin
      if (err_n909 == 0) et_n909 = $time;
      err_n909 = err_n909 + 1;
      bad = 1;
    end
    if (n622_ref !== (n622_ref ^ n622_dut ^ n622_ref)) begin
      if (err_n622 == 0) et_n622 = $time;
      err_n622 = err_n622 + 1;
      bad = 1;
    end
    if (n826_ref !== (n826_ref ^ n826_dut ^ n826_ref)) begin
      if (err_n826 == 0) et_n826 = $time;
      err_n826 = err_n826 + 1;
      bad = 1;
    end
    if (n577_ref !== (n577_ref ^ n577_dut ^ n577_ref)) begin
      if (err_n577 == 0) et_n577 = $time;
      err_n577 = err_n577 + 1;
      bad = 1;
    end
    if (n985_ref !== (n985_ref ^ n985_dut ^ n985_ref)) begin
      if (err_n985 == 0) et_n985 = $time;
      err_n985 = err_n985 + 1;
      bad = 1;
    end
    if (n051_ref !== (n051_ref ^ n051_dut ^ n051_ref)) begin
      if (err_n051 == 0) et_n051 = $time;
      err_n051 = err_n051 + 1;
      bad = 1;
    end
    if (n281_ref !== (n281_ref ^ n281_dut ^ n281_ref)) begin
      if (err_n281 == 0) et_n281 = $time;
      err_n281 = err_n281 + 1;
      bad = 1;
    end
    if (n592_ref !== (n592_ref ^ n592_dut ^ n592_ref)) begin
      if (err_n592 == 0) et_n592 = $time;
      err_n592 = err_n592 + 1;
      bad = 1;
    end
    if (n871_ref !== (n871_ref ^ n871_dut ^ n871_ref)) begin
      if (err_n871 == 0) et_n871 = $time;
      err_n871 = err_n871 + 1;
      bad = 1;
    end
    if (n348_ref !== (n348_ref ^ n348_dut ^ n348_ref)) begin
      if (err_n348 == 0) et_n348 = $time;
      err_n348 = err_n348 + 1;
      bad = 1;
    end
    if (n505_ref !== (n505_ref ^ n505_dut ^ n505_ref)) begin
      if (err_n505 == 0) et_n505 = $time;
      err_n505 = err_n505 + 1;
      bad = 1;
    end
    if (n675_ref !== (n675_ref ^ n675_dut ^ n675_ref)) begin
      if (err_n675 == 0) et_n675 = $time;
      err_n675 = err_n675 + 1;
      bad = 1;
    end
    if (n304_ref !== (n304_ref ^ n304_dut ^ n304_ref)) begin
      if (err_n304 == 0) et_n304 = $time;
      err_n304 = err_n304 + 1;
      bad = 1;
    end
    if (n170_ref !== (n170_ref ^ n170_dut ^ n170_ref)) begin
      if (err_n170 == 0) et_n170 = $time;
      err_n170 = err_n170 + 1;
      bad = 1;
    end
    if (n729_ref !== (n729_ref ^ n729_dut ^ n729_ref)) begin
      if (err_n729 == 0) et_n729 = $time;
      err_n729 = err_n729 + 1;
      bad = 1;
    end
    if (n013_ref !== (n013_ref ^ n013_dut ^ n013_ref)) begin
      if (err_n013 == 0) et_n013 = $time;
      err_n013 = err_n013 + 1;
      bad = 1;
    end
    if (n854_ref !== (n854_ref ^ n854_dut ^ n854_ref)) begin
      if (err_n854 == 0) et_n854 = $time;
      err_n854 = err_n854 + 1;
      bad = 1;
    end
    if (n829_ref !== (n829_ref ^ n829_dut ^ n829_ref)) begin
      if (err_n829 == 0) et_n829 = $time;
      err_n829 = err_n829 + 1;
      bad = 1;
    end
    if (n137_ref !== (n137_ref ^ n137_dut ^ n137_ref)) begin
      if (err_n137 == 0) et_n137 = $time;
      err_n137 = err_n137 + 1;
      bad = 1;
    end
    if (n435_ref !== (n435_ref ^ n435_dut ^ n435_ref)) begin
      if (err_n435 == 0) et_n435 = $time;
      err_n435 = err_n435 + 1;
      bad = 1;
    end
    if (n766_ref !== (n766_ref ^ n766_dut ^ n766_ref)) begin
      if (err_n766 == 0) et_n766 = $time;
      err_n766 = err_n766 + 1;
      bad = 1;
    end
    if (n633_ref !== (n633_ref ^ n633_dut ^ n633_ref)) begin
      if (err_n633 == 0) et_n633 = $time;
      err_n633 = err_n633 + 1;
      bad = 1;
    end
    if (n094_ref !== (n094_ref ^ n094_dut ^ n094_ref)) begin
      if (err_n094 == 0) et_n094 = $time;
      err_n094 = err_n094 + 1;
      bad = 1;
    end
    if (n645_ref !== (n645_ref ^ n645_dut ^ n645_ref)) begin
      if (err_n645 == 0) et_n645 = $time;
      err_n645 = err_n645 + 1;
      bad = 1;
    end
    if (n238_ref !== (n238_ref ^ n238_dut ^ n238_ref)) begin
      if (err_n238 == 0) et_n238 = $time;
      err_n238 = err_n238 + 1;
      bad = 1;
    end
    if (n996_ref !== (n996_ref ^ n996_dut ^ n996_ref)) begin
      if (err_n996 == 0) et_n996 = $time;
      err_n996 = err_n996 + 1;
      bad = 1;
    end
    if (n006_ref !== (n006_ref ^ n006_dut ^ n006_ref)) begin
      if (err_n006 == 0) et_n006 = $time;
      err_n006 = err_n006 + 1;
      bad = 1;
    end
    if (n443_ref !== (n443_ref ^ n443_dut ^ n443_ref)) begin
      if (err_n443 == 0) et_n443 = $time;
      err_n443 = err_n443 + 1;
      bad = 1;
    end
    if (n027_ref !== (n027_ref ^ n027_dut ^ n027_ref)) begin
      if (err_n027 == 0) et_n027 = $time;
      err_n027 = err_n027 + 1;
      bad = 1;
    end
    if (n296_ref !== (n296_ref ^ n296_dut ^ n296_ref)) begin
      if (err_n296 == 0) et_n296 = $time;
      err_n296 = err_n296 + 1;
      bad = 1;
    end
    if (n249_ref !== (n249_ref ^ n249_dut ^ n249_ref)) begin
      if (err_n249 == 0) et_n249 = $time;
      err_n249 = err_n249 + 1;
      bad = 1;
    end
    if (n586_ref !== (n586_ref ^ n586_dut ^ n586_ref)) begin
      if (err_n586 == 0) et_n586 = $time;
      err_n586 = err_n586 + 1;
      bad = 1;
    end
    if (n380_ref !== (n380_ref ^ n380_dut ^ n380_ref)) begin
      if (err_n380 == 0) et_n380 = $time;
      err_n380 = err_n380 + 1;
      bad = 1;
    end
    if (n683_ref !== (n683_ref ^ n683_dut ^ n683_ref)) begin
      if (err_n683 == 0) et_n683 = $time;
      err_n683 = err_n683 + 1;
      bad = 1;
    end
    if (n513_ref !== (n513_ref ^ n513_dut ^ n513_ref)) begin
      if (err_n513 == 0) et_n513 = $time;
      err_n513 = err_n513 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n387_ref !== (n387_ref ^ n387_dut ^ n387_ref)) begin
      if (err_n387 == 0) et_n387 = $time;
      err_n387 = err_n387 + 1;
      bad = 1;
    end
    if (n032_ref !== (n032_ref ^ n032_dut ^ n032_ref)) begin
      if (err_n032 == 0) et_n032 = $time;
      err_n032 = err_n032 + 1;
      bad = 1;
    end
    if (n838_ref !== (n838_ref ^ n838_dut ^ n838_ref)) begin
      if (err_n838 == 0) et_n838 = $time;
      err_n838 = err_n838 + 1;
      bad = 1;
    end
    if (n008_ref !== (n008_ref ^ n008_dut ^ n008_ref)) begin
      if (err_n008 == 0) et_n008 = $time;
      err_n008 = err_n008 + 1;
      bad = 1;
    end
    if (n944_ref !== (n944_ref ^ n944_dut ^ n944_ref)) begin
      if (err_n944 == 0) et_n944 = $time;
      err_n944 = err_n944 + 1;
      bad = 1;
    end
    if (n788_ref !== (n788_ref ^ n788_dut ^ n788_ref)) begin
      if (err_n788 == 0) et_n788 = $time;
      err_n788 = err_n788 + 1;
      bad = 1;
    end
    if (n186_ref !== (n186_ref ^ n186_dut ^ n186_ref)) begin
      if (err_n186 == 0) et_n186 = $time;
      err_n186 = err_n186 + 1;
      bad = 1;
    end
    if (n989_ref !== (n989_ref ^ n989_dut ^ n989_ref)) begin
      if (err_n989 == 0) et_n989 = $time;
      err_n989 = err_n989 + 1;
      bad = 1;
    end
    if (n673_ref !== (n673_ref ^ n673_dut ^ n673_ref)) begin
      if (err_n673 == 0) et_n673 = $time;
      err_n673 = err_n673 + 1;
      bad = 1;
    end
    if (n205_ref !== (n205_ref ^ n205_dut ^ n205_ref)) begin
      if (err_n205 == 0) et_n205 = $time;
      err_n205 = err_n205 + 1;
      bad = 1;
    end
    if (n521_ref !== (n521_ref ^ n521_dut ^ n521_ref)) begin
      if (err_n521 == 0) et_n521 = $time;
      err_n521 = err_n521 + 1;
      bad = 1;
    end
    if (n914_ref !== (n914_ref ^ n914_dut ^ n914_ref)) begin
      if (err_n914 == 0) et_n914 = $time;
      err_n914 = err_n914 + 1;
      bad = 1;
    end
    if (n783_ref !== (n783_ref ^ n783_dut ^ n783_ref)) begin
      if (err_n783 == 0) et_n783 = $time;
      err_n783 = err_n783 + 1;
      bad = 1;
    end
    if (n052_ref !== (n052_ref ^ n052_dut ^ n052_ref)) begin
      if (err_n052 == 0) et_n052 = $time;
      err_n052 = err_n052 + 1;
      bad = 1;
    end
    if (n450_ref !== (n450_ref ^ n450_dut ^ n450_ref)) begin
      if (err_n450 == 0) et_n450 = $time;
      err_n450 = err_n450 + 1;
      bad = 1;
    end
    if (n168_ref !== (n168_ref ^ n168_dut ^ n168_ref)) begin
      if (err_n168 == 0) et_n168 = $time;
      err_n168 = err_n168 + 1;
      bad = 1;
    end
    if (n547_ref !== (n547_ref ^ n547_dut ^ n547_ref)) begin
      if (err_n547 == 0) et_n547 = $time;
      err_n547 = err_n547 + 1;
      bad = 1;
    end
    if (n594_ref !== (n594_ref ^ n594_dut ^ n594_ref)) begin
      if (err_n594 == 0) et_n594 = $time;
      err_n594 = err_n594 + 1;
      bad = 1;
    end
    if (n775_ref !== (n775_ref ^ n775_dut ^ n775_ref)) begin
      if (err_n775 == 0) et_n775 = $time;
      err_n775 = err_n775 + 1;
      bad = 1;
    end
    if (n935_ref !== (n935_ref ^ n935_dut ^ n935_ref)) begin
      if (err_n935 == 0) et_n935 = $time;
      err_n935 = err_n935 + 1;
      bad = 1;
    end
    if (n823_ref !== (n823_ref ^ n823_dut ^ n823_ref)) begin
      if (err_n823 == 0) et_n823 = $time;
      err_n823 = err_n823 + 1;
      bad = 1;
    end
    if (n873_ref !== (n873_ref ^ n873_dut ^ n873_ref)) begin
      if (err_n873 == 0) et_n873 = $time;
      err_n873 = err_n873 + 1;
      bad = 1;
    end
    if (n581_ref !== (n581_ref ^ n581_dut ^ n581_ref)) begin
      if (err_n581 == 0) et_n581 = $time;
      err_n581 = err_n581 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n078) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n078", err_n078, et_n078);
    if (err_n805) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n805", err_n805, et_n805);
    if (err_n909) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n909", err_n909, et_n909);
    if (err_n622) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n622", err_n622, et_n622);
    if (err_n826) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n826", err_n826, et_n826);
    if (err_n577) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n577", err_n577, et_n577);
    if (err_n985) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n985", err_n985, et_n985);
    if (err_n051) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n051", err_n051, et_n051);
    if (err_n281) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n281", err_n281, et_n281);
    if (err_n592) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n592", err_n592, et_n592);
    if (err_n871) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n871", err_n871, et_n871);
    if (err_n348) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n348", err_n348, et_n348);
    if (err_n505) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n505", err_n505, et_n505);
    if (err_n675) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n675", err_n675, et_n675);
    if (err_n304) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n304", err_n304, et_n304);
    if (err_n170) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n170", err_n170, et_n170);
    if (err_n729) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n729", err_n729, et_n729);
    if (err_n013) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n013", err_n013, et_n013);
    if (err_n854) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n854", err_n854, et_n854);
    if (err_n829) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n829", err_n829, et_n829);
    if (err_n137) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n137", err_n137, et_n137);
    if (err_n435) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n435", err_n435, et_n435);
    if (err_n766) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n766", err_n766, et_n766);
    if (err_n633) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n633", err_n633, et_n633);
    if (err_n094) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n094", err_n094, et_n094);
    if (err_n645) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n645", err_n645, et_n645);
    if (err_n238) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n238", err_n238, et_n238);
    if (err_n996) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n996", err_n996, et_n996);
    if (err_n006) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n006", err_n006, et_n006);
    if (err_n443) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n443", err_n443, et_n443);
    if (err_n027) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n027", err_n027, et_n027);
    if (err_n296) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n296", err_n296, et_n296);
    if (err_n249) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n249", err_n249, et_n249);
    if (err_n586) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n586", err_n586, et_n586);
    if (err_n380) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n380", err_n380, et_n380);
    if (err_n683) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n683", err_n683, et_n683);
    if (err_n513) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n513", err_n513, et_n513);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n387) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n387", err_n387, et_n387);
    if (err_n032) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n032", err_n032, et_n032);
    if (err_n838) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n838", err_n838, et_n838);
    if (err_n008) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n008", err_n008, et_n008);
    if (err_n944) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n944", err_n944, et_n944);
    if (err_n788) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n788", err_n788, et_n788);
    if (err_n186) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n186", err_n186, et_n186);
    if (err_n989) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n989", err_n989, et_n989);
    if (err_n673) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n673", err_n673, et_n673);
    if (err_n205) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n205", err_n205, et_n205);
    if (err_n521) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n521", err_n521, et_n521);
    if (err_n914) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n914", err_n914, et_n914);
    if (err_n783) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n783", err_n783, et_n783);
    if (err_n052) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n052", err_n052, et_n052);
    if (err_n450) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n450", err_n450, et_n450);
    if (err_n168) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n168", err_n168, et_n168);
    if (err_n547) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n547", err_n547, et_n547);
    if (err_n594) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n594", err_n594, et_n594);
    if (err_n775) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n775", err_n775, et_n775);
    if (err_n935) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n935", err_n935, et_n935);
    if (err_n823) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n823", err_n823, et_n823);
    if (err_n873) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n873", err_n873, et_n873);
    if (err_n581) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n581", err_n581, et_n581);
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
