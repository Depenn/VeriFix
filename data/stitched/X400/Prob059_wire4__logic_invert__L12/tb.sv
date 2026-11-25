`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n237;
  reg n787;
  reg n576;
  reg [7:0] n217;
  reg n139;
  reg [3:0] n625;
  reg n693;
  reg n504;
  reg n254;
  reg [3:0] n079;
  reg n731;
  reg n925;
  reg [7:0] n867;
  reg n027;
  reg n426;
  reg [7:0] n404;
  reg n875;
  reg n068;
  reg n031;
  reg n656;
  reg n408;
  reg n126;
  reg [7:0] n635;
  reg [7:0] n238;
  reg n042;
  reg n781;
  reg n946;
  reg n954;
  reg [3:0] n265;
  reg [3:0] n646;
  reg n828;
  reg n365;
  reg n091;
  reg n345;
  reg n575;
  reg n344;
  reg n153;
  reg n202;
  reg n549;
  reg n685;
  reg n199;
  reg n718;
  reg n239;
  reg n325;
  reg [254:0] n862;
  reg [99:0] n453;
  reg [2:0] n899;
  reg [31:0] n530;
  reg n890;
  reg n222;
  reg n919;
  reg [99:0] n511;
  reg [15:0] n335;
  reg [3:0] n399;
  reg n535;
  reg n978;
  wire [99:0] n002_ref;
  wire [99:0] n002_dut;
  wire n991_ref;
  wire n991_dut;
  wire n249_ref;
  wire n249_dut;
  wire [7:0] n888_ref;
  wire [7:0] n888_dut;
  wire n162_ref;
  wire n162_dut;
  wire [2:0] n567_ref;
  wire [2:0] n567_dut;
  wire n122_ref;
  wire n122_dut;
  wire n671_ref;
  wire n671_dut;
  wire n550_ref;
  wire n550_dut;
  wire n123_ref;
  wire n123_dut;
  wire n173_ref;
  wire n173_dut;
  wire [2:0] n176_ref;
  wire [2:0] n176_dut;
  wire n125_ref;
  wire n125_dut;
  wire n750_ref;
  wire n750_dut;
  wire n746_ref;
  wire n746_dut;
  wire [3:0] n756_ref;
  wire [3:0] n756_dut;
  wire n465_ref;
  wire n465_dut;
  wire n315_ref;
  wire n315_dut;
  wire n999_ref;
  wire n999_dut;
  wire n597_ref;
  wire n597_dut;
  wire n734_ref;
  wire n734_dut;
  wire [3:0] n191_ref;
  wire [3:0] n191_dut;
  wire n119_ref;
  wire n119_dut;
  wire n052_ref;
  wire n052_dut;
  wire [7:0] n084_ref;
  wire [7:0] n084_dut;
  wire n553_ref;
  wire n553_dut;
  wire [7:0] n130_ref;
  wire [7:0] n130_dut;
  wire [24:0] n187_ref;
  wire [24:0] n187_dut;
  wire n651_ref;
  wire n651_dut;
  wire [1:0] n364_ref;
  wire [1:0] n364_dut;
  wire [31:0] n713_ref;
  wire [31:0] n713_dut;
  wire n913_ref;
  wire n913_dut;
  wire n175_ref;
  wire n175_dut;
  wire n940_ref;
  wire n940_dut;
  wire n541_ref;
  wire n541_dut;
  wire n143_ref;
  wire n143_dut;
  wire n967_ref;
  wire n967_dut;
  wire n245_ref;
  wire n245_dut;
  wire [31:0] n869_ref;
  wire [31:0] n869_dut;
  wire [2:0] n219_ref;
  wire [2:0] n219_dut;
  wire n284_ref;
  wire n284_dut;
  wire n147_ref;
  wire n147_dut;
  wire n898_ref;
  wire n898_dut;
  wire n836_ref;
  wire n836_dut;
  wire n201_ref;
  wire n201_dut;
  wire n962_ref;
  wire n962_dut;
  wire n770_ref;
  wire n770_dut;
  wire n636_ref;
  wire n636_dut;
  wire n379_ref;
  wire n379_dut;
  wire [5:0] n311_ref;
  wire [5:0] n311_dut;
  wire [4:0] n232_ref;
  wire [4:0] n232_dut;
  wire [31:0] n102_ref;
  wire [31:0] n102_dut;
  wire n157_ref;
  wire n157_dut;
  wire [7:0] n532_ref;
  wire [7:0] n532_dut;
  wire [7:0] n565_ref;
  wire [7:0] n565_dut;
  wire n623_ref;
  wire n623_dut;
  wire n309_ref;
  wire n309_dut;
  wire n979_ref;
  wire n979_dut;
  wire n301_ref;
  wire n301_dut;
  wire [7:0] n507_ref;
  wire [7:0] n507_dut;
  wire [99:0] n497_ref;
  wire [99:0] n497_dut;
  wire [99:0] n883_ref;
  wire [99:0] n883_dut;
  wire [99:0] n209_ref;
  wire [99:0] n209_dut;
  wire n974_ref;
  wire n974_dut;

  RefModule good1 (.clk(clk), .n237(n237), .n787(n787), .n576(n576), .n217(n217), .n139(n139), .n625(n625), .n693(n693), .n504(n504), .n254(n254), .n079(n079), .n731(n731), .n925(n925), .n867(n867), .n027(n027), .n426(n426), .n404(n404), .n875(n875), .n068(n068), .n031(n031), .n656(n656), .n408(n408), .n126(n126), .n635(n635), .n238(n238), .n042(n042), .n781(n781), .n946(n946), .n954(n954), .n265(n265), .n646(n646), .n828(n828), .n365(n365), .n091(n091), .n345(n345), .n575(n575), .n344(n344), .n153(n153), .n202(n202), .n549(n549), .n685(n685), .n199(n199), .n718(n718), .n239(n239), .n325(n325), .n862(n862), .n453(n453), .n899(n899), .n530(n530), .n890(n890), .n222(n222), .n919(n919), .n511(n511), .n335(n335), .n399(n399), .n535(n535), .n978(n978), .n002(n002_ref), .n991(n991_ref), .n249(n249_ref), .n888(n888_ref), .n162(n162_ref), .n567(n567_ref), .n122(n122_ref), .n671(n671_ref), .n550(n550_ref), .n123(n123_ref), .n173(n173_ref), .n176(n176_ref), .n125(n125_ref), .n750(n750_ref), .n746(n746_ref), .n756(n756_ref), .n465(n465_ref), .n315(n315_ref), .n999(n999_ref), .n597(n597_ref), .n734(n734_ref), .n191(n191_ref), .n119(n119_ref), .n052(n052_ref), .n084(n084_ref), .n553(n553_ref), .n130(n130_ref), .n187(n187_ref), .n651(n651_ref), .n364(n364_ref), .n713(n713_ref), .n913(n913_ref), .n175(n175_ref), .n940(n940_ref), .n541(n541_ref), .n143(n143_ref), .n967(n967_ref), .n245(n245_ref), .n869(n869_ref), .n219(n219_ref), .n284(n284_ref), .n147(n147_ref), .n898(n898_ref), .n836(n836_ref), .n201(n201_ref), .n962(n962_ref), .n770(n770_ref), .n636(n636_ref), .n379(n379_ref), .n311(n311_ref), .n232(n232_ref), .n102(n102_ref), .n157(n157_ref), .n532(n532_ref), .n565(n565_ref), .n623(n623_ref), .n309(n309_ref), .n979(n979_ref), .n301(n301_ref), .n507(n507_ref), .n497(n497_ref), .n883(n883_ref), .n209(n209_ref), .n974(n974_ref));
  TopModule top_module1 (.clk(clk), .n237(n237), .n787(n787), .n576(n576), .n217(n217), .n139(n139), .n625(n625), .n693(n693), .n504(n504), .n254(n254), .n079(n079), .n731(n731), .n925(n925), .n867(n867), .n027(n027), .n426(n426), .n404(n404), .n875(n875), .n068(n068), .n031(n031), .n656(n656), .n408(n408), .n126(n126), .n635(n635), .n238(n238), .n042(n042), .n781(n781), .n946(n946), .n954(n954), .n265(n265), .n646(n646), .n828(n828), .n365(n365), .n091(n091), .n345(n345), .n575(n575), .n344(n344), .n153(n153), .n202(n202), .n549(n549), .n685(n685), .n199(n199), .n718(n718), .n239(n239), .n325(n325), .n862(n862), .n453(n453), .n899(n899), .n530(n530), .n890(n890), .n222(n222), .n919(n919), .n511(n511), .n335(n335), .n399(n399), .n535(n535), .n978(n978), .n002(n002_dut), .n991(n991_dut), .n249(n249_dut), .n888(n888_dut), .n162(n162_dut), .n567(n567_dut), .n122(n122_dut), .n671(n671_dut), .n550(n550_dut), .n123(n123_dut), .n173(n173_dut), .n176(n176_dut), .n125(n125_dut), .n750(n750_dut), .n746(n746_dut), .n756(n756_dut), .n465(n465_dut), .n315(n315_dut), .n999(n999_dut), .n597(n597_dut), .n734(n734_dut), .n191(n191_dut), .n119(n119_dut), .n052(n052_dut), .n084(n084_dut), .n553(n553_dut), .n130(n130_dut), .n187(n187_dut), .n651(n651_dut), .n364(n364_dut), .n713(n713_dut), .n913(n913_dut), .n175(n175_dut), .n940(n940_dut), .n541(n541_dut), .n143(n143_dut), .n967(n967_dut), .n245(n245_dut), .n869(n869_dut), .n219(n219_dut), .n284(n284_dut), .n147(n147_dut), .n898(n898_dut), .n836(n836_dut), .n201(n201_dut), .n962(n962_dut), .n770(n770_dut), .n636(n636_dut), .n379(n379_dut), .n311(n311_dut), .n232(n232_dut), .n102(n102_dut), .n157(n157_dut), .n532(n532_dut), .n565(n565_dut), .n623(n623_dut), .n309(n309_dut), .n979(n979_dut), .n301(n301_dut), .n507(n507_dut), .n497(n497_dut), .n883(n883_dut), .n209(n209_dut), .n974(n974_dut));

  initial begin
    n237 = $random(sd);
    n787 = 1'b1;
    n576 = $random(sd);
    n217 = $random(sd);
    n139 = $random(sd);
    n625 = $random(sd);
    n693 = $random(sd);
    n504 = $random(sd);
    n254 = $random(sd);
    n079 = $random(sd);
    n731 = $random(sd);
    n925 = $random(sd);
    n867 = $random(sd);
    n027 = $random(sd);
    n426 = $random(sd);
    n404 = $random(sd);
    n875 = 1'b1;
    n068 = $random(sd);
    n031 = $random(sd);
    n656 = $random(sd);
    n408 = $random(sd);
    n126 = 1'b1;
    n635 = $random(sd);
    n238 = $random(sd);
    n042 = $random(sd);
    n781 = $random(sd);
    n946 = $random(sd);
    n954 = 1'b1;
    n265 = $random(sd);
    n646 = $random(sd);
    n828 = $random(sd);
    n365 = 1'b1;
    n091 = 1'b1;
    n345 = $random(sd);
    n575 = $random(sd);
    n344 = $random(sd);
    n153 = 1'b1;
    n202 = $random(sd);
    n549 = $random(sd);
    n685 = $random(sd);
    n199 = 1'b1;
    n718 = $random(sd);
    n239 = $random(sd);
    n325 = $random(sd);
    n862 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n453 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n899 = $random(sd);
    n530 = $random(sd);
    n890 = $random(sd);
    n222 = $random(sd);
    n919 = 1'b1;
    n511 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n335 = $random(sd);
    n399 = $random(sd);
    n535 = $random(sd);
    n978 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n237 <= $random(sd);
      n787 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n576 <= $random(sd);
      n217 <= $random(sd);
      n139 <= $random(sd);
      n625 <= $random(sd);
      n693 <= $random(sd);
      n504 <= $random(sd);
      n254 <= $random(sd);
      n079 <= $random(sd);
      n731 <= $random(sd);
      n925 <= $random(sd);
      n867 <= $random(sd);
      n027 <= $random(sd);
      n426 <= $random(sd);
      n404 <= $random(sd);
      n875 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n068 <= $random(sd);
      n031 <= $random(sd);
      n656 <= $random(sd);
      n408 <= $random(sd);
      n126 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n635 <= $random(sd);
      n238 <= $random(sd);
      n042 <= $random(sd);
      n781 <= $random(sd);
      n946 <= $random(sd);
      n954 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n265 <= $random(sd);
      n646 <= $random(sd);
      n828 <= $random(sd);
      n365 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n091 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n345 <= $random(sd);
      n575 <= $random(sd);
      n344 <= $random(sd);
      n153 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n202 <= $random(sd);
      n549 <= $random(sd);
      n685 <= $random(sd);
      n199 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n718 <= $random(sd);
      n239 <= $random(sd);
      n325 <= $random(sd);
      n862 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n453 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n899 <= $random(sd);
      n530 <= $random(sd);
      n890 <= $random(sd);
      n222 <= $random(sd);
      n919 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n511 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n335 <= $random(sd);
      n399 <= $random(sd);
      n535 <= $random(sd);
      n978 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n002 = 0, et_n002 = 0;
  integer err_n991 = 0, et_n991 = 0;
  integer err_n249 = 0, et_n249 = 0;
  integer err_n888 = 0, et_n888 = 0;
  integer err_n162 = 0, et_n162 = 0;
  integer err_n567 = 0, et_n567 = 0;
  integer err_n122 = 0, et_n122 = 0;
  integer err_n671 = 0, et_n671 = 0;
  integer err_n550 = 0, et_n550 = 0;
  integer err_n123 = 0, et_n123 = 0;
  integer err_n173 = 0, et_n173 = 0;
  integer err_n176 = 0, et_n176 = 0;
  integer err_n125 = 0, et_n125 = 0;
  integer err_n750 = 0, et_n750 = 0;
  integer err_n746 = 0, et_n746 = 0;
  integer err_n756 = 0, et_n756 = 0;
  integer err_n465 = 0, et_n465 = 0;
  integer err_n315 = 0, et_n315 = 0;
  integer err_n999 = 0, et_n999 = 0;
  integer err_n597 = 0, et_n597 = 0;
  integer err_n734 = 0, et_n734 = 0;
  integer err_n191 = 0, et_n191 = 0;
  integer err_n119 = 0, et_n119 = 0;
  integer err_n052 = 0, et_n052 = 0;
  integer err_n084 = 0, et_n084 = 0;
  integer err_n553 = 0, et_n553 = 0;
  integer err_n130 = 0, et_n130 = 0;
  integer err_n187 = 0, et_n187 = 0;
  integer err_n651 = 0, et_n651 = 0;
  integer err_n364 = 0, et_n364 = 0;
  integer err_n713 = 0, et_n713 = 0;
  integer err_n913 = 0, et_n913 = 0;
  integer err_n175 = 0, et_n175 = 0;
  integer err_n940 = 0, et_n940 = 0;
  integer err_n541 = 0, et_n541 = 0;
  integer err_n143 = 0, et_n143 = 0;
  integer err_n967 = 0, et_n967 = 0;
  integer err_n245 = 0, et_n245 = 0;
  integer err_n869 = 0, et_n869 = 0;
  integer err_n219 = 0, et_n219 = 0;
  integer err_n284 = 0, et_n284 = 0;
  integer err_n147 = 0, et_n147 = 0;
  integer err_n898 = 0, et_n898 = 0;
  integer err_n836 = 0, et_n836 = 0;
  integer err_n201 = 0, et_n201 = 0;
  integer err_n962 = 0, et_n962 = 0;
  integer err_n770 = 0, et_n770 = 0;
  integer err_n636 = 0, et_n636 = 0;
  integer err_n379 = 0, et_n379 = 0;
  integer err_n311 = 0, et_n311 = 0;
  integer err_n232 = 0, et_n232 = 0;
  integer err_n102 = 0, et_n102 = 0;
  integer err_n157 = 0, et_n157 = 0;
  integer err_n532 = 0, et_n532 = 0;
  integer err_n565 = 0, et_n565 = 0;
  integer err_n623 = 0, et_n623 = 0;
  integer err_n309 = 0, et_n309 = 0;
  integer err_n979 = 0, et_n979 = 0;
  integer err_n301 = 0, et_n301 = 0;
  integer err_n507 = 0, et_n507 = 0;
  integer err_n497 = 0, et_n497 = 0;
  integer err_n883 = 0, et_n883 = 0;
  integer err_n209 = 0, et_n209 = 0;
  integer err_n974 = 0, et_n974 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n002_ref !== (n002_ref ^ n002_dut ^ n002_ref)) begin
      if (err_n002 == 0) et_n002 = $time;
      err_n002 = err_n002 + 1;
      bad = 1;
    end
    if (n991_ref !== (n991_ref ^ n991_dut ^ n991_ref)) begin
      if (err_n991 == 0) et_n991 = $time;
      err_n991 = err_n991 + 1;
      bad = 1;
    end
    if (n249_ref !== (n249_ref ^ n249_dut ^ n249_ref)) begin
      if (err_n249 == 0) et_n249 = $time;
      err_n249 = err_n249 + 1;
      bad = 1;
    end
    if (n888_ref !== (n888_ref ^ n888_dut ^ n888_ref)) begin
      if (err_n888 == 0) et_n888 = $time;
      err_n888 = err_n888 + 1;
      bad = 1;
    end
    if (n162_ref !== (n162_ref ^ n162_dut ^ n162_ref)) begin
      if (err_n162 == 0) et_n162 = $time;
      err_n162 = err_n162 + 1;
      bad = 1;
    end
    if (n567_ref !== (n567_ref ^ n567_dut ^ n567_ref)) begin
      if (err_n567 == 0) et_n567 = $time;
      err_n567 = err_n567 + 1;
      bad = 1;
    end
    if (n122_ref !== (n122_ref ^ n122_dut ^ n122_ref)) begin
      if (err_n122 == 0) et_n122 = $time;
      err_n122 = err_n122 + 1;
      bad = 1;
    end
    if (n671_ref !== (n671_ref ^ n671_dut ^ n671_ref)) begin
      if (err_n671 == 0) et_n671 = $time;
      err_n671 = err_n671 + 1;
      bad = 1;
    end
    if (n550_ref !== (n550_ref ^ n550_dut ^ n550_ref)) begin
      if (err_n550 == 0) et_n550 = $time;
      err_n550 = err_n550 + 1;
      bad = 1;
    end
    if (n123_ref !== (n123_ref ^ n123_dut ^ n123_ref)) begin
      if (err_n123 == 0) et_n123 = $time;
      err_n123 = err_n123 + 1;
      bad = 1;
    end
    if (n173_ref !== (n173_ref ^ n173_dut ^ n173_ref)) begin
      if (err_n173 == 0) et_n173 = $time;
      err_n173 = err_n173 + 1;
      bad = 1;
    end
    if (n176_ref !== (n176_ref ^ n176_dut ^ n176_ref)) begin
      if (err_n176 == 0) et_n176 = $time;
      err_n176 = err_n176 + 1;
      bad = 1;
    end
    if (n125_ref !== (n125_ref ^ n125_dut ^ n125_ref)) begin
      if (err_n125 == 0) et_n125 = $time;
      err_n125 = err_n125 + 1;
      bad = 1;
    end
    if (n750_ref !== (n750_ref ^ n750_dut ^ n750_ref)) begin
      if (err_n750 == 0) et_n750 = $time;
      err_n750 = err_n750 + 1;
      bad = 1;
    end
    if (n746_ref !== (n746_ref ^ n746_dut ^ n746_ref)) begin
      if (err_n746 == 0) et_n746 = $time;
      err_n746 = err_n746 + 1;
      bad = 1;
    end
    if (n756_ref !== (n756_ref ^ n756_dut ^ n756_ref)) begin
      if (err_n756 == 0) et_n756 = $time;
      err_n756 = err_n756 + 1;
      bad = 1;
    end
    if (n465_ref !== (n465_ref ^ n465_dut ^ n465_ref)) begin
      if (err_n465 == 0) et_n465 = $time;
      err_n465 = err_n465 + 1;
      bad = 1;
    end
    if (n315_ref !== (n315_ref ^ n315_dut ^ n315_ref)) begin
      if (err_n315 == 0) et_n315 = $time;
      err_n315 = err_n315 + 1;
      bad = 1;
    end
    if (n999_ref !== (n999_ref ^ n999_dut ^ n999_ref)) begin
      if (err_n999 == 0) et_n999 = $time;
      err_n999 = err_n999 + 1;
      bad = 1;
    end
    if (n597_ref !== (n597_ref ^ n597_dut ^ n597_ref)) begin
      if (err_n597 == 0) et_n597 = $time;
      err_n597 = err_n597 + 1;
      bad = 1;
    end
    if (n734_ref !== (n734_ref ^ n734_dut ^ n734_ref)) begin
      if (err_n734 == 0) et_n734 = $time;
      err_n734 = err_n734 + 1;
      bad = 1;
    end
    if (n191_ref !== (n191_ref ^ n191_dut ^ n191_ref)) begin
      if (err_n191 == 0) et_n191 = $time;
      err_n191 = err_n191 + 1;
      bad = 1;
    end
    if (n119_ref !== (n119_ref ^ n119_dut ^ n119_ref)) begin
      if (err_n119 == 0) et_n119 = $time;
      err_n119 = err_n119 + 1;
      bad = 1;
    end
    if (n052_ref !== (n052_ref ^ n052_dut ^ n052_ref)) begin
      if (err_n052 == 0) et_n052 = $time;
      err_n052 = err_n052 + 1;
      bad = 1;
    end
    if (n084_ref !== (n084_ref ^ n084_dut ^ n084_ref)) begin
      if (err_n084 == 0) et_n084 = $time;
      err_n084 = err_n084 + 1;
      bad = 1;
    end
    if (n553_ref !== (n553_ref ^ n553_dut ^ n553_ref)) begin
      if (err_n553 == 0) et_n553 = $time;
      err_n553 = err_n553 + 1;
      bad = 1;
    end
    if (n130_ref !== (n130_ref ^ n130_dut ^ n130_ref)) begin
      if (err_n130 == 0) et_n130 = $time;
      err_n130 = err_n130 + 1;
      bad = 1;
    end
    if (n187_ref !== (n187_ref ^ n187_dut ^ n187_ref)) begin
      if (err_n187 == 0) et_n187 = $time;
      err_n187 = err_n187 + 1;
      bad = 1;
    end
    if (n651_ref !== (n651_ref ^ n651_dut ^ n651_ref)) begin
      if (err_n651 == 0) et_n651 = $time;
      err_n651 = err_n651 + 1;
      bad = 1;
    end
    if (n364_ref !== (n364_ref ^ n364_dut ^ n364_ref)) begin
      if (err_n364 == 0) et_n364 = $time;
      err_n364 = err_n364 + 1;
      bad = 1;
    end
    if (n713_ref !== (n713_ref ^ n713_dut ^ n713_ref)) begin
      if (err_n713 == 0) et_n713 = $time;
      err_n713 = err_n713 + 1;
      bad = 1;
    end
    if (n913_ref !== (n913_ref ^ n913_dut ^ n913_ref)) begin
      if (err_n913 == 0) et_n913 = $time;
      err_n913 = err_n913 + 1;
      bad = 1;
    end
    if (n175_ref !== (n175_ref ^ n175_dut ^ n175_ref)) begin
      if (err_n175 == 0) et_n175 = $time;
      err_n175 = err_n175 + 1;
      bad = 1;
    end
    if (n940_ref !== (n940_ref ^ n940_dut ^ n940_ref)) begin
      if (err_n940 == 0) et_n940 = $time;
      err_n940 = err_n940 + 1;
      bad = 1;
    end
    if (n541_ref !== (n541_ref ^ n541_dut ^ n541_ref)) begin
      if (err_n541 == 0) et_n541 = $time;
      err_n541 = err_n541 + 1;
      bad = 1;
    end
    if (n143_ref !== (n143_ref ^ n143_dut ^ n143_ref)) begin
      if (err_n143 == 0) et_n143 = $time;
      err_n143 = err_n143 + 1;
      bad = 1;
    end
    if (n967_ref !== (n967_ref ^ n967_dut ^ n967_ref)) begin
      if (err_n967 == 0) et_n967 = $time;
      err_n967 = err_n967 + 1;
      bad = 1;
    end
    if (n245_ref !== (n245_ref ^ n245_dut ^ n245_ref)) begin
      if (err_n245 == 0) et_n245 = $time;
      err_n245 = err_n245 + 1;
      bad = 1;
    end
    if (n869_ref !== (n869_ref ^ n869_dut ^ n869_ref)) begin
      if (err_n869 == 0) et_n869 = $time;
      err_n869 = err_n869 + 1;
      bad = 1;
    end
    if (n219_ref !== (n219_ref ^ n219_dut ^ n219_ref)) begin
      if (err_n219 == 0) et_n219 = $time;
      err_n219 = err_n219 + 1;
      bad = 1;
    end
    if (n284_ref !== (n284_ref ^ n284_dut ^ n284_ref)) begin
      if (err_n284 == 0) et_n284 = $time;
      err_n284 = err_n284 + 1;
      bad = 1;
    end
    if (n147_ref !== (n147_ref ^ n147_dut ^ n147_ref)) begin
      if (err_n147 == 0) et_n147 = $time;
      err_n147 = err_n147 + 1;
      bad = 1;
    end
    if (n898_ref !== (n898_ref ^ n898_dut ^ n898_ref)) begin
      if (err_n898 == 0) et_n898 = $time;
      err_n898 = err_n898 + 1;
      bad = 1;
    end
    if (n836_ref !== (n836_ref ^ n836_dut ^ n836_ref)) begin
      if (err_n836 == 0) et_n836 = $time;
      err_n836 = err_n836 + 1;
      bad = 1;
    end
    if (n201_ref !== (n201_ref ^ n201_dut ^ n201_ref)) begin
      if (err_n201 == 0) et_n201 = $time;
      err_n201 = err_n201 + 1;
      bad = 1;
    end
    if (n962_ref !== (n962_ref ^ n962_dut ^ n962_ref)) begin
      if (err_n962 == 0) et_n962 = $time;
      err_n962 = err_n962 + 1;
      bad = 1;
    end
    if (n770_ref !== (n770_ref ^ n770_dut ^ n770_ref)) begin
      if (err_n770 == 0) et_n770 = $time;
      err_n770 = err_n770 + 1;
      bad = 1;
    end
    if (n636_ref !== (n636_ref ^ n636_dut ^ n636_ref)) begin
      if (err_n636 == 0) et_n636 = $time;
      err_n636 = err_n636 + 1;
      bad = 1;
    end
    if (n379_ref !== (n379_ref ^ n379_dut ^ n379_ref)) begin
      if (err_n379 == 0) et_n379 = $time;
      err_n379 = err_n379 + 1;
      bad = 1;
    end
    if (n311_ref !== (n311_ref ^ n311_dut ^ n311_ref)) begin
      if (err_n311 == 0) et_n311 = $time;
      err_n311 = err_n311 + 1;
      bad = 1;
    end
    if (n232_ref !== (n232_ref ^ n232_dut ^ n232_ref)) begin
      if (err_n232 == 0) et_n232 = $time;
      err_n232 = err_n232 + 1;
      bad = 1;
    end
    if (n102_ref !== (n102_ref ^ n102_dut ^ n102_ref)) begin
      if (err_n102 == 0) et_n102 = $time;
      err_n102 = err_n102 + 1;
      bad = 1;
    end
    if (n157_ref !== (n157_ref ^ n157_dut ^ n157_ref)) begin
      if (err_n157 == 0) et_n157 = $time;
      err_n157 = err_n157 + 1;
      bad = 1;
    end
    if (n532_ref !== (n532_ref ^ n532_dut ^ n532_ref)) begin
      if (err_n532 == 0) et_n532 = $time;
      err_n532 = err_n532 + 1;
      bad = 1;
    end
    if (n565_ref !== (n565_ref ^ n565_dut ^ n565_ref)) begin
      if (err_n565 == 0) et_n565 = $time;
      err_n565 = err_n565 + 1;
      bad = 1;
    end
    if (n623_ref !== (n623_ref ^ n623_dut ^ n623_ref)) begin
      if (err_n623 == 0) et_n623 = $time;
      err_n623 = err_n623 + 1;
      bad = 1;
    end
    if (n309_ref !== (n309_ref ^ n309_dut ^ n309_ref)) begin
      if (err_n309 == 0) et_n309 = $time;
      err_n309 = err_n309 + 1;
      bad = 1;
    end
    if (n979_ref !== (n979_ref ^ n979_dut ^ n979_ref)) begin
      if (err_n979 == 0) et_n979 = $time;
      err_n979 = err_n979 + 1;
      bad = 1;
    end
    if (n301_ref !== (n301_ref ^ n301_dut ^ n301_ref)) begin
      if (err_n301 == 0) et_n301 = $time;
      err_n301 = err_n301 + 1;
      bad = 1;
    end
    if (n507_ref !== (n507_ref ^ n507_dut ^ n507_ref)) begin
      if (err_n507 == 0) et_n507 = $time;
      err_n507 = err_n507 + 1;
      bad = 1;
    end
    if (n497_ref !== (n497_ref ^ n497_dut ^ n497_ref)) begin
      if (err_n497 == 0) et_n497 = $time;
      err_n497 = err_n497 + 1;
      bad = 1;
    end
    if (n883_ref !== (n883_ref ^ n883_dut ^ n883_ref)) begin
      if (err_n883 == 0) et_n883 = $time;
      err_n883 = err_n883 + 1;
      bad = 1;
    end
    if (n209_ref !== (n209_ref ^ n209_dut ^ n209_ref)) begin
      if (err_n209 == 0) et_n209 = $time;
      err_n209 = err_n209 + 1;
      bad = 1;
    end
    if (n974_ref !== (n974_ref ^ n974_dut ^ n974_ref)) begin
      if (err_n974 == 0) et_n974 = $time;
      err_n974 = err_n974 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n002) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n002", err_n002, et_n002);
    if (err_n991) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n991", err_n991, et_n991);
    if (err_n249) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n249", err_n249, et_n249);
    if (err_n888) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n888", err_n888, et_n888);
    if (err_n162) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n162", err_n162, et_n162);
    if (err_n567) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n567", err_n567, et_n567);
    if (err_n122) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n122", err_n122, et_n122);
    if (err_n671) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n671", err_n671, et_n671);
    if (err_n550) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n550", err_n550, et_n550);
    if (err_n123) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n123", err_n123, et_n123);
    if (err_n173) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n173", err_n173, et_n173);
    if (err_n176) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n176", err_n176, et_n176);
    if (err_n125) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n125", err_n125, et_n125);
    if (err_n750) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n750", err_n750, et_n750);
    if (err_n746) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n746", err_n746, et_n746);
    if (err_n756) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n756", err_n756, et_n756);
    if (err_n465) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n465", err_n465, et_n465);
    if (err_n315) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n315", err_n315, et_n315);
    if (err_n999) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n999", err_n999, et_n999);
    if (err_n597) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n597", err_n597, et_n597);
    if (err_n734) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n734", err_n734, et_n734);
    if (err_n191) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n191", err_n191, et_n191);
    if (err_n119) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n119", err_n119, et_n119);
    if (err_n052) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n052", err_n052, et_n052);
    if (err_n084) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n084", err_n084, et_n084);
    if (err_n553) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n553", err_n553, et_n553);
    if (err_n130) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n130", err_n130, et_n130);
    if (err_n187) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n187", err_n187, et_n187);
    if (err_n651) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n651", err_n651, et_n651);
    if (err_n364) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n364", err_n364, et_n364);
    if (err_n713) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n713", err_n713, et_n713);
    if (err_n913) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n913", err_n913, et_n913);
    if (err_n175) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n175", err_n175, et_n175);
    if (err_n940) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n940", err_n940, et_n940);
    if (err_n541) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n541", err_n541, et_n541);
    if (err_n143) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n143", err_n143, et_n143);
    if (err_n967) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n967", err_n967, et_n967);
    if (err_n245) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n245", err_n245, et_n245);
    if (err_n869) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n869", err_n869, et_n869);
    if (err_n219) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n219", err_n219, et_n219);
    if (err_n284) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n284", err_n284, et_n284);
    if (err_n147) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n147", err_n147, et_n147);
    if (err_n898) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n898", err_n898, et_n898);
    if (err_n836) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n836", err_n836, et_n836);
    if (err_n201) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n201", err_n201, et_n201);
    if (err_n962) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n962", err_n962, et_n962);
    if (err_n770) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n770", err_n770, et_n770);
    if (err_n636) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n636", err_n636, et_n636);
    if (err_n379) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n379", err_n379, et_n379);
    if (err_n311) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n311", err_n311, et_n311);
    if (err_n232) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n232", err_n232, et_n232);
    if (err_n102) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n102", err_n102, et_n102);
    if (err_n157) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n157", err_n157, et_n157);
    if (err_n532) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n532", err_n532, et_n532);
    if (err_n565) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n565", err_n565, et_n565);
    if (err_n623) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n623", err_n623, et_n623);
    if (err_n309) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n309", err_n309, et_n309);
    if (err_n979) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n979", err_n979, et_n979);
    if (err_n301) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n301", err_n301, et_n301);
    if (err_n507) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n507", err_n507, et_n507);
    if (err_n497) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n497", err_n497, et_n497);
    if (err_n883) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n883", err_n883, et_n883);
    if (err_n209) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n209", err_n209, et_n209);
    if (err_n974) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n974", err_n974, et_n974);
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
