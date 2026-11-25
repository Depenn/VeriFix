`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [3:0] n015;
  reg [7:0] n322;
  reg [3:0] n992;
  reg n035;
  reg n151;
  reg [1023:0] n416;
  reg n109;
  reg [4:0] n257;
  reg n882;
  reg [7:0] n758;
  reg n836;
  reg n985;
  reg n710;
  reg n580;
  reg n603;
  reg n568;
  reg n290;
  reg n058;
  reg [7:0] n552;
  reg n529;
  reg n235;
  reg n854;
  reg [2:0] n881;
  reg n479;
  reg n102;
  reg [3:0] n584;
  reg n440;
  reg n669;
  reg n282;
  reg n857;
  reg n877;
  reg [7:0] n220;
  reg [7:0] n125;
  reg n970;
  reg n733;
  reg [4:0] n629;
  reg n249;
  reg [7:0] n415;
  reg [4:0] n545;
  reg [3:0] n460;
  reg n048;
  reg [15:0] n662;
  reg n054;
  reg n056;
  reg n497;
  reg [15:0] n309;
  reg n208;
  reg n153;
  reg n329;
  reg n915;
  reg n302;
  reg n930;
  reg [2:0] n820;
  reg [4:0] n547;
  reg n666;
  reg [31:0] n676;
  reg n644;
  wire n138_ref;
  wire n138_dut;
  wire n338_ref;
  wire n338_dut;
  wire n612_ref;
  wire n612_dut;
  wire [2:0] n238_ref;
  wire [2:0] n238_dut;
  wire n027_ref;
  wire n027_dut;
  wire [3:0] n485_ref;
  wire [3:0] n485_dut;
  wire n697_ref;
  wire n697_dut;
  wire [15:0] n237_ref;
  wire [15:0] n237_dut;
  wire n889_ref;
  wire n889_dut;
  wire n278_ref;
  wire n278_dut;
  wire [2:0] n486_ref;
  wire [2:0] n486_dut;
  wire [15:0] n096_ref;
  wire [15:0] n096_dut;
  wire n294_ref;
  wire n294_dut;
  wire n736_ref;
  wire n736_dut;
  wire n482_ref;
  wire n482_dut;
  wire [3:0] n326_ref;
  wire [3:0] n326_dut;
  wire [31:0] n468_ref;
  wire [31:0] n468_dut;
  wire n734_ref;
  wire n734_dut;
  wire [3:0] n347_ref;
  wire [3:0] n347_dut;
  wire [15:0] n569_ref;
  wire [15:0] n569_dut;
  wire [24:0] n905_ref;
  wire [24:0] n905_dut;
  wire n592_ref;
  wire n592_dut;
  wire n539_ref;
  wire n539_dut;
  wire n680_ref;
  wire n680_dut;
  wire [3:0] n643_ref;
  wire [3:0] n643_dut;
  wire n748_ref;
  wire n748_dut;
  wire [7:0] n426_ref;
  wire [7:0] n426_dut;
  wire n934_ref;
  wire n934_dut;
  wire n214_ref;
  wire n214_dut;
  wire n838_ref;
  wire n838_dut;
  wire [7:0] n211_ref;
  wire [7:0] n211_dut;
  wire [7:0] n835_ref;
  wire [7:0] n835_dut;
  wire n225_ref;
  wire n225_dut;
  wire n121_ref;
  wire n121_dut;
  wire n716_ref;
  wire n716_dut;
  wire n019_ref;
  wire n019_dut;
  wire n720_ref;
  wire n720_dut;
  wire n068_ref;
  wire n068_dut;
  wire n988_ref;
  wire n988_dut;
  wire [31:0] n020_ref;
  wire [31:0] n020_dut;
  wire n699_ref;
  wire n699_dut;
  wire n243_ref;
  wire n243_dut;
  wire n133_ref;
  wire n133_dut;
  wire n600_ref;
  wire n600_dut;
  wire [7:0] n532_ref;
  wire [7:0] n532_dut;
  wire n076_ref;
  wire n076_dut;
  wire n041_ref;
  wire n041_dut;
  wire n780_ref;
  wire n780_dut;
  wire n067_ref;
  wire n067_dut;
  wire [4:0] n938_ref;
  wire [4:0] n938_dut;
  wire [1:0] n507_ref;
  wire [1:0] n507_dut;
  wire [5:0] n685_ref;
  wire [5:0] n685_dut;
  wire [7:0] n865_ref;
  wire [7:0] n865_dut;
  wire [7:0] n229_ref;
  wire [7:0] n229_dut;
  wire [1:0] n726_ref;
  wire [1:0] n726_dut;
  wire n127_ref;
  wire n127_dut;
  wire n254_ref;
  wire n254_dut;
  wire n872_ref;
  wire n872_dut;
  wire n668_ref;
  wire n668_dut;

  RefModule good1 (.clk(clk), .n015(n015), .n322(n322), .n992(n992), .n035(n035), .n151(n151), .n416(n416), .n109(n109), .n257(n257), .n882(n882), .n758(n758), .n836(n836), .n985(n985), .n710(n710), .n580(n580), .n603(n603), .n568(n568), .n290(n290), .n058(n058), .n552(n552), .n529(n529), .n235(n235), .n854(n854), .n881(n881), .n479(n479), .n102(n102), .n584(n584), .n440(n440), .n669(n669), .n282(n282), .n857(n857), .n877(n877), .n220(n220), .n125(n125), .n970(n970), .n733(n733), .n629(n629), .n249(n249), .n415(n415), .n545(n545), .n460(n460), .n048(n048), .n662(n662), .n054(n054), .n056(n056), .n497(n497), .n309(n309), .n208(n208), .n153(n153), .n329(n329), .n915(n915), .n302(n302), .n930(n930), .n820(n820), .n547(n547), .n666(n666), .n676(n676), .n644(n644), .n138(n138_ref), .n338(n338_ref), .n612(n612_ref), .n238(n238_ref), .n027(n027_ref), .n485(n485_ref), .n697(n697_ref), .n237(n237_ref), .n889(n889_ref), .n278(n278_ref), .n486(n486_ref), .n096(n096_ref), .n294(n294_ref), .n736(n736_ref), .n482(n482_ref), .n326(n326_ref), .n468(n468_ref), .n734(n734_ref), .n347(n347_ref), .n569(n569_ref), .n905(n905_ref), .n592(n592_ref), .n539(n539_ref), .n680(n680_ref), .n643(n643_ref), .n748(n748_ref), .n426(n426_ref), .n934(n934_ref), .n214(n214_ref), .n838(n838_ref), .n211(n211_ref), .n835(n835_ref), .n225(n225_ref), .n121(n121_ref), .n716(n716_ref), .n019(n019_ref), .n720(n720_ref), .n068(n068_ref), .n988(n988_ref), .n020(n020_ref), .n699(n699_ref), .n243(n243_ref), .n133(n133_ref), .n600(n600_ref), .n532(n532_ref), .n076(n076_ref), .n041(n041_ref), .n780(n780_ref), .n067(n067_ref), .n938(n938_ref), .n507(n507_ref), .n685(n685_ref), .n865(n865_ref), .n229(n229_ref), .n726(n726_ref), .n127(n127_ref), .n254(n254_ref), .n872(n872_ref), .n668(n668_ref));
  TopModule top_module1 (.clk(clk), .n015(n015), .n322(n322), .n992(n992), .n035(n035), .n151(n151), .n416(n416), .n109(n109), .n257(n257), .n882(n882), .n758(n758), .n836(n836), .n985(n985), .n710(n710), .n580(n580), .n603(n603), .n568(n568), .n290(n290), .n058(n058), .n552(n552), .n529(n529), .n235(n235), .n854(n854), .n881(n881), .n479(n479), .n102(n102), .n584(n584), .n440(n440), .n669(n669), .n282(n282), .n857(n857), .n877(n877), .n220(n220), .n125(n125), .n970(n970), .n733(n733), .n629(n629), .n249(n249), .n415(n415), .n545(n545), .n460(n460), .n048(n048), .n662(n662), .n054(n054), .n056(n056), .n497(n497), .n309(n309), .n208(n208), .n153(n153), .n329(n329), .n915(n915), .n302(n302), .n930(n930), .n820(n820), .n547(n547), .n666(n666), .n676(n676), .n644(n644), .n138(n138_dut), .n338(n338_dut), .n612(n612_dut), .n238(n238_dut), .n027(n027_dut), .n485(n485_dut), .n697(n697_dut), .n237(n237_dut), .n889(n889_dut), .n278(n278_dut), .n486(n486_dut), .n096(n096_dut), .n294(n294_dut), .n736(n736_dut), .n482(n482_dut), .n326(n326_dut), .n468(n468_dut), .n734(n734_dut), .n347(n347_dut), .n569(n569_dut), .n905(n905_dut), .n592(n592_dut), .n539(n539_dut), .n680(n680_dut), .n643(n643_dut), .n748(n748_dut), .n426(n426_dut), .n934(n934_dut), .n214(n214_dut), .n838(n838_dut), .n211(n211_dut), .n835(n835_dut), .n225(n225_dut), .n121(n121_dut), .n716(n716_dut), .n019(n019_dut), .n720(n720_dut), .n068(n068_dut), .n988(n988_dut), .n020(n020_dut), .n699(n699_dut), .n243(n243_dut), .n133(n133_dut), .n600(n600_dut), .n532(n532_dut), .n076(n076_dut), .n041(n041_dut), .n780(n780_dut), .n067(n067_dut), .n938(n938_dut), .n507(n507_dut), .n685(n685_dut), .n865(n865_dut), .n229(n229_dut), .n726(n726_dut), .n127(n127_dut), .n254(n254_dut), .n872(n872_dut), .n668(n668_dut));

  initial begin
    n015 = $random(sd);
    n322 = $random(sd);
    n992 = $random(sd);
    n035 = 1'b1;
    n151 = 1'b1;
    n416 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n109 = $random(sd);
    n257 = $random(sd);
    n882 = 1'b1;
    n758 = $random(sd);
    n836 = 1'b1;
    n985 = $random(sd);
    n710 = $random(sd);
    n580 = $random(sd);
    n603 = $random(sd);
    n568 = $random(sd);
    n290 = $random(sd);
    n058 = 1'b1;
    n552 = $random(sd);
    n529 = $random(sd);
    n235 = $random(sd);
    n854 = $random(sd);
    n881 = $random(sd);
    n479 = 1'b1;
    n102 = $random(sd);
    n584 = $random(sd);
    n440 = $random(sd);
    n669 = $random(sd);
    n282 = $random(sd);
    n857 = $random(sd);
    n877 = $random(sd);
    n220 = $random(sd);
    n125 = $random(sd);
    n970 = $random(sd);
    n733 = $random(sd);
    n629 = $random(sd);
    n249 = $random(sd);
    n415 = $random(sd);
    n545 = $random(sd);
    n460 = $random(sd);
    n048 = $random(sd);
    n662 = $random(sd);
    n054 = 1'b0;
    n056 = $random(sd);
    n497 = $random(sd);
    n309 = $random(sd);
    n208 = $random(sd);
    n153 = $random(sd);
    n329 = $random(sd);
    n915 = $random(sd);
    n302 = 1'b1;
    n930 = $random(sd);
    n820 = $random(sd);
    n547 = $random(sd);
    n666 = $random(sd);
    n676 = $random(sd);
    n644 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n015 <= $random(sd);
      n322 <= $random(sd);
      n992 <= $random(sd);
      n035 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n151 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n416 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n109 <= $random(sd);
      n257 <= $random(sd);
      n882 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n758 <= $random(sd);
      n836 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n985 <= $random(sd);
      n710 <= $random(sd);
      n580 <= $random(sd);
      n603 <= $random(sd);
      n568 <= $random(sd);
      n290 <= $random(sd);
      n058 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n552 <= $random(sd);
      n529 <= $random(sd);
      n235 <= $random(sd);
      n854 <= $random(sd);
      n881 <= $random(sd);
      n479 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n102 <= $random(sd);
      n584 <= $random(sd);
      n440 <= $random(sd);
      n669 <= $random(sd);
      n282 <= $random(sd);
      n857 <= $random(sd);
      n877 <= $random(sd);
      n220 <= $random(sd);
      n125 <= $random(sd);
      n970 <= $random(sd);
      n733 <= $random(sd);
      n629 <= $random(sd);
      n249 <= $random(sd);
      n415 <= $random(sd);
      n545 <= $random(sd);
      n460 <= $random(sd);
      n048 <= $random(sd);
      n662 <= $random(sd);
      n054 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n056 <= $random(sd);
      n497 <= $random(sd);
      n309 <= $random(sd);
      n208 <= $random(sd);
      n153 <= $random(sd);
      n329 <= $random(sd);
      n915 <= $random(sd);
      n302 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n930 <= $random(sd);
      n820 <= $random(sd);
      n547 <= $random(sd);
      n666 <= $random(sd);
      n676 <= $random(sd);
      n644 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n138 = 0, et_n138 = 0;
  integer err_n338 = 0, et_n338 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n238 = 0, et_n238 = 0;
  integer err_n027 = 0, et_n027 = 0;
  integer err_n485 = 0, et_n485 = 0;
  integer err_n697 = 0, et_n697 = 0;
  integer err_n237 = 0, et_n237 = 0;
  integer err_n889 = 0, et_n889 = 0;
  integer err_n278 = 0, et_n278 = 0;
  integer err_n486 = 0, et_n486 = 0;
  integer err_n096 = 0, et_n096 = 0;
  integer err_n294 = 0, et_n294 = 0;
  integer err_n736 = 0, et_n736 = 0;
  integer err_n482 = 0, et_n482 = 0;
  integer err_n326 = 0, et_n326 = 0;
  integer err_n468 = 0, et_n468 = 0;
  integer err_n734 = 0, et_n734 = 0;
  integer err_n347 = 0, et_n347 = 0;
  integer err_n569 = 0, et_n569 = 0;
  integer err_n905 = 0, et_n905 = 0;
  integer err_n592 = 0, et_n592 = 0;
  integer err_n539 = 0, et_n539 = 0;
  integer err_n680 = 0, et_n680 = 0;
  integer err_n643 = 0, et_n643 = 0;
  integer err_n748 = 0, et_n748 = 0;
  integer err_n426 = 0, et_n426 = 0;
  integer err_n934 = 0, et_n934 = 0;
  integer err_n214 = 0, et_n214 = 0;
  integer err_n838 = 0, et_n838 = 0;
  integer err_n211 = 0, et_n211 = 0;
  integer err_n835 = 0, et_n835 = 0;
  integer err_n225 = 0, et_n225 = 0;
  integer err_n121 = 0, et_n121 = 0;
  integer err_n716 = 0, et_n716 = 0;
  integer err_n019 = 0, et_n019 = 0;
  integer err_n720 = 0, et_n720 = 0;
  integer err_n068 = 0, et_n068 = 0;
  integer err_n988 = 0, et_n988 = 0;
  integer err_n020 = 0, et_n020 = 0;
  integer err_n699 = 0, et_n699 = 0;
  integer err_n243 = 0, et_n243 = 0;
  integer err_n133 = 0, et_n133 = 0;
  integer err_n600 = 0, et_n600 = 0;
  integer err_n532 = 0, et_n532 = 0;
  integer err_n076 = 0, et_n076 = 0;
  integer err_n041 = 0, et_n041 = 0;
  integer err_n780 = 0, et_n780 = 0;
  integer err_n067 = 0, et_n067 = 0;
  integer err_n938 = 0, et_n938 = 0;
  integer err_n507 = 0, et_n507 = 0;
  integer err_n685 = 0, et_n685 = 0;
  integer err_n865 = 0, et_n865 = 0;
  integer err_n229 = 0, et_n229 = 0;
  integer err_n726 = 0, et_n726 = 0;
  integer err_n127 = 0, et_n127 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n872 = 0, et_n872 = 0;
  integer err_n668 = 0, et_n668 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n138_ref !== (n138_ref ^ n138_dut ^ n138_ref)) begin
      if (err_n138 == 0) et_n138 = $time;
      err_n138 = err_n138 + 1;
      bad = 1;
    end
    if (n338_ref !== (n338_ref ^ n338_dut ^ n338_ref)) begin
      if (err_n338 == 0) et_n338 = $time;
      err_n338 = err_n338 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n238_ref !== (n238_ref ^ n238_dut ^ n238_ref)) begin
      if (err_n238 == 0) et_n238 = $time;
      err_n238 = err_n238 + 1;
      bad = 1;
    end
    if (n027_ref !== (n027_ref ^ n027_dut ^ n027_ref)) begin
      if (err_n027 == 0) et_n027 = $time;
      err_n027 = err_n027 + 1;
      bad = 1;
    end
    if (n485_ref !== (n485_ref ^ n485_dut ^ n485_ref)) begin
      if (err_n485 == 0) et_n485 = $time;
      err_n485 = err_n485 + 1;
      bad = 1;
    end
    if (n697_ref !== (n697_ref ^ n697_dut ^ n697_ref)) begin
      if (err_n697 == 0) et_n697 = $time;
      err_n697 = err_n697 + 1;
      bad = 1;
    end
    if (n237_ref !== (n237_ref ^ n237_dut ^ n237_ref)) begin
      if (err_n237 == 0) et_n237 = $time;
      err_n237 = err_n237 + 1;
      bad = 1;
    end
    if (n889_ref !== (n889_ref ^ n889_dut ^ n889_ref)) begin
      if (err_n889 == 0) et_n889 = $time;
      err_n889 = err_n889 + 1;
      bad = 1;
    end
    if (n278_ref !== (n278_ref ^ n278_dut ^ n278_ref)) begin
      if (err_n278 == 0) et_n278 = $time;
      err_n278 = err_n278 + 1;
      bad = 1;
    end
    if (n486_ref !== (n486_ref ^ n486_dut ^ n486_ref)) begin
      if (err_n486 == 0) et_n486 = $time;
      err_n486 = err_n486 + 1;
      bad = 1;
    end
    if (n096_ref !== (n096_ref ^ n096_dut ^ n096_ref)) begin
      if (err_n096 == 0) et_n096 = $time;
      err_n096 = err_n096 + 1;
      bad = 1;
    end
    if (n294_ref !== (n294_ref ^ n294_dut ^ n294_ref)) begin
      if (err_n294 == 0) et_n294 = $time;
      err_n294 = err_n294 + 1;
      bad = 1;
    end
    if (n736_ref !== (n736_ref ^ n736_dut ^ n736_ref)) begin
      if (err_n736 == 0) et_n736 = $time;
      err_n736 = err_n736 + 1;
      bad = 1;
    end
    if (n482_ref !== (n482_ref ^ n482_dut ^ n482_ref)) begin
      if (err_n482 == 0) et_n482 = $time;
      err_n482 = err_n482 + 1;
      bad = 1;
    end
    if (n326_ref !== (n326_ref ^ n326_dut ^ n326_ref)) begin
      if (err_n326 == 0) et_n326 = $time;
      err_n326 = err_n326 + 1;
      bad = 1;
    end
    if (n468_ref !== (n468_ref ^ n468_dut ^ n468_ref)) begin
      if (err_n468 == 0) et_n468 = $time;
      err_n468 = err_n468 + 1;
      bad = 1;
    end
    if (n734_ref !== (n734_ref ^ n734_dut ^ n734_ref)) begin
      if (err_n734 == 0) et_n734 = $time;
      err_n734 = err_n734 + 1;
      bad = 1;
    end
    if (n347_ref !== (n347_ref ^ n347_dut ^ n347_ref)) begin
      if (err_n347 == 0) et_n347 = $time;
      err_n347 = err_n347 + 1;
      bad = 1;
    end
    if (n569_ref !== (n569_ref ^ n569_dut ^ n569_ref)) begin
      if (err_n569 == 0) et_n569 = $time;
      err_n569 = err_n569 + 1;
      bad = 1;
    end
    if (n905_ref !== (n905_ref ^ n905_dut ^ n905_ref)) begin
      if (err_n905 == 0) et_n905 = $time;
      err_n905 = err_n905 + 1;
      bad = 1;
    end
    if (n592_ref !== (n592_ref ^ n592_dut ^ n592_ref)) begin
      if (err_n592 == 0) et_n592 = $time;
      err_n592 = err_n592 + 1;
      bad = 1;
    end
    if (n539_ref !== (n539_ref ^ n539_dut ^ n539_ref)) begin
      if (err_n539 == 0) et_n539 = $time;
      err_n539 = err_n539 + 1;
      bad = 1;
    end
    if (n680_ref !== (n680_ref ^ n680_dut ^ n680_ref)) begin
      if (err_n680 == 0) et_n680 = $time;
      err_n680 = err_n680 + 1;
      bad = 1;
    end
    if (n643_ref !== (n643_ref ^ n643_dut ^ n643_ref)) begin
      if (err_n643 == 0) et_n643 = $time;
      err_n643 = err_n643 + 1;
      bad = 1;
    end
    if (n748_ref !== (n748_ref ^ n748_dut ^ n748_ref)) begin
      if (err_n748 == 0) et_n748 = $time;
      err_n748 = err_n748 + 1;
      bad = 1;
    end
    if (n426_ref !== (n426_ref ^ n426_dut ^ n426_ref)) begin
      if (err_n426 == 0) et_n426 = $time;
      err_n426 = err_n426 + 1;
      bad = 1;
    end
    if (n934_ref !== (n934_ref ^ n934_dut ^ n934_ref)) begin
      if (err_n934 == 0) et_n934 = $time;
      err_n934 = err_n934 + 1;
      bad = 1;
    end
    if (n214_ref !== (n214_ref ^ n214_dut ^ n214_ref)) begin
      if (err_n214 == 0) et_n214 = $time;
      err_n214 = err_n214 + 1;
      bad = 1;
    end
    if (n838_ref !== (n838_ref ^ n838_dut ^ n838_ref)) begin
      if (err_n838 == 0) et_n838 = $time;
      err_n838 = err_n838 + 1;
      bad = 1;
    end
    if (n211_ref !== (n211_ref ^ n211_dut ^ n211_ref)) begin
      if (err_n211 == 0) et_n211 = $time;
      err_n211 = err_n211 + 1;
      bad = 1;
    end
    if (n835_ref !== (n835_ref ^ n835_dut ^ n835_ref)) begin
      if (err_n835 == 0) et_n835 = $time;
      err_n835 = err_n835 + 1;
      bad = 1;
    end
    if (n225_ref !== (n225_ref ^ n225_dut ^ n225_ref)) begin
      if (err_n225 == 0) et_n225 = $time;
      err_n225 = err_n225 + 1;
      bad = 1;
    end
    if (n121_ref !== (n121_ref ^ n121_dut ^ n121_ref)) begin
      if (err_n121 == 0) et_n121 = $time;
      err_n121 = err_n121 + 1;
      bad = 1;
    end
    if (n716_ref !== (n716_ref ^ n716_dut ^ n716_ref)) begin
      if (err_n716 == 0) et_n716 = $time;
      err_n716 = err_n716 + 1;
      bad = 1;
    end
    if (n019_ref !== (n019_ref ^ n019_dut ^ n019_ref)) begin
      if (err_n019 == 0) et_n019 = $time;
      err_n019 = err_n019 + 1;
      bad = 1;
    end
    if (n720_ref !== (n720_ref ^ n720_dut ^ n720_ref)) begin
      if (err_n720 == 0) et_n720 = $time;
      err_n720 = err_n720 + 1;
      bad = 1;
    end
    if (n068_ref !== (n068_ref ^ n068_dut ^ n068_ref)) begin
      if (err_n068 == 0) et_n068 = $time;
      err_n068 = err_n068 + 1;
      bad = 1;
    end
    if (n988_ref !== (n988_ref ^ n988_dut ^ n988_ref)) begin
      if (err_n988 == 0) et_n988 = $time;
      err_n988 = err_n988 + 1;
      bad = 1;
    end
    if (n020_ref !== (n020_ref ^ n020_dut ^ n020_ref)) begin
      if (err_n020 == 0) et_n020 = $time;
      err_n020 = err_n020 + 1;
      bad = 1;
    end
    if (n699_ref !== (n699_ref ^ n699_dut ^ n699_ref)) begin
      if (err_n699 == 0) et_n699 = $time;
      err_n699 = err_n699 + 1;
      bad = 1;
    end
    if (n243_ref !== (n243_ref ^ n243_dut ^ n243_ref)) begin
      if (err_n243 == 0) et_n243 = $time;
      err_n243 = err_n243 + 1;
      bad = 1;
    end
    if (n133_ref !== (n133_ref ^ n133_dut ^ n133_ref)) begin
      if (err_n133 == 0) et_n133 = $time;
      err_n133 = err_n133 + 1;
      bad = 1;
    end
    if (n600_ref !== (n600_ref ^ n600_dut ^ n600_ref)) begin
      if (err_n600 == 0) et_n600 = $time;
      err_n600 = err_n600 + 1;
      bad = 1;
    end
    if (n532_ref !== (n532_ref ^ n532_dut ^ n532_ref)) begin
      if (err_n532 == 0) et_n532 = $time;
      err_n532 = err_n532 + 1;
      bad = 1;
    end
    if (n076_ref !== (n076_ref ^ n076_dut ^ n076_ref)) begin
      if (err_n076 == 0) et_n076 = $time;
      err_n076 = err_n076 + 1;
      bad = 1;
    end
    if (n041_ref !== (n041_ref ^ n041_dut ^ n041_ref)) begin
      if (err_n041 == 0) et_n041 = $time;
      err_n041 = err_n041 + 1;
      bad = 1;
    end
    if (n780_ref !== (n780_ref ^ n780_dut ^ n780_ref)) begin
      if (err_n780 == 0) et_n780 = $time;
      err_n780 = err_n780 + 1;
      bad = 1;
    end
    if (n067_ref !== (n067_ref ^ n067_dut ^ n067_ref)) begin
      if (err_n067 == 0) et_n067 = $time;
      err_n067 = err_n067 + 1;
      bad = 1;
    end
    if (n938_ref !== (n938_ref ^ n938_dut ^ n938_ref)) begin
      if (err_n938 == 0) et_n938 = $time;
      err_n938 = err_n938 + 1;
      bad = 1;
    end
    if (n507_ref !== (n507_ref ^ n507_dut ^ n507_ref)) begin
      if (err_n507 == 0) et_n507 = $time;
      err_n507 = err_n507 + 1;
      bad = 1;
    end
    if (n685_ref !== (n685_ref ^ n685_dut ^ n685_ref)) begin
      if (err_n685 == 0) et_n685 = $time;
      err_n685 = err_n685 + 1;
      bad = 1;
    end
    if (n865_ref !== (n865_ref ^ n865_dut ^ n865_ref)) begin
      if (err_n865 == 0) et_n865 = $time;
      err_n865 = err_n865 + 1;
      bad = 1;
    end
    if (n229_ref !== (n229_ref ^ n229_dut ^ n229_ref)) begin
      if (err_n229 == 0) et_n229 = $time;
      err_n229 = err_n229 + 1;
      bad = 1;
    end
    if (n726_ref !== (n726_ref ^ n726_dut ^ n726_ref)) begin
      if (err_n726 == 0) et_n726 = $time;
      err_n726 = err_n726 + 1;
      bad = 1;
    end
    if (n127_ref !== (n127_ref ^ n127_dut ^ n127_ref)) begin
      if (err_n127 == 0) et_n127 = $time;
      err_n127 = err_n127 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n872_ref !== (n872_ref ^ n872_dut ^ n872_ref)) begin
      if (err_n872 == 0) et_n872 = $time;
      err_n872 = err_n872 + 1;
      bad = 1;
    end
    if (n668_ref !== (n668_ref ^ n668_dut ^ n668_ref)) begin
      if (err_n668 == 0) et_n668 = $time;
      err_n668 = err_n668 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n138) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n138", err_n138, et_n138);
    if (err_n338) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n338", err_n338, et_n338);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n238) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n238", err_n238, et_n238);
    if (err_n027) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n027", err_n027, et_n027);
    if (err_n485) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n485", err_n485, et_n485);
    if (err_n697) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n697", err_n697, et_n697);
    if (err_n237) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n237", err_n237, et_n237);
    if (err_n889) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n889", err_n889, et_n889);
    if (err_n278) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n278", err_n278, et_n278);
    if (err_n486) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n486", err_n486, et_n486);
    if (err_n096) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n096", err_n096, et_n096);
    if (err_n294) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n294", err_n294, et_n294);
    if (err_n736) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n736", err_n736, et_n736);
    if (err_n482) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n482", err_n482, et_n482);
    if (err_n326) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n326", err_n326, et_n326);
    if (err_n468) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n468", err_n468, et_n468);
    if (err_n734) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n734", err_n734, et_n734);
    if (err_n347) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n347", err_n347, et_n347);
    if (err_n569) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n569", err_n569, et_n569);
    if (err_n905) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n905", err_n905, et_n905);
    if (err_n592) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n592", err_n592, et_n592);
    if (err_n539) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n539", err_n539, et_n539);
    if (err_n680) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n680", err_n680, et_n680);
    if (err_n643) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n643", err_n643, et_n643);
    if (err_n748) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n748", err_n748, et_n748);
    if (err_n426) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n426", err_n426, et_n426);
    if (err_n934) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n934", err_n934, et_n934);
    if (err_n214) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n214", err_n214, et_n214);
    if (err_n838) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n838", err_n838, et_n838);
    if (err_n211) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n211", err_n211, et_n211);
    if (err_n835) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n835", err_n835, et_n835);
    if (err_n225) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n225", err_n225, et_n225);
    if (err_n121) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n121", err_n121, et_n121);
    if (err_n716) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n716", err_n716, et_n716);
    if (err_n019) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n019", err_n019, et_n019);
    if (err_n720) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n720", err_n720, et_n720);
    if (err_n068) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n068", err_n068, et_n068);
    if (err_n988) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n988", err_n988, et_n988);
    if (err_n020) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n020", err_n020, et_n020);
    if (err_n699) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n699", err_n699, et_n699);
    if (err_n243) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n243", err_n243, et_n243);
    if (err_n133) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n133", err_n133, et_n133);
    if (err_n600) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n600", err_n600, et_n600);
    if (err_n532) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n532", err_n532, et_n532);
    if (err_n076) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n076", err_n076, et_n076);
    if (err_n041) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n041", err_n041, et_n041);
    if (err_n780) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n780", err_n780, et_n780);
    if (err_n067) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n067", err_n067, et_n067);
    if (err_n938) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n938", err_n938, et_n938);
    if (err_n507) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n507", err_n507, et_n507);
    if (err_n685) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n685", err_n685, et_n685);
    if (err_n865) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n865", err_n865, et_n865);
    if (err_n229) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n229", err_n229, et_n229);
    if (err_n726) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n726", err_n726, et_n726);
    if (err_n127) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n127", err_n127, et_n127);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n872) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n872", err_n872, et_n872);
    if (err_n668) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n668", err_n668, et_n668);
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
