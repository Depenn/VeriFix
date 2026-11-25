`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n602;
  reg n801;
  reg [99:0] n572;
  reg n681;
  reg n159;
  reg [7:0] n411;
  reg n870;
  reg n291;
  reg n581;
  reg [1:0] n556;
  reg n777;
  reg n454;
  reg n002;
  reg n499;
  reg n582;
  reg [15:0] n143;
  reg n723;
  reg n492;
  reg n646;
  reg n570;
  reg n551;
  reg n161;
  reg n085;
  reg [1023:0] n807;
  reg n620;
  reg [63:0] n565;
  reg n213;
  reg n220;
  reg n960;
  reg n344;
  reg n219;
  reg [1:0] n364;
  reg n874;
  reg n138;
  reg [255:0] n432;
  reg n739;
  reg n266;
  reg [2:0] n483;
  reg n624;
  reg n636;
  reg n346;
  reg n789;
  reg n645;
  reg [7:0] n041;
  reg n735;
  reg n128;
  reg n338;
  reg n803;
  reg n553;
  reg n269;
  reg n012;
  reg n701;
  reg [511:0] n952;
  reg [7:0] n741;
  reg n047;
  reg n487;
  wire n542_ref;
  wire n542_dut;
  wire [7:0] n261_ref;
  wire [7:0] n261_dut;
  wire n479_ref;
  wire n479_dut;
  wire n501_ref;
  wire n501_dut;
  wire n533_ref;
  wire n533_dut;
  wire n588_ref;
  wire n588_dut;
  wire n900_ref;
  wire n900_dut;
  wire n592_ref;
  wire n592_dut;
  wire n785_ref;
  wire n785_dut;
  wire n277_ref;
  wire n277_dut;
  wire [3:0] n926_ref;
  wire [3:0] n926_dut;
  wire [99:0] n607_ref;
  wire [99:0] n607_dut;
  wire [31:0] n694_ref;
  wire [31:0] n694_dut;
  wire [7:0] n433_ref;
  wire [7:0] n433_dut;
  wire [3:0] n808_ref;
  wire [3:0] n808_dut;
  wire n545_ref;
  wire n545_dut;
  wire n749_ref;
  wire n749_dut;
  wire n740_ref;
  wire n740_dut;
  wire n988_ref;
  wire n988_dut;
  wire n273_ref;
  wire n273_dut;
  wire n775_ref;
  wire n775_dut;
  wire n521_ref;
  wire n521_dut;
  wire [15:0] n048_ref;
  wire [15:0] n048_dut;
  wire n064_ref;
  wire n064_dut;
  wire n496_ref;
  wire n496_dut;
  wire n604_ref;
  wire n604_dut;
  wire [3:0] n104_ref;
  wire [3:0] n104_dut;
  wire n335_ref;
  wire n335_dut;
  wire n653_ref;
  wire n653_dut;
  wire n425_ref;
  wire n425_dut;
  wire n558_ref;
  wire n558_dut;
  wire [99:0] n300_ref;
  wire [99:0] n300_dut;
  wire [9:0] n135_ref;
  wire [9:0] n135_dut;
  wire n786_ref;
  wire n786_dut;
  wire [4:0] n710_ref;
  wire [4:0] n710_dut;
  wire [63:0] n689_ref;
  wire [63:0] n689_dut;
  wire n461_ref;
  wire n461_dut;
  wire n043_ref;
  wire n043_dut;
  wire n771_ref;
  wire n771_dut;
  wire [99:0] n339_ref;
  wire [99:0] n339_dut;
  wire n818_ref;
  wire n818_dut;
  wire n574_ref;
  wire n574_dut;
  wire [1:0] n297_ref;
  wire [1:0] n297_dut;
  wire n896_ref;
  wire n896_dut;
  wire [1:0] n413_ref;
  wire [1:0] n413_dut;
  wire n564_ref;
  wire n564_dut;
  wire n414_ref;
  wire n414_dut;
  wire n629_ref;
  wire n629_dut;
  wire [511:0] n015_ref;
  wire [511:0] n015_dut;
  wire n563_ref;
  wire n563_dut;

  RefModule good1 (.clk(clk), .n602(n602), .n801(n801), .n572(n572), .n681(n681), .n159(n159), .n411(n411), .n870(n870), .n291(n291), .n581(n581), .n556(n556), .n777(n777), .n454(n454), .n002(n002), .n499(n499), .n582(n582), .n143(n143), .n723(n723), .n492(n492), .n646(n646), .n570(n570), .n551(n551), .n161(n161), .n085(n085), .n807(n807), .n620(n620), .n565(n565), .n213(n213), .n220(n220), .n960(n960), .n344(n344), .n219(n219), .n364(n364), .n874(n874), .n138(n138), .n432(n432), .n739(n739), .n266(n266), .n483(n483), .n624(n624), .n636(n636), .n346(n346), .n789(n789), .n645(n645), .n041(n041), .n735(n735), .n128(n128), .n338(n338), .n803(n803), .n553(n553), .n269(n269), .n012(n012), .n701(n701), .n952(n952), .n741(n741), .n047(n047), .n487(n487), .n542(n542_ref), .n261(n261_ref), .n479(n479_ref), .n501(n501_ref), .n533(n533_ref), .n588(n588_ref), .n900(n900_ref), .n592(n592_ref), .n785(n785_ref), .n277(n277_ref), .n926(n926_ref), .n607(n607_ref), .n694(n694_ref), .n433(n433_ref), .n808(n808_ref), .n545(n545_ref), .n749(n749_ref), .n740(n740_ref), .n988(n988_ref), .n273(n273_ref), .n775(n775_ref), .n521(n521_ref), .n048(n048_ref), .n064(n064_ref), .n496(n496_ref), .n604(n604_ref), .n104(n104_ref), .n335(n335_ref), .n653(n653_ref), .n425(n425_ref), .n558(n558_ref), .n300(n300_ref), .n135(n135_ref), .n786(n786_ref), .n710(n710_ref), .n689(n689_ref), .n461(n461_ref), .n043(n043_ref), .n771(n771_ref), .n339(n339_ref), .n818(n818_ref), .n574(n574_ref), .n297(n297_ref), .n896(n896_ref), .n413(n413_ref), .n564(n564_ref), .n414(n414_ref), .n629(n629_ref), .n015(n015_ref), .n563(n563_ref));
  TopModule top_module1 (.clk(clk), .n602(n602), .n801(n801), .n572(n572), .n681(n681), .n159(n159), .n411(n411), .n870(n870), .n291(n291), .n581(n581), .n556(n556), .n777(n777), .n454(n454), .n002(n002), .n499(n499), .n582(n582), .n143(n143), .n723(n723), .n492(n492), .n646(n646), .n570(n570), .n551(n551), .n161(n161), .n085(n085), .n807(n807), .n620(n620), .n565(n565), .n213(n213), .n220(n220), .n960(n960), .n344(n344), .n219(n219), .n364(n364), .n874(n874), .n138(n138), .n432(n432), .n739(n739), .n266(n266), .n483(n483), .n624(n624), .n636(n636), .n346(n346), .n789(n789), .n645(n645), .n041(n041), .n735(n735), .n128(n128), .n338(n338), .n803(n803), .n553(n553), .n269(n269), .n012(n012), .n701(n701), .n952(n952), .n741(n741), .n047(n047), .n487(n487), .n542(n542_dut), .n261(n261_dut), .n479(n479_dut), .n501(n501_dut), .n533(n533_dut), .n588(n588_dut), .n900(n900_dut), .n592(n592_dut), .n785(n785_dut), .n277(n277_dut), .n926(n926_dut), .n607(n607_dut), .n694(n694_dut), .n433(n433_dut), .n808(n808_dut), .n545(n545_dut), .n749(n749_dut), .n740(n740_dut), .n988(n988_dut), .n273(n273_dut), .n775(n775_dut), .n521(n521_dut), .n048(n048_dut), .n064(n064_dut), .n496(n496_dut), .n604(n604_dut), .n104(n104_dut), .n335(n335_dut), .n653(n653_dut), .n425(n425_dut), .n558(n558_dut), .n300(n300_dut), .n135(n135_dut), .n786(n786_dut), .n710(n710_dut), .n689(n689_dut), .n461(n461_dut), .n043(n043_dut), .n771(n771_dut), .n339(n339_dut), .n818(n818_dut), .n574(n574_dut), .n297(n297_dut), .n896(n896_dut), .n413(n413_dut), .n564(n564_dut), .n414(n414_dut), .n629(n629_dut), .n015(n015_dut), .n563(n563_dut));

  initial begin
    n602 = $random(sd);
    n801 = 1'b1;
    n572 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n681 = 1'b1;
    n159 = $random(sd);
    n411 = $random(sd);
    n870 = $random(sd);
    n291 = 1'b1;
    n581 = 1'b0;
    n556 = $random(sd);
    n777 = $random(sd);
    n454 = $random(sd);
    n002 = $random(sd);
    n499 = $random(sd);
    n582 = $random(sd);
    n143 = $random(sd);
    n723 = $random(sd);
    n492 = 1'b1;
    n646 = $random(sd);
    n570 = $random(sd);
    n551 = $random(sd);
    n161 = $random(sd);
    n085 = $random(sd);
    n807 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n620 = $random(sd);
    n565 = {$random(sd), $random(sd)};
    n213 = $random(sd);
    n220 = $random(sd);
    n960 = 1'b1;
    n344 = 1'b1;
    n219 = $random(sd);
    n364 = $random(sd);
    n874 = 1'b1;
    n138 = $random(sd);
    n432 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n739 = $random(sd);
    n266 = $random(sd);
    n483 = $random(sd);
    n624 = $random(sd);
    n636 = $random(sd);
    n346 = $random(sd);
    n789 = $random(sd);
    n645 = $random(sd);
    n041 = $random(sd);
    n735 = $random(sd);
    n128 = 1'b1;
    n338 = $random(sd);
    n803 = 1'b1;
    n553 = $random(sd);
    n269 = $random(sd);
    n012 = $random(sd);
    n701 = 1'b1;
    n952 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n741 = $random(sd);
    n047 = $random(sd);
    n487 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n602 <= $random(sd);
      n801 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n572 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n681 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n159 <= $random(sd);
      n411 <= $random(sd);
      n870 <= $random(sd);
      n291 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n581 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n556 <= $random(sd);
      n777 <= $random(sd);
      n454 <= $random(sd);
      n002 <= $random(sd);
      n499 <= $random(sd);
      n582 <= $random(sd);
      n143 <= $random(sd);
      n723 <= $random(sd);
      n492 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n646 <= $random(sd);
      n570 <= $random(sd);
      n551 <= $random(sd);
      n161 <= $random(sd);
      n085 <= $random(sd);
      n807 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n620 <= $random(sd);
      n565 <= {$random(sd), $random(sd)};
      n213 <= $random(sd);
      n220 <= $random(sd);
      n960 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n344 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n219 <= $random(sd);
      n364 <= $random(sd);
      n874 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n138 <= $random(sd);
      n432 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n739 <= $random(sd);
      n266 <= $random(sd);
      n483 <= $random(sd);
      n624 <= $random(sd);
      n636 <= $random(sd);
      n346 <= $random(sd);
      n789 <= $random(sd);
      n645 <= $random(sd);
      n041 <= $random(sd);
      n735 <= $random(sd);
      n128 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n338 <= $random(sd);
      n803 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n553 <= $random(sd);
      n269 <= $random(sd);
      n012 <= $random(sd);
      n701 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n952 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n741 <= $random(sd);
      n047 <= $random(sd);
      n487 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n542 = 0, et_n542 = 0;
  integer err_n261 = 0, et_n261 = 0;
  integer err_n479 = 0, et_n479 = 0;
  integer err_n501 = 0, et_n501 = 0;
  integer err_n533 = 0, et_n533 = 0;
  integer err_n588 = 0, et_n588 = 0;
  integer err_n900 = 0, et_n900 = 0;
  integer err_n592 = 0, et_n592 = 0;
  integer err_n785 = 0, et_n785 = 0;
  integer err_n277 = 0, et_n277 = 0;
  integer err_n926 = 0, et_n926 = 0;
  integer err_n607 = 0, et_n607 = 0;
  integer err_n694 = 0, et_n694 = 0;
  integer err_n433 = 0, et_n433 = 0;
  integer err_n808 = 0, et_n808 = 0;
  integer err_n545 = 0, et_n545 = 0;
  integer err_n749 = 0, et_n749 = 0;
  integer err_n740 = 0, et_n740 = 0;
  integer err_n988 = 0, et_n988 = 0;
  integer err_n273 = 0, et_n273 = 0;
  integer err_n775 = 0, et_n775 = 0;
  integer err_n521 = 0, et_n521 = 0;
  integer err_n048 = 0, et_n048 = 0;
  integer err_n064 = 0, et_n064 = 0;
  integer err_n496 = 0, et_n496 = 0;
  integer err_n604 = 0, et_n604 = 0;
  integer err_n104 = 0, et_n104 = 0;
  integer err_n335 = 0, et_n335 = 0;
  integer err_n653 = 0, et_n653 = 0;
  integer err_n425 = 0, et_n425 = 0;
  integer err_n558 = 0, et_n558 = 0;
  integer err_n300 = 0, et_n300 = 0;
  integer err_n135 = 0, et_n135 = 0;
  integer err_n786 = 0, et_n786 = 0;
  integer err_n710 = 0, et_n710 = 0;
  integer err_n689 = 0, et_n689 = 0;
  integer err_n461 = 0, et_n461 = 0;
  integer err_n043 = 0, et_n043 = 0;
  integer err_n771 = 0, et_n771 = 0;
  integer err_n339 = 0, et_n339 = 0;
  integer err_n818 = 0, et_n818 = 0;
  integer err_n574 = 0, et_n574 = 0;
  integer err_n297 = 0, et_n297 = 0;
  integer err_n896 = 0, et_n896 = 0;
  integer err_n413 = 0, et_n413 = 0;
  integer err_n564 = 0, et_n564 = 0;
  integer err_n414 = 0, et_n414 = 0;
  integer err_n629 = 0, et_n629 = 0;
  integer err_n015 = 0, et_n015 = 0;
  integer err_n563 = 0, et_n563 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n542_ref !== (n542_ref ^ n542_dut ^ n542_ref)) begin
      if (err_n542 == 0) et_n542 = $time;
      err_n542 = err_n542 + 1;
      bad = 1;
    end
    if (n261_ref !== (n261_ref ^ n261_dut ^ n261_ref)) begin
      if (err_n261 == 0) et_n261 = $time;
      err_n261 = err_n261 + 1;
      bad = 1;
    end
    if (n479_ref !== (n479_ref ^ n479_dut ^ n479_ref)) begin
      if (err_n479 == 0) et_n479 = $time;
      err_n479 = err_n479 + 1;
      bad = 1;
    end
    if (n501_ref !== (n501_ref ^ n501_dut ^ n501_ref)) begin
      if (err_n501 == 0) et_n501 = $time;
      err_n501 = err_n501 + 1;
      bad = 1;
    end
    if (n533_ref !== (n533_ref ^ n533_dut ^ n533_ref)) begin
      if (err_n533 == 0) et_n533 = $time;
      err_n533 = err_n533 + 1;
      bad = 1;
    end
    if (n588_ref !== (n588_ref ^ n588_dut ^ n588_ref)) begin
      if (err_n588 == 0) et_n588 = $time;
      err_n588 = err_n588 + 1;
      bad = 1;
    end
    if (n900_ref !== (n900_ref ^ n900_dut ^ n900_ref)) begin
      if (err_n900 == 0) et_n900 = $time;
      err_n900 = err_n900 + 1;
      bad = 1;
    end
    if (n592_ref !== (n592_ref ^ n592_dut ^ n592_ref)) begin
      if (err_n592 == 0) et_n592 = $time;
      err_n592 = err_n592 + 1;
      bad = 1;
    end
    if (n785_ref !== (n785_ref ^ n785_dut ^ n785_ref)) begin
      if (err_n785 == 0) et_n785 = $time;
      err_n785 = err_n785 + 1;
      bad = 1;
    end
    if (n277_ref !== (n277_ref ^ n277_dut ^ n277_ref)) begin
      if (err_n277 == 0) et_n277 = $time;
      err_n277 = err_n277 + 1;
      bad = 1;
    end
    if (n926_ref !== (n926_ref ^ n926_dut ^ n926_ref)) begin
      if (err_n926 == 0) et_n926 = $time;
      err_n926 = err_n926 + 1;
      bad = 1;
    end
    if (n607_ref !== (n607_ref ^ n607_dut ^ n607_ref)) begin
      if (err_n607 == 0) et_n607 = $time;
      err_n607 = err_n607 + 1;
      bad = 1;
    end
    if (n694_ref !== (n694_ref ^ n694_dut ^ n694_ref)) begin
      if (err_n694 == 0) et_n694 = $time;
      err_n694 = err_n694 + 1;
      bad = 1;
    end
    if (n433_ref !== (n433_ref ^ n433_dut ^ n433_ref)) begin
      if (err_n433 == 0) et_n433 = $time;
      err_n433 = err_n433 + 1;
      bad = 1;
    end
    if (n808_ref !== (n808_ref ^ n808_dut ^ n808_ref)) begin
      if (err_n808 == 0) et_n808 = $time;
      err_n808 = err_n808 + 1;
      bad = 1;
    end
    if (n545_ref !== (n545_ref ^ n545_dut ^ n545_ref)) begin
      if (err_n545 == 0) et_n545 = $time;
      err_n545 = err_n545 + 1;
      bad = 1;
    end
    if (n749_ref !== (n749_ref ^ n749_dut ^ n749_ref)) begin
      if (err_n749 == 0) et_n749 = $time;
      err_n749 = err_n749 + 1;
      bad = 1;
    end
    if (n740_ref !== (n740_ref ^ n740_dut ^ n740_ref)) begin
      if (err_n740 == 0) et_n740 = $time;
      err_n740 = err_n740 + 1;
      bad = 1;
    end
    if (n988_ref !== (n988_ref ^ n988_dut ^ n988_ref)) begin
      if (err_n988 == 0) et_n988 = $time;
      err_n988 = err_n988 + 1;
      bad = 1;
    end
    if (n273_ref !== (n273_ref ^ n273_dut ^ n273_ref)) begin
      if (err_n273 == 0) et_n273 = $time;
      err_n273 = err_n273 + 1;
      bad = 1;
    end
    if (n775_ref !== (n775_ref ^ n775_dut ^ n775_ref)) begin
      if (err_n775 == 0) et_n775 = $time;
      err_n775 = err_n775 + 1;
      bad = 1;
    end
    if (n521_ref !== (n521_ref ^ n521_dut ^ n521_ref)) begin
      if (err_n521 == 0) et_n521 = $time;
      err_n521 = err_n521 + 1;
      bad = 1;
    end
    if (n048_ref !== (n048_ref ^ n048_dut ^ n048_ref)) begin
      if (err_n048 == 0) et_n048 = $time;
      err_n048 = err_n048 + 1;
      bad = 1;
    end
    if (n064_ref !== (n064_ref ^ n064_dut ^ n064_ref)) begin
      if (err_n064 == 0) et_n064 = $time;
      err_n064 = err_n064 + 1;
      bad = 1;
    end
    if (n496_ref !== (n496_ref ^ n496_dut ^ n496_ref)) begin
      if (err_n496 == 0) et_n496 = $time;
      err_n496 = err_n496 + 1;
      bad = 1;
    end
    if (n604_ref !== (n604_ref ^ n604_dut ^ n604_ref)) begin
      if (err_n604 == 0) et_n604 = $time;
      err_n604 = err_n604 + 1;
      bad = 1;
    end
    if (n104_ref !== (n104_ref ^ n104_dut ^ n104_ref)) begin
      if (err_n104 == 0) et_n104 = $time;
      err_n104 = err_n104 + 1;
      bad = 1;
    end
    if (n335_ref !== (n335_ref ^ n335_dut ^ n335_ref)) begin
      if (err_n335 == 0) et_n335 = $time;
      err_n335 = err_n335 + 1;
      bad = 1;
    end
    if (n653_ref !== (n653_ref ^ n653_dut ^ n653_ref)) begin
      if (err_n653 == 0) et_n653 = $time;
      err_n653 = err_n653 + 1;
      bad = 1;
    end
    if (n425_ref !== (n425_ref ^ n425_dut ^ n425_ref)) begin
      if (err_n425 == 0) et_n425 = $time;
      err_n425 = err_n425 + 1;
      bad = 1;
    end
    if (n558_ref !== (n558_ref ^ n558_dut ^ n558_ref)) begin
      if (err_n558 == 0) et_n558 = $time;
      err_n558 = err_n558 + 1;
      bad = 1;
    end
    if (n300_ref !== (n300_ref ^ n300_dut ^ n300_ref)) begin
      if (err_n300 == 0) et_n300 = $time;
      err_n300 = err_n300 + 1;
      bad = 1;
    end
    if (n135_ref !== (n135_ref ^ n135_dut ^ n135_ref)) begin
      if (err_n135 == 0) et_n135 = $time;
      err_n135 = err_n135 + 1;
      bad = 1;
    end
    if (n786_ref !== (n786_ref ^ n786_dut ^ n786_ref)) begin
      if (err_n786 == 0) et_n786 = $time;
      err_n786 = err_n786 + 1;
      bad = 1;
    end
    if (n710_ref !== (n710_ref ^ n710_dut ^ n710_ref)) begin
      if (err_n710 == 0) et_n710 = $time;
      err_n710 = err_n710 + 1;
      bad = 1;
    end
    if (n689_ref !== (n689_ref ^ n689_dut ^ n689_ref)) begin
      if (err_n689 == 0) et_n689 = $time;
      err_n689 = err_n689 + 1;
      bad = 1;
    end
    if (n461_ref !== (n461_ref ^ n461_dut ^ n461_ref)) begin
      if (err_n461 == 0) et_n461 = $time;
      err_n461 = err_n461 + 1;
      bad = 1;
    end
    if (n043_ref !== (n043_ref ^ n043_dut ^ n043_ref)) begin
      if (err_n043 == 0) et_n043 = $time;
      err_n043 = err_n043 + 1;
      bad = 1;
    end
    if (n771_ref !== (n771_ref ^ n771_dut ^ n771_ref)) begin
      if (err_n771 == 0) et_n771 = $time;
      err_n771 = err_n771 + 1;
      bad = 1;
    end
    if (n339_ref !== (n339_ref ^ n339_dut ^ n339_ref)) begin
      if (err_n339 == 0) et_n339 = $time;
      err_n339 = err_n339 + 1;
      bad = 1;
    end
    if (n818_ref !== (n818_ref ^ n818_dut ^ n818_ref)) begin
      if (err_n818 == 0) et_n818 = $time;
      err_n818 = err_n818 + 1;
      bad = 1;
    end
    if (n574_ref !== (n574_ref ^ n574_dut ^ n574_ref)) begin
      if (err_n574 == 0) et_n574 = $time;
      err_n574 = err_n574 + 1;
      bad = 1;
    end
    if (n297_ref !== (n297_ref ^ n297_dut ^ n297_ref)) begin
      if (err_n297 == 0) et_n297 = $time;
      err_n297 = err_n297 + 1;
      bad = 1;
    end
    if (n896_ref !== (n896_ref ^ n896_dut ^ n896_ref)) begin
      if (err_n896 == 0) et_n896 = $time;
      err_n896 = err_n896 + 1;
      bad = 1;
    end
    if (n413_ref !== (n413_ref ^ n413_dut ^ n413_ref)) begin
      if (err_n413 == 0) et_n413 = $time;
      err_n413 = err_n413 + 1;
      bad = 1;
    end
    if (n564_ref !== (n564_ref ^ n564_dut ^ n564_ref)) begin
      if (err_n564 == 0) et_n564 = $time;
      err_n564 = err_n564 + 1;
      bad = 1;
    end
    if (n414_ref !== (n414_ref ^ n414_dut ^ n414_ref)) begin
      if (err_n414 == 0) et_n414 = $time;
      err_n414 = err_n414 + 1;
      bad = 1;
    end
    if (n629_ref !== (n629_ref ^ n629_dut ^ n629_ref)) begin
      if (err_n629 == 0) et_n629 = $time;
      err_n629 = err_n629 + 1;
      bad = 1;
    end
    if (n015_ref !== (n015_ref ^ n015_dut ^ n015_ref)) begin
      if (err_n015 == 0) et_n015 = $time;
      err_n015 = err_n015 + 1;
      bad = 1;
    end
    if (n563_ref !== (n563_ref ^ n563_dut ^ n563_ref)) begin
      if (err_n563 == 0) et_n563 = $time;
      err_n563 = err_n563 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n542) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n542", err_n542, et_n542);
    if (err_n261) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n261", err_n261, et_n261);
    if (err_n479) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n479", err_n479, et_n479);
    if (err_n501) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n501", err_n501, et_n501);
    if (err_n533) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n533", err_n533, et_n533);
    if (err_n588) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n588", err_n588, et_n588);
    if (err_n900) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n900", err_n900, et_n900);
    if (err_n592) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n592", err_n592, et_n592);
    if (err_n785) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n785", err_n785, et_n785);
    if (err_n277) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n277", err_n277, et_n277);
    if (err_n926) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n926", err_n926, et_n926);
    if (err_n607) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n607", err_n607, et_n607);
    if (err_n694) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n694", err_n694, et_n694);
    if (err_n433) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n433", err_n433, et_n433);
    if (err_n808) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n808", err_n808, et_n808);
    if (err_n545) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n545", err_n545, et_n545);
    if (err_n749) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n749", err_n749, et_n749);
    if (err_n740) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n740", err_n740, et_n740);
    if (err_n988) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n988", err_n988, et_n988);
    if (err_n273) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n273", err_n273, et_n273);
    if (err_n775) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n775", err_n775, et_n775);
    if (err_n521) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n521", err_n521, et_n521);
    if (err_n048) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n048", err_n048, et_n048);
    if (err_n064) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n064", err_n064, et_n064);
    if (err_n496) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n496", err_n496, et_n496);
    if (err_n604) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n604", err_n604, et_n604);
    if (err_n104) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n104", err_n104, et_n104);
    if (err_n335) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n335", err_n335, et_n335);
    if (err_n653) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n653", err_n653, et_n653);
    if (err_n425) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n425", err_n425, et_n425);
    if (err_n558) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n558", err_n558, et_n558);
    if (err_n300) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n300", err_n300, et_n300);
    if (err_n135) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n135", err_n135, et_n135);
    if (err_n786) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n786", err_n786, et_n786);
    if (err_n710) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n710", err_n710, et_n710);
    if (err_n689) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n689", err_n689, et_n689);
    if (err_n461) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n461", err_n461, et_n461);
    if (err_n043) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n043", err_n043, et_n043);
    if (err_n771) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n771", err_n771, et_n771);
    if (err_n339) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n339", err_n339, et_n339);
    if (err_n818) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n818", err_n818, et_n818);
    if (err_n574) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n574", err_n574, et_n574);
    if (err_n297) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n297", err_n297, et_n297);
    if (err_n896) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n896", err_n896, et_n896);
    if (err_n413) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n413", err_n413, et_n413);
    if (err_n564) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n564", err_n564, et_n564);
    if (err_n414) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n414", err_n414, et_n414);
    if (err_n629) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n629", err_n629, et_n629);
    if (err_n015) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n015", err_n015, et_n015);
    if (err_n563) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n563", err_n563, et_n563);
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
