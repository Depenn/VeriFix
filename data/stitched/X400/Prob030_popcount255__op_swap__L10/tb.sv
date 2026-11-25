`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [4:0] n796;
  reg [7:0] n501;
  reg [7:0] n257;
  reg n969;
  reg n650;
  reg n126;
  reg n121;
  reg n236;
  reg n854;
  reg n575;
  reg [3:0] n825;
  reg n710;
  reg n010;
  reg n743;
  reg [7:0] n597;
  reg [15:0] n708;
  reg n793;
  reg n878;
  reg [7:0] n500;
  reg [3:0] n781;
  reg n520;
  reg n569;
  reg [3:0] n805;
  reg [3:0] n975;
  reg [511:0] n712;
  reg [3:0] n330;
  reg [1:0] n558;
  reg n452;
  reg n940;
  reg n232;
  reg n131;
  reg [31:0] n696;
  reg [99:0] n700;
  reg n855;
  reg n742;
  reg n740;
  reg [4:0] n756;
  reg n223;
  reg n635;
  reg [3:0] n211;
  reg [3:0] n486;
  reg n670;
  reg [7:0] n779;
  reg n055;
  reg n643;
  reg [4:0] n660;
  reg [4:0] n536;
  reg n550;
  reg n302;
  reg [1023:0] n360;
  reg n495;
  reg [4:0] n317;
  reg [254:0] n961;
  reg [3:0] n096;
  reg [99:0] n722;
  reg [99:0] n918;
  reg n337;
  reg [4:0] n020;
  reg [99:0] n900;
  reg n099;
  wire n791_ref;
  wire n791_dut;
  wire [3:0] n892_ref;
  wire [3:0] n892_dut;
  wire n627_ref;
  wire n627_dut;
  wire n433_ref;
  wire n433_dut;
  wire [7:0] n043_ref;
  wire [7:0] n043_dut;
  wire n049_ref;
  wire n049_dut;
  wire [1:0] n352_ref;
  wire [1:0] n352_dut;
  wire [99:0] n203_ref;
  wire [99:0] n203_dut;
  wire [7:0] n038_ref;
  wire [7:0] n038_dut;
  wire [99:0] n198_ref;
  wire [99:0] n198_dut;
  wire n538_ref;
  wire n538_dut;
  wire n967_ref;
  wire n967_dut;
  wire n395_ref;
  wire n395_dut;
  wire n522_ref;
  wire n522_dut;
  wire [7:0] n073_ref;
  wire [7:0] n073_dut;
  wire [7:0] n573_ref;
  wire [7:0] n573_dut;
  wire n897_ref;
  wire n897_dut;
  wire [511:0] n388_ref;
  wire [511:0] n388_dut;
  wire n566_ref;
  wire n566_dut;
  wire n481_ref;
  wire n481_dut;
  wire n912_ref;
  wire n912_dut;
  wire [7:0] n845_ref;
  wire [7:0] n845_dut;
  wire n959_ref;
  wire n959_dut;
  wire [99:0] n098_ref;
  wire [99:0] n098_dut;
  wire n036_ref;
  wire n036_dut;
  wire n505_ref;
  wire n505_dut;
  wire [4:0] n134_ref;
  wire [4:0] n134_dut;
  wire [7:0] n863_ref;
  wire [7:0] n863_dut;
  wire [99:0] n820_ref;
  wire [99:0] n820_dut;
  wire [15:0] n271_ref;
  wire [15:0] n271_dut;
  wire n150_ref;
  wire n150_dut;
  wire [31:0] n759_ref;
  wire [31:0] n759_dut;
  wire n128_ref;
  wire n128_dut;
  wire [7:0] n873_ref;
  wire [7:0] n873_dut;
  wire [99:0] n581_ref;
  wire [99:0] n581_dut;
  wire n022_ref;
  wire n022_dut;
  wire n266_ref;
  wire n266_dut;
  wire n684_ref;
  wire n684_dut;
  wire n631_ref;
  wire n631_dut;
  wire [99:0] n168_ref;
  wire [99:0] n168_dut;
  wire [1:0] n521_ref;
  wire [1:0] n521_dut;
  wire n079_ref;
  wire n079_dut;
  wire n706_ref;
  wire n706_dut;
  wire n391_ref;
  wire n391_dut;
  wire [3:0] n135_ref;
  wire [3:0] n135_dut;
  wire n946_ref;
  wire n946_dut;
  wire [7:0] n788_ref;
  wire [7:0] n788_dut;
  wire [31:0] n963_ref;
  wire [31:0] n963_dut;
  wire n275_ref;
  wire n275_dut;
  wire [3:1] n579_ref;
  wire [3:1] n579_dut;
  wire n154_ref;
  wire n154_dut;
  wire n904_ref;
  wire n904_dut;
  wire [7:0] n885_ref;
  wire [7:0] n885_dut;
  wire [7:0] n112_ref;
  wire [7:0] n112_dut;
  wire n720_ref;
  wire n720_dut;
  wire n083_ref;
  wire n083_dut;
  wire [3:0] n636_ref;
  wire [3:0] n636_dut;
  wire [3:0] n680_ref;
  wire [3:0] n680_dut;
  wire n600_ref;
  wire n600_dut;
  wire [7:0] n252_ref;
  wire [7:0] n252_dut;
  wire [3:0] n037_ref;
  wire [3:0] n037_dut;

  RefModule good1 (.clk(clk), .n796(n796), .n501(n501), .n257(n257), .n969(n969), .n650(n650), .n126(n126), .n121(n121), .n236(n236), .n854(n854), .n575(n575), .n825(n825), .n710(n710), .n010(n010), .n743(n743), .n597(n597), .n708(n708), .n793(n793), .n878(n878), .n500(n500), .n781(n781), .n520(n520), .n569(n569), .n805(n805), .n975(n975), .n712(n712), .n330(n330), .n558(n558), .n452(n452), .n940(n940), .n232(n232), .n131(n131), .n696(n696), .n700(n700), .n855(n855), .n742(n742), .n740(n740), .n756(n756), .n223(n223), .n635(n635), .n211(n211), .n486(n486), .n670(n670), .n779(n779), .n055(n055), .n643(n643), .n660(n660), .n536(n536), .n550(n550), .n302(n302), .n360(n360), .n495(n495), .n317(n317), .n961(n961), .n096(n096), .n722(n722), .n918(n918), .n337(n337), .n020(n020), .n900(n900), .n099(n099), .n791(n791_ref), .n892(n892_ref), .n627(n627_ref), .n433(n433_ref), .n043(n043_ref), .n049(n049_ref), .n352(n352_ref), .n203(n203_ref), .n038(n038_ref), .n198(n198_ref), .n538(n538_ref), .n967(n967_ref), .n395(n395_ref), .n522(n522_ref), .n073(n073_ref), .n573(n573_ref), .n897(n897_ref), .n388(n388_ref), .n566(n566_ref), .n481(n481_ref), .n912(n912_ref), .n845(n845_ref), .n959(n959_ref), .n098(n098_ref), .n036(n036_ref), .n505(n505_ref), .n134(n134_ref), .n863(n863_ref), .n820(n820_ref), .n271(n271_ref), .n150(n150_ref), .n759(n759_ref), .n128(n128_ref), .n873(n873_ref), .n581(n581_ref), .n022(n022_ref), .n266(n266_ref), .n684(n684_ref), .n631(n631_ref), .n168(n168_ref), .n521(n521_ref), .n079(n079_ref), .n706(n706_ref), .n391(n391_ref), .n135(n135_ref), .n946(n946_ref), .n788(n788_ref), .n963(n963_ref), .n275(n275_ref), .n579(n579_ref), .n154(n154_ref), .n904(n904_ref), .n885(n885_ref), .n112(n112_ref), .n720(n720_ref), .n083(n083_ref), .n636(n636_ref), .n680(n680_ref), .n600(n600_ref), .n252(n252_ref), .n037(n037_ref));
  TopModule top_module1 (.clk(clk), .n796(n796), .n501(n501), .n257(n257), .n969(n969), .n650(n650), .n126(n126), .n121(n121), .n236(n236), .n854(n854), .n575(n575), .n825(n825), .n710(n710), .n010(n010), .n743(n743), .n597(n597), .n708(n708), .n793(n793), .n878(n878), .n500(n500), .n781(n781), .n520(n520), .n569(n569), .n805(n805), .n975(n975), .n712(n712), .n330(n330), .n558(n558), .n452(n452), .n940(n940), .n232(n232), .n131(n131), .n696(n696), .n700(n700), .n855(n855), .n742(n742), .n740(n740), .n756(n756), .n223(n223), .n635(n635), .n211(n211), .n486(n486), .n670(n670), .n779(n779), .n055(n055), .n643(n643), .n660(n660), .n536(n536), .n550(n550), .n302(n302), .n360(n360), .n495(n495), .n317(n317), .n961(n961), .n096(n096), .n722(n722), .n918(n918), .n337(n337), .n020(n020), .n900(n900), .n099(n099), .n791(n791_dut), .n892(n892_dut), .n627(n627_dut), .n433(n433_dut), .n043(n043_dut), .n049(n049_dut), .n352(n352_dut), .n203(n203_dut), .n038(n038_dut), .n198(n198_dut), .n538(n538_dut), .n967(n967_dut), .n395(n395_dut), .n522(n522_dut), .n073(n073_dut), .n573(n573_dut), .n897(n897_dut), .n388(n388_dut), .n566(n566_dut), .n481(n481_dut), .n912(n912_dut), .n845(n845_dut), .n959(n959_dut), .n098(n098_dut), .n036(n036_dut), .n505(n505_dut), .n134(n134_dut), .n863(n863_dut), .n820(n820_dut), .n271(n271_dut), .n150(n150_dut), .n759(n759_dut), .n128(n128_dut), .n873(n873_dut), .n581(n581_dut), .n022(n022_dut), .n266(n266_dut), .n684(n684_dut), .n631(n631_dut), .n168(n168_dut), .n521(n521_dut), .n079(n079_dut), .n706(n706_dut), .n391(n391_dut), .n135(n135_dut), .n946(n946_dut), .n788(n788_dut), .n963(n963_dut), .n275(n275_dut), .n579(n579_dut), .n154(n154_dut), .n904(n904_dut), .n885(n885_dut), .n112(n112_dut), .n720(n720_dut), .n083(n083_dut), .n636(n636_dut), .n680(n680_dut), .n600(n600_dut), .n252(n252_dut), .n037(n037_dut));

  initial begin
    n796 = $random(sd);
    n501 = $random(sd);
    n257 = $random(sd);
    n969 = 1'b1;
    n650 = 1'b1;
    n126 = $random(sd);
    n121 = $random(sd);
    n236 = $random(sd);
    n854 = 1'b1;
    n575 = 1'b1;
    n825 = $random(sd);
    n710 = 1'b1;
    n010 = $random(sd);
    n743 = $random(sd);
    n597 = $random(sd);
    n708 = $random(sd);
    n793 = $random(sd);
    n878 = $random(sd);
    n500 = $random(sd);
    n781 = $random(sd);
    n520 = 1'b1;
    n569 = 1'b1;
    n805 = $random(sd);
    n975 = $random(sd);
    n712 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n330 = $random(sd);
    n558 = $random(sd);
    n452 = $random(sd);
    n940 = $random(sd);
    n232 = $random(sd);
    n131 = $random(sd);
    n696 = $random(sd);
    n700 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n855 = $random(sd);
    n742 = $random(sd);
    n740 = $random(sd);
    n756 = $random(sd);
    n223 = $random(sd);
    n635 = 1'b1;
    n211 = $random(sd);
    n486 = $random(sd);
    n670 = $random(sd);
    n779 = $random(sd);
    n055 = 1'b1;
    n643 = 1'b1;
    n660 = $random(sd);
    n536 = $random(sd);
    n550 = $random(sd);
    n302 = $random(sd);
    n360 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n495 = $random(sd);
    n317 = $random(sd);
    n961 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n096 = $random(sd);
    n722 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n918 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n337 = 1'b1;
    n020 = $random(sd);
    n900 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n099 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n796 <= $random(sd);
      n501 <= $random(sd);
      n257 <= $random(sd);
      n969 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n650 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n126 <= $random(sd);
      n121 <= $random(sd);
      n236 <= $random(sd);
      n854 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n575 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n825 <= $random(sd);
      n710 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n010 <= $random(sd);
      n743 <= $random(sd);
      n597 <= $random(sd);
      n708 <= $random(sd);
      n793 <= $random(sd);
      n878 <= $random(sd);
      n500 <= $random(sd);
      n781 <= $random(sd);
      n520 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n569 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n805 <= $random(sd);
      n975 <= $random(sd);
      n712 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n330 <= $random(sd);
      n558 <= $random(sd);
      n452 <= $random(sd);
      n940 <= $random(sd);
      n232 <= $random(sd);
      n131 <= $random(sd);
      n696 <= $random(sd);
      n700 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n855 <= $random(sd);
      n742 <= $random(sd);
      n740 <= $random(sd);
      n756 <= $random(sd);
      n223 <= $random(sd);
      n635 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n211 <= $random(sd);
      n486 <= $random(sd);
      n670 <= $random(sd);
      n779 <= $random(sd);
      n055 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n643 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n660 <= $random(sd);
      n536 <= $random(sd);
      n550 <= $random(sd);
      n302 <= $random(sd);
      n360 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n495 <= $random(sd);
      n317 <= $random(sd);
      n961 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n096 <= $random(sd);
      n722 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n918 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n337 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n020 <= $random(sd);
      n900 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n099 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n791 = 0, et_n791 = 0;
  integer err_n892 = 0, et_n892 = 0;
  integer err_n627 = 0, et_n627 = 0;
  integer err_n433 = 0, et_n433 = 0;
  integer err_n043 = 0, et_n043 = 0;
  integer err_n049 = 0, et_n049 = 0;
  integer err_n352 = 0, et_n352 = 0;
  integer err_n203 = 0, et_n203 = 0;
  integer err_n038 = 0, et_n038 = 0;
  integer err_n198 = 0, et_n198 = 0;
  integer err_n538 = 0, et_n538 = 0;
  integer err_n967 = 0, et_n967 = 0;
  integer err_n395 = 0, et_n395 = 0;
  integer err_n522 = 0, et_n522 = 0;
  integer err_n073 = 0, et_n073 = 0;
  integer err_n573 = 0, et_n573 = 0;
  integer err_n897 = 0, et_n897 = 0;
  integer err_n388 = 0, et_n388 = 0;
  integer err_n566 = 0, et_n566 = 0;
  integer err_n481 = 0, et_n481 = 0;
  integer err_n912 = 0, et_n912 = 0;
  integer err_n845 = 0, et_n845 = 0;
  integer err_n959 = 0, et_n959 = 0;
  integer err_n098 = 0, et_n098 = 0;
  integer err_n036 = 0, et_n036 = 0;
  integer err_n505 = 0, et_n505 = 0;
  integer err_n134 = 0, et_n134 = 0;
  integer err_n863 = 0, et_n863 = 0;
  integer err_n820 = 0, et_n820 = 0;
  integer err_n271 = 0, et_n271 = 0;
  integer err_n150 = 0, et_n150 = 0;
  integer err_n759 = 0, et_n759 = 0;
  integer err_n128 = 0, et_n128 = 0;
  integer err_n873 = 0, et_n873 = 0;
  integer err_n581 = 0, et_n581 = 0;
  integer err_n022 = 0, et_n022 = 0;
  integer err_n266 = 0, et_n266 = 0;
  integer err_n684 = 0, et_n684 = 0;
  integer err_n631 = 0, et_n631 = 0;
  integer err_n168 = 0, et_n168 = 0;
  integer err_n521 = 0, et_n521 = 0;
  integer err_n079 = 0, et_n079 = 0;
  integer err_n706 = 0, et_n706 = 0;
  integer err_n391 = 0, et_n391 = 0;
  integer err_n135 = 0, et_n135 = 0;
  integer err_n946 = 0, et_n946 = 0;
  integer err_n788 = 0, et_n788 = 0;
  integer err_n963 = 0, et_n963 = 0;
  integer err_n275 = 0, et_n275 = 0;
  integer err_n579 = 0, et_n579 = 0;
  integer err_n154 = 0, et_n154 = 0;
  integer err_n904 = 0, et_n904 = 0;
  integer err_n885 = 0, et_n885 = 0;
  integer err_n112 = 0, et_n112 = 0;
  integer err_n720 = 0, et_n720 = 0;
  integer err_n083 = 0, et_n083 = 0;
  integer err_n636 = 0, et_n636 = 0;
  integer err_n680 = 0, et_n680 = 0;
  integer err_n600 = 0, et_n600 = 0;
  integer err_n252 = 0, et_n252 = 0;
  integer err_n037 = 0, et_n037 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n791_ref !== (n791_ref ^ n791_dut ^ n791_ref)) begin
      if (err_n791 == 0) et_n791 = $time;
      err_n791 = err_n791 + 1;
      bad = 1;
    end
    if (n892_ref !== (n892_ref ^ n892_dut ^ n892_ref)) begin
      if (err_n892 == 0) et_n892 = $time;
      err_n892 = err_n892 + 1;
      bad = 1;
    end
    if (n627_ref !== (n627_ref ^ n627_dut ^ n627_ref)) begin
      if (err_n627 == 0) et_n627 = $time;
      err_n627 = err_n627 + 1;
      bad = 1;
    end
    if (n433_ref !== (n433_ref ^ n433_dut ^ n433_ref)) begin
      if (err_n433 == 0) et_n433 = $time;
      err_n433 = err_n433 + 1;
      bad = 1;
    end
    if (n043_ref !== (n043_ref ^ n043_dut ^ n043_ref)) begin
      if (err_n043 == 0) et_n043 = $time;
      err_n043 = err_n043 + 1;
      bad = 1;
    end
    if (n049_ref !== (n049_ref ^ n049_dut ^ n049_ref)) begin
      if (err_n049 == 0) et_n049 = $time;
      err_n049 = err_n049 + 1;
      bad = 1;
    end
    if (n352_ref !== (n352_ref ^ n352_dut ^ n352_ref)) begin
      if (err_n352 == 0) et_n352 = $time;
      err_n352 = err_n352 + 1;
      bad = 1;
    end
    if (n203_ref !== (n203_ref ^ n203_dut ^ n203_ref)) begin
      if (err_n203 == 0) et_n203 = $time;
      err_n203 = err_n203 + 1;
      bad = 1;
    end
    if (n038_ref !== (n038_ref ^ n038_dut ^ n038_ref)) begin
      if (err_n038 == 0) et_n038 = $time;
      err_n038 = err_n038 + 1;
      bad = 1;
    end
    if (n198_ref !== (n198_ref ^ n198_dut ^ n198_ref)) begin
      if (err_n198 == 0) et_n198 = $time;
      err_n198 = err_n198 + 1;
      bad = 1;
    end
    if (n538_ref !== (n538_ref ^ n538_dut ^ n538_ref)) begin
      if (err_n538 == 0) et_n538 = $time;
      err_n538 = err_n538 + 1;
      bad = 1;
    end
    if (n967_ref !== (n967_ref ^ n967_dut ^ n967_ref)) begin
      if (err_n967 == 0) et_n967 = $time;
      err_n967 = err_n967 + 1;
      bad = 1;
    end
    if (n395_ref !== (n395_ref ^ n395_dut ^ n395_ref)) begin
      if (err_n395 == 0) et_n395 = $time;
      err_n395 = err_n395 + 1;
      bad = 1;
    end
    if (n522_ref !== (n522_ref ^ n522_dut ^ n522_ref)) begin
      if (err_n522 == 0) et_n522 = $time;
      err_n522 = err_n522 + 1;
      bad = 1;
    end
    if (n073_ref !== (n073_ref ^ n073_dut ^ n073_ref)) begin
      if (err_n073 == 0) et_n073 = $time;
      err_n073 = err_n073 + 1;
      bad = 1;
    end
    if (n573_ref !== (n573_ref ^ n573_dut ^ n573_ref)) begin
      if (err_n573 == 0) et_n573 = $time;
      err_n573 = err_n573 + 1;
      bad = 1;
    end
    if (n897_ref !== (n897_ref ^ n897_dut ^ n897_ref)) begin
      if (err_n897 == 0) et_n897 = $time;
      err_n897 = err_n897 + 1;
      bad = 1;
    end
    if (n388_ref !== (n388_ref ^ n388_dut ^ n388_ref)) begin
      if (err_n388 == 0) et_n388 = $time;
      err_n388 = err_n388 + 1;
      bad = 1;
    end
    if (n566_ref !== (n566_ref ^ n566_dut ^ n566_ref)) begin
      if (err_n566 == 0) et_n566 = $time;
      err_n566 = err_n566 + 1;
      bad = 1;
    end
    if (n481_ref !== (n481_ref ^ n481_dut ^ n481_ref)) begin
      if (err_n481 == 0) et_n481 = $time;
      err_n481 = err_n481 + 1;
      bad = 1;
    end
    if (n912_ref !== (n912_ref ^ n912_dut ^ n912_ref)) begin
      if (err_n912 == 0) et_n912 = $time;
      err_n912 = err_n912 + 1;
      bad = 1;
    end
    if (n845_ref !== (n845_ref ^ n845_dut ^ n845_ref)) begin
      if (err_n845 == 0) et_n845 = $time;
      err_n845 = err_n845 + 1;
      bad = 1;
    end
    if (n959_ref !== (n959_ref ^ n959_dut ^ n959_ref)) begin
      if (err_n959 == 0) et_n959 = $time;
      err_n959 = err_n959 + 1;
      bad = 1;
    end
    if (n098_ref !== (n098_ref ^ n098_dut ^ n098_ref)) begin
      if (err_n098 == 0) et_n098 = $time;
      err_n098 = err_n098 + 1;
      bad = 1;
    end
    if (n036_ref !== (n036_ref ^ n036_dut ^ n036_ref)) begin
      if (err_n036 == 0) et_n036 = $time;
      err_n036 = err_n036 + 1;
      bad = 1;
    end
    if (n505_ref !== (n505_ref ^ n505_dut ^ n505_ref)) begin
      if (err_n505 == 0) et_n505 = $time;
      err_n505 = err_n505 + 1;
      bad = 1;
    end
    if (n134_ref !== (n134_ref ^ n134_dut ^ n134_ref)) begin
      if (err_n134 == 0) et_n134 = $time;
      err_n134 = err_n134 + 1;
      bad = 1;
    end
    if (n863_ref !== (n863_ref ^ n863_dut ^ n863_ref)) begin
      if (err_n863 == 0) et_n863 = $time;
      err_n863 = err_n863 + 1;
      bad = 1;
    end
    if (n820_ref !== (n820_ref ^ n820_dut ^ n820_ref)) begin
      if (err_n820 == 0) et_n820 = $time;
      err_n820 = err_n820 + 1;
      bad = 1;
    end
    if (n271_ref !== (n271_ref ^ n271_dut ^ n271_ref)) begin
      if (err_n271 == 0) et_n271 = $time;
      err_n271 = err_n271 + 1;
      bad = 1;
    end
    if (n150_ref !== (n150_ref ^ n150_dut ^ n150_ref)) begin
      if (err_n150 == 0) et_n150 = $time;
      err_n150 = err_n150 + 1;
      bad = 1;
    end
    if (n759_ref !== (n759_ref ^ n759_dut ^ n759_ref)) begin
      if (err_n759 == 0) et_n759 = $time;
      err_n759 = err_n759 + 1;
      bad = 1;
    end
    if (n128_ref !== (n128_ref ^ n128_dut ^ n128_ref)) begin
      if (err_n128 == 0) et_n128 = $time;
      err_n128 = err_n128 + 1;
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
    if (n022_ref !== (n022_ref ^ n022_dut ^ n022_ref)) begin
      if (err_n022 == 0) et_n022 = $time;
      err_n022 = err_n022 + 1;
      bad = 1;
    end
    if (n266_ref !== (n266_ref ^ n266_dut ^ n266_ref)) begin
      if (err_n266 == 0) et_n266 = $time;
      err_n266 = err_n266 + 1;
      bad = 1;
    end
    if (n684_ref !== (n684_ref ^ n684_dut ^ n684_ref)) begin
      if (err_n684 == 0) et_n684 = $time;
      err_n684 = err_n684 + 1;
      bad = 1;
    end
    if (n631_ref !== (n631_ref ^ n631_dut ^ n631_ref)) begin
      if (err_n631 == 0) et_n631 = $time;
      err_n631 = err_n631 + 1;
      bad = 1;
    end
    if (n168_ref !== (n168_ref ^ n168_dut ^ n168_ref)) begin
      if (err_n168 == 0) et_n168 = $time;
      err_n168 = err_n168 + 1;
      bad = 1;
    end
    if (n521_ref !== (n521_ref ^ n521_dut ^ n521_ref)) begin
      if (err_n521 == 0) et_n521 = $time;
      err_n521 = err_n521 + 1;
      bad = 1;
    end
    if (n079_ref !== (n079_ref ^ n079_dut ^ n079_ref)) begin
      if (err_n079 == 0) et_n079 = $time;
      err_n079 = err_n079 + 1;
      bad = 1;
    end
    if (n706_ref !== (n706_ref ^ n706_dut ^ n706_ref)) begin
      if (err_n706 == 0) et_n706 = $time;
      err_n706 = err_n706 + 1;
      bad = 1;
    end
    if (n391_ref !== (n391_ref ^ n391_dut ^ n391_ref)) begin
      if (err_n391 == 0) et_n391 = $time;
      err_n391 = err_n391 + 1;
      bad = 1;
    end
    if (n135_ref !== (n135_ref ^ n135_dut ^ n135_ref)) begin
      if (err_n135 == 0) et_n135 = $time;
      err_n135 = err_n135 + 1;
      bad = 1;
    end
    if (n946_ref !== (n946_ref ^ n946_dut ^ n946_ref)) begin
      if (err_n946 == 0) et_n946 = $time;
      err_n946 = err_n946 + 1;
      bad = 1;
    end
    if (n788_ref !== (n788_ref ^ n788_dut ^ n788_ref)) begin
      if (err_n788 == 0) et_n788 = $time;
      err_n788 = err_n788 + 1;
      bad = 1;
    end
    if (n963_ref !== (n963_ref ^ n963_dut ^ n963_ref)) begin
      if (err_n963 == 0) et_n963 = $time;
      err_n963 = err_n963 + 1;
      bad = 1;
    end
    if (n275_ref !== (n275_ref ^ n275_dut ^ n275_ref)) begin
      if (err_n275 == 0) et_n275 = $time;
      err_n275 = err_n275 + 1;
      bad = 1;
    end
    if (n579_ref !== (n579_ref ^ n579_dut ^ n579_ref)) begin
      if (err_n579 == 0) et_n579 = $time;
      err_n579 = err_n579 + 1;
      bad = 1;
    end
    if (n154_ref !== (n154_ref ^ n154_dut ^ n154_ref)) begin
      if (err_n154 == 0) et_n154 = $time;
      err_n154 = err_n154 + 1;
      bad = 1;
    end
    if (n904_ref !== (n904_ref ^ n904_dut ^ n904_ref)) begin
      if (err_n904 == 0) et_n904 = $time;
      err_n904 = err_n904 + 1;
      bad = 1;
    end
    if (n885_ref !== (n885_ref ^ n885_dut ^ n885_ref)) begin
      if (err_n885 == 0) et_n885 = $time;
      err_n885 = err_n885 + 1;
      bad = 1;
    end
    if (n112_ref !== (n112_ref ^ n112_dut ^ n112_ref)) begin
      if (err_n112 == 0) et_n112 = $time;
      err_n112 = err_n112 + 1;
      bad = 1;
    end
    if (n720_ref !== (n720_ref ^ n720_dut ^ n720_ref)) begin
      if (err_n720 == 0) et_n720 = $time;
      err_n720 = err_n720 + 1;
      bad = 1;
    end
    if (n083_ref !== (n083_ref ^ n083_dut ^ n083_ref)) begin
      if (err_n083 == 0) et_n083 = $time;
      err_n083 = err_n083 + 1;
      bad = 1;
    end
    if (n636_ref !== (n636_ref ^ n636_dut ^ n636_ref)) begin
      if (err_n636 == 0) et_n636 = $time;
      err_n636 = err_n636 + 1;
      bad = 1;
    end
    if (n680_ref !== (n680_ref ^ n680_dut ^ n680_ref)) begin
      if (err_n680 == 0) et_n680 = $time;
      err_n680 = err_n680 + 1;
      bad = 1;
    end
    if (n600_ref !== (n600_ref ^ n600_dut ^ n600_ref)) begin
      if (err_n600 == 0) et_n600 = $time;
      err_n600 = err_n600 + 1;
      bad = 1;
    end
    if (n252_ref !== (n252_ref ^ n252_dut ^ n252_ref)) begin
      if (err_n252 == 0) et_n252 = $time;
      err_n252 = err_n252 + 1;
      bad = 1;
    end
    if (n037_ref !== (n037_ref ^ n037_dut ^ n037_ref)) begin
      if (err_n037 == 0) et_n037 = $time;
      err_n037 = err_n037 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n791) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n791", err_n791, et_n791);
    if (err_n892) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n892", err_n892, et_n892);
    if (err_n627) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n627", err_n627, et_n627);
    if (err_n433) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n433", err_n433, et_n433);
    if (err_n043) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n043", err_n043, et_n043);
    if (err_n049) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n049", err_n049, et_n049);
    if (err_n352) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n352", err_n352, et_n352);
    if (err_n203) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n203", err_n203, et_n203);
    if (err_n038) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n038", err_n038, et_n038);
    if (err_n198) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n198", err_n198, et_n198);
    if (err_n538) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n538", err_n538, et_n538);
    if (err_n967) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n967", err_n967, et_n967);
    if (err_n395) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n395", err_n395, et_n395);
    if (err_n522) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n522", err_n522, et_n522);
    if (err_n073) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n073", err_n073, et_n073);
    if (err_n573) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n573", err_n573, et_n573);
    if (err_n897) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n897", err_n897, et_n897);
    if (err_n388) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n388", err_n388, et_n388);
    if (err_n566) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n566", err_n566, et_n566);
    if (err_n481) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n481", err_n481, et_n481);
    if (err_n912) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n912", err_n912, et_n912);
    if (err_n845) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n845", err_n845, et_n845);
    if (err_n959) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n959", err_n959, et_n959);
    if (err_n098) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n098", err_n098, et_n098);
    if (err_n036) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n036", err_n036, et_n036);
    if (err_n505) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n505", err_n505, et_n505);
    if (err_n134) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n134", err_n134, et_n134);
    if (err_n863) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n863", err_n863, et_n863);
    if (err_n820) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n820", err_n820, et_n820);
    if (err_n271) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n271", err_n271, et_n271);
    if (err_n150) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n150", err_n150, et_n150);
    if (err_n759) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n759", err_n759, et_n759);
    if (err_n128) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n128", err_n128, et_n128);
    if (err_n873) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n873", err_n873, et_n873);
    if (err_n581) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n581", err_n581, et_n581);
    if (err_n022) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n022", err_n022, et_n022);
    if (err_n266) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n266", err_n266, et_n266);
    if (err_n684) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n684", err_n684, et_n684);
    if (err_n631) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n631", err_n631, et_n631);
    if (err_n168) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n168", err_n168, et_n168);
    if (err_n521) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n521", err_n521, et_n521);
    if (err_n079) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n079", err_n079, et_n079);
    if (err_n706) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n706", err_n706, et_n706);
    if (err_n391) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n391", err_n391, et_n391);
    if (err_n135) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n135", err_n135, et_n135);
    if (err_n946) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n946", err_n946, et_n946);
    if (err_n788) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n788", err_n788, et_n788);
    if (err_n963) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n963", err_n963, et_n963);
    if (err_n275) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n275", err_n275, et_n275);
    if (err_n579) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n579", err_n579, et_n579);
    if (err_n154) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n154", err_n154, et_n154);
    if (err_n904) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n904", err_n904, et_n904);
    if (err_n885) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n885", err_n885, et_n885);
    if (err_n112) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n112", err_n112, et_n112);
    if (err_n720) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n720", err_n720, et_n720);
    if (err_n083) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n083", err_n083, et_n083);
    if (err_n636) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n636", err_n636, et_n636);
    if (err_n680) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n680", err_n680, et_n680);
    if (err_n600) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n600", err_n600, et_n600);
    if (err_n252) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n252", err_n252, et_n252);
    if (err_n037) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n037", err_n037, et_n037);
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
