`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n990;
  reg [7:0] n683;
  reg n722;
  reg [5:0] n437;
  reg [2:0] n916;
  reg n918;
  reg [7:0] n832;
  reg n419;
  reg [3:0] n211;
  reg n076;
  reg n737;
  reg n842;
  reg n140;
  reg n631;
  reg n897;
  reg n342;
  reg n032;
  reg n247;
  reg n855;
  reg n929;
  reg n154;
  reg n439;
  reg n169;
  reg n264;
  reg n844;
  reg n597;
  reg n030;
  reg [3:0] n435;
  reg [1:0] n948;
  reg [7:0] n429;
  reg [31:0] n210;
  reg [7:0] n377;
  reg n649;
  reg n669;
  reg n240;
  reg [3:0] n503;
  reg n461;
  reg n970;
  reg n641;
  reg n720;
  reg n014;
  reg n443;
  reg [99:0] n481;
  reg n100;
  reg [3:0] n682;
  reg [3:0] n602;
  reg n335;
  reg [7:0] n390;
  reg n292;
  reg n277;
  reg n872;
  reg n217;
  reg n132;
  reg n827;
  reg n374;
  wire [7:0] n536_ref;
  wire [7:0] n536_dut;
  wire [31:0] n462_ref;
  wire [31:0] n462_dut;
  wire n181_ref;
  wire n181_dut;
  wire n361_ref;
  wire n361_dut;
  wire n838_ref;
  wire n838_dut;
  wire [3:0] n510_ref;
  wire [3:0] n510_dut;
  wire n143_ref;
  wire n143_dut;
  wire n009_ref;
  wire n009_dut;
  wire [24:0] n371_ref;
  wire [24:0] n371_dut;
  wire [31:0] n265_ref;
  wire [31:0] n265_dut;
  wire n645_ref;
  wire n645_dut;
  wire [7:0] n989_ref;
  wire [7:0] n989_dut;
  wire n365_ref;
  wire n365_dut;
  wire n800_ref;
  wire n800_dut;
  wire n648_ref;
  wire n648_dut;
  wire [3:0] n168_ref;
  wire [3:0] n168_dut;
  wire n796_ref;
  wire n796_dut;
  wire n917_ref;
  wire n917_dut;
  wire [3:0] n976_ref;
  wire [3:0] n976_dut;
  wire n608_ref;
  wire n608_dut;
  wire n873_ref;
  wire n873_dut;
  wire [3:0] n261_ref;
  wire [3:0] n261_dut;
  wire n553_ref;
  wire n553_dut;
  wire [99:0] n529_ref;
  wire [99:0] n529_dut;
  wire n530_ref;
  wire n530_dut;
  wire [4:0] n231_ref;
  wire [4:0] n231_dut;
  wire n998_ref;
  wire n998_dut;
  wire n657_ref;
  wire n657_dut;
  wire [99:0] n568_ref;
  wire [99:0] n568_dut;
  wire n953_ref;
  wire n953_dut;
  wire n804_ref;
  wire n804_dut;
  wire n863_ref;
  wire n863_dut;
  wire [3:0] n886_ref;
  wire [3:0] n886_dut;
  wire n833_ref;
  wire n833_dut;
  wire [7:0] n889_ref;
  wire [7:0] n889_dut;
  wire n748_ref;
  wire n748_dut;
  wire [1:0] n928_ref;
  wire [1:0] n928_dut;
  wire n303_ref;
  wire n303_dut;
  wire n010_ref;
  wire n010_dut;
  wire n326_ref;
  wire n326_dut;
  wire n580_ref;
  wire n580_dut;
  wire n537_ref;
  wire n537_dut;
  wire n995_ref;
  wire n995_dut;
  wire n465_ref;
  wire n465_dut;
  wire n845_ref;
  wire n845_dut;
  wire [3:0] n965_ref;
  wire [3:0] n965_dut;
  wire n382_ref;
  wire n382_dut;
  wire [1:0] n546_ref;
  wire [1:0] n546_dut;
  wire n016_ref;
  wire n016_dut;
  wire n332_ref;
  wire n332_dut;
  wire [2:0] n934_ref;
  wire [2:0] n934_dut;
  wire [1:0] n524_ref;
  wire [1:0] n524_dut;
  wire [2:0] n253_ref;
  wire [2:0] n253_dut;
  wire [1:0] n550_ref;
  wire [1:0] n550_dut;
  wire n288_ref;
  wire n288_dut;
  wire n490_ref;
  wire n490_dut;
  wire [99:0] n262_ref;
  wire [99:0] n262_dut;
  wire n059_ref;
  wire n059_dut;
  wire [31:0] n060_ref;
  wire [31:0] n060_dut;

  RefModule good1 (.clk(clk), .n990(n990), .n683(n683), .n722(n722), .n437(n437), .n916(n916), .n918(n918), .n832(n832), .n419(n419), .n211(n211), .n076(n076), .n737(n737), .n842(n842), .n140(n140), .n631(n631), .n897(n897), .n342(n342), .n032(n032), .n247(n247), .n855(n855), .n929(n929), .n154(n154), .n439(n439), .n169(n169), .n264(n264), .n844(n844), .n597(n597), .n030(n030), .n435(n435), .n948(n948), .n429(n429), .n210(n210), .n377(n377), .n649(n649), .n669(n669), .n240(n240), .n503(n503), .n461(n461), .n970(n970), .n641(n641), .n720(n720), .n014(n014), .n443(n443), .n481(n481), .n100(n100), .n682(n682), .n602(n602), .n335(n335), .n390(n390), .n292(n292), .n277(n277), .n872(n872), .n217(n217), .n132(n132), .n827(n827), .n374(n374), .n536(n536_ref), .n462(n462_ref), .n181(n181_ref), .n361(n361_ref), .n838(n838_ref), .n510(n510_ref), .n143(n143_ref), .n009(n009_ref), .n371(n371_ref), .n265(n265_ref), .n645(n645_ref), .n989(n989_ref), .n365(n365_ref), .n800(n800_ref), .n648(n648_ref), .n168(n168_ref), .n796(n796_ref), .n917(n917_ref), .n976(n976_ref), .n608(n608_ref), .n873(n873_ref), .n261(n261_ref), .n553(n553_ref), .n529(n529_ref), .n530(n530_ref), .n231(n231_ref), .n998(n998_ref), .n657(n657_ref), .n568(n568_ref), .n953(n953_ref), .n804(n804_ref), .n863(n863_ref), .n886(n886_ref), .n833(n833_ref), .n889(n889_ref), .n748(n748_ref), .n928(n928_ref), .n303(n303_ref), .n010(n010_ref), .n326(n326_ref), .n580(n580_ref), .n537(n537_ref), .n995(n995_ref), .n465(n465_ref), .n845(n845_ref), .n965(n965_ref), .n382(n382_ref), .n546(n546_ref), .n016(n016_ref), .n332(n332_ref), .n934(n934_ref), .n524(n524_ref), .n253(n253_ref), .n550(n550_ref), .n288(n288_ref), .n490(n490_ref), .n262(n262_ref), .n059(n059_ref), .n060(n060_ref));
  TopModule top_module1 (.clk(clk), .n990(n990), .n683(n683), .n722(n722), .n437(n437), .n916(n916), .n918(n918), .n832(n832), .n419(n419), .n211(n211), .n076(n076), .n737(n737), .n842(n842), .n140(n140), .n631(n631), .n897(n897), .n342(n342), .n032(n032), .n247(n247), .n855(n855), .n929(n929), .n154(n154), .n439(n439), .n169(n169), .n264(n264), .n844(n844), .n597(n597), .n030(n030), .n435(n435), .n948(n948), .n429(n429), .n210(n210), .n377(n377), .n649(n649), .n669(n669), .n240(n240), .n503(n503), .n461(n461), .n970(n970), .n641(n641), .n720(n720), .n014(n014), .n443(n443), .n481(n481), .n100(n100), .n682(n682), .n602(n602), .n335(n335), .n390(n390), .n292(n292), .n277(n277), .n872(n872), .n217(n217), .n132(n132), .n827(n827), .n374(n374), .n536(n536_dut), .n462(n462_dut), .n181(n181_dut), .n361(n361_dut), .n838(n838_dut), .n510(n510_dut), .n143(n143_dut), .n009(n009_dut), .n371(n371_dut), .n265(n265_dut), .n645(n645_dut), .n989(n989_dut), .n365(n365_dut), .n800(n800_dut), .n648(n648_dut), .n168(n168_dut), .n796(n796_dut), .n917(n917_dut), .n976(n976_dut), .n608(n608_dut), .n873(n873_dut), .n261(n261_dut), .n553(n553_dut), .n529(n529_dut), .n530(n530_dut), .n231(n231_dut), .n998(n998_dut), .n657(n657_dut), .n568(n568_dut), .n953(n953_dut), .n804(n804_dut), .n863(n863_dut), .n886(n886_dut), .n833(n833_dut), .n889(n889_dut), .n748(n748_dut), .n928(n928_dut), .n303(n303_dut), .n010(n010_dut), .n326(n326_dut), .n580(n580_dut), .n537(n537_dut), .n995(n995_dut), .n465(n465_dut), .n845(n845_dut), .n965(n965_dut), .n382(n382_dut), .n546(n546_dut), .n016(n016_dut), .n332(n332_dut), .n934(n934_dut), .n524(n524_dut), .n253(n253_dut), .n550(n550_dut), .n288(n288_dut), .n490(n490_dut), .n262(n262_dut), .n059(n059_dut), .n060(n060_dut));

  initial begin
    n990 = $random(sd);
    n683 = $random(sd);
    n722 = $random(sd);
    n437 = $random(sd);
    n916 = $random(sd);
    n918 = 1'b1;
    n832 = $random(sd);
    n419 = $random(sd);
    n211 = $random(sd);
    n076 = $random(sd);
    n737 = $random(sd);
    n842 = $random(sd);
    n140 = $random(sd);
    n631 = $random(sd);
    n897 = $random(sd);
    n342 = $random(sd);
    n032 = $random(sd);
    n247 = 1'b1;
    n855 = $random(sd);
    n929 = $random(sd);
    n154 = $random(sd);
    n439 = $random(sd);
    n169 = $random(sd);
    n264 = 1'b1;
    n844 = 1'b1;
    n597 = $random(sd);
    n030 = $random(sd);
    n435 = $random(sd);
    n948 = $random(sd);
    n429 = $random(sd);
    n210 = $random(sd);
    n377 = $random(sd);
    n649 = 1'b1;
    n669 = $random(sd);
    n240 = 1'b1;
    n503 = $random(sd);
    n461 = $random(sd);
    n970 = $random(sd);
    n641 = $random(sd);
    n720 = $random(sd);
    n014 = $random(sd);
    n443 = $random(sd);
    n481 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n100 = $random(sd);
    n682 = $random(sd);
    n602 = $random(sd);
    n335 = 1'b1;
    n390 = $random(sd);
    n292 = $random(sd);
    n277 = $random(sd);
    n872 = 1'b1;
    n217 = $random(sd);
    n132 = 1'b1;
    n827 = $random(sd);
    n374 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n990 <= $random(sd);
      n683 <= $random(sd);
      n722 <= $random(sd);
      n437 <= $random(sd);
      n916 <= $random(sd);
      n918 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n832 <= $random(sd);
      n419 <= $random(sd);
      n211 <= $random(sd);
      n076 <= $random(sd);
      n737 <= $random(sd);
      n842 <= $random(sd);
      n140 <= $random(sd);
      n631 <= $random(sd);
      n897 <= $random(sd);
      n342 <= $random(sd);
      n032 <= $random(sd);
      n247 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n855 <= $random(sd);
      n929 <= $random(sd);
      n154 <= $random(sd);
      n439 <= $random(sd);
      n169 <= $random(sd);
      n264 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n844 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n597 <= $random(sd);
      n030 <= $random(sd);
      n435 <= $random(sd);
      n948 <= $random(sd);
      n429 <= $random(sd);
      n210 <= $random(sd);
      n377 <= $random(sd);
      n649 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n669 <= $random(sd);
      n240 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n503 <= $random(sd);
      n461 <= $random(sd);
      n970 <= $random(sd);
      n641 <= $random(sd);
      n720 <= $random(sd);
      n014 <= $random(sd);
      n443 <= $random(sd);
      n481 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n100 <= $random(sd);
      n682 <= $random(sd);
      n602 <= $random(sd);
      n335 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n390 <= $random(sd);
      n292 <= $random(sd);
      n277 <= $random(sd);
      n872 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n217 <= $random(sd);
      n132 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n827 <= $random(sd);
      n374 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n536 = 0, et_n536 = 0;
  integer err_n462 = 0, et_n462 = 0;
  integer err_n181 = 0, et_n181 = 0;
  integer err_n361 = 0, et_n361 = 0;
  integer err_n838 = 0, et_n838 = 0;
  integer err_n510 = 0, et_n510 = 0;
  integer err_n143 = 0, et_n143 = 0;
  integer err_n009 = 0, et_n009 = 0;
  integer err_n371 = 0, et_n371 = 0;
  integer err_n265 = 0, et_n265 = 0;
  integer err_n645 = 0, et_n645 = 0;
  integer err_n989 = 0, et_n989 = 0;
  integer err_n365 = 0, et_n365 = 0;
  integer err_n800 = 0, et_n800 = 0;
  integer err_n648 = 0, et_n648 = 0;
  integer err_n168 = 0, et_n168 = 0;
  integer err_n796 = 0, et_n796 = 0;
  integer err_n917 = 0, et_n917 = 0;
  integer err_n976 = 0, et_n976 = 0;
  integer err_n608 = 0, et_n608 = 0;
  integer err_n873 = 0, et_n873 = 0;
  integer err_n261 = 0, et_n261 = 0;
  integer err_n553 = 0, et_n553 = 0;
  integer err_n529 = 0, et_n529 = 0;
  integer err_n530 = 0, et_n530 = 0;
  integer err_n231 = 0, et_n231 = 0;
  integer err_n998 = 0, et_n998 = 0;
  integer err_n657 = 0, et_n657 = 0;
  integer err_n568 = 0, et_n568 = 0;
  integer err_n953 = 0, et_n953 = 0;
  integer err_n804 = 0, et_n804 = 0;
  integer err_n863 = 0, et_n863 = 0;
  integer err_n886 = 0, et_n886 = 0;
  integer err_n833 = 0, et_n833 = 0;
  integer err_n889 = 0, et_n889 = 0;
  integer err_n748 = 0, et_n748 = 0;
  integer err_n928 = 0, et_n928 = 0;
  integer err_n303 = 0, et_n303 = 0;
  integer err_n010 = 0, et_n010 = 0;
  integer err_n326 = 0, et_n326 = 0;
  integer err_n580 = 0, et_n580 = 0;
  integer err_n537 = 0, et_n537 = 0;
  integer err_n995 = 0, et_n995 = 0;
  integer err_n465 = 0, et_n465 = 0;
  integer err_n845 = 0, et_n845 = 0;
  integer err_n965 = 0, et_n965 = 0;
  integer err_n382 = 0, et_n382 = 0;
  integer err_n546 = 0, et_n546 = 0;
  integer err_n016 = 0, et_n016 = 0;
  integer err_n332 = 0, et_n332 = 0;
  integer err_n934 = 0, et_n934 = 0;
  integer err_n524 = 0, et_n524 = 0;
  integer err_n253 = 0, et_n253 = 0;
  integer err_n550 = 0, et_n550 = 0;
  integer err_n288 = 0, et_n288 = 0;
  integer err_n490 = 0, et_n490 = 0;
  integer err_n262 = 0, et_n262 = 0;
  integer err_n059 = 0, et_n059 = 0;
  integer err_n060 = 0, et_n060 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n536_ref !== (n536_ref ^ n536_dut ^ n536_ref)) begin
      if (err_n536 == 0) et_n536 = $time;
      err_n536 = err_n536 + 1;
      bad = 1;
    end
    if (n462_ref !== (n462_ref ^ n462_dut ^ n462_ref)) begin
      if (err_n462 == 0) et_n462 = $time;
      err_n462 = err_n462 + 1;
      bad = 1;
    end
    if (n181_ref !== (n181_ref ^ n181_dut ^ n181_ref)) begin
      if (err_n181 == 0) et_n181 = $time;
      err_n181 = err_n181 + 1;
      bad = 1;
    end
    if (n361_ref !== (n361_ref ^ n361_dut ^ n361_ref)) begin
      if (err_n361 == 0) et_n361 = $time;
      err_n361 = err_n361 + 1;
      bad = 1;
    end
    if (n838_ref !== (n838_ref ^ n838_dut ^ n838_ref)) begin
      if (err_n838 == 0) et_n838 = $time;
      err_n838 = err_n838 + 1;
      bad = 1;
    end
    if (n510_ref !== (n510_ref ^ n510_dut ^ n510_ref)) begin
      if (err_n510 == 0) et_n510 = $time;
      err_n510 = err_n510 + 1;
      bad = 1;
    end
    if (n143_ref !== (n143_ref ^ n143_dut ^ n143_ref)) begin
      if (err_n143 == 0) et_n143 = $time;
      err_n143 = err_n143 + 1;
      bad = 1;
    end
    if (n009_ref !== (n009_ref ^ n009_dut ^ n009_ref)) begin
      if (err_n009 == 0) et_n009 = $time;
      err_n009 = err_n009 + 1;
      bad = 1;
    end
    if (n371_ref !== (n371_ref ^ n371_dut ^ n371_ref)) begin
      if (err_n371 == 0) et_n371 = $time;
      err_n371 = err_n371 + 1;
      bad = 1;
    end
    if (n265_ref !== (n265_ref ^ n265_dut ^ n265_ref)) begin
      if (err_n265 == 0) et_n265 = $time;
      err_n265 = err_n265 + 1;
      bad = 1;
    end
    if (n645_ref !== (n645_ref ^ n645_dut ^ n645_ref)) begin
      if (err_n645 == 0) et_n645 = $time;
      err_n645 = err_n645 + 1;
      bad = 1;
    end
    if (n989_ref !== (n989_ref ^ n989_dut ^ n989_ref)) begin
      if (err_n989 == 0) et_n989 = $time;
      err_n989 = err_n989 + 1;
      bad = 1;
    end
    if (n365_ref !== (n365_ref ^ n365_dut ^ n365_ref)) begin
      if (err_n365 == 0) et_n365 = $time;
      err_n365 = err_n365 + 1;
      bad = 1;
    end
    if (n800_ref !== (n800_ref ^ n800_dut ^ n800_ref)) begin
      if (err_n800 == 0) et_n800 = $time;
      err_n800 = err_n800 + 1;
      bad = 1;
    end
    if (n648_ref !== (n648_ref ^ n648_dut ^ n648_ref)) begin
      if (err_n648 == 0) et_n648 = $time;
      err_n648 = err_n648 + 1;
      bad = 1;
    end
    if (n168_ref !== (n168_ref ^ n168_dut ^ n168_ref)) begin
      if (err_n168 == 0) et_n168 = $time;
      err_n168 = err_n168 + 1;
      bad = 1;
    end
    if (n796_ref !== (n796_ref ^ n796_dut ^ n796_ref)) begin
      if (err_n796 == 0) et_n796 = $time;
      err_n796 = err_n796 + 1;
      bad = 1;
    end
    if (n917_ref !== (n917_ref ^ n917_dut ^ n917_ref)) begin
      if (err_n917 == 0) et_n917 = $time;
      err_n917 = err_n917 + 1;
      bad = 1;
    end
    if (n976_ref !== (n976_ref ^ n976_dut ^ n976_ref)) begin
      if (err_n976 == 0) et_n976 = $time;
      err_n976 = err_n976 + 1;
      bad = 1;
    end
    if (n608_ref !== (n608_ref ^ n608_dut ^ n608_ref)) begin
      if (err_n608 == 0) et_n608 = $time;
      err_n608 = err_n608 + 1;
      bad = 1;
    end
    if (n873_ref !== (n873_ref ^ n873_dut ^ n873_ref)) begin
      if (err_n873 == 0) et_n873 = $time;
      err_n873 = err_n873 + 1;
      bad = 1;
    end
    if (n261_ref !== (n261_ref ^ n261_dut ^ n261_ref)) begin
      if (err_n261 == 0) et_n261 = $time;
      err_n261 = err_n261 + 1;
      bad = 1;
    end
    if (n553_ref !== (n553_ref ^ n553_dut ^ n553_ref)) begin
      if (err_n553 == 0) et_n553 = $time;
      err_n553 = err_n553 + 1;
      bad = 1;
    end
    if (n529_ref !== (n529_ref ^ n529_dut ^ n529_ref)) begin
      if (err_n529 == 0) et_n529 = $time;
      err_n529 = err_n529 + 1;
      bad = 1;
    end
    if (n530_ref !== (n530_ref ^ n530_dut ^ n530_ref)) begin
      if (err_n530 == 0) et_n530 = $time;
      err_n530 = err_n530 + 1;
      bad = 1;
    end
    if (n231_ref !== (n231_ref ^ n231_dut ^ n231_ref)) begin
      if (err_n231 == 0) et_n231 = $time;
      err_n231 = err_n231 + 1;
      bad = 1;
    end
    if (n998_ref !== (n998_ref ^ n998_dut ^ n998_ref)) begin
      if (err_n998 == 0) et_n998 = $time;
      err_n998 = err_n998 + 1;
      bad = 1;
    end
    if (n657_ref !== (n657_ref ^ n657_dut ^ n657_ref)) begin
      if (err_n657 == 0) et_n657 = $time;
      err_n657 = err_n657 + 1;
      bad = 1;
    end
    if (n568_ref !== (n568_ref ^ n568_dut ^ n568_ref)) begin
      if (err_n568 == 0) et_n568 = $time;
      err_n568 = err_n568 + 1;
      bad = 1;
    end
    if (n953_ref !== (n953_ref ^ n953_dut ^ n953_ref)) begin
      if (err_n953 == 0) et_n953 = $time;
      err_n953 = err_n953 + 1;
      bad = 1;
    end
    if (n804_ref !== (n804_ref ^ n804_dut ^ n804_ref)) begin
      if (err_n804 == 0) et_n804 = $time;
      err_n804 = err_n804 + 1;
      bad = 1;
    end
    if (n863_ref !== (n863_ref ^ n863_dut ^ n863_ref)) begin
      if (err_n863 == 0) et_n863 = $time;
      err_n863 = err_n863 + 1;
      bad = 1;
    end
    if (n886_ref !== (n886_ref ^ n886_dut ^ n886_ref)) begin
      if (err_n886 == 0) et_n886 = $time;
      err_n886 = err_n886 + 1;
      bad = 1;
    end
    if (n833_ref !== (n833_ref ^ n833_dut ^ n833_ref)) begin
      if (err_n833 == 0) et_n833 = $time;
      err_n833 = err_n833 + 1;
      bad = 1;
    end
    if (n889_ref !== (n889_ref ^ n889_dut ^ n889_ref)) begin
      if (err_n889 == 0) et_n889 = $time;
      err_n889 = err_n889 + 1;
      bad = 1;
    end
    if (n748_ref !== (n748_ref ^ n748_dut ^ n748_ref)) begin
      if (err_n748 == 0) et_n748 = $time;
      err_n748 = err_n748 + 1;
      bad = 1;
    end
    if (n928_ref !== (n928_ref ^ n928_dut ^ n928_ref)) begin
      if (err_n928 == 0) et_n928 = $time;
      err_n928 = err_n928 + 1;
      bad = 1;
    end
    if (n303_ref !== (n303_ref ^ n303_dut ^ n303_ref)) begin
      if (err_n303 == 0) et_n303 = $time;
      err_n303 = err_n303 + 1;
      bad = 1;
    end
    if (n010_ref !== (n010_ref ^ n010_dut ^ n010_ref)) begin
      if (err_n010 == 0) et_n010 = $time;
      err_n010 = err_n010 + 1;
      bad = 1;
    end
    if (n326_ref !== (n326_ref ^ n326_dut ^ n326_ref)) begin
      if (err_n326 == 0) et_n326 = $time;
      err_n326 = err_n326 + 1;
      bad = 1;
    end
    if (n580_ref !== (n580_ref ^ n580_dut ^ n580_ref)) begin
      if (err_n580 == 0) et_n580 = $time;
      err_n580 = err_n580 + 1;
      bad = 1;
    end
    if (n537_ref !== (n537_ref ^ n537_dut ^ n537_ref)) begin
      if (err_n537 == 0) et_n537 = $time;
      err_n537 = err_n537 + 1;
      bad = 1;
    end
    if (n995_ref !== (n995_ref ^ n995_dut ^ n995_ref)) begin
      if (err_n995 == 0) et_n995 = $time;
      err_n995 = err_n995 + 1;
      bad = 1;
    end
    if (n465_ref !== (n465_ref ^ n465_dut ^ n465_ref)) begin
      if (err_n465 == 0) et_n465 = $time;
      err_n465 = err_n465 + 1;
      bad = 1;
    end
    if (n845_ref !== (n845_ref ^ n845_dut ^ n845_ref)) begin
      if (err_n845 == 0) et_n845 = $time;
      err_n845 = err_n845 + 1;
      bad = 1;
    end
    if (n965_ref !== (n965_ref ^ n965_dut ^ n965_ref)) begin
      if (err_n965 == 0) et_n965 = $time;
      err_n965 = err_n965 + 1;
      bad = 1;
    end
    if (n382_ref !== (n382_ref ^ n382_dut ^ n382_ref)) begin
      if (err_n382 == 0) et_n382 = $time;
      err_n382 = err_n382 + 1;
      bad = 1;
    end
    if (n546_ref !== (n546_ref ^ n546_dut ^ n546_ref)) begin
      if (err_n546 == 0) et_n546 = $time;
      err_n546 = err_n546 + 1;
      bad = 1;
    end
    if (n016_ref !== (n016_ref ^ n016_dut ^ n016_ref)) begin
      if (err_n016 == 0) et_n016 = $time;
      err_n016 = err_n016 + 1;
      bad = 1;
    end
    if (n332_ref !== (n332_ref ^ n332_dut ^ n332_ref)) begin
      if (err_n332 == 0) et_n332 = $time;
      err_n332 = err_n332 + 1;
      bad = 1;
    end
    if (n934_ref !== (n934_ref ^ n934_dut ^ n934_ref)) begin
      if (err_n934 == 0) et_n934 = $time;
      err_n934 = err_n934 + 1;
      bad = 1;
    end
    if (n524_ref !== (n524_ref ^ n524_dut ^ n524_ref)) begin
      if (err_n524 == 0) et_n524 = $time;
      err_n524 = err_n524 + 1;
      bad = 1;
    end
    if (n253_ref !== (n253_ref ^ n253_dut ^ n253_ref)) begin
      if (err_n253 == 0) et_n253 = $time;
      err_n253 = err_n253 + 1;
      bad = 1;
    end
    if (n550_ref !== (n550_ref ^ n550_dut ^ n550_ref)) begin
      if (err_n550 == 0) et_n550 = $time;
      err_n550 = err_n550 + 1;
      bad = 1;
    end
    if (n288_ref !== (n288_ref ^ n288_dut ^ n288_ref)) begin
      if (err_n288 == 0) et_n288 = $time;
      err_n288 = err_n288 + 1;
      bad = 1;
    end
    if (n490_ref !== (n490_ref ^ n490_dut ^ n490_ref)) begin
      if (err_n490 == 0) et_n490 = $time;
      err_n490 = err_n490 + 1;
      bad = 1;
    end
    if (n262_ref !== (n262_ref ^ n262_dut ^ n262_ref)) begin
      if (err_n262 == 0) et_n262 = $time;
      err_n262 = err_n262 + 1;
      bad = 1;
    end
    if (n059_ref !== (n059_ref ^ n059_dut ^ n059_ref)) begin
      if (err_n059 == 0) et_n059 = $time;
      err_n059 = err_n059 + 1;
      bad = 1;
    end
    if (n060_ref !== (n060_ref ^ n060_dut ^ n060_ref)) begin
      if (err_n060 == 0) et_n060 = $time;
      err_n060 = err_n060 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n536) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n536", err_n536, et_n536);
    if (err_n462) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n462", err_n462, et_n462);
    if (err_n181) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n181", err_n181, et_n181);
    if (err_n361) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n361", err_n361, et_n361);
    if (err_n838) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n838", err_n838, et_n838);
    if (err_n510) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n510", err_n510, et_n510);
    if (err_n143) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n143", err_n143, et_n143);
    if (err_n009) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n009", err_n009, et_n009);
    if (err_n371) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n371", err_n371, et_n371);
    if (err_n265) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n265", err_n265, et_n265);
    if (err_n645) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n645", err_n645, et_n645);
    if (err_n989) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n989", err_n989, et_n989);
    if (err_n365) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n365", err_n365, et_n365);
    if (err_n800) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n800", err_n800, et_n800);
    if (err_n648) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n648", err_n648, et_n648);
    if (err_n168) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n168", err_n168, et_n168);
    if (err_n796) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n796", err_n796, et_n796);
    if (err_n917) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n917", err_n917, et_n917);
    if (err_n976) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n976", err_n976, et_n976);
    if (err_n608) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n608", err_n608, et_n608);
    if (err_n873) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n873", err_n873, et_n873);
    if (err_n261) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n261", err_n261, et_n261);
    if (err_n553) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n553", err_n553, et_n553);
    if (err_n529) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n529", err_n529, et_n529);
    if (err_n530) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n530", err_n530, et_n530);
    if (err_n231) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n231", err_n231, et_n231);
    if (err_n998) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n998", err_n998, et_n998);
    if (err_n657) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n657", err_n657, et_n657);
    if (err_n568) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n568", err_n568, et_n568);
    if (err_n953) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n953", err_n953, et_n953);
    if (err_n804) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n804", err_n804, et_n804);
    if (err_n863) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n863", err_n863, et_n863);
    if (err_n886) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n886", err_n886, et_n886);
    if (err_n833) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n833", err_n833, et_n833);
    if (err_n889) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n889", err_n889, et_n889);
    if (err_n748) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n748", err_n748, et_n748);
    if (err_n928) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n928", err_n928, et_n928);
    if (err_n303) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n303", err_n303, et_n303);
    if (err_n010) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n010", err_n010, et_n010);
    if (err_n326) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n326", err_n326, et_n326);
    if (err_n580) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n580", err_n580, et_n580);
    if (err_n537) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n537", err_n537, et_n537);
    if (err_n995) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n995", err_n995, et_n995);
    if (err_n465) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n465", err_n465, et_n465);
    if (err_n845) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n845", err_n845, et_n845);
    if (err_n965) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n965", err_n965, et_n965);
    if (err_n382) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n382", err_n382, et_n382);
    if (err_n546) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n546", err_n546, et_n546);
    if (err_n016) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n016", err_n016, et_n016);
    if (err_n332) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n332", err_n332, et_n332);
    if (err_n934) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n934", err_n934, et_n934);
    if (err_n524) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n524", err_n524, et_n524);
    if (err_n253) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n253", err_n253, et_n253);
    if (err_n550) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n550", err_n550, et_n550);
    if (err_n288) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n288", err_n288, et_n288);
    if (err_n490) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n490", err_n490, et_n490);
    if (err_n262) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n262", err_n262, et_n262);
    if (err_n059) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n059", err_n059, et_n059);
    if (err_n060) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n060", err_n060, et_n060);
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
