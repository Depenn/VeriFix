`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n195;
  reg n638;
  reg n232;
  reg [2:0] n482;
  reg n828;
  reg n143;
  reg n480;
  reg n569;
  reg n821;
  reg n059;
  reg n825;
  reg [7:0] n661;
  reg n008;
  reg n449;
  reg n660;
  reg n649;
  reg n836;
  reg n830;
  reg n367;
  reg n079;
  reg n578;
  reg [2:0] n520;
  reg n792;
  reg n677;
  reg n753;
  reg n534;
  reg n387;
  reg n915;
  reg n612;
  reg n283;
  reg n591;
  reg n795;
  reg [3:0] n403;
  reg n874;
  reg n103;
  reg n667;
  reg n434;
  reg n700;
  reg n665;
  reg n780;
  reg n323;
  reg n963;
  reg n747;
  reg n876;
  reg [5:0] n782;
  reg n590;
  reg n943;
  reg n118;
  reg n022;
  reg [7:0] n161;
  reg n901;
  reg n919;
  reg [7:0] n486;
  reg n129;
  wire [1:0] n969_ref;
  wire [1:0] n969_dut;
  wire n376_ref;
  wire n376_dut;
  wire n818_ref;
  wire n818_dut;
  wire n240_ref;
  wire n240_dut;
  wire n473_ref;
  wire n473_dut;
  wire n350_ref;
  wire n350_dut;
  wire n407_ref;
  wire n407_dut;
  wire [3:0] n859_ref;
  wire [3:0] n859_dut;
  wire [31:0] n351_ref;
  wire [31:0] n351_dut;
  wire n824_ref;
  wire n824_dut;
  wire [9:0] n910_ref;
  wire [9:0] n910_dut;
  wire [4:0] n570_ref;
  wire [4:0] n570_dut;
  wire n279_ref;
  wire n279_dut;
  wire [5:0] n478_ref;
  wire [5:0] n478_dut;
  wire n342_ref;
  wire n342_dut;
  wire n689_ref;
  wire n689_dut;
  wire n419_ref;
  wire n419_dut;
  wire [2:0] n382_ref;
  wire [2:0] n382_dut;
  wire [31:0] n558_ref;
  wire [31:0] n558_dut;
  wire n034_ref;
  wire n034_dut;
  wire n713_ref;
  wire n713_dut;
  wire [3:0] n891_ref;
  wire [3:0] n891_dut;
  wire [3:0] n679_ref;
  wire [3:0] n679_dut;
  wire n609_ref;
  wire n609_dut;
  wire n606_ref;
  wire n606_dut;
  wire n228_ref;
  wire n228_dut;
  wire n433_ref;
  wire n433_dut;
  wire n652_ref;
  wire n652_dut;
  wire n465_ref;
  wire n465_dut;
  wire n461_ref;
  wire n461_dut;
  wire n933_ref;
  wire n933_dut;
  wire n748_ref;
  wire n748_dut;
  wire [4:0] n773_ref;
  wire [4:0] n773_dut;
  wire n047_ref;
  wire n047_dut;
  wire n595_ref;
  wire n595_dut;
  wire n774_ref;
  wire n774_dut;
  wire [3:0] n295_ref;
  wire [3:0] n295_dut;
  wire [31:0] n764_ref;
  wire [31:0] n764_dut;
  wire n607_ref;
  wire n607_dut;
  wire n657_ref;
  wire n657_dut;
  wire n757_ref;
  wire n757_dut;
  wire n265_ref;
  wire n265_dut;
  wire [2:0] n019_ref;
  wire [2:0] n019_dut;
  wire n872_ref;
  wire n872_dut;
  wire n389_ref;
  wire n389_dut;
  wire n565_ref;
  wire n565_dut;
  wire [2:0] n925_ref;
  wire [2:0] n925_dut;
  wire n684_ref;
  wire n684_dut;
  wire n460_ref;
  wire n460_dut;
  wire n514_ref;
  wire n514_dut;
  wire n204_ref;
  wire n204_dut;
  wire n358_ref;
  wire n358_dut;
  wire n515_ref;
  wire n515_dut;
  wire n675_ref;
  wire n675_dut;
  wire [7:0] n742_ref;
  wire [7:0] n742_dut;
  wire n131_ref;
  wire n131_dut;
  wire n165_ref;
  wire n165_dut;
  wire n945_ref;
  wire n945_dut;
  wire n254_ref;
  wire n254_dut;
  wire n605_ref;
  wire n605_dut;
  wire n777_ref;
  wire n777_dut;

  RefModule good1 (.clk(clk), .n195(n195), .n638(n638), .n232(n232), .n482(n482), .n828(n828), .n143(n143), .n480(n480), .n569(n569), .n821(n821), .n059(n059), .n825(n825), .n661(n661), .n008(n008), .n449(n449), .n660(n660), .n649(n649), .n836(n836), .n830(n830), .n367(n367), .n079(n079), .n578(n578), .n520(n520), .n792(n792), .n677(n677), .n753(n753), .n534(n534), .n387(n387), .n915(n915), .n612(n612), .n283(n283), .n591(n591), .n795(n795), .n403(n403), .n874(n874), .n103(n103), .n667(n667), .n434(n434), .n700(n700), .n665(n665), .n780(n780), .n323(n323), .n963(n963), .n747(n747), .n876(n876), .n782(n782), .n590(n590), .n943(n943), .n118(n118), .n022(n022), .n161(n161), .n901(n901), .n919(n919), .n486(n486), .n129(n129), .n969(n969_ref), .n376(n376_ref), .n818(n818_ref), .n240(n240_ref), .n473(n473_ref), .n350(n350_ref), .n407(n407_ref), .n859(n859_ref), .n351(n351_ref), .n824(n824_ref), .n910(n910_ref), .n570(n570_ref), .n279(n279_ref), .n478(n478_ref), .n342(n342_ref), .n689(n689_ref), .n419(n419_ref), .n382(n382_ref), .n558(n558_ref), .n034(n034_ref), .n713(n713_ref), .n891(n891_ref), .n679(n679_ref), .n609(n609_ref), .n606(n606_ref), .n228(n228_ref), .n433(n433_ref), .n652(n652_ref), .n465(n465_ref), .n461(n461_ref), .n933(n933_ref), .n748(n748_ref), .n773(n773_ref), .n047(n047_ref), .n595(n595_ref), .n774(n774_ref), .n295(n295_ref), .n764(n764_ref), .n607(n607_ref), .n657(n657_ref), .n757(n757_ref), .n265(n265_ref), .n019(n019_ref), .n872(n872_ref), .n389(n389_ref), .n565(n565_ref), .n925(n925_ref), .n684(n684_ref), .n460(n460_ref), .n514(n514_ref), .n204(n204_ref), .n358(n358_ref), .n515(n515_ref), .n675(n675_ref), .n742(n742_ref), .n131(n131_ref), .n165(n165_ref), .n945(n945_ref), .n254(n254_ref), .n605(n605_ref), .n777(n777_ref));
  TopModule top_module1 (.clk(clk), .n195(n195), .n638(n638), .n232(n232), .n482(n482), .n828(n828), .n143(n143), .n480(n480), .n569(n569), .n821(n821), .n059(n059), .n825(n825), .n661(n661), .n008(n008), .n449(n449), .n660(n660), .n649(n649), .n836(n836), .n830(n830), .n367(n367), .n079(n079), .n578(n578), .n520(n520), .n792(n792), .n677(n677), .n753(n753), .n534(n534), .n387(n387), .n915(n915), .n612(n612), .n283(n283), .n591(n591), .n795(n795), .n403(n403), .n874(n874), .n103(n103), .n667(n667), .n434(n434), .n700(n700), .n665(n665), .n780(n780), .n323(n323), .n963(n963), .n747(n747), .n876(n876), .n782(n782), .n590(n590), .n943(n943), .n118(n118), .n022(n022), .n161(n161), .n901(n901), .n919(n919), .n486(n486), .n129(n129), .n969(n969_dut), .n376(n376_dut), .n818(n818_dut), .n240(n240_dut), .n473(n473_dut), .n350(n350_dut), .n407(n407_dut), .n859(n859_dut), .n351(n351_dut), .n824(n824_dut), .n910(n910_dut), .n570(n570_dut), .n279(n279_dut), .n478(n478_dut), .n342(n342_dut), .n689(n689_dut), .n419(n419_dut), .n382(n382_dut), .n558(n558_dut), .n034(n034_dut), .n713(n713_dut), .n891(n891_dut), .n679(n679_dut), .n609(n609_dut), .n606(n606_dut), .n228(n228_dut), .n433(n433_dut), .n652(n652_dut), .n465(n465_dut), .n461(n461_dut), .n933(n933_dut), .n748(n748_dut), .n773(n773_dut), .n047(n047_dut), .n595(n595_dut), .n774(n774_dut), .n295(n295_dut), .n764(n764_dut), .n607(n607_dut), .n657(n657_dut), .n757(n757_dut), .n265(n265_dut), .n019(n019_dut), .n872(n872_dut), .n389(n389_dut), .n565(n565_dut), .n925(n925_dut), .n684(n684_dut), .n460(n460_dut), .n514(n514_dut), .n204(n204_dut), .n358(n358_dut), .n515(n515_dut), .n675(n675_dut), .n742(n742_dut), .n131(n131_dut), .n165(n165_dut), .n945(n945_dut), .n254(n254_dut), .n605(n605_dut), .n777(n777_dut));

  initial begin
    n195 = $random(sd);
    n638 = $random(sd);
    n232 = $random(sd);
    n482 = $random(sd);
    n828 = $random(sd);
    n143 = $random(sd);
    n480 = $random(sd);
    n569 = 1'b1;
    n821 = $random(sd);
    n059 = 1'b1;
    n825 = $random(sd);
    n661 = $random(sd);
    n008 = $random(sd);
    n449 = $random(sd);
    n660 = 1'b1;
    n649 = $random(sd);
    n836 = 1'b0;
    n830 = $random(sd);
    n367 = 1'b1;
    n079 = $random(sd);
    n578 = $random(sd);
    n520 = $random(sd);
    n792 = $random(sd);
    n677 = 1'b1;
    n753 = $random(sd);
    n534 = $random(sd);
    n387 = 1'b1;
    n915 = $random(sd);
    n612 = $random(sd);
    n283 = $random(sd);
    n591 = 1'b1;
    n795 = 1'b1;
    n403 = $random(sd);
    n874 = $random(sd);
    n103 = $random(sd);
    n667 = $random(sd);
    n434 = 1'b1;
    n700 = $random(sd);
    n665 = 1'b1;
    n780 = $random(sd);
    n323 = $random(sd);
    n963 = $random(sd);
    n747 = $random(sd);
    n876 = $random(sd);
    n782 = $random(sd);
    n590 = $random(sd);
    n943 = $random(sd);
    n118 = 1'b1;
    n022 = $random(sd);
    n161 = $random(sd);
    n901 = $random(sd);
    n919 = 1'b1;
    n486 = $random(sd);
    n129 = 1'b1;
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n195 <= $random(sd);
      n638 <= $random(sd);
      n232 <= $random(sd);
      n482 <= $random(sd);
      n828 <= $random(sd);
      n143 <= $random(sd);
      n480 <= $random(sd);
      n569 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n821 <= $random(sd);
      n059 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n825 <= $random(sd);
      n661 <= $random(sd);
      n008 <= $random(sd);
      n449 <= $random(sd);
      n660 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n649 <= $random(sd);
      n836 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n830 <= $random(sd);
      n367 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n079 <= $random(sd);
      n578 <= $random(sd);
      n520 <= $random(sd);
      n792 <= $random(sd);
      n677 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n753 <= $random(sd);
      n534 <= $random(sd);
      n387 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n915 <= $random(sd);
      n612 <= $random(sd);
      n283 <= $random(sd);
      n591 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n795 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n403 <= $random(sd);
      n874 <= $random(sd);
      n103 <= $random(sd);
      n667 <= $random(sd);
      n434 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n700 <= $random(sd);
      n665 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n780 <= $random(sd);
      n323 <= $random(sd);
      n963 <= $random(sd);
      n747 <= $random(sd);
      n876 <= $random(sd);
      n782 <= $random(sd);
      n590 <= $random(sd);
      n943 <= $random(sd);
      n118 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n022 <= $random(sd);
      n161 <= $random(sd);
      n901 <= $random(sd);
      n919 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n486 <= $random(sd);
      n129 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n969 = 0, et_n969 = 0;
  integer err_n376 = 0, et_n376 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n240 = 0, et_n240 = 0;
  integer err_n473 = 0, et_n473 = 0;
  integer err_n350 = 0, et_n350 = 0;
  integer err_n407 = 0, et_n407 = 0;
  integer err_n859 = 0, et_n859 = 0;
  integer err_n351 = 0, et_n351 = 0;
  integer err_n824 = 0, et_n824 = 0;
  integer err_n910 = 0, et_n910 = 0;
  integer err_n570 = 0, et_n570 = 0;
  integer err_n279 = 0, et_n279 = 0;
  integer err_n478 = 0, et_n478 = 0;
  integer err_n342 = 0, et_n342 = 0;
  integer err_n689 = 0, et_n689 = 0;
  integer err_n419 = 0, et_n419 = 0;
  integer err_n382 = 0, et_n382 = 0;
  integer err_n558 = 0, et_n558 = 0;
  integer err_n034 = 0, et_n034 = 0;
  integer err_n713 = 0, et_n713 = 0;
  integer err_n891 = 0, et_n891 = 0;
  integer err_n679 = 0, et_n679 = 0;
  integer err_n609 = 0, et_n609 = 0;
  integer err_n606 = 0, et_n606 = 0;
  integer err_n228 = 0, et_n228 = 0;
  integer err_n433 = 0, et_n433 = 0;
  integer err_n652 = 0, et_n652 = 0;
  integer err_n465 = 0, et_n465 = 0;
  integer err_n461 = 0, et_n461 = 0;
  integer err_n933 = 0, et_n933 = 0;
  integer err_n748 = 0, et_n748 = 0;
  integer err_n773 = 0, et_n773 = 0;
  integer err_n047 = 0, et_n047 = 0;
  integer err_n595 = 0, et_n595 = 0;
  integer err_n774 = 0, et_n774 = 0;
  integer err_n295 = 0, et_n295 = 0;
  integer err_n764 = 0, et_n764 = 0;
  integer err_n607 = 0, et_n607 = 0;
  integer err_n657 = 0, et_n657 = 0;
  integer err_n757 = 0, et_n757 = 0;
  integer err_n265 = 0, et_n265 = 0;
  integer err_n019 = 0, et_n019 = 0;
  integer err_n872 = 0, et_n872 = 0;
  integer err_n389 = 0, et_n389 = 0;
  integer err_n565 = 0, et_n565 = 0;
  integer err_n925 = 0, et_n925 = 0;
  integer err_n684 = 0, et_n684 = 0;
  integer err_n460 = 0, et_n460 = 0;
  integer err_n514 = 0, et_n514 = 0;
  integer err_n204 = 0, et_n204 = 0;
  integer err_n358 = 0, et_n358 = 0;
  integer err_n515 = 0, et_n515 = 0;
  integer err_n675 = 0, et_n675 = 0;
  integer err_n742 = 0, et_n742 = 0;
  integer err_n131 = 0, et_n131 = 0;
  integer err_n165 = 0, et_n165 = 0;
  integer err_n945 = 0, et_n945 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n605 = 0, et_n605 = 0;
  integer err_n777 = 0, et_n777 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n969_ref !== (n969_ref ^ n969_dut ^ n969_ref)) begin
      if (err_n969 == 0) et_n969 = $time;
      err_n969 = err_n969 + 1;
      bad = 1;
    end
    if (n376_ref !== (n376_ref ^ n376_dut ^ n376_ref)) begin
      if (err_n376 == 0) et_n376 = $time;
      err_n376 = err_n376 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n240_ref !== (n240_ref ^ n240_dut ^ n240_ref)) begin
      if (err_n240 == 0) et_n240 = $time;
      err_n240 = err_n240 + 1;
      bad = 1;
    end
    if (n473_ref !== (n473_ref ^ n473_dut ^ n473_ref)) begin
      if (err_n473 == 0) et_n473 = $time;
      err_n473 = err_n473 + 1;
      bad = 1;
    end
    if (n350_ref !== (n350_ref ^ n350_dut ^ n350_ref)) begin
      if (err_n350 == 0) et_n350 = $time;
      err_n350 = err_n350 + 1;
      bad = 1;
    end
    if (n407_ref !== (n407_ref ^ n407_dut ^ n407_ref)) begin
      if (err_n407 == 0) et_n407 = $time;
      err_n407 = err_n407 + 1;
      bad = 1;
    end
    if (n859_ref !== (n859_ref ^ n859_dut ^ n859_ref)) begin
      if (err_n859 == 0) et_n859 = $time;
      err_n859 = err_n859 + 1;
      bad = 1;
    end
    if (n351_ref !== (n351_ref ^ n351_dut ^ n351_ref)) begin
      if (err_n351 == 0) et_n351 = $time;
      err_n351 = err_n351 + 1;
      bad = 1;
    end
    if (n824_ref !== (n824_ref ^ n824_dut ^ n824_ref)) begin
      if (err_n824 == 0) et_n824 = $time;
      err_n824 = err_n824 + 1;
      bad = 1;
    end
    if (n910_ref !== (n910_ref ^ n910_dut ^ n910_ref)) begin
      if (err_n910 == 0) et_n910 = $time;
      err_n910 = err_n910 + 1;
      bad = 1;
    end
    if (n570_ref !== (n570_ref ^ n570_dut ^ n570_ref)) begin
      if (err_n570 == 0) et_n570 = $time;
      err_n570 = err_n570 + 1;
      bad = 1;
    end
    if (n279_ref !== (n279_ref ^ n279_dut ^ n279_ref)) begin
      if (err_n279 == 0) et_n279 = $time;
      err_n279 = err_n279 + 1;
      bad = 1;
    end
    if (n478_ref !== (n478_ref ^ n478_dut ^ n478_ref)) begin
      if (err_n478 == 0) et_n478 = $time;
      err_n478 = err_n478 + 1;
      bad = 1;
    end
    if (n342_ref !== (n342_ref ^ n342_dut ^ n342_ref)) begin
      if (err_n342 == 0) et_n342 = $time;
      err_n342 = err_n342 + 1;
      bad = 1;
    end
    if (n689_ref !== (n689_ref ^ n689_dut ^ n689_ref)) begin
      if (err_n689 == 0) et_n689 = $time;
      err_n689 = err_n689 + 1;
      bad = 1;
    end
    if (n419_ref !== (n419_ref ^ n419_dut ^ n419_ref)) begin
      if (err_n419 == 0) et_n419 = $time;
      err_n419 = err_n419 + 1;
      bad = 1;
    end
    if (n382_ref !== (n382_ref ^ n382_dut ^ n382_ref)) begin
      if (err_n382 == 0) et_n382 = $time;
      err_n382 = err_n382 + 1;
      bad = 1;
    end
    if (n558_ref !== (n558_ref ^ n558_dut ^ n558_ref)) begin
      if (err_n558 == 0) et_n558 = $time;
      err_n558 = err_n558 + 1;
      bad = 1;
    end
    if (n034_ref !== (n034_ref ^ n034_dut ^ n034_ref)) begin
      if (err_n034 == 0) et_n034 = $time;
      err_n034 = err_n034 + 1;
      bad = 1;
    end
    if (n713_ref !== (n713_ref ^ n713_dut ^ n713_ref)) begin
      if (err_n713 == 0) et_n713 = $time;
      err_n713 = err_n713 + 1;
      bad = 1;
    end
    if (n891_ref !== (n891_ref ^ n891_dut ^ n891_ref)) begin
      if (err_n891 == 0) et_n891 = $time;
      err_n891 = err_n891 + 1;
      bad = 1;
    end
    if (n679_ref !== (n679_ref ^ n679_dut ^ n679_ref)) begin
      if (err_n679 == 0) et_n679 = $time;
      err_n679 = err_n679 + 1;
      bad = 1;
    end
    if (n609_ref !== (n609_ref ^ n609_dut ^ n609_ref)) begin
      if (err_n609 == 0) et_n609 = $time;
      err_n609 = err_n609 + 1;
      bad = 1;
    end
    if (n606_ref !== (n606_ref ^ n606_dut ^ n606_ref)) begin
      if (err_n606 == 0) et_n606 = $time;
      err_n606 = err_n606 + 1;
      bad = 1;
    end
    if (n228_ref !== (n228_ref ^ n228_dut ^ n228_ref)) begin
      if (err_n228 == 0) et_n228 = $time;
      err_n228 = err_n228 + 1;
      bad = 1;
    end
    if (n433_ref !== (n433_ref ^ n433_dut ^ n433_ref)) begin
      if (err_n433 == 0) et_n433 = $time;
      err_n433 = err_n433 + 1;
      bad = 1;
    end
    if (n652_ref !== (n652_ref ^ n652_dut ^ n652_ref)) begin
      if (err_n652 == 0) et_n652 = $time;
      err_n652 = err_n652 + 1;
      bad = 1;
    end
    if (n465_ref !== (n465_ref ^ n465_dut ^ n465_ref)) begin
      if (err_n465 == 0) et_n465 = $time;
      err_n465 = err_n465 + 1;
      bad = 1;
    end
    if (n461_ref !== (n461_ref ^ n461_dut ^ n461_ref)) begin
      if (err_n461 == 0) et_n461 = $time;
      err_n461 = err_n461 + 1;
      bad = 1;
    end
    if (n933_ref !== (n933_ref ^ n933_dut ^ n933_ref)) begin
      if (err_n933 == 0) et_n933 = $time;
      err_n933 = err_n933 + 1;
      bad = 1;
    end
    if (n748_ref !== (n748_ref ^ n748_dut ^ n748_ref)) begin
      if (err_n748 == 0) et_n748 = $time;
      err_n748 = err_n748 + 1;
      bad = 1;
    end
    if (n773_ref !== (n773_ref ^ n773_dut ^ n773_ref)) begin
      if (err_n773 == 0) et_n773 = $time;
      err_n773 = err_n773 + 1;
      bad = 1;
    end
    if (n047_ref !== (n047_ref ^ n047_dut ^ n047_ref)) begin
      if (err_n047 == 0) et_n047 = $time;
      err_n047 = err_n047 + 1;
      bad = 1;
    end
    if (n595_ref !== (n595_ref ^ n595_dut ^ n595_ref)) begin
      if (err_n595 == 0) et_n595 = $time;
      err_n595 = err_n595 + 1;
      bad = 1;
    end
    if (n774_ref !== (n774_ref ^ n774_dut ^ n774_ref)) begin
      if (err_n774 == 0) et_n774 = $time;
      err_n774 = err_n774 + 1;
      bad = 1;
    end
    if (n295_ref !== (n295_ref ^ n295_dut ^ n295_ref)) begin
      if (err_n295 == 0) et_n295 = $time;
      err_n295 = err_n295 + 1;
      bad = 1;
    end
    if (n764_ref !== (n764_ref ^ n764_dut ^ n764_ref)) begin
      if (err_n764 == 0) et_n764 = $time;
      err_n764 = err_n764 + 1;
      bad = 1;
    end
    if (n607_ref !== (n607_ref ^ n607_dut ^ n607_ref)) begin
      if (err_n607 == 0) et_n607 = $time;
      err_n607 = err_n607 + 1;
      bad = 1;
    end
    if (n657_ref !== (n657_ref ^ n657_dut ^ n657_ref)) begin
      if (err_n657 == 0) et_n657 = $time;
      err_n657 = err_n657 + 1;
      bad = 1;
    end
    if (n757_ref !== (n757_ref ^ n757_dut ^ n757_ref)) begin
      if (err_n757 == 0) et_n757 = $time;
      err_n757 = err_n757 + 1;
      bad = 1;
    end
    if (n265_ref !== (n265_ref ^ n265_dut ^ n265_ref)) begin
      if (err_n265 == 0) et_n265 = $time;
      err_n265 = err_n265 + 1;
      bad = 1;
    end
    if (n019_ref !== (n019_ref ^ n019_dut ^ n019_ref)) begin
      if (err_n019 == 0) et_n019 = $time;
      err_n019 = err_n019 + 1;
      bad = 1;
    end
    if (n872_ref !== (n872_ref ^ n872_dut ^ n872_ref)) begin
      if (err_n872 == 0) et_n872 = $time;
      err_n872 = err_n872 + 1;
      bad = 1;
    end
    if (n389_ref !== (n389_ref ^ n389_dut ^ n389_ref)) begin
      if (err_n389 == 0) et_n389 = $time;
      err_n389 = err_n389 + 1;
      bad = 1;
    end
    if (n565_ref !== (n565_ref ^ n565_dut ^ n565_ref)) begin
      if (err_n565 == 0) et_n565 = $time;
      err_n565 = err_n565 + 1;
      bad = 1;
    end
    if (n925_ref !== (n925_ref ^ n925_dut ^ n925_ref)) begin
      if (err_n925 == 0) et_n925 = $time;
      err_n925 = err_n925 + 1;
      bad = 1;
    end
    if (n684_ref !== (n684_ref ^ n684_dut ^ n684_ref)) begin
      if (err_n684 == 0) et_n684 = $time;
      err_n684 = err_n684 + 1;
      bad = 1;
    end
    if (n460_ref !== (n460_ref ^ n460_dut ^ n460_ref)) begin
      if (err_n460 == 0) et_n460 = $time;
      err_n460 = err_n460 + 1;
      bad = 1;
    end
    if (n514_ref !== (n514_ref ^ n514_dut ^ n514_ref)) begin
      if (err_n514 == 0) et_n514 = $time;
      err_n514 = err_n514 + 1;
      bad = 1;
    end
    if (n204_ref !== (n204_ref ^ n204_dut ^ n204_ref)) begin
      if (err_n204 == 0) et_n204 = $time;
      err_n204 = err_n204 + 1;
      bad = 1;
    end
    if (n358_ref !== (n358_ref ^ n358_dut ^ n358_ref)) begin
      if (err_n358 == 0) et_n358 = $time;
      err_n358 = err_n358 + 1;
      bad = 1;
    end
    if (n515_ref !== (n515_ref ^ n515_dut ^ n515_ref)) begin
      if (err_n515 == 0) et_n515 = $time;
      err_n515 = err_n515 + 1;
      bad = 1;
    end
    if (n675_ref !== (n675_ref ^ n675_dut ^ n675_ref)) begin
      if (err_n675 == 0) et_n675 = $time;
      err_n675 = err_n675 + 1;
      bad = 1;
    end
    if (n742_ref !== (n742_ref ^ n742_dut ^ n742_ref)) begin
      if (err_n742 == 0) et_n742 = $time;
      err_n742 = err_n742 + 1;
      bad = 1;
    end
    if (n131_ref !== (n131_ref ^ n131_dut ^ n131_ref)) begin
      if (err_n131 == 0) et_n131 = $time;
      err_n131 = err_n131 + 1;
      bad = 1;
    end
    if (n165_ref !== (n165_ref ^ n165_dut ^ n165_ref)) begin
      if (err_n165 == 0) et_n165 = $time;
      err_n165 = err_n165 + 1;
      bad = 1;
    end
    if (n945_ref !== (n945_ref ^ n945_dut ^ n945_ref)) begin
      if (err_n945 == 0) et_n945 = $time;
      err_n945 = err_n945 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n605_ref !== (n605_ref ^ n605_dut ^ n605_ref)) begin
      if (err_n605 == 0) et_n605 = $time;
      err_n605 = err_n605 + 1;
      bad = 1;
    end
    if (n777_ref !== (n777_ref ^ n777_dut ^ n777_ref)) begin
      if (err_n777 == 0) et_n777 = $time;
      err_n777 = err_n777 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n969) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n969", err_n969, et_n969);
    if (err_n376) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n376", err_n376, et_n376);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n240) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n240", err_n240, et_n240);
    if (err_n473) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n473", err_n473, et_n473);
    if (err_n350) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n350", err_n350, et_n350);
    if (err_n407) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n407", err_n407, et_n407);
    if (err_n859) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n859", err_n859, et_n859);
    if (err_n351) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n351", err_n351, et_n351);
    if (err_n824) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n824", err_n824, et_n824);
    if (err_n910) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n910", err_n910, et_n910);
    if (err_n570) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n570", err_n570, et_n570);
    if (err_n279) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n279", err_n279, et_n279);
    if (err_n478) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n478", err_n478, et_n478);
    if (err_n342) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n342", err_n342, et_n342);
    if (err_n689) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n689", err_n689, et_n689);
    if (err_n419) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n419", err_n419, et_n419);
    if (err_n382) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n382", err_n382, et_n382);
    if (err_n558) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n558", err_n558, et_n558);
    if (err_n034) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n034", err_n034, et_n034);
    if (err_n713) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n713", err_n713, et_n713);
    if (err_n891) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n891", err_n891, et_n891);
    if (err_n679) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n679", err_n679, et_n679);
    if (err_n609) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n609", err_n609, et_n609);
    if (err_n606) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n606", err_n606, et_n606);
    if (err_n228) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n228", err_n228, et_n228);
    if (err_n433) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n433", err_n433, et_n433);
    if (err_n652) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n652", err_n652, et_n652);
    if (err_n465) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n465", err_n465, et_n465);
    if (err_n461) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n461", err_n461, et_n461);
    if (err_n933) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n933", err_n933, et_n933);
    if (err_n748) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n748", err_n748, et_n748);
    if (err_n773) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n773", err_n773, et_n773);
    if (err_n047) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n047", err_n047, et_n047);
    if (err_n595) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n595", err_n595, et_n595);
    if (err_n774) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n774", err_n774, et_n774);
    if (err_n295) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n295", err_n295, et_n295);
    if (err_n764) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n764", err_n764, et_n764);
    if (err_n607) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n607", err_n607, et_n607);
    if (err_n657) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n657", err_n657, et_n657);
    if (err_n757) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n757", err_n757, et_n757);
    if (err_n265) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n265", err_n265, et_n265);
    if (err_n019) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n019", err_n019, et_n019);
    if (err_n872) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n872", err_n872, et_n872);
    if (err_n389) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n389", err_n389, et_n389);
    if (err_n565) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n565", err_n565, et_n565);
    if (err_n925) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n925", err_n925, et_n925);
    if (err_n684) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n684", err_n684, et_n684);
    if (err_n460) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n460", err_n460, et_n460);
    if (err_n514) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n514", err_n514, et_n514);
    if (err_n204) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n204", err_n204, et_n204);
    if (err_n358) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n358", err_n358, et_n358);
    if (err_n515) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n515", err_n515, et_n515);
    if (err_n675) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n675", err_n675, et_n675);
    if (err_n742) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n742", err_n742, et_n742);
    if (err_n131) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n131", err_n131, et_n131);
    if (err_n165) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n165", err_n165, et_n165);
    if (err_n945) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n945", err_n945, et_n945);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n605) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n605", err_n605, et_n605);
    if (err_n777) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n777", err_n777, et_n777);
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
