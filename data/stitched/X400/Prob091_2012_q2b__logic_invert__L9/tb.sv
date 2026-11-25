`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [7:0] n382;
  reg [2:0] n039;
  reg n997;
  reg n132;
  reg [99:0] n794;
  reg n861;
  reg n116;
  reg [7:0] n580;
  reg [5:0] n699;
  reg n514;
  reg [15:0] n432;
  reg n461;
  reg n073;
  reg [511:0] n442;
  reg n905;
  reg n912;
  reg [7:0] n235;
  reg n668;
  reg n898;
  reg [3:0] n957;
  reg n788;
  reg n893;
  reg [9:0] n583;
  reg [3:0] n848;
  reg n792;
  reg n136;
  reg n868;
  reg n261;
  reg n821;
  reg n464;
  reg n204;
  reg n162;
  reg n700;
  reg [7:0] n021;
  reg n773;
  reg n400;
  reg n180;
  reg [5:0] n484;
  reg n654;
  reg [7:0] n334;
  reg [3:0] n655;
  reg [1:0] n243;
  reg n332;
  reg [3:0] n510;
  reg n522;
  wire n987_ref;
  wire n987_dut;
  wire [7:0] n364_ref;
  wire [7:0] n364_dut;
  wire [4:0] n964_ref;
  wire [4:0] n964_dut;
  wire n005_ref;
  wire n005_dut;
  wire [7:0] n258_ref;
  wire [7:0] n258_dut;
  wire n230_ref;
  wire n230_dut;
  wire n051_ref;
  wire n051_dut;
  wire n175_ref;
  wire n175_dut;
  wire [3:0] n720_ref;
  wire [3:0] n720_dut;
  wire n462_ref;
  wire n462_dut;
  wire n371_ref;
  wire n371_dut;
  wire n441_ref;
  wire n441_dut;
  wire n543_ref;
  wire n543_dut;
  wire n907_ref;
  wire n907_dut;
  wire [7:0] n625_ref;
  wire [7:0] n625_dut;
  wire n990_ref;
  wire n990_dut;
  wire n291_ref;
  wire n291_dut;
  wire n262_ref;
  wire n262_dut;
  wire [511:0] n581_ref;
  wire [511:0] n581_dut;
  wire [3:0] n891_ref;
  wire [3:0] n891_dut;
  wire n128_ref;
  wire n128_dut;
  wire n327_ref;
  wire n327_dut;
  wire [99:0] n114_ref;
  wire [99:0] n114_dut;
  wire [1:0] n009_ref;
  wire [1:0] n009_dut;
  wire [15:0] n807_ref;
  wire [15:0] n807_dut;
  wire n203_ref;
  wire n203_dut;
  wire n693_ref;
  wire n693_dut;
  wire n046_ref;
  wire n046_dut;
  wire n612_ref;
  wire n612_dut;
  wire n626_ref;
  wire n626_dut;
  wire [3:0] n477_ref;
  wire [3:0] n477_dut;
  wire n585_ref;
  wire n585_dut;
  wire n736_ref;
  wire n736_dut;
  wire n941_ref;
  wire n941_dut;
  wire n639_ref;
  wire n639_dut;
  wire n072_ref;
  wire n072_dut;
  wire [3:0] n933_ref;
  wire [3:0] n933_dut;
  wire n942_ref;
  wire n942_dut;
  wire [99:0] n921_ref;
  wire [99:0] n921_dut;
  wire n539_ref;
  wire n539_dut;
  wire [99:0] n134_ref;
  wire [99:0] n134_dut;
  wire n263_ref;
  wire n263_dut;
  wire n746_ref;
  wire n746_dut;
  wire n266_ref;
  wire n266_dut;
  wire [7:0] n333_ref;
  wire [7:0] n333_dut;
  wire [7:0] n207_ref;
  wire [7:0] n207_dut;
  wire [31:0] n876_ref;
  wire [31:0] n876_dut;
  wire n735_ref;
  wire n735_dut;
  wire n662_ref;
  wire n662_dut;
  wire [99:0] n867_ref;
  wire [99:0] n867_dut;
  wire n254_ref;
  wire n254_dut;
  wire [3:0] n681_ref;
  wire [3:0] n681_dut;
  wire n058_ref;
  wire n058_dut;
  wire n097_ref;
  wire n097_dut;
  wire [3:0] n836_ref;
  wire [3:0] n836_dut;
  wire n044_ref;
  wire n044_dut;
  wire n188_ref;
  wire n188_dut;
  wire [3:0] n392_ref;
  wire [3:0] n392_dut;

  RefModule good1 (.clk(clk), .n382(n382), .n039(n039), .n997(n997), .n132(n132), .n794(n794), .n861(n861), .n116(n116), .n580(n580), .n699(n699), .n514(n514), .n432(n432), .n461(n461), .n073(n073), .n442(n442), .n905(n905), .n912(n912), .n235(n235), .n668(n668), .n898(n898), .n957(n957), .n788(n788), .n893(n893), .n583(n583), .n848(n848), .n792(n792), .n136(n136), .n868(n868), .n261(n261), .n821(n821), .n464(n464), .n204(n204), .n162(n162), .n700(n700), .n021(n021), .n773(n773), .n400(n400), .n180(n180), .n484(n484), .n654(n654), .n334(n334), .n655(n655), .n243(n243), .n332(n332), .n510(n510), .n522(n522), .n987(n987_ref), .n364(n364_ref), .n964(n964_ref), .n005(n005_ref), .n258(n258_ref), .n230(n230_ref), .n051(n051_ref), .n175(n175_ref), .n720(n720_ref), .n462(n462_ref), .n371(n371_ref), .n441(n441_ref), .n543(n543_ref), .n907(n907_ref), .n625(n625_ref), .n990(n990_ref), .n291(n291_ref), .n262(n262_ref), .n581(n581_ref), .n891(n891_ref), .n128(n128_ref), .n327(n327_ref), .n114(n114_ref), .n009(n009_ref), .n807(n807_ref), .n203(n203_ref), .n693(n693_ref), .n046(n046_ref), .n612(n612_ref), .n626(n626_ref), .n477(n477_ref), .n585(n585_ref), .n736(n736_ref), .n941(n941_ref), .n639(n639_ref), .n072(n072_ref), .n933(n933_ref), .n942(n942_ref), .n921(n921_ref), .n539(n539_ref), .n134(n134_ref), .n263(n263_ref), .n746(n746_ref), .n266(n266_ref), .n333(n333_ref), .n207(n207_ref), .n876(n876_ref), .n735(n735_ref), .n662(n662_ref), .n867(n867_ref), .n254(n254_ref), .n681(n681_ref), .n058(n058_ref), .n097(n097_ref), .n836(n836_ref), .n044(n044_ref), .n188(n188_ref), .n392(n392_ref));
  TopModule top_module1 (.clk(clk), .n382(n382), .n039(n039), .n997(n997), .n132(n132), .n794(n794), .n861(n861), .n116(n116), .n580(n580), .n699(n699), .n514(n514), .n432(n432), .n461(n461), .n073(n073), .n442(n442), .n905(n905), .n912(n912), .n235(n235), .n668(n668), .n898(n898), .n957(n957), .n788(n788), .n893(n893), .n583(n583), .n848(n848), .n792(n792), .n136(n136), .n868(n868), .n261(n261), .n821(n821), .n464(n464), .n204(n204), .n162(n162), .n700(n700), .n021(n021), .n773(n773), .n400(n400), .n180(n180), .n484(n484), .n654(n654), .n334(n334), .n655(n655), .n243(n243), .n332(n332), .n510(n510), .n522(n522), .n987(n987_dut), .n364(n364_dut), .n964(n964_dut), .n005(n005_dut), .n258(n258_dut), .n230(n230_dut), .n051(n051_dut), .n175(n175_dut), .n720(n720_dut), .n462(n462_dut), .n371(n371_dut), .n441(n441_dut), .n543(n543_dut), .n907(n907_dut), .n625(n625_dut), .n990(n990_dut), .n291(n291_dut), .n262(n262_dut), .n581(n581_dut), .n891(n891_dut), .n128(n128_dut), .n327(n327_dut), .n114(n114_dut), .n009(n009_dut), .n807(n807_dut), .n203(n203_dut), .n693(n693_dut), .n046(n046_dut), .n612(n612_dut), .n626(n626_dut), .n477(n477_dut), .n585(n585_dut), .n736(n736_dut), .n941(n941_dut), .n639(n639_dut), .n072(n072_dut), .n933(n933_dut), .n942(n942_dut), .n921(n921_dut), .n539(n539_dut), .n134(n134_dut), .n263(n263_dut), .n746(n746_dut), .n266(n266_dut), .n333(n333_dut), .n207(n207_dut), .n876(n876_dut), .n735(n735_dut), .n662(n662_dut), .n867(n867_dut), .n254(n254_dut), .n681(n681_dut), .n058(n058_dut), .n097(n097_dut), .n836(n836_dut), .n044(n044_dut), .n188(n188_dut), .n392(n392_dut));

  initial begin
    n382 = $random(sd);
    n039 = $random(sd);
    n997 = $random(sd);
    n132 = $random(sd);
    n794 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n861 = 1'b1;
    n116 = 1'b1;
    n580 = $random(sd);
    n699 = $random(sd);
    n514 = $random(sd);
    n432 = $random(sd);
    n461 = $random(sd);
    n073 = 1'b1;
    n442 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n905 = $random(sd);
    n912 = $random(sd);
    n235 = $random(sd);
    n668 = 1'b1;
    n898 = 1'b1;
    n957 = $random(sd);
    n788 = 1'b1;
    n893 = $random(sd);
    n583 = $random(sd);
    n848 = $random(sd);
    n792 = 1'b1;
    n136 = $random(sd);
    n868 = 1'b1;
    n261 = 1'b0;
    n821 = $random(sd);
    n464 = $random(sd);
    n204 = $random(sd);
    n162 = $random(sd);
    n700 = $random(sd);
    n021 = $random(sd);
    n773 = $random(sd);
    n400 = $random(sd);
    n180 = $random(sd);
    n484 = $random(sd);
    n654 = $random(sd);
    n334 = $random(sd);
    n655 = $random(sd);
    n243 = $random(sd);
    n332 = $random(sd);
    n510 = $random(sd);
    n522 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n382 <= $random(sd);
      n039 <= $random(sd);
      n997 <= $random(sd);
      n132 <= $random(sd);
      n794 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n861 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n116 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n580 <= $random(sd);
      n699 <= $random(sd);
      n514 <= $random(sd);
      n432 <= $random(sd);
      n461 <= $random(sd);
      n073 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n442 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n905 <= $random(sd);
      n912 <= $random(sd);
      n235 <= $random(sd);
      n668 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n898 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n957 <= $random(sd);
      n788 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n893 <= $random(sd);
      n583 <= $random(sd);
      n848 <= $random(sd);
      n792 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n136 <= $random(sd);
      n868 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n261 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n821 <= $random(sd);
      n464 <= $random(sd);
      n204 <= $random(sd);
      n162 <= $random(sd);
      n700 <= $random(sd);
      n021 <= $random(sd);
      n773 <= $random(sd);
      n400 <= $random(sd);
      n180 <= $random(sd);
      n484 <= $random(sd);
      n654 <= $random(sd);
      n334 <= $random(sd);
      n655 <= $random(sd);
      n243 <= $random(sd);
      n332 <= $random(sd);
      n510 <= $random(sd);
      n522 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n987 = 0, et_n987 = 0;
  integer err_n364 = 0, et_n364 = 0;
  integer err_n964 = 0, et_n964 = 0;
  integer err_n005 = 0, et_n005 = 0;
  integer err_n258 = 0, et_n258 = 0;
  integer err_n230 = 0, et_n230 = 0;
  integer err_n051 = 0, et_n051 = 0;
  integer err_n175 = 0, et_n175 = 0;
  integer err_n720 = 0, et_n720 = 0;
  integer err_n462 = 0, et_n462 = 0;
  integer err_n371 = 0, et_n371 = 0;
  integer err_n441 = 0, et_n441 = 0;
  integer err_n543 = 0, et_n543 = 0;
  integer err_n907 = 0, et_n907 = 0;
  integer err_n625 = 0, et_n625 = 0;
  integer err_n990 = 0, et_n990 = 0;
  integer err_n291 = 0, et_n291 = 0;
  integer err_n262 = 0, et_n262 = 0;
  integer err_n581 = 0, et_n581 = 0;
  integer err_n891 = 0, et_n891 = 0;
  integer err_n128 = 0, et_n128 = 0;
  integer err_n327 = 0, et_n327 = 0;
  integer err_n114 = 0, et_n114 = 0;
  integer err_n009 = 0, et_n009 = 0;
  integer err_n807 = 0, et_n807 = 0;
  integer err_n203 = 0, et_n203 = 0;
  integer err_n693 = 0, et_n693 = 0;
  integer err_n046 = 0, et_n046 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n626 = 0, et_n626 = 0;
  integer err_n477 = 0, et_n477 = 0;
  integer err_n585 = 0, et_n585 = 0;
  integer err_n736 = 0, et_n736 = 0;
  integer err_n941 = 0, et_n941 = 0;
  integer err_n639 = 0, et_n639 = 0;
  integer err_n072 = 0, et_n072 = 0;
  integer err_n933 = 0, et_n933 = 0;
  integer err_n942 = 0, et_n942 = 0;
  integer err_n921 = 0, et_n921 = 0;
  integer err_n539 = 0, et_n539 = 0;
  integer err_n134 = 0, et_n134 = 0;
  integer err_n263 = 0, et_n263 = 0;
  integer err_n746 = 0, et_n746 = 0;
  integer err_n266 = 0, et_n266 = 0;
  integer err_n333 = 0, et_n333 = 0;
  integer err_n207 = 0, et_n207 = 0;
  integer err_n876 = 0, et_n876 = 0;
  integer err_n735 = 0, et_n735 = 0;
  integer err_n662 = 0, et_n662 = 0;
  integer err_n867 = 0, et_n867 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n681 = 0, et_n681 = 0;
  integer err_n058 = 0, et_n058 = 0;
  integer err_n097 = 0, et_n097 = 0;
  integer err_n836 = 0, et_n836 = 0;
  integer err_n044 = 0, et_n044 = 0;
  integer err_n188 = 0, et_n188 = 0;
  integer err_n392 = 0, et_n392 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n987_ref !== (n987_ref ^ n987_dut ^ n987_ref)) begin
      if (err_n987 == 0) et_n987 = $time;
      err_n987 = err_n987 + 1;
      bad = 1;
    end
    if (n364_ref !== (n364_ref ^ n364_dut ^ n364_ref)) begin
      if (err_n364 == 0) et_n364 = $time;
      err_n364 = err_n364 + 1;
      bad = 1;
    end
    if (n964_ref !== (n964_ref ^ n964_dut ^ n964_ref)) begin
      if (err_n964 == 0) et_n964 = $time;
      err_n964 = err_n964 + 1;
      bad = 1;
    end
    if (n005_ref !== (n005_ref ^ n005_dut ^ n005_ref)) begin
      if (err_n005 == 0) et_n005 = $time;
      err_n005 = err_n005 + 1;
      bad = 1;
    end
    if (n258_ref !== (n258_ref ^ n258_dut ^ n258_ref)) begin
      if (err_n258 == 0) et_n258 = $time;
      err_n258 = err_n258 + 1;
      bad = 1;
    end
    if (n230_ref !== (n230_ref ^ n230_dut ^ n230_ref)) begin
      if (err_n230 == 0) et_n230 = $time;
      err_n230 = err_n230 + 1;
      bad = 1;
    end
    if (n051_ref !== (n051_ref ^ n051_dut ^ n051_ref)) begin
      if (err_n051 == 0) et_n051 = $time;
      err_n051 = err_n051 + 1;
      bad = 1;
    end
    if (n175_ref !== (n175_ref ^ n175_dut ^ n175_ref)) begin
      if (err_n175 == 0) et_n175 = $time;
      err_n175 = err_n175 + 1;
      bad = 1;
    end
    if (n720_ref !== (n720_ref ^ n720_dut ^ n720_ref)) begin
      if (err_n720 == 0) et_n720 = $time;
      err_n720 = err_n720 + 1;
      bad = 1;
    end
    if (n462_ref !== (n462_ref ^ n462_dut ^ n462_ref)) begin
      if (err_n462 == 0) et_n462 = $time;
      err_n462 = err_n462 + 1;
      bad = 1;
    end
    if (n371_ref !== (n371_ref ^ n371_dut ^ n371_ref)) begin
      if (err_n371 == 0) et_n371 = $time;
      err_n371 = err_n371 + 1;
      bad = 1;
    end
    if (n441_ref !== (n441_ref ^ n441_dut ^ n441_ref)) begin
      if (err_n441 == 0) et_n441 = $time;
      err_n441 = err_n441 + 1;
      bad = 1;
    end
    if (n543_ref !== (n543_ref ^ n543_dut ^ n543_ref)) begin
      if (err_n543 == 0) et_n543 = $time;
      err_n543 = err_n543 + 1;
      bad = 1;
    end
    if (n907_ref !== (n907_ref ^ n907_dut ^ n907_ref)) begin
      if (err_n907 == 0) et_n907 = $time;
      err_n907 = err_n907 + 1;
      bad = 1;
    end
    if (n625_ref !== (n625_ref ^ n625_dut ^ n625_ref)) begin
      if (err_n625 == 0) et_n625 = $time;
      err_n625 = err_n625 + 1;
      bad = 1;
    end
    if (n990_ref !== (n990_ref ^ n990_dut ^ n990_ref)) begin
      if (err_n990 == 0) et_n990 = $time;
      err_n990 = err_n990 + 1;
      bad = 1;
    end
    if (n291_ref !== (n291_ref ^ n291_dut ^ n291_ref)) begin
      if (err_n291 == 0) et_n291 = $time;
      err_n291 = err_n291 + 1;
      bad = 1;
    end
    if (n262_ref !== (n262_ref ^ n262_dut ^ n262_ref)) begin
      if (err_n262 == 0) et_n262 = $time;
      err_n262 = err_n262 + 1;
      bad = 1;
    end
    if (n581_ref !== (n581_ref ^ n581_dut ^ n581_ref)) begin
      if (err_n581 == 0) et_n581 = $time;
      err_n581 = err_n581 + 1;
      bad = 1;
    end
    if (n891_ref !== (n891_ref ^ n891_dut ^ n891_ref)) begin
      if (err_n891 == 0) et_n891 = $time;
      err_n891 = err_n891 + 1;
      bad = 1;
    end
    if (n128_ref !== (n128_ref ^ n128_dut ^ n128_ref)) begin
      if (err_n128 == 0) et_n128 = $time;
      err_n128 = err_n128 + 1;
      bad = 1;
    end
    if (n327_ref !== (n327_ref ^ n327_dut ^ n327_ref)) begin
      if (err_n327 == 0) et_n327 = $time;
      err_n327 = err_n327 + 1;
      bad = 1;
    end
    if (n114_ref !== (n114_ref ^ n114_dut ^ n114_ref)) begin
      if (err_n114 == 0) et_n114 = $time;
      err_n114 = err_n114 + 1;
      bad = 1;
    end
    if (n009_ref !== (n009_ref ^ n009_dut ^ n009_ref)) begin
      if (err_n009 == 0) et_n009 = $time;
      err_n009 = err_n009 + 1;
      bad = 1;
    end
    if (n807_ref !== (n807_ref ^ n807_dut ^ n807_ref)) begin
      if (err_n807 == 0) et_n807 = $time;
      err_n807 = err_n807 + 1;
      bad = 1;
    end
    if (n203_ref !== (n203_ref ^ n203_dut ^ n203_ref)) begin
      if (err_n203 == 0) et_n203 = $time;
      err_n203 = err_n203 + 1;
      bad = 1;
    end
    if (n693_ref !== (n693_ref ^ n693_dut ^ n693_ref)) begin
      if (err_n693 == 0) et_n693 = $time;
      err_n693 = err_n693 + 1;
      bad = 1;
    end
    if (n046_ref !== (n046_ref ^ n046_dut ^ n046_ref)) begin
      if (err_n046 == 0) et_n046 = $time;
      err_n046 = err_n046 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n626_ref !== (n626_ref ^ n626_dut ^ n626_ref)) begin
      if (err_n626 == 0) et_n626 = $time;
      err_n626 = err_n626 + 1;
      bad = 1;
    end
    if (n477_ref !== (n477_ref ^ n477_dut ^ n477_ref)) begin
      if (err_n477 == 0) et_n477 = $time;
      err_n477 = err_n477 + 1;
      bad = 1;
    end
    if (n585_ref !== (n585_ref ^ n585_dut ^ n585_ref)) begin
      if (err_n585 == 0) et_n585 = $time;
      err_n585 = err_n585 + 1;
      bad = 1;
    end
    if (n736_ref !== (n736_ref ^ n736_dut ^ n736_ref)) begin
      if (err_n736 == 0) et_n736 = $time;
      err_n736 = err_n736 + 1;
      bad = 1;
    end
    if (n941_ref !== (n941_ref ^ n941_dut ^ n941_ref)) begin
      if (err_n941 == 0) et_n941 = $time;
      err_n941 = err_n941 + 1;
      bad = 1;
    end
    if (n639_ref !== (n639_ref ^ n639_dut ^ n639_ref)) begin
      if (err_n639 == 0) et_n639 = $time;
      err_n639 = err_n639 + 1;
      bad = 1;
    end
    if (n072_ref !== (n072_ref ^ n072_dut ^ n072_ref)) begin
      if (err_n072 == 0) et_n072 = $time;
      err_n072 = err_n072 + 1;
      bad = 1;
    end
    if (n933_ref !== (n933_ref ^ n933_dut ^ n933_ref)) begin
      if (err_n933 == 0) et_n933 = $time;
      err_n933 = err_n933 + 1;
      bad = 1;
    end
    if (n942_ref !== (n942_ref ^ n942_dut ^ n942_ref)) begin
      if (err_n942 == 0) et_n942 = $time;
      err_n942 = err_n942 + 1;
      bad = 1;
    end
    if (n921_ref !== (n921_ref ^ n921_dut ^ n921_ref)) begin
      if (err_n921 == 0) et_n921 = $time;
      err_n921 = err_n921 + 1;
      bad = 1;
    end
    if (n539_ref !== (n539_ref ^ n539_dut ^ n539_ref)) begin
      if (err_n539 == 0) et_n539 = $time;
      err_n539 = err_n539 + 1;
      bad = 1;
    end
    if (n134_ref !== (n134_ref ^ n134_dut ^ n134_ref)) begin
      if (err_n134 == 0) et_n134 = $time;
      err_n134 = err_n134 + 1;
      bad = 1;
    end
    if (n263_ref !== (n263_ref ^ n263_dut ^ n263_ref)) begin
      if (err_n263 == 0) et_n263 = $time;
      err_n263 = err_n263 + 1;
      bad = 1;
    end
    if (n746_ref !== (n746_ref ^ n746_dut ^ n746_ref)) begin
      if (err_n746 == 0) et_n746 = $time;
      err_n746 = err_n746 + 1;
      bad = 1;
    end
    if (n266_ref !== (n266_ref ^ n266_dut ^ n266_ref)) begin
      if (err_n266 == 0) et_n266 = $time;
      err_n266 = err_n266 + 1;
      bad = 1;
    end
    if (n333_ref !== (n333_ref ^ n333_dut ^ n333_ref)) begin
      if (err_n333 == 0) et_n333 = $time;
      err_n333 = err_n333 + 1;
      bad = 1;
    end
    if (n207_ref !== (n207_ref ^ n207_dut ^ n207_ref)) begin
      if (err_n207 == 0) et_n207 = $time;
      err_n207 = err_n207 + 1;
      bad = 1;
    end
    if (n876_ref !== (n876_ref ^ n876_dut ^ n876_ref)) begin
      if (err_n876 == 0) et_n876 = $time;
      err_n876 = err_n876 + 1;
      bad = 1;
    end
    if (n735_ref !== (n735_ref ^ n735_dut ^ n735_ref)) begin
      if (err_n735 == 0) et_n735 = $time;
      err_n735 = err_n735 + 1;
      bad = 1;
    end
    if (n662_ref !== (n662_ref ^ n662_dut ^ n662_ref)) begin
      if (err_n662 == 0) et_n662 = $time;
      err_n662 = err_n662 + 1;
      bad = 1;
    end
    if (n867_ref !== (n867_ref ^ n867_dut ^ n867_ref)) begin
      if (err_n867 == 0) et_n867 = $time;
      err_n867 = err_n867 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n681_ref !== (n681_ref ^ n681_dut ^ n681_ref)) begin
      if (err_n681 == 0) et_n681 = $time;
      err_n681 = err_n681 + 1;
      bad = 1;
    end
    if (n058_ref !== (n058_ref ^ n058_dut ^ n058_ref)) begin
      if (err_n058 == 0) et_n058 = $time;
      err_n058 = err_n058 + 1;
      bad = 1;
    end
    if (n097_ref !== (n097_ref ^ n097_dut ^ n097_ref)) begin
      if (err_n097 == 0) et_n097 = $time;
      err_n097 = err_n097 + 1;
      bad = 1;
    end
    if (n836_ref !== (n836_ref ^ n836_dut ^ n836_ref)) begin
      if (err_n836 == 0) et_n836 = $time;
      err_n836 = err_n836 + 1;
      bad = 1;
    end
    if (n044_ref !== (n044_ref ^ n044_dut ^ n044_ref)) begin
      if (err_n044 == 0) et_n044 = $time;
      err_n044 = err_n044 + 1;
      bad = 1;
    end
    if (n188_ref !== (n188_ref ^ n188_dut ^ n188_ref)) begin
      if (err_n188 == 0) et_n188 = $time;
      err_n188 = err_n188 + 1;
      bad = 1;
    end
    if (n392_ref !== (n392_ref ^ n392_dut ^ n392_ref)) begin
      if (err_n392 == 0) et_n392 = $time;
      err_n392 = err_n392 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n987) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n987", err_n987, et_n987);
    if (err_n364) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n364", err_n364, et_n364);
    if (err_n964) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n964", err_n964, et_n964);
    if (err_n005) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n005", err_n005, et_n005);
    if (err_n258) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n258", err_n258, et_n258);
    if (err_n230) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n230", err_n230, et_n230);
    if (err_n051) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n051", err_n051, et_n051);
    if (err_n175) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n175", err_n175, et_n175);
    if (err_n720) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n720", err_n720, et_n720);
    if (err_n462) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n462", err_n462, et_n462);
    if (err_n371) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n371", err_n371, et_n371);
    if (err_n441) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n441", err_n441, et_n441);
    if (err_n543) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n543", err_n543, et_n543);
    if (err_n907) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n907", err_n907, et_n907);
    if (err_n625) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n625", err_n625, et_n625);
    if (err_n990) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n990", err_n990, et_n990);
    if (err_n291) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n291", err_n291, et_n291);
    if (err_n262) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n262", err_n262, et_n262);
    if (err_n581) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n581", err_n581, et_n581);
    if (err_n891) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n891", err_n891, et_n891);
    if (err_n128) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n128", err_n128, et_n128);
    if (err_n327) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n327", err_n327, et_n327);
    if (err_n114) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n114", err_n114, et_n114);
    if (err_n009) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n009", err_n009, et_n009);
    if (err_n807) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n807", err_n807, et_n807);
    if (err_n203) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n203", err_n203, et_n203);
    if (err_n693) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n693", err_n693, et_n693);
    if (err_n046) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n046", err_n046, et_n046);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n626) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n626", err_n626, et_n626);
    if (err_n477) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n477", err_n477, et_n477);
    if (err_n585) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n585", err_n585, et_n585);
    if (err_n736) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n736", err_n736, et_n736);
    if (err_n941) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n941", err_n941, et_n941);
    if (err_n639) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n639", err_n639, et_n639);
    if (err_n072) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n072", err_n072, et_n072);
    if (err_n933) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n933", err_n933, et_n933);
    if (err_n942) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n942", err_n942, et_n942);
    if (err_n921) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n921", err_n921, et_n921);
    if (err_n539) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n539", err_n539, et_n539);
    if (err_n134) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n134", err_n134, et_n134);
    if (err_n263) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n263", err_n263, et_n263);
    if (err_n746) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n746", err_n746, et_n746);
    if (err_n266) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n266", err_n266, et_n266);
    if (err_n333) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n333", err_n333, et_n333);
    if (err_n207) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n207", err_n207, et_n207);
    if (err_n876) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n876", err_n876, et_n876);
    if (err_n735) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n735", err_n735, et_n735);
    if (err_n662) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n662", err_n662, et_n662);
    if (err_n867) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n867", err_n867, et_n867);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n681) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n681", err_n681, et_n681);
    if (err_n058) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n058", err_n058, et_n058);
    if (err_n097) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n097", err_n097, et_n097);
    if (err_n836) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n836", err_n836, et_n836);
    if (err_n044) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n044", err_n044, et_n044);
    if (err_n188) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n188", err_n188, et_n188);
    if (err_n392) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n392", err_n392, et_n392);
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
