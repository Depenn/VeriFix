`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [3:0] n265;
  reg [99:0] n886;
  reg n630;
  reg [63:0] n378;
  reg n619;
  reg [7:0] n900;
  reg n765;
  reg [7:0] n341;
  reg n860;
  reg n170;
  reg n306;
  reg n889;
  reg [1:0] n820;
  reg n632;
  reg n646;
  reg [1:0] n185;
  reg n109;
  reg n808;
  reg n627;
  reg n468;
  reg [1:0] n794;
  reg n657;
  reg n553;
  reg n168;
  reg n850;
  reg n399;
  reg n805;
  reg n464;
  reg n358;
  reg n100;
  reg n854;
  reg n843;
  reg n831;
  reg n145;
  reg n307;
  reg n237;
  reg n901;
  reg n740;
  reg n162;
  reg n177;
  reg [511:0] n431;
  reg [3:0] n913;
  reg n638;
  reg n817;
  reg n295;
  reg n200;
  reg n895;
  reg n012;
  reg n462;
  reg n281;
  reg [1:0] n323;
  reg [99:0] n997;
  reg n336;
  reg n878;
  reg n150;
  reg n754;
  reg n084;
  reg n636;
  reg n693;
  reg [511:0] n488;
  reg n883;
  reg n047;
  reg n964;
  wire n547_ref;
  wire n547_dut;
  wire n386_ref;
  wire n386_dut;
  wire n424_ref;
  wire n424_dut;
  wire n610_ref;
  wire n610_dut;
  wire n755_ref;
  wire n755_dut;
  wire n156_ref;
  wire n156_dut;
  wire n379_ref;
  wire n379_dut;
  wire n347_ref;
  wire n347_dut;
  wire [1:0] n826_ref;
  wire [1:0] n826_dut;
  wire n718_ref;
  wire n718_dut;
  wire n956_ref;
  wire n956_dut;
  wire n598_ref;
  wire n598_dut;
  wire n953_ref;
  wire n953_dut;
  wire n926_ref;
  wire n926_dut;
  wire n639_ref;
  wire n639_dut;
  wire n730_ref;
  wire n730_dut;
  wire n666_ref;
  wire n666_dut;
  wire [31:0] n387_ref;
  wire [31:0] n387_dut;
  wire n556_ref;
  wire n556_dut;
  wire n546_ref;
  wire n546_dut;
  wire n285_ref;
  wire n285_dut;
  wire [3:0] n842_ref;
  wire [3:0] n842_dut;
  wire [24:0] n874_ref;
  wire [24:0] n874_dut;
  wire n028_ref;
  wire n028_dut;
  wire n684_ref;
  wire n684_dut;
  wire n937_ref;
  wire n937_dut;
  wire n442_ref;
  wire n442_dut;
  wire n284_ref;
  wire n284_dut;
  wire [99:0] n970_ref;
  wire [99:0] n970_dut;
  wire [511:0] n048_ref;
  wire [511:0] n048_dut;
  wire n748_ref;
  wire n748_dut;
  wire [2:0] n043_ref;
  wire [2:0] n043_dut;
  wire n362_ref;
  wire n362_dut;
  wire [99:0] n995_ref;
  wire [99:0] n995_dut;
  wire n198_ref;
  wire n198_dut;
  wire n388_ref;
  wire n388_dut;
  wire n239_ref;
  wire n239_dut;
  wire n035_ref;
  wire n035_dut;
  wire [511:0] n585_ref;
  wire [511:0] n585_dut;
  wire n829_ref;
  wire n829_dut;
  wire [63:0] n473_ref;
  wire [63:0] n473_dut;
  wire n862_ref;
  wire n862_dut;
  wire n840_ref;
  wire n840_dut;
  wire n910_ref;
  wire n910_dut;
  wire n397_ref;
  wire n397_dut;
  wire n601_ref;
  wire n601_dut;
  wire n988_ref;
  wire n988_dut;
  wire [3:0] n545_ref;
  wire [3:0] n545_dut;
  wire n569_ref;
  wire n569_dut;

  RefModule good1 (.clk(clk), .n265(n265), .n886(n886), .n630(n630), .n378(n378), .n619(n619), .n900(n900), .n765(n765), .n341(n341), .n860(n860), .n170(n170), .n306(n306), .n889(n889), .n820(n820), .n632(n632), .n646(n646), .n185(n185), .n109(n109), .n808(n808), .n627(n627), .n468(n468), .n794(n794), .n657(n657), .n553(n553), .n168(n168), .n850(n850), .n399(n399), .n805(n805), .n464(n464), .n358(n358), .n100(n100), .n854(n854), .n843(n843), .n831(n831), .n145(n145), .n307(n307), .n237(n237), .n901(n901), .n740(n740), .n162(n162), .n177(n177), .n431(n431), .n913(n913), .n638(n638), .n817(n817), .n295(n295), .n200(n200), .n895(n895), .n012(n012), .n462(n462), .n281(n281), .n323(n323), .n997(n997), .n336(n336), .n878(n878), .n150(n150), .n754(n754), .n084(n084), .n636(n636), .n693(n693), .n488(n488), .n883(n883), .n047(n047), .n964(n964), .n547(n547_ref), .n386(n386_ref), .n424(n424_ref), .n610(n610_ref), .n755(n755_ref), .n156(n156_ref), .n379(n379_ref), .n347(n347_ref), .n826(n826_ref), .n718(n718_ref), .n956(n956_ref), .n598(n598_ref), .n953(n953_ref), .n926(n926_ref), .n639(n639_ref), .n730(n730_ref), .n666(n666_ref), .n387(n387_ref), .n556(n556_ref), .n546(n546_ref), .n285(n285_ref), .n842(n842_ref), .n874(n874_ref), .n028(n028_ref), .n684(n684_ref), .n937(n937_ref), .n442(n442_ref), .n284(n284_ref), .n970(n970_ref), .n048(n048_ref), .n748(n748_ref), .n043(n043_ref), .n362(n362_ref), .n995(n995_ref), .n198(n198_ref), .n388(n388_ref), .n239(n239_ref), .n035(n035_ref), .n585(n585_ref), .n829(n829_ref), .n473(n473_ref), .n862(n862_ref), .n840(n840_ref), .n910(n910_ref), .n397(n397_ref), .n601(n601_ref), .n988(n988_ref), .n545(n545_ref), .n569(n569_ref));
  TopModule top_module1 (.clk(clk), .n265(n265), .n886(n886), .n630(n630), .n378(n378), .n619(n619), .n900(n900), .n765(n765), .n341(n341), .n860(n860), .n170(n170), .n306(n306), .n889(n889), .n820(n820), .n632(n632), .n646(n646), .n185(n185), .n109(n109), .n808(n808), .n627(n627), .n468(n468), .n794(n794), .n657(n657), .n553(n553), .n168(n168), .n850(n850), .n399(n399), .n805(n805), .n464(n464), .n358(n358), .n100(n100), .n854(n854), .n843(n843), .n831(n831), .n145(n145), .n307(n307), .n237(n237), .n901(n901), .n740(n740), .n162(n162), .n177(n177), .n431(n431), .n913(n913), .n638(n638), .n817(n817), .n295(n295), .n200(n200), .n895(n895), .n012(n012), .n462(n462), .n281(n281), .n323(n323), .n997(n997), .n336(n336), .n878(n878), .n150(n150), .n754(n754), .n084(n084), .n636(n636), .n693(n693), .n488(n488), .n883(n883), .n047(n047), .n964(n964), .n547(n547_dut), .n386(n386_dut), .n424(n424_dut), .n610(n610_dut), .n755(n755_dut), .n156(n156_dut), .n379(n379_dut), .n347(n347_dut), .n826(n826_dut), .n718(n718_dut), .n956(n956_dut), .n598(n598_dut), .n953(n953_dut), .n926(n926_dut), .n639(n639_dut), .n730(n730_dut), .n666(n666_dut), .n387(n387_dut), .n556(n556_dut), .n546(n546_dut), .n285(n285_dut), .n842(n842_dut), .n874(n874_dut), .n028(n028_dut), .n684(n684_dut), .n937(n937_dut), .n442(n442_dut), .n284(n284_dut), .n970(n970_dut), .n048(n048_dut), .n748(n748_dut), .n043(n043_dut), .n362(n362_dut), .n995(n995_dut), .n198(n198_dut), .n388(n388_dut), .n239(n239_dut), .n035(n035_dut), .n585(n585_dut), .n829(n829_dut), .n473(n473_dut), .n862(n862_dut), .n840(n840_dut), .n910(n910_dut), .n397(n397_dut), .n601(n601_dut), .n988(n988_dut), .n545(n545_dut), .n569(n569_dut));

  initial begin
    n265 = $random(sd);
    n886 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n630 = $random(sd);
    n378 = {$random(sd), $random(sd)};
    n619 = $random(sd);
    n900 = $random(sd);
    n765 = $random(sd);
    n341 = $random(sd);
    n860 = $random(sd);
    n170 = $random(sd);
    n306 = $random(sd);
    n889 = $random(sd);
    n820 = $random(sd);
    n632 = 1'b1;
    n646 = 1'b1;
    n185 = $random(sd);
    n109 = $random(sd);
    n808 = $random(sd);
    n627 = $random(sd);
    n468 = $random(sd);
    n794 = $random(sd);
    n657 = $random(sd);
    n553 = $random(sd);
    n168 = 1'b1;
    n850 = $random(sd);
    n399 = $random(sd);
    n805 = $random(sd);
    n464 = $random(sd);
    n358 = $random(sd);
    n100 = $random(sd);
    n854 = 1'b1;
    n843 = $random(sd);
    n831 = $random(sd);
    n145 = $random(sd);
    n307 = 1'b0;
    n237 = $random(sd);
    n901 = $random(sd);
    n740 = $random(sd);
    n162 = $random(sd);
    n177 = $random(sd);
    n431 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n913 = $random(sd);
    n638 = $random(sd);
    n817 = 1'b1;
    n295 = $random(sd);
    n200 = $random(sd);
    n895 = $random(sd);
    n012 = $random(sd);
    n462 = $random(sd);
    n281 = $random(sd);
    n323 = $random(sd);
    n997 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n336 = $random(sd);
    n878 = $random(sd);
    n150 = 1'b1;
    n754 = $random(sd);
    n084 = $random(sd);
    n636 = $random(sd);
    n693 = $random(sd);
    n488 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n883 = $random(sd);
    n047 = $random(sd);
    n964 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n265 <= $random(sd);
      n886 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n630 <= $random(sd);
      n378 <= {$random(sd), $random(sd)};
      n619 <= $random(sd);
      n900 <= $random(sd);
      n765 <= $random(sd);
      n341 <= $random(sd);
      n860 <= $random(sd);
      n170 <= $random(sd);
      n306 <= $random(sd);
      n889 <= $random(sd);
      n820 <= $random(sd);
      n632 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n646 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n185 <= $random(sd);
      n109 <= $random(sd);
      n808 <= $random(sd);
      n627 <= $random(sd);
      n468 <= $random(sd);
      n794 <= $random(sd);
      n657 <= $random(sd);
      n553 <= $random(sd);
      n168 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n850 <= $random(sd);
      n399 <= $random(sd);
      n805 <= $random(sd);
      n464 <= $random(sd);
      n358 <= $random(sd);
      n100 <= $random(sd);
      n854 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n843 <= $random(sd);
      n831 <= $random(sd);
      n145 <= $random(sd);
      n307 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n237 <= $random(sd);
      n901 <= $random(sd);
      n740 <= $random(sd);
      n162 <= $random(sd);
      n177 <= $random(sd);
      n431 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n913 <= $random(sd);
      n638 <= $random(sd);
      n817 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n295 <= $random(sd);
      n200 <= $random(sd);
      n895 <= $random(sd);
      n012 <= $random(sd);
      n462 <= $random(sd);
      n281 <= $random(sd);
      n323 <= $random(sd);
      n997 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n336 <= $random(sd);
      n878 <= $random(sd);
      n150 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n754 <= $random(sd);
      n084 <= $random(sd);
      n636 <= $random(sd);
      n693 <= $random(sd);
      n488 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n883 <= $random(sd);
      n047 <= $random(sd);
      n964 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n547 = 0, et_n547 = 0;
  integer err_n386 = 0, et_n386 = 0;
  integer err_n424 = 0, et_n424 = 0;
  integer err_n610 = 0, et_n610 = 0;
  integer err_n755 = 0, et_n755 = 0;
  integer err_n156 = 0, et_n156 = 0;
  integer err_n379 = 0, et_n379 = 0;
  integer err_n347 = 0, et_n347 = 0;
  integer err_n826 = 0, et_n826 = 0;
  integer err_n718 = 0, et_n718 = 0;
  integer err_n956 = 0, et_n956 = 0;
  integer err_n598 = 0, et_n598 = 0;
  integer err_n953 = 0, et_n953 = 0;
  integer err_n926 = 0, et_n926 = 0;
  integer err_n639 = 0, et_n639 = 0;
  integer err_n730 = 0, et_n730 = 0;
  integer err_n666 = 0, et_n666 = 0;
  integer err_n387 = 0, et_n387 = 0;
  integer err_n556 = 0, et_n556 = 0;
  integer err_n546 = 0, et_n546 = 0;
  integer err_n285 = 0, et_n285 = 0;
  integer err_n842 = 0, et_n842 = 0;
  integer err_n874 = 0, et_n874 = 0;
  integer err_n028 = 0, et_n028 = 0;
  integer err_n684 = 0, et_n684 = 0;
  integer err_n937 = 0, et_n937 = 0;
  integer err_n442 = 0, et_n442 = 0;
  integer err_n284 = 0, et_n284 = 0;
  integer err_n970 = 0, et_n970 = 0;
  integer err_n048 = 0, et_n048 = 0;
  integer err_n748 = 0, et_n748 = 0;
  integer err_n043 = 0, et_n043 = 0;
  integer err_n362 = 0, et_n362 = 0;
  integer err_n995 = 0, et_n995 = 0;
  integer err_n198 = 0, et_n198 = 0;
  integer err_n388 = 0, et_n388 = 0;
  integer err_n239 = 0, et_n239 = 0;
  integer err_n035 = 0, et_n035 = 0;
  integer err_n585 = 0, et_n585 = 0;
  integer err_n829 = 0, et_n829 = 0;
  integer err_n473 = 0, et_n473 = 0;
  integer err_n862 = 0, et_n862 = 0;
  integer err_n840 = 0, et_n840 = 0;
  integer err_n910 = 0, et_n910 = 0;
  integer err_n397 = 0, et_n397 = 0;
  integer err_n601 = 0, et_n601 = 0;
  integer err_n988 = 0, et_n988 = 0;
  integer err_n545 = 0, et_n545 = 0;
  integer err_n569 = 0, et_n569 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n547_ref !== (n547_ref ^ n547_dut ^ n547_ref)) begin
      if (err_n547 == 0) et_n547 = $time;
      err_n547 = err_n547 + 1;
      bad = 1;
    end
    if (n386_ref !== (n386_ref ^ n386_dut ^ n386_ref)) begin
      if (err_n386 == 0) et_n386 = $time;
      err_n386 = err_n386 + 1;
      bad = 1;
    end
    if (n424_ref !== (n424_ref ^ n424_dut ^ n424_ref)) begin
      if (err_n424 == 0) et_n424 = $time;
      err_n424 = err_n424 + 1;
      bad = 1;
    end
    if (n610_ref !== (n610_ref ^ n610_dut ^ n610_ref)) begin
      if (err_n610 == 0) et_n610 = $time;
      err_n610 = err_n610 + 1;
      bad = 1;
    end
    if (n755_ref !== (n755_ref ^ n755_dut ^ n755_ref)) begin
      if (err_n755 == 0) et_n755 = $time;
      err_n755 = err_n755 + 1;
      bad = 1;
    end
    if (n156_ref !== (n156_ref ^ n156_dut ^ n156_ref)) begin
      if (err_n156 == 0) et_n156 = $time;
      err_n156 = err_n156 + 1;
      bad = 1;
    end
    if (n379_ref !== (n379_ref ^ n379_dut ^ n379_ref)) begin
      if (err_n379 == 0) et_n379 = $time;
      err_n379 = err_n379 + 1;
      bad = 1;
    end
    if (n347_ref !== (n347_ref ^ n347_dut ^ n347_ref)) begin
      if (err_n347 == 0) et_n347 = $time;
      err_n347 = err_n347 + 1;
      bad = 1;
    end
    if (n826_ref !== (n826_ref ^ n826_dut ^ n826_ref)) begin
      if (err_n826 == 0) et_n826 = $time;
      err_n826 = err_n826 + 1;
      bad = 1;
    end
    if (n718_ref !== (n718_ref ^ n718_dut ^ n718_ref)) begin
      if (err_n718 == 0) et_n718 = $time;
      err_n718 = err_n718 + 1;
      bad = 1;
    end
    if (n956_ref !== (n956_ref ^ n956_dut ^ n956_ref)) begin
      if (err_n956 == 0) et_n956 = $time;
      err_n956 = err_n956 + 1;
      bad = 1;
    end
    if (n598_ref !== (n598_ref ^ n598_dut ^ n598_ref)) begin
      if (err_n598 == 0) et_n598 = $time;
      err_n598 = err_n598 + 1;
      bad = 1;
    end
    if (n953_ref !== (n953_ref ^ n953_dut ^ n953_ref)) begin
      if (err_n953 == 0) et_n953 = $time;
      err_n953 = err_n953 + 1;
      bad = 1;
    end
    if (n926_ref !== (n926_ref ^ n926_dut ^ n926_ref)) begin
      if (err_n926 == 0) et_n926 = $time;
      err_n926 = err_n926 + 1;
      bad = 1;
    end
    if (n639_ref !== (n639_ref ^ n639_dut ^ n639_ref)) begin
      if (err_n639 == 0) et_n639 = $time;
      err_n639 = err_n639 + 1;
      bad = 1;
    end
    if (n730_ref !== (n730_ref ^ n730_dut ^ n730_ref)) begin
      if (err_n730 == 0) et_n730 = $time;
      err_n730 = err_n730 + 1;
      bad = 1;
    end
    if (n666_ref !== (n666_ref ^ n666_dut ^ n666_ref)) begin
      if (err_n666 == 0) et_n666 = $time;
      err_n666 = err_n666 + 1;
      bad = 1;
    end
    if (n387_ref !== (n387_ref ^ n387_dut ^ n387_ref)) begin
      if (err_n387 == 0) et_n387 = $time;
      err_n387 = err_n387 + 1;
      bad = 1;
    end
    if (n556_ref !== (n556_ref ^ n556_dut ^ n556_ref)) begin
      if (err_n556 == 0) et_n556 = $time;
      err_n556 = err_n556 + 1;
      bad = 1;
    end
    if (n546_ref !== (n546_ref ^ n546_dut ^ n546_ref)) begin
      if (err_n546 == 0) et_n546 = $time;
      err_n546 = err_n546 + 1;
      bad = 1;
    end
    if (n285_ref !== (n285_ref ^ n285_dut ^ n285_ref)) begin
      if (err_n285 == 0) et_n285 = $time;
      err_n285 = err_n285 + 1;
      bad = 1;
    end
    if (n842_ref !== (n842_ref ^ n842_dut ^ n842_ref)) begin
      if (err_n842 == 0) et_n842 = $time;
      err_n842 = err_n842 + 1;
      bad = 1;
    end
    if (n874_ref !== (n874_ref ^ n874_dut ^ n874_ref)) begin
      if (err_n874 == 0) et_n874 = $time;
      err_n874 = err_n874 + 1;
      bad = 1;
    end
    if (n028_ref !== (n028_ref ^ n028_dut ^ n028_ref)) begin
      if (err_n028 == 0) et_n028 = $time;
      err_n028 = err_n028 + 1;
      bad = 1;
    end
    if (n684_ref !== (n684_ref ^ n684_dut ^ n684_ref)) begin
      if (err_n684 == 0) et_n684 = $time;
      err_n684 = err_n684 + 1;
      bad = 1;
    end
    if (n937_ref !== (n937_ref ^ n937_dut ^ n937_ref)) begin
      if (err_n937 == 0) et_n937 = $time;
      err_n937 = err_n937 + 1;
      bad = 1;
    end
    if (n442_ref !== (n442_ref ^ n442_dut ^ n442_ref)) begin
      if (err_n442 == 0) et_n442 = $time;
      err_n442 = err_n442 + 1;
      bad = 1;
    end
    if (n284_ref !== (n284_ref ^ n284_dut ^ n284_ref)) begin
      if (err_n284 == 0) et_n284 = $time;
      err_n284 = err_n284 + 1;
      bad = 1;
    end
    if (n970_ref !== (n970_ref ^ n970_dut ^ n970_ref)) begin
      if (err_n970 == 0) et_n970 = $time;
      err_n970 = err_n970 + 1;
      bad = 1;
    end
    if (n048_ref !== (n048_ref ^ n048_dut ^ n048_ref)) begin
      if (err_n048 == 0) et_n048 = $time;
      err_n048 = err_n048 + 1;
      bad = 1;
    end
    if (n748_ref !== (n748_ref ^ n748_dut ^ n748_ref)) begin
      if (err_n748 == 0) et_n748 = $time;
      err_n748 = err_n748 + 1;
      bad = 1;
    end
    if (n043_ref !== (n043_ref ^ n043_dut ^ n043_ref)) begin
      if (err_n043 == 0) et_n043 = $time;
      err_n043 = err_n043 + 1;
      bad = 1;
    end
    if (n362_ref !== (n362_ref ^ n362_dut ^ n362_ref)) begin
      if (err_n362 == 0) et_n362 = $time;
      err_n362 = err_n362 + 1;
      bad = 1;
    end
    if (n995_ref !== (n995_ref ^ n995_dut ^ n995_ref)) begin
      if (err_n995 == 0) et_n995 = $time;
      err_n995 = err_n995 + 1;
      bad = 1;
    end
    if (n198_ref !== (n198_ref ^ n198_dut ^ n198_ref)) begin
      if (err_n198 == 0) et_n198 = $time;
      err_n198 = err_n198 + 1;
      bad = 1;
    end
    if (n388_ref !== (n388_ref ^ n388_dut ^ n388_ref)) begin
      if (err_n388 == 0) et_n388 = $time;
      err_n388 = err_n388 + 1;
      bad = 1;
    end
    if (n239_ref !== (n239_ref ^ n239_dut ^ n239_ref)) begin
      if (err_n239 == 0) et_n239 = $time;
      err_n239 = err_n239 + 1;
      bad = 1;
    end
    if (n035_ref !== (n035_ref ^ n035_dut ^ n035_ref)) begin
      if (err_n035 == 0) et_n035 = $time;
      err_n035 = err_n035 + 1;
      bad = 1;
    end
    if (n585_ref !== (n585_ref ^ n585_dut ^ n585_ref)) begin
      if (err_n585 == 0) et_n585 = $time;
      err_n585 = err_n585 + 1;
      bad = 1;
    end
    if (n829_ref !== (n829_ref ^ n829_dut ^ n829_ref)) begin
      if (err_n829 == 0) et_n829 = $time;
      err_n829 = err_n829 + 1;
      bad = 1;
    end
    if (n473_ref !== (n473_ref ^ n473_dut ^ n473_ref)) begin
      if (err_n473 == 0) et_n473 = $time;
      err_n473 = err_n473 + 1;
      bad = 1;
    end
    if (n862_ref !== (n862_ref ^ n862_dut ^ n862_ref)) begin
      if (err_n862 == 0) et_n862 = $time;
      err_n862 = err_n862 + 1;
      bad = 1;
    end
    if (n840_ref !== (n840_ref ^ n840_dut ^ n840_ref)) begin
      if (err_n840 == 0) et_n840 = $time;
      err_n840 = err_n840 + 1;
      bad = 1;
    end
    if (n910_ref !== (n910_ref ^ n910_dut ^ n910_ref)) begin
      if (err_n910 == 0) et_n910 = $time;
      err_n910 = err_n910 + 1;
      bad = 1;
    end
    if (n397_ref !== (n397_ref ^ n397_dut ^ n397_ref)) begin
      if (err_n397 == 0) et_n397 = $time;
      err_n397 = err_n397 + 1;
      bad = 1;
    end
    if (n601_ref !== (n601_ref ^ n601_dut ^ n601_ref)) begin
      if (err_n601 == 0) et_n601 = $time;
      err_n601 = err_n601 + 1;
      bad = 1;
    end
    if (n988_ref !== (n988_ref ^ n988_dut ^ n988_ref)) begin
      if (err_n988 == 0) et_n988 = $time;
      err_n988 = err_n988 + 1;
      bad = 1;
    end
    if (n545_ref !== (n545_ref ^ n545_dut ^ n545_ref)) begin
      if (err_n545 == 0) et_n545 = $time;
      err_n545 = err_n545 + 1;
      bad = 1;
    end
    if (n569_ref !== (n569_ref ^ n569_dut ^ n569_ref)) begin
      if (err_n569 == 0) et_n569 = $time;
      err_n569 = err_n569 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n547) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n547", err_n547, et_n547);
    if (err_n386) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n386", err_n386, et_n386);
    if (err_n424) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n424", err_n424, et_n424);
    if (err_n610) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n610", err_n610, et_n610);
    if (err_n755) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n755", err_n755, et_n755);
    if (err_n156) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n156", err_n156, et_n156);
    if (err_n379) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n379", err_n379, et_n379);
    if (err_n347) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n347", err_n347, et_n347);
    if (err_n826) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n826", err_n826, et_n826);
    if (err_n718) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n718", err_n718, et_n718);
    if (err_n956) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n956", err_n956, et_n956);
    if (err_n598) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n598", err_n598, et_n598);
    if (err_n953) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n953", err_n953, et_n953);
    if (err_n926) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n926", err_n926, et_n926);
    if (err_n639) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n639", err_n639, et_n639);
    if (err_n730) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n730", err_n730, et_n730);
    if (err_n666) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n666", err_n666, et_n666);
    if (err_n387) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n387", err_n387, et_n387);
    if (err_n556) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n556", err_n556, et_n556);
    if (err_n546) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n546", err_n546, et_n546);
    if (err_n285) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n285", err_n285, et_n285);
    if (err_n842) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n842", err_n842, et_n842);
    if (err_n874) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n874", err_n874, et_n874);
    if (err_n028) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n028", err_n028, et_n028);
    if (err_n684) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n684", err_n684, et_n684);
    if (err_n937) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n937", err_n937, et_n937);
    if (err_n442) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n442", err_n442, et_n442);
    if (err_n284) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n284", err_n284, et_n284);
    if (err_n970) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n970", err_n970, et_n970);
    if (err_n048) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n048", err_n048, et_n048);
    if (err_n748) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n748", err_n748, et_n748);
    if (err_n043) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n043", err_n043, et_n043);
    if (err_n362) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n362", err_n362, et_n362);
    if (err_n995) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n995", err_n995, et_n995);
    if (err_n198) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n198", err_n198, et_n198);
    if (err_n388) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n388", err_n388, et_n388);
    if (err_n239) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n239", err_n239, et_n239);
    if (err_n035) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n035", err_n035, et_n035);
    if (err_n585) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n585", err_n585, et_n585);
    if (err_n829) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n829", err_n829, et_n829);
    if (err_n473) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n473", err_n473, et_n473);
    if (err_n862) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n862", err_n862, et_n862);
    if (err_n840) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n840", err_n840, et_n840);
    if (err_n910) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n910", err_n910, et_n910);
    if (err_n397) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n397", err_n397, et_n397);
    if (err_n601) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n601", err_n601, et_n601);
    if (err_n988) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n988", err_n988, et_n988);
    if (err_n545) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n545", err_n545, et_n545);
    if (err_n569) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n569", err_n569, et_n569);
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
