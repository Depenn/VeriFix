`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [15:0] n438;
  reg [2:0] n689;
  reg n309;
  reg n131;
  reg n755;
  reg n980;
  reg n485;
  reg [3:0] n871;
  reg n818;
  reg n258;
  reg [7:0] n653;
  reg n321;
  reg [4:0] n020;
  reg n641;
  reg [4:0] n450;
  reg n965;
  reg n642;
  reg n260;
  reg n236;
  reg n683;
  reg n564;
  reg n336;
  reg [7:0] n313;
  reg [4:0] n639;
  reg n025;
  reg [3:0] n860;
  reg [2:0] n728;
  reg n452;
  reg n445;
  reg [1:0] n261;
  reg n127;
  reg n970;
  reg n303;
  reg [4:0] n339;
  reg n174;
  reg n495;
  reg n593;
  reg [5:0] n401;
  reg [4:0] n553;
  reg [3:0] n960;
  reg n798;
  reg [31:0] n662;
  reg n592;
  reg n307;
  reg n160;
  reg n299;
  reg n045;
  reg n085;
  reg n933;
  reg n924;
  reg [4:0] n731;
  reg n466;
  reg n010;
  reg n163;
  reg n476;
  reg n877;
  reg n028;
  reg n967;
  reg n935;
  reg [63:0] n082;
  reg n845;
  reg n129;
  wire n436_ref;
  wire n436_dut;
  wire [31:0] n890_ref;
  wire [31:0] n890_dut;
  wire n682_ref;
  wire n682_dut;
  wire n737_ref;
  wire n737_dut;
  wire n534_ref;
  wire n534_dut;
  wire [4:0] n469_ref;
  wire [4:0] n469_dut;
  wire n864_ref;
  wire n864_dut;
  wire n395_ref;
  wire n395_dut;
  wire n199_ref;
  wire n199_dut;
  wire [5:0] n947_ref;
  wire [5:0] n947_dut;
  wire n721_ref;
  wire n721_dut;
  wire [7:0] n983_ref;
  wire [7:0] n983_dut;
  wire n211_ref;
  wire n211_dut;
  wire n913_ref;
  wire n913_dut;
  wire n234_ref;
  wire n234_dut;
  wire [2:0] n267_ref;
  wire [2:0] n267_dut;
  wire [7:0] n002_ref;
  wire [7:0] n002_dut;
  wire [3:0] n829_ref;
  wire [3:0] n829_dut;
  wire [7:0] n325_ref;
  wire [7:0] n325_dut;
  wire n647_ref;
  wire n647_dut;
  wire n995_ref;
  wire n995_dut;
  wire n517_ref;
  wire n517_dut;
  wire n509_ref;
  wire n509_dut;
  wire [3:0] n521_ref;
  wire [3:0] n521_dut;
  wire n759_ref;
  wire n759_dut;
  wire n945_ref;
  wire n945_dut;
  wire [63:0] n889_ref;
  wire [63:0] n889_dut;
  wire n098_ref;
  wire n098_dut;
  wire n848_ref;
  wire n848_dut;
  wire n691_ref;
  wire n691_dut;
  wire n834_ref;
  wire n834_dut;
  wire [2:0] n541_ref;
  wire [2:0] n541_dut;
  wire n532_ref;
  wire n532_dut;
  wire n176_ref;
  wire n176_dut;
  wire n741_ref;
  wire n741_dut;
  wire [7:0] n058_ref;
  wire [7:0] n058_dut;
  wire n091_ref;
  wire n091_dut;
  wire [7:0] n878_ref;
  wire [7:0] n878_dut;
  wire [31:0] n907_ref;
  wire [31:0] n907_dut;
  wire [1:0] n398_ref;
  wire [1:0] n398_dut;
  wire [1:0] n657_ref;
  wire [1:0] n657_dut;
  wire n940_ref;
  wire n940_dut;
  wire n059_ref;
  wire n059_dut;
  wire [24:0] n367_ref;
  wire [24:0] n367_dut;
  wire n710_ref;
  wire n710_dut;
  wire n075_ref;
  wire n075_dut;
  wire [9:0] n416_ref;
  wire [9:0] n416_dut;
  wire [15:0] n099_ref;
  wire [15:0] n099_dut;
  wire n523_ref;
  wire n523_dut;
  wire [31:0] n077_ref;
  wire [31:0] n077_dut;
  wire n805_ref;
  wire n805_dut;
  wire [4:0] n631_ref;
  wire [4:0] n631_dut;
  wire [7:0] n969_ref;
  wire [7:0] n969_dut;
  wire [3:1] n909_ref;
  wire [3:1] n909_dut;

  RefModule good1 (.clk(clk), .n438(n438), .n689(n689), .n309(n309), .n131(n131), .n755(n755), .n980(n980), .n485(n485), .n871(n871), .n818(n818), .n258(n258), .n653(n653), .n321(n321), .n020(n020), .n641(n641), .n450(n450), .n965(n965), .n642(n642), .n260(n260), .n236(n236), .n683(n683), .n564(n564), .n336(n336), .n313(n313), .n639(n639), .n025(n025), .n860(n860), .n728(n728), .n452(n452), .n445(n445), .n261(n261), .n127(n127), .n970(n970), .n303(n303), .n339(n339), .n174(n174), .n495(n495), .n593(n593), .n401(n401), .n553(n553), .n960(n960), .n798(n798), .n662(n662), .n592(n592), .n307(n307), .n160(n160), .n299(n299), .n045(n045), .n085(n085), .n933(n933), .n924(n924), .n731(n731), .n466(n466), .n010(n010), .n163(n163), .n476(n476), .n877(n877), .n028(n028), .n967(n967), .n935(n935), .n082(n082), .n845(n845), .n129(n129), .n436(n436_ref), .n890(n890_ref), .n682(n682_ref), .n737(n737_ref), .n534(n534_ref), .n469(n469_ref), .n864(n864_ref), .n395(n395_ref), .n199(n199_ref), .n947(n947_ref), .n721(n721_ref), .n983(n983_ref), .n211(n211_ref), .n913(n913_ref), .n234(n234_ref), .n267(n267_ref), .n002(n002_ref), .n829(n829_ref), .n325(n325_ref), .n647(n647_ref), .n995(n995_ref), .n517(n517_ref), .n509(n509_ref), .n521(n521_ref), .n759(n759_ref), .n945(n945_ref), .n889(n889_ref), .n098(n098_ref), .n848(n848_ref), .n691(n691_ref), .n834(n834_ref), .n541(n541_ref), .n532(n532_ref), .n176(n176_ref), .n741(n741_ref), .n058(n058_ref), .n091(n091_ref), .n878(n878_ref), .n907(n907_ref), .n398(n398_ref), .n657(n657_ref), .n940(n940_ref), .n059(n059_ref), .n367(n367_ref), .n710(n710_ref), .n075(n075_ref), .n416(n416_ref), .n099(n099_ref), .n523(n523_ref), .n077(n077_ref), .n805(n805_ref), .n631(n631_ref), .n969(n969_ref), .n909(n909_ref));
  TopModule top_module1 (.clk(clk), .n438(n438), .n689(n689), .n309(n309), .n131(n131), .n755(n755), .n980(n980), .n485(n485), .n871(n871), .n818(n818), .n258(n258), .n653(n653), .n321(n321), .n020(n020), .n641(n641), .n450(n450), .n965(n965), .n642(n642), .n260(n260), .n236(n236), .n683(n683), .n564(n564), .n336(n336), .n313(n313), .n639(n639), .n025(n025), .n860(n860), .n728(n728), .n452(n452), .n445(n445), .n261(n261), .n127(n127), .n970(n970), .n303(n303), .n339(n339), .n174(n174), .n495(n495), .n593(n593), .n401(n401), .n553(n553), .n960(n960), .n798(n798), .n662(n662), .n592(n592), .n307(n307), .n160(n160), .n299(n299), .n045(n045), .n085(n085), .n933(n933), .n924(n924), .n731(n731), .n466(n466), .n010(n010), .n163(n163), .n476(n476), .n877(n877), .n028(n028), .n967(n967), .n935(n935), .n082(n082), .n845(n845), .n129(n129), .n436(n436_dut), .n890(n890_dut), .n682(n682_dut), .n737(n737_dut), .n534(n534_dut), .n469(n469_dut), .n864(n864_dut), .n395(n395_dut), .n199(n199_dut), .n947(n947_dut), .n721(n721_dut), .n983(n983_dut), .n211(n211_dut), .n913(n913_dut), .n234(n234_dut), .n267(n267_dut), .n002(n002_dut), .n829(n829_dut), .n325(n325_dut), .n647(n647_dut), .n995(n995_dut), .n517(n517_dut), .n509(n509_dut), .n521(n521_dut), .n759(n759_dut), .n945(n945_dut), .n889(n889_dut), .n098(n098_dut), .n848(n848_dut), .n691(n691_dut), .n834(n834_dut), .n541(n541_dut), .n532(n532_dut), .n176(n176_dut), .n741(n741_dut), .n058(n058_dut), .n091(n091_dut), .n878(n878_dut), .n907(n907_dut), .n398(n398_dut), .n657(n657_dut), .n940(n940_dut), .n059(n059_dut), .n367(n367_dut), .n710(n710_dut), .n075(n075_dut), .n416(n416_dut), .n099(n099_dut), .n523(n523_dut), .n077(n077_dut), .n805(n805_dut), .n631(n631_dut), .n969(n969_dut), .n909(n909_dut));

  initial begin
    n438 = $random(sd);
    n689 = $random(sd);
    n309 = $random(sd);
    n131 = 1'b1;
    n755 = $random(sd);
    n980 = $random(sd);
    n485 = $random(sd);
    n871 = $random(sd);
    n818 = 1'b1;
    n258 = 1'b1;
    n653 = $random(sd);
    n321 = $random(sd);
    n020 = $random(sd);
    n641 = $random(sd);
    n450 = $random(sd);
    n965 = $random(sd);
    n642 = 1'b1;
    n260 = $random(sd);
    n236 = $random(sd);
    n683 = $random(sd);
    n564 = $random(sd);
    n336 = $random(sd);
    n313 = $random(sd);
    n639 = $random(sd);
    n025 = $random(sd);
    n860 = $random(sd);
    n728 = $random(sd);
    n452 = 1'b1;
    n445 = $random(sd);
    n261 = $random(sd);
    n127 = 1'b1;
    n970 = 1'b1;
    n303 = $random(sd);
    n339 = $random(sd);
    n174 = $random(sd);
    n495 = $random(sd);
    n593 = 1'b1;
    n401 = $random(sd);
    n553 = $random(sd);
    n960 = $random(sd);
    n798 = $random(sd);
    n662 = $random(sd);
    n592 = $random(sd);
    n307 = $random(sd);
    n160 = 1'b1;
    n299 = 1'b1;
    n045 = $random(sd);
    n085 = 1'b1;
    n933 = $random(sd);
    n924 = 1'b1;
    n731 = $random(sd);
    n466 = $random(sd);
    n010 = $random(sd);
    n163 = $random(sd);
    n476 = $random(sd);
    n877 = $random(sd);
    n028 = $random(sd);
    n967 = $random(sd);
    n935 = $random(sd);
    n082 = {$random(sd), $random(sd)};
    n845 = $random(sd);
    n129 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n438 <= $random(sd);
      n689 <= $random(sd);
      n309 <= $random(sd);
      n131 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n755 <= $random(sd);
      n980 <= $random(sd);
      n485 <= $random(sd);
      n871 <= $random(sd);
      n818 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n258 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n653 <= $random(sd);
      n321 <= $random(sd);
      n020 <= $random(sd);
      n641 <= $random(sd);
      n450 <= $random(sd);
      n965 <= $random(sd);
      n642 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n260 <= $random(sd);
      n236 <= $random(sd);
      n683 <= $random(sd);
      n564 <= $random(sd);
      n336 <= $random(sd);
      n313 <= $random(sd);
      n639 <= $random(sd);
      n025 <= $random(sd);
      n860 <= $random(sd);
      n728 <= $random(sd);
      n452 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n445 <= $random(sd);
      n261 <= $random(sd);
      n127 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n970 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n303 <= $random(sd);
      n339 <= $random(sd);
      n174 <= $random(sd);
      n495 <= $random(sd);
      n593 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n401 <= $random(sd);
      n553 <= $random(sd);
      n960 <= $random(sd);
      n798 <= $random(sd);
      n662 <= $random(sd);
      n592 <= $random(sd);
      n307 <= $random(sd);
      n160 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n299 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n045 <= $random(sd);
      n085 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n933 <= $random(sd);
      n924 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n731 <= $random(sd);
      n466 <= $random(sd);
      n010 <= $random(sd);
      n163 <= $random(sd);
      n476 <= $random(sd);
      n877 <= $random(sd);
      n028 <= $random(sd);
      n967 <= $random(sd);
      n935 <= $random(sd);
      n082 <= {$random(sd), $random(sd)};
      n845 <= $random(sd);
      n129 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n436 = 0, et_n436 = 0;
  integer err_n890 = 0, et_n890 = 0;
  integer err_n682 = 0, et_n682 = 0;
  integer err_n737 = 0, et_n737 = 0;
  integer err_n534 = 0, et_n534 = 0;
  integer err_n469 = 0, et_n469 = 0;
  integer err_n864 = 0, et_n864 = 0;
  integer err_n395 = 0, et_n395 = 0;
  integer err_n199 = 0, et_n199 = 0;
  integer err_n947 = 0, et_n947 = 0;
  integer err_n721 = 0, et_n721 = 0;
  integer err_n983 = 0, et_n983 = 0;
  integer err_n211 = 0, et_n211 = 0;
  integer err_n913 = 0, et_n913 = 0;
  integer err_n234 = 0, et_n234 = 0;
  integer err_n267 = 0, et_n267 = 0;
  integer err_n002 = 0, et_n002 = 0;
  integer err_n829 = 0, et_n829 = 0;
  integer err_n325 = 0, et_n325 = 0;
  integer err_n647 = 0, et_n647 = 0;
  integer err_n995 = 0, et_n995 = 0;
  integer err_n517 = 0, et_n517 = 0;
  integer err_n509 = 0, et_n509 = 0;
  integer err_n521 = 0, et_n521 = 0;
  integer err_n759 = 0, et_n759 = 0;
  integer err_n945 = 0, et_n945 = 0;
  integer err_n889 = 0, et_n889 = 0;
  integer err_n098 = 0, et_n098 = 0;
  integer err_n848 = 0, et_n848 = 0;
  integer err_n691 = 0, et_n691 = 0;
  integer err_n834 = 0, et_n834 = 0;
  integer err_n541 = 0, et_n541 = 0;
  integer err_n532 = 0, et_n532 = 0;
  integer err_n176 = 0, et_n176 = 0;
  integer err_n741 = 0, et_n741 = 0;
  integer err_n058 = 0, et_n058 = 0;
  integer err_n091 = 0, et_n091 = 0;
  integer err_n878 = 0, et_n878 = 0;
  integer err_n907 = 0, et_n907 = 0;
  integer err_n398 = 0, et_n398 = 0;
  integer err_n657 = 0, et_n657 = 0;
  integer err_n940 = 0, et_n940 = 0;
  integer err_n059 = 0, et_n059 = 0;
  integer err_n367 = 0, et_n367 = 0;
  integer err_n710 = 0, et_n710 = 0;
  integer err_n075 = 0, et_n075 = 0;
  integer err_n416 = 0, et_n416 = 0;
  integer err_n099 = 0, et_n099 = 0;
  integer err_n523 = 0, et_n523 = 0;
  integer err_n077 = 0, et_n077 = 0;
  integer err_n805 = 0, et_n805 = 0;
  integer err_n631 = 0, et_n631 = 0;
  integer err_n969 = 0, et_n969 = 0;
  integer err_n909 = 0, et_n909 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n436_ref !== (n436_ref ^ n436_dut ^ n436_ref)) begin
      if (err_n436 == 0) et_n436 = $time;
      err_n436 = err_n436 + 1;
      bad = 1;
    end
    if (n890_ref !== (n890_ref ^ n890_dut ^ n890_ref)) begin
      if (err_n890 == 0) et_n890 = $time;
      err_n890 = err_n890 + 1;
      bad = 1;
    end
    if (n682_ref !== (n682_ref ^ n682_dut ^ n682_ref)) begin
      if (err_n682 == 0) et_n682 = $time;
      err_n682 = err_n682 + 1;
      bad = 1;
    end
    if (n737_ref !== (n737_ref ^ n737_dut ^ n737_ref)) begin
      if (err_n737 == 0) et_n737 = $time;
      err_n737 = err_n737 + 1;
      bad = 1;
    end
    if (n534_ref !== (n534_ref ^ n534_dut ^ n534_ref)) begin
      if (err_n534 == 0) et_n534 = $time;
      err_n534 = err_n534 + 1;
      bad = 1;
    end
    if (n469_ref !== (n469_ref ^ n469_dut ^ n469_ref)) begin
      if (err_n469 == 0) et_n469 = $time;
      err_n469 = err_n469 + 1;
      bad = 1;
    end
    if (n864_ref !== (n864_ref ^ n864_dut ^ n864_ref)) begin
      if (err_n864 == 0) et_n864 = $time;
      err_n864 = err_n864 + 1;
      bad = 1;
    end
    if (n395_ref !== (n395_ref ^ n395_dut ^ n395_ref)) begin
      if (err_n395 == 0) et_n395 = $time;
      err_n395 = err_n395 + 1;
      bad = 1;
    end
    if (n199_ref !== (n199_ref ^ n199_dut ^ n199_ref)) begin
      if (err_n199 == 0) et_n199 = $time;
      err_n199 = err_n199 + 1;
      bad = 1;
    end
    if (n947_ref !== (n947_ref ^ n947_dut ^ n947_ref)) begin
      if (err_n947 == 0) et_n947 = $time;
      err_n947 = err_n947 + 1;
      bad = 1;
    end
    if (n721_ref !== (n721_ref ^ n721_dut ^ n721_ref)) begin
      if (err_n721 == 0) et_n721 = $time;
      err_n721 = err_n721 + 1;
      bad = 1;
    end
    if (n983_ref !== (n983_ref ^ n983_dut ^ n983_ref)) begin
      if (err_n983 == 0) et_n983 = $time;
      err_n983 = err_n983 + 1;
      bad = 1;
    end
    if (n211_ref !== (n211_ref ^ n211_dut ^ n211_ref)) begin
      if (err_n211 == 0) et_n211 = $time;
      err_n211 = err_n211 + 1;
      bad = 1;
    end
    if (n913_ref !== (n913_ref ^ n913_dut ^ n913_ref)) begin
      if (err_n913 == 0) et_n913 = $time;
      err_n913 = err_n913 + 1;
      bad = 1;
    end
    if (n234_ref !== (n234_ref ^ n234_dut ^ n234_ref)) begin
      if (err_n234 == 0) et_n234 = $time;
      err_n234 = err_n234 + 1;
      bad = 1;
    end
    if (n267_ref !== (n267_ref ^ n267_dut ^ n267_ref)) begin
      if (err_n267 == 0) et_n267 = $time;
      err_n267 = err_n267 + 1;
      bad = 1;
    end
    if (n002_ref !== (n002_ref ^ n002_dut ^ n002_ref)) begin
      if (err_n002 == 0) et_n002 = $time;
      err_n002 = err_n002 + 1;
      bad = 1;
    end
    if (n829_ref !== (n829_ref ^ n829_dut ^ n829_ref)) begin
      if (err_n829 == 0) et_n829 = $time;
      err_n829 = err_n829 + 1;
      bad = 1;
    end
    if (n325_ref !== (n325_ref ^ n325_dut ^ n325_ref)) begin
      if (err_n325 == 0) et_n325 = $time;
      err_n325 = err_n325 + 1;
      bad = 1;
    end
    if (n647_ref !== (n647_ref ^ n647_dut ^ n647_ref)) begin
      if (err_n647 == 0) et_n647 = $time;
      err_n647 = err_n647 + 1;
      bad = 1;
    end
    if (n995_ref !== (n995_ref ^ n995_dut ^ n995_ref)) begin
      if (err_n995 == 0) et_n995 = $time;
      err_n995 = err_n995 + 1;
      bad = 1;
    end
    if (n517_ref !== (n517_ref ^ n517_dut ^ n517_ref)) begin
      if (err_n517 == 0) et_n517 = $time;
      err_n517 = err_n517 + 1;
      bad = 1;
    end
    if (n509_ref !== (n509_ref ^ n509_dut ^ n509_ref)) begin
      if (err_n509 == 0) et_n509 = $time;
      err_n509 = err_n509 + 1;
      bad = 1;
    end
    if (n521_ref !== (n521_ref ^ n521_dut ^ n521_ref)) begin
      if (err_n521 == 0) et_n521 = $time;
      err_n521 = err_n521 + 1;
      bad = 1;
    end
    if (n759_ref !== (n759_ref ^ n759_dut ^ n759_ref)) begin
      if (err_n759 == 0) et_n759 = $time;
      err_n759 = err_n759 + 1;
      bad = 1;
    end
    if (n945_ref !== (n945_ref ^ n945_dut ^ n945_ref)) begin
      if (err_n945 == 0) et_n945 = $time;
      err_n945 = err_n945 + 1;
      bad = 1;
    end
    if (n889_ref !== (n889_ref ^ n889_dut ^ n889_ref)) begin
      if (err_n889 == 0) et_n889 = $time;
      err_n889 = err_n889 + 1;
      bad = 1;
    end
    if (n098_ref !== (n098_ref ^ n098_dut ^ n098_ref)) begin
      if (err_n098 == 0) et_n098 = $time;
      err_n098 = err_n098 + 1;
      bad = 1;
    end
    if (n848_ref !== (n848_ref ^ n848_dut ^ n848_ref)) begin
      if (err_n848 == 0) et_n848 = $time;
      err_n848 = err_n848 + 1;
      bad = 1;
    end
    if (n691_ref !== (n691_ref ^ n691_dut ^ n691_ref)) begin
      if (err_n691 == 0) et_n691 = $time;
      err_n691 = err_n691 + 1;
      bad = 1;
    end
    if (n834_ref !== (n834_ref ^ n834_dut ^ n834_ref)) begin
      if (err_n834 == 0) et_n834 = $time;
      err_n834 = err_n834 + 1;
      bad = 1;
    end
    if (n541_ref !== (n541_ref ^ n541_dut ^ n541_ref)) begin
      if (err_n541 == 0) et_n541 = $time;
      err_n541 = err_n541 + 1;
      bad = 1;
    end
    if (n532_ref !== (n532_ref ^ n532_dut ^ n532_ref)) begin
      if (err_n532 == 0) et_n532 = $time;
      err_n532 = err_n532 + 1;
      bad = 1;
    end
    if (n176_ref !== (n176_ref ^ n176_dut ^ n176_ref)) begin
      if (err_n176 == 0) et_n176 = $time;
      err_n176 = err_n176 + 1;
      bad = 1;
    end
    if (n741_ref !== (n741_ref ^ n741_dut ^ n741_ref)) begin
      if (err_n741 == 0) et_n741 = $time;
      err_n741 = err_n741 + 1;
      bad = 1;
    end
    if (n058_ref !== (n058_ref ^ n058_dut ^ n058_ref)) begin
      if (err_n058 == 0) et_n058 = $time;
      err_n058 = err_n058 + 1;
      bad = 1;
    end
    if (n091_ref !== (n091_ref ^ n091_dut ^ n091_ref)) begin
      if (err_n091 == 0) et_n091 = $time;
      err_n091 = err_n091 + 1;
      bad = 1;
    end
    if (n878_ref !== (n878_ref ^ n878_dut ^ n878_ref)) begin
      if (err_n878 == 0) et_n878 = $time;
      err_n878 = err_n878 + 1;
      bad = 1;
    end
    if (n907_ref !== (n907_ref ^ n907_dut ^ n907_ref)) begin
      if (err_n907 == 0) et_n907 = $time;
      err_n907 = err_n907 + 1;
      bad = 1;
    end
    if (n398_ref !== (n398_ref ^ n398_dut ^ n398_ref)) begin
      if (err_n398 == 0) et_n398 = $time;
      err_n398 = err_n398 + 1;
      bad = 1;
    end
    if (n657_ref !== (n657_ref ^ n657_dut ^ n657_ref)) begin
      if (err_n657 == 0) et_n657 = $time;
      err_n657 = err_n657 + 1;
      bad = 1;
    end
    if (n940_ref !== (n940_ref ^ n940_dut ^ n940_ref)) begin
      if (err_n940 == 0) et_n940 = $time;
      err_n940 = err_n940 + 1;
      bad = 1;
    end
    if (n059_ref !== (n059_ref ^ n059_dut ^ n059_ref)) begin
      if (err_n059 == 0) et_n059 = $time;
      err_n059 = err_n059 + 1;
      bad = 1;
    end
    if (n367_ref !== (n367_ref ^ n367_dut ^ n367_ref)) begin
      if (err_n367 == 0) et_n367 = $time;
      err_n367 = err_n367 + 1;
      bad = 1;
    end
    if (n710_ref !== (n710_ref ^ n710_dut ^ n710_ref)) begin
      if (err_n710 == 0) et_n710 = $time;
      err_n710 = err_n710 + 1;
      bad = 1;
    end
    if (n075_ref !== (n075_ref ^ n075_dut ^ n075_ref)) begin
      if (err_n075 == 0) et_n075 = $time;
      err_n075 = err_n075 + 1;
      bad = 1;
    end
    if (n416_ref !== (n416_ref ^ n416_dut ^ n416_ref)) begin
      if (err_n416 == 0) et_n416 = $time;
      err_n416 = err_n416 + 1;
      bad = 1;
    end
    if (n099_ref !== (n099_ref ^ n099_dut ^ n099_ref)) begin
      if (err_n099 == 0) et_n099 = $time;
      err_n099 = err_n099 + 1;
      bad = 1;
    end
    if (n523_ref !== (n523_ref ^ n523_dut ^ n523_ref)) begin
      if (err_n523 == 0) et_n523 = $time;
      err_n523 = err_n523 + 1;
      bad = 1;
    end
    if (n077_ref !== (n077_ref ^ n077_dut ^ n077_ref)) begin
      if (err_n077 == 0) et_n077 = $time;
      err_n077 = err_n077 + 1;
      bad = 1;
    end
    if (n805_ref !== (n805_ref ^ n805_dut ^ n805_ref)) begin
      if (err_n805 == 0) et_n805 = $time;
      err_n805 = err_n805 + 1;
      bad = 1;
    end
    if (n631_ref !== (n631_ref ^ n631_dut ^ n631_ref)) begin
      if (err_n631 == 0) et_n631 = $time;
      err_n631 = err_n631 + 1;
      bad = 1;
    end
    if (n969_ref !== (n969_ref ^ n969_dut ^ n969_ref)) begin
      if (err_n969 == 0) et_n969 = $time;
      err_n969 = err_n969 + 1;
      bad = 1;
    end
    if (n909_ref !== (n909_ref ^ n909_dut ^ n909_ref)) begin
      if (err_n909 == 0) et_n909 = $time;
      err_n909 = err_n909 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n436) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n436", err_n436, et_n436);
    if (err_n890) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n890", err_n890, et_n890);
    if (err_n682) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n682", err_n682, et_n682);
    if (err_n737) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n737", err_n737, et_n737);
    if (err_n534) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n534", err_n534, et_n534);
    if (err_n469) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n469", err_n469, et_n469);
    if (err_n864) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n864", err_n864, et_n864);
    if (err_n395) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n395", err_n395, et_n395);
    if (err_n199) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n199", err_n199, et_n199);
    if (err_n947) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n947", err_n947, et_n947);
    if (err_n721) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n721", err_n721, et_n721);
    if (err_n983) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n983", err_n983, et_n983);
    if (err_n211) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n211", err_n211, et_n211);
    if (err_n913) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n913", err_n913, et_n913);
    if (err_n234) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n234", err_n234, et_n234);
    if (err_n267) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n267", err_n267, et_n267);
    if (err_n002) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n002", err_n002, et_n002);
    if (err_n829) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n829", err_n829, et_n829);
    if (err_n325) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n325", err_n325, et_n325);
    if (err_n647) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n647", err_n647, et_n647);
    if (err_n995) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n995", err_n995, et_n995);
    if (err_n517) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n517", err_n517, et_n517);
    if (err_n509) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n509", err_n509, et_n509);
    if (err_n521) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n521", err_n521, et_n521);
    if (err_n759) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n759", err_n759, et_n759);
    if (err_n945) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n945", err_n945, et_n945);
    if (err_n889) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n889", err_n889, et_n889);
    if (err_n098) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n098", err_n098, et_n098);
    if (err_n848) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n848", err_n848, et_n848);
    if (err_n691) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n691", err_n691, et_n691);
    if (err_n834) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n834", err_n834, et_n834);
    if (err_n541) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n541", err_n541, et_n541);
    if (err_n532) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n532", err_n532, et_n532);
    if (err_n176) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n176", err_n176, et_n176);
    if (err_n741) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n741", err_n741, et_n741);
    if (err_n058) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n058", err_n058, et_n058);
    if (err_n091) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n091", err_n091, et_n091);
    if (err_n878) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n878", err_n878, et_n878);
    if (err_n907) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n907", err_n907, et_n907);
    if (err_n398) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n398", err_n398, et_n398);
    if (err_n657) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n657", err_n657, et_n657);
    if (err_n940) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n940", err_n940, et_n940);
    if (err_n059) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n059", err_n059, et_n059);
    if (err_n367) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n367", err_n367, et_n367);
    if (err_n710) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n710", err_n710, et_n710);
    if (err_n075) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n075", err_n075, et_n075);
    if (err_n416) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n416", err_n416, et_n416);
    if (err_n099) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n099", err_n099, et_n099);
    if (err_n523) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n523", err_n523, et_n523);
    if (err_n077) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n077", err_n077, et_n077);
    if (err_n805) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n805", err_n805, et_n805);
    if (err_n631) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n631", err_n631, et_n631);
    if (err_n969) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n969", err_n969, et_n969);
    if (err_n909) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n909", err_n909, et_n909);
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
