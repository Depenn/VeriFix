`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg [3:0] n521;
  reg [15:0] n206;
  reg [15:0] n528;
  reg [1:0] n331;
  reg n313;
  reg [7:0] n361;
  reg [3:0] n605;
  reg n875;
  reg n810;
  reg n430;
  reg n093;
  reg n273;
  reg n474;
  reg n815;
  reg n218;
  reg [15:0] n321;
  reg [99:0] n240;
  reg n421;
  reg n388;
  reg n460;
  reg n225;
  reg n371;
  reg [7:0] n603;
  reg [7:0] n991;
  reg n558;
  reg n337;
  reg n297;
  reg n270;
  reg n327;
  reg n140;
  reg n833;
  reg n344;
  reg n392;
  reg [255:0] n524;
  reg n720;
  reg [15:0] n446;
  reg n061;
  reg n973;
  reg n280;
  reg n542;
  reg [1:0] n831;
  reg n835;
  reg [254:0] n113;
  reg n938;
  reg [7:0] n584;
  reg n540;
  reg n721;
  reg n274;
  reg n876;
  reg n947;
  reg n485;
  reg [15:0] n484;
  reg n097;
  reg [2:0] n814;
  reg [3:0] n573;
  reg n956;
  reg [3:0] n137;
  reg n838;
  reg n449;
  reg n631;
  reg [15:0] n275;
  reg n267;
  reg n532;
  reg n095;
  reg [15:0] n796;
  reg n002;
  reg n096;
  reg [15:0] n499;
  reg n090;
  reg [9:0] n941;
  reg n750;
  reg [15:0] n709;
  reg [31:0] n215;
  reg n014;
  reg [7:0] n907;
  reg n142;
  wire n502_ref;
  wire n502_dut;
  wire [7:0] n927_ref;
  wire [7:0] n927_dut;
  wire [2:0] n774_ref;
  wire [2:0] n774_dut;
  wire [3:0] n066_ref;
  wire [3:0] n066_dut;
  wire n434_ref;
  wire n434_dut;
  wire n984_ref;
  wire n984_dut;
  wire n250_ref;
  wire n250_dut;
  wire n490_ref;
  wire n490_dut;
  wire [3:1] n049_ref;
  wire [3:1] n049_dut;
  wire n124_ref;
  wire n124_dut;
  wire [31:0] n448_ref;
  wire [31:0] n448_dut;
  wire n040_ref;
  wire n040_dut;
  wire [1:0] n236_ref;
  wire [1:0] n236_dut;
  wire n727_ref;
  wire n727_dut;
  wire n121_ref;
  wire n121_dut;
  wire [99:0] n050_ref;
  wire [99:0] n050_dut;
  wire n185_ref;
  wire n185_dut;
  wire n411_ref;
  wire n411_dut;
  wire n011_ref;
  wire n011_dut;
  wire [31:0] n874_ref;
  wire [31:0] n874_dut;
  wire n472_ref;
  wire n472_dut;
  wire n365_ref;
  wire n365_dut;
  wire [7:0] n153_ref;
  wire [7:0] n153_dut;
  wire n186_ref;
  wire n186_dut;
  wire n506_ref;
  wire n506_dut;
  wire n301_ref;
  wire n301_dut;
  wire n473_ref;
  wire n473_dut;
  wire n922_ref;
  wire n922_dut;
  wire n672_ref;
  wire n672_dut;
  wire n673_ref;
  wire n673_dut;
  wire n872_ref;
  wire n872_dut;
  wire [31:0] n495_ref;
  wire [31:0] n495_dut;
  wire n966_ref;
  wire n966_dut;
  wire [15:0] n751_ref;
  wire [15:0] n751_dut;
  wire n254_ref;
  wire n254_dut;
  wire n668_ref;
  wire n668_dut;
  wire [3:0] n251_ref;
  wire [3:0] n251_dut;
  wire n021_ref;
  wire n021_dut;
  wire [3:0] n221_ref;
  wire [3:0] n221_dut;
  wire [7:0] n704_ref;
  wire [7:0] n704_dut;
  wire n547_ref;
  wire n547_dut;
  wire n304_ref;
  wire n304_dut;
  wire n544_ref;
  wire n544_dut;
  wire n577_ref;
  wire n577_dut;
  wire n509_ref;
  wire n509_dut;
  wire [7:0] n295_ref;
  wire [7:0] n295_dut;
  wire [3:0] n064_ref;
  wire [3:0] n064_dut;
  wire n393_ref;
  wire n393_dut;
  wire n305_ref;
  wire n305_dut;
  wire n055_ref;
  wire n055_dut;
  wire n086_ref;
  wire n086_dut;
  wire [15:0] n026_ref;
  wire [15:0] n026_dut;
  wire n574_ref;
  wire n574_dut;
  wire [7:0] n175_ref;
  wire [7:0] n175_dut;

  RefModule good1 (.clk(clk), .n521(n521), .n206(n206), .n528(n528), .n331(n331), .n313(n313), .n361(n361), .n605(n605), .n875(n875), .n810(n810), .n430(n430), .n093(n093), .n273(n273), .n474(n474), .n815(n815), .n218(n218), .n321(n321), .n240(n240), .n421(n421), .n388(n388), .n460(n460), .n225(n225), .n371(n371), .n603(n603), .n991(n991), .n558(n558), .n337(n337), .n297(n297), .n270(n270), .n327(n327), .n140(n140), .n833(n833), .n344(n344), .n392(n392), .n524(n524), .n720(n720), .n446(n446), .n061(n061), .n973(n973), .n280(n280), .n542(n542), .n831(n831), .n835(n835), .n113(n113), .n938(n938), .n584(n584), .n540(n540), .n721(n721), .n274(n274), .n876(n876), .n947(n947), .n485(n485), .n484(n484), .n097(n097), .n814(n814), .n573(n573), .n956(n956), .n137(n137), .n838(n838), .n449(n449), .n631(n631), .n275(n275), .n267(n267), .n532(n532), .n095(n095), .n796(n796), .n002(n002), .n096(n096), .n499(n499), .n090(n090), .n941(n941), .n750(n750), .n709(n709), .n215(n215), .n014(n014), .n907(n907), .n142(n142), .n502(n502_ref), .n927(n927_ref), .n774(n774_ref), .n066(n066_ref), .n434(n434_ref), .n984(n984_ref), .n250(n250_ref), .n490(n490_ref), .n049(n049_ref), .n124(n124_ref), .n448(n448_ref), .n040(n040_ref), .n236(n236_ref), .n727(n727_ref), .n121(n121_ref), .n050(n050_ref), .n185(n185_ref), .n411(n411_ref), .n011(n011_ref), .n874(n874_ref), .n472(n472_ref), .n365(n365_ref), .n153(n153_ref), .n186(n186_ref), .n506(n506_ref), .n301(n301_ref), .n473(n473_ref), .n922(n922_ref), .n672(n672_ref), .n673(n673_ref), .n872(n872_ref), .n495(n495_ref), .n966(n966_ref), .n751(n751_ref), .n254(n254_ref), .n668(n668_ref), .n251(n251_ref), .n021(n021_ref), .n221(n221_ref), .n704(n704_ref), .n547(n547_ref), .n304(n304_ref), .n544(n544_ref), .n577(n577_ref), .n509(n509_ref), .n295(n295_ref), .n064(n064_ref), .n393(n393_ref), .n305(n305_ref), .n055(n055_ref), .n086(n086_ref), .n026(n026_ref), .n574(n574_ref), .n175(n175_ref));
  TopModule top_module1 (.clk(clk), .n521(n521), .n206(n206), .n528(n528), .n331(n331), .n313(n313), .n361(n361), .n605(n605), .n875(n875), .n810(n810), .n430(n430), .n093(n093), .n273(n273), .n474(n474), .n815(n815), .n218(n218), .n321(n321), .n240(n240), .n421(n421), .n388(n388), .n460(n460), .n225(n225), .n371(n371), .n603(n603), .n991(n991), .n558(n558), .n337(n337), .n297(n297), .n270(n270), .n327(n327), .n140(n140), .n833(n833), .n344(n344), .n392(n392), .n524(n524), .n720(n720), .n446(n446), .n061(n061), .n973(n973), .n280(n280), .n542(n542), .n831(n831), .n835(n835), .n113(n113), .n938(n938), .n584(n584), .n540(n540), .n721(n721), .n274(n274), .n876(n876), .n947(n947), .n485(n485), .n484(n484), .n097(n097), .n814(n814), .n573(n573), .n956(n956), .n137(n137), .n838(n838), .n449(n449), .n631(n631), .n275(n275), .n267(n267), .n532(n532), .n095(n095), .n796(n796), .n002(n002), .n096(n096), .n499(n499), .n090(n090), .n941(n941), .n750(n750), .n709(n709), .n215(n215), .n014(n014), .n907(n907), .n142(n142), .n502(n502_dut), .n927(n927_dut), .n774(n774_dut), .n066(n066_dut), .n434(n434_dut), .n984(n984_dut), .n250(n250_dut), .n490(n490_dut), .n049(n049_dut), .n124(n124_dut), .n448(n448_dut), .n040(n040_dut), .n236(n236_dut), .n727(n727_dut), .n121(n121_dut), .n050(n050_dut), .n185(n185_dut), .n411(n411_dut), .n011(n011_dut), .n874(n874_dut), .n472(n472_dut), .n365(n365_dut), .n153(n153_dut), .n186(n186_dut), .n506(n506_dut), .n301(n301_dut), .n473(n473_dut), .n922(n922_dut), .n672(n672_dut), .n673(n673_dut), .n872(n872_dut), .n495(n495_dut), .n966(n966_dut), .n751(n751_dut), .n254(n254_dut), .n668(n668_dut), .n251(n251_dut), .n021(n021_dut), .n221(n221_dut), .n704(n704_dut), .n547(n547_dut), .n304(n304_dut), .n544(n544_dut), .n577(n577_dut), .n509(n509_dut), .n295(n295_dut), .n064(n064_dut), .n393(n393_dut), .n305(n305_dut), .n055(n055_dut), .n086(n086_dut), .n026(n026_dut), .n574(n574_dut), .n175(n175_dut));

  initial begin
    n521 = $random(sd);
    n206 = $random(sd);
    n528 = $random(sd);
    n331 = $random(sd);
    n313 = $random(sd);
    n361 = $random(sd);
    n605 = $random(sd);
    n875 = 1'b1;
    n810 = 1'b1;
    n430 = $random(sd);
    n093 = $random(sd);
    n273 = $random(sd);
    n474 = $random(sd);
    n815 = 1'b1;
    n218 = 1'b1;
    n321 = $random(sd);
    n240 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n421 = $random(sd);
    n388 = $random(sd);
    n460 = 1'b1;
    n225 = $random(sd);
    n371 = $random(sd);
    n603 = $random(sd);
    n991 = $random(sd);
    n558 = $random(sd);
    n337 = 1'b1;
    n297 = $random(sd);
    n270 = $random(sd);
    n327 = $random(sd);
    n140 = $random(sd);
    n833 = $random(sd);
    n344 = $random(sd);
    n392 = $random(sd);
    n524 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n720 = $random(sd);
    n446 = $random(sd);
    n061 = 1'b1;
    n973 = $random(sd);
    n280 = $random(sd);
    n542 = $random(sd);
    n831 = $random(sd);
    n835 = $random(sd);
    n113 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n938 = $random(sd);
    n584 = $random(sd);
    n540 = 1'b1;
    n721 = $random(sd);
    n274 = $random(sd);
    n876 = $random(sd);
    n947 = $random(sd);
    n485 = $random(sd);
    n484 = $random(sd);
    n097 = 1'b0;
    n814 = $random(sd);
    n573 = $random(sd);
    n956 = $random(sd);
    n137 = $random(sd);
    n838 = $random(sd);
    n449 = $random(sd);
    n631 = $random(sd);
    n275 = $random(sd);
    n267 = $random(sd);
    n532 = $random(sd);
    n095 = $random(sd);
    n796 = $random(sd);
    n002 = $random(sd);
    n096 = $random(sd);
    n499 = $random(sd);
    n090 = $random(sd);
    n941 = $random(sd);
    n750 = $random(sd);
    n709 = $random(sd);
    n215 = $random(sd);
    n014 = 1'b1;
    n907 = $random(sd);
    n142 = 1'b1;
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n521 <= $random(sd);
      n206 <= $random(sd);
      n528 <= $random(sd);
      n331 <= $random(sd);
      n313 <= $random(sd);
      n361 <= $random(sd);
      n605 <= $random(sd);
      n875 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n810 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n430 <= $random(sd);
      n093 <= $random(sd);
      n273 <= $random(sd);
      n474 <= $random(sd);
      n815 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n218 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n321 <= $random(sd);
      n240 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n421 <= $random(sd);
      n388 <= $random(sd);
      n460 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n225 <= $random(sd);
      n371 <= $random(sd);
      n603 <= $random(sd);
      n991 <= $random(sd);
      n558 <= $random(sd);
      n337 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n297 <= $random(sd);
      n270 <= $random(sd);
      n327 <= $random(sd);
      n140 <= $random(sd);
      n833 <= $random(sd);
      n344 <= $random(sd);
      n392 <= $random(sd);
      n524 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n720 <= $random(sd);
      n446 <= $random(sd);
      n061 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n973 <= $random(sd);
      n280 <= $random(sd);
      n542 <= $random(sd);
      n831 <= $random(sd);
      n835 <= $random(sd);
      n113 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n938 <= $random(sd);
      n584 <= $random(sd);
      n540 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n721 <= $random(sd);
      n274 <= $random(sd);
      n876 <= $random(sd);
      n947 <= $random(sd);
      n485 <= $random(sd);
      n484 <= $random(sd);
      n097 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n814 <= $random(sd);
      n573 <= $random(sd);
      n956 <= $random(sd);
      n137 <= $random(sd);
      n838 <= $random(sd);
      n449 <= $random(sd);
      n631 <= $random(sd);
      n275 <= $random(sd);
      n267 <= $random(sd);
      n532 <= $random(sd);
      n095 <= $random(sd);
      n796 <= $random(sd);
      n002 <= $random(sd);
      n096 <= $random(sd);
      n499 <= $random(sd);
      n090 <= $random(sd);
      n941 <= $random(sd);
      n750 <= $random(sd);
      n709 <= $random(sd);
      n215 <= $random(sd);
      n014 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n907 <= $random(sd);
      n142 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n502 = 0, et_n502 = 0;
  integer err_n927 = 0, et_n927 = 0;
  integer err_n774 = 0, et_n774 = 0;
  integer err_n066 = 0, et_n066 = 0;
  integer err_n434 = 0, et_n434 = 0;
  integer err_n984 = 0, et_n984 = 0;
  integer err_n250 = 0, et_n250 = 0;
  integer err_n490 = 0, et_n490 = 0;
  integer err_n049 = 0, et_n049 = 0;
  integer err_n124 = 0, et_n124 = 0;
  integer err_n448 = 0, et_n448 = 0;
  integer err_n040 = 0, et_n040 = 0;
  integer err_n236 = 0, et_n236 = 0;
  integer err_n727 = 0, et_n727 = 0;
  integer err_n121 = 0, et_n121 = 0;
  integer err_n050 = 0, et_n050 = 0;
  integer err_n185 = 0, et_n185 = 0;
  integer err_n411 = 0, et_n411 = 0;
  integer err_n011 = 0, et_n011 = 0;
  integer err_n874 = 0, et_n874 = 0;
  integer err_n472 = 0, et_n472 = 0;
  integer err_n365 = 0, et_n365 = 0;
  integer err_n153 = 0, et_n153 = 0;
  integer err_n186 = 0, et_n186 = 0;
  integer err_n506 = 0, et_n506 = 0;
  integer err_n301 = 0, et_n301 = 0;
  integer err_n473 = 0, et_n473 = 0;
  integer err_n922 = 0, et_n922 = 0;
  integer err_n672 = 0, et_n672 = 0;
  integer err_n673 = 0, et_n673 = 0;
  integer err_n872 = 0, et_n872 = 0;
  integer err_n495 = 0, et_n495 = 0;
  integer err_n966 = 0, et_n966 = 0;
  integer err_n751 = 0, et_n751 = 0;
  integer err_n254 = 0, et_n254 = 0;
  integer err_n668 = 0, et_n668 = 0;
  integer err_n251 = 0, et_n251 = 0;
  integer err_n021 = 0, et_n021 = 0;
  integer err_n221 = 0, et_n221 = 0;
  integer err_n704 = 0, et_n704 = 0;
  integer err_n547 = 0, et_n547 = 0;
  integer err_n304 = 0, et_n304 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n577 = 0, et_n577 = 0;
  integer err_n509 = 0, et_n509 = 0;
  integer err_n295 = 0, et_n295 = 0;
  integer err_n064 = 0, et_n064 = 0;
  integer err_n393 = 0, et_n393 = 0;
  integer err_n305 = 0, et_n305 = 0;
  integer err_n055 = 0, et_n055 = 0;
  integer err_n086 = 0, et_n086 = 0;
  integer err_n026 = 0, et_n026 = 0;
  integer err_n574 = 0, et_n574 = 0;
  integer err_n175 = 0, et_n175 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n502_ref !== (n502_ref ^ n502_dut ^ n502_ref)) begin
      if (err_n502 == 0) et_n502 = $time;
      err_n502 = err_n502 + 1;
      bad = 1;
    end
    if (n927_ref !== (n927_ref ^ n927_dut ^ n927_ref)) begin
      if (err_n927 == 0) et_n927 = $time;
      err_n927 = err_n927 + 1;
      bad = 1;
    end
    if (n774_ref !== (n774_ref ^ n774_dut ^ n774_ref)) begin
      if (err_n774 == 0) et_n774 = $time;
      err_n774 = err_n774 + 1;
      bad = 1;
    end
    if (n066_ref !== (n066_ref ^ n066_dut ^ n066_ref)) begin
      if (err_n066 == 0) et_n066 = $time;
      err_n066 = err_n066 + 1;
      bad = 1;
    end
    if (n434_ref !== (n434_ref ^ n434_dut ^ n434_ref)) begin
      if (err_n434 == 0) et_n434 = $time;
      err_n434 = err_n434 + 1;
      bad = 1;
    end
    if (n984_ref !== (n984_ref ^ n984_dut ^ n984_ref)) begin
      if (err_n984 == 0) et_n984 = $time;
      err_n984 = err_n984 + 1;
      bad = 1;
    end
    if (n250_ref !== (n250_ref ^ n250_dut ^ n250_ref)) begin
      if (err_n250 == 0) et_n250 = $time;
      err_n250 = err_n250 + 1;
      bad = 1;
    end
    if (n490_ref !== (n490_ref ^ n490_dut ^ n490_ref)) begin
      if (err_n490 == 0) et_n490 = $time;
      err_n490 = err_n490 + 1;
      bad = 1;
    end
    if (n049_ref !== (n049_ref ^ n049_dut ^ n049_ref)) begin
      if (err_n049 == 0) et_n049 = $time;
      err_n049 = err_n049 + 1;
      bad = 1;
    end
    if (n124_ref !== (n124_ref ^ n124_dut ^ n124_ref)) begin
      if (err_n124 == 0) et_n124 = $time;
      err_n124 = err_n124 + 1;
      bad = 1;
    end
    if (n448_ref !== (n448_ref ^ n448_dut ^ n448_ref)) begin
      if (err_n448 == 0) et_n448 = $time;
      err_n448 = err_n448 + 1;
      bad = 1;
    end
    if (n040_ref !== (n040_ref ^ n040_dut ^ n040_ref)) begin
      if (err_n040 == 0) et_n040 = $time;
      err_n040 = err_n040 + 1;
      bad = 1;
    end
    if (n236_ref !== (n236_ref ^ n236_dut ^ n236_ref)) begin
      if (err_n236 == 0) et_n236 = $time;
      err_n236 = err_n236 + 1;
      bad = 1;
    end
    if (n727_ref !== (n727_ref ^ n727_dut ^ n727_ref)) begin
      if (err_n727 == 0) et_n727 = $time;
      err_n727 = err_n727 + 1;
      bad = 1;
    end
    if (n121_ref !== (n121_ref ^ n121_dut ^ n121_ref)) begin
      if (err_n121 == 0) et_n121 = $time;
      err_n121 = err_n121 + 1;
      bad = 1;
    end
    if (n050_ref !== (n050_ref ^ n050_dut ^ n050_ref)) begin
      if (err_n050 == 0) et_n050 = $time;
      err_n050 = err_n050 + 1;
      bad = 1;
    end
    if (n185_ref !== (n185_ref ^ n185_dut ^ n185_ref)) begin
      if (err_n185 == 0) et_n185 = $time;
      err_n185 = err_n185 + 1;
      bad = 1;
    end
    if (n411_ref !== (n411_ref ^ n411_dut ^ n411_ref)) begin
      if (err_n411 == 0) et_n411 = $time;
      err_n411 = err_n411 + 1;
      bad = 1;
    end
    if (n011_ref !== (n011_ref ^ n011_dut ^ n011_ref)) begin
      if (err_n011 == 0) et_n011 = $time;
      err_n011 = err_n011 + 1;
      bad = 1;
    end
    if (n874_ref !== (n874_ref ^ n874_dut ^ n874_ref)) begin
      if (err_n874 == 0) et_n874 = $time;
      err_n874 = err_n874 + 1;
      bad = 1;
    end
    if (n472_ref !== (n472_ref ^ n472_dut ^ n472_ref)) begin
      if (err_n472 == 0) et_n472 = $time;
      err_n472 = err_n472 + 1;
      bad = 1;
    end
    if (n365_ref !== (n365_ref ^ n365_dut ^ n365_ref)) begin
      if (err_n365 == 0) et_n365 = $time;
      err_n365 = err_n365 + 1;
      bad = 1;
    end
    if (n153_ref !== (n153_ref ^ n153_dut ^ n153_ref)) begin
      if (err_n153 == 0) et_n153 = $time;
      err_n153 = err_n153 + 1;
      bad = 1;
    end
    if (n186_ref !== (n186_ref ^ n186_dut ^ n186_ref)) begin
      if (err_n186 == 0) et_n186 = $time;
      err_n186 = err_n186 + 1;
      bad = 1;
    end
    if (n506_ref !== (n506_ref ^ n506_dut ^ n506_ref)) begin
      if (err_n506 == 0) et_n506 = $time;
      err_n506 = err_n506 + 1;
      bad = 1;
    end
    if (n301_ref !== (n301_ref ^ n301_dut ^ n301_ref)) begin
      if (err_n301 == 0) et_n301 = $time;
      err_n301 = err_n301 + 1;
      bad = 1;
    end
    if (n473_ref !== (n473_ref ^ n473_dut ^ n473_ref)) begin
      if (err_n473 == 0) et_n473 = $time;
      err_n473 = err_n473 + 1;
      bad = 1;
    end
    if (n922_ref !== (n922_ref ^ n922_dut ^ n922_ref)) begin
      if (err_n922 == 0) et_n922 = $time;
      err_n922 = err_n922 + 1;
      bad = 1;
    end
    if (n672_ref !== (n672_ref ^ n672_dut ^ n672_ref)) begin
      if (err_n672 == 0) et_n672 = $time;
      err_n672 = err_n672 + 1;
      bad = 1;
    end
    if (n673_ref !== (n673_ref ^ n673_dut ^ n673_ref)) begin
      if (err_n673 == 0) et_n673 = $time;
      err_n673 = err_n673 + 1;
      bad = 1;
    end
    if (n872_ref !== (n872_ref ^ n872_dut ^ n872_ref)) begin
      if (err_n872 == 0) et_n872 = $time;
      err_n872 = err_n872 + 1;
      bad = 1;
    end
    if (n495_ref !== (n495_ref ^ n495_dut ^ n495_ref)) begin
      if (err_n495 == 0) et_n495 = $time;
      err_n495 = err_n495 + 1;
      bad = 1;
    end
    if (n966_ref !== (n966_ref ^ n966_dut ^ n966_ref)) begin
      if (err_n966 == 0) et_n966 = $time;
      err_n966 = err_n966 + 1;
      bad = 1;
    end
    if (n751_ref !== (n751_ref ^ n751_dut ^ n751_ref)) begin
      if (err_n751 == 0) et_n751 = $time;
      err_n751 = err_n751 + 1;
      bad = 1;
    end
    if (n254_ref !== (n254_ref ^ n254_dut ^ n254_ref)) begin
      if (err_n254 == 0) et_n254 = $time;
      err_n254 = err_n254 + 1;
      bad = 1;
    end
    if (n668_ref !== (n668_ref ^ n668_dut ^ n668_ref)) begin
      if (err_n668 == 0) et_n668 = $time;
      err_n668 = err_n668 + 1;
      bad = 1;
    end
    if (n251_ref !== (n251_ref ^ n251_dut ^ n251_ref)) begin
      if (err_n251 == 0) et_n251 = $time;
      err_n251 = err_n251 + 1;
      bad = 1;
    end
    if (n021_ref !== (n021_ref ^ n021_dut ^ n021_ref)) begin
      if (err_n021 == 0) et_n021 = $time;
      err_n021 = err_n021 + 1;
      bad = 1;
    end
    if (n221_ref !== (n221_ref ^ n221_dut ^ n221_ref)) begin
      if (err_n221 == 0) et_n221 = $time;
      err_n221 = err_n221 + 1;
      bad = 1;
    end
    if (n704_ref !== (n704_ref ^ n704_dut ^ n704_ref)) begin
      if (err_n704 == 0) et_n704 = $time;
      err_n704 = err_n704 + 1;
      bad = 1;
    end
    if (n547_ref !== (n547_ref ^ n547_dut ^ n547_ref)) begin
      if (err_n547 == 0) et_n547 = $time;
      err_n547 = err_n547 + 1;
      bad = 1;
    end
    if (n304_ref !== (n304_ref ^ n304_dut ^ n304_ref)) begin
      if (err_n304 == 0) et_n304 = $time;
      err_n304 = err_n304 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n577_ref !== (n577_ref ^ n577_dut ^ n577_ref)) begin
      if (err_n577 == 0) et_n577 = $time;
      err_n577 = err_n577 + 1;
      bad = 1;
    end
    if (n509_ref !== (n509_ref ^ n509_dut ^ n509_ref)) begin
      if (err_n509 == 0) et_n509 = $time;
      err_n509 = err_n509 + 1;
      bad = 1;
    end
    if (n295_ref !== (n295_ref ^ n295_dut ^ n295_ref)) begin
      if (err_n295 == 0) et_n295 = $time;
      err_n295 = err_n295 + 1;
      bad = 1;
    end
    if (n064_ref !== (n064_ref ^ n064_dut ^ n064_ref)) begin
      if (err_n064 == 0) et_n064 = $time;
      err_n064 = err_n064 + 1;
      bad = 1;
    end
    if (n393_ref !== (n393_ref ^ n393_dut ^ n393_ref)) begin
      if (err_n393 == 0) et_n393 = $time;
      err_n393 = err_n393 + 1;
      bad = 1;
    end
    if (n305_ref !== (n305_ref ^ n305_dut ^ n305_ref)) begin
      if (err_n305 == 0) et_n305 = $time;
      err_n305 = err_n305 + 1;
      bad = 1;
    end
    if (n055_ref !== (n055_ref ^ n055_dut ^ n055_ref)) begin
      if (err_n055 == 0) et_n055 = $time;
      err_n055 = err_n055 + 1;
      bad = 1;
    end
    if (n086_ref !== (n086_ref ^ n086_dut ^ n086_ref)) begin
      if (err_n086 == 0) et_n086 = $time;
      err_n086 = err_n086 + 1;
      bad = 1;
    end
    if (n026_ref !== (n026_ref ^ n026_dut ^ n026_ref)) begin
      if (err_n026 == 0) et_n026 = $time;
      err_n026 = err_n026 + 1;
      bad = 1;
    end
    if (n574_ref !== (n574_ref ^ n574_dut ^ n574_ref)) begin
      if (err_n574 == 0) et_n574 = $time;
      err_n574 = err_n574 + 1;
      bad = 1;
    end
    if (n175_ref !== (n175_ref ^ n175_dut ^ n175_ref)) begin
      if (err_n175 == 0) et_n175 = $time;
      err_n175 = err_n175 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n502) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n502", err_n502, et_n502);
    if (err_n927) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n927", err_n927, et_n927);
    if (err_n774) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n774", err_n774, et_n774);
    if (err_n066) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n066", err_n066, et_n066);
    if (err_n434) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n434", err_n434, et_n434);
    if (err_n984) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n984", err_n984, et_n984);
    if (err_n250) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n250", err_n250, et_n250);
    if (err_n490) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n490", err_n490, et_n490);
    if (err_n049) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n049", err_n049, et_n049);
    if (err_n124) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n124", err_n124, et_n124);
    if (err_n448) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n448", err_n448, et_n448);
    if (err_n040) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n040", err_n040, et_n040);
    if (err_n236) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n236", err_n236, et_n236);
    if (err_n727) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n727", err_n727, et_n727);
    if (err_n121) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n121", err_n121, et_n121);
    if (err_n050) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n050", err_n050, et_n050);
    if (err_n185) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n185", err_n185, et_n185);
    if (err_n411) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n411", err_n411, et_n411);
    if (err_n011) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n011", err_n011, et_n011);
    if (err_n874) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n874", err_n874, et_n874);
    if (err_n472) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n472", err_n472, et_n472);
    if (err_n365) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n365", err_n365, et_n365);
    if (err_n153) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n153", err_n153, et_n153);
    if (err_n186) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n186", err_n186, et_n186);
    if (err_n506) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n506", err_n506, et_n506);
    if (err_n301) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n301", err_n301, et_n301);
    if (err_n473) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n473", err_n473, et_n473);
    if (err_n922) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n922", err_n922, et_n922);
    if (err_n672) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n672", err_n672, et_n672);
    if (err_n673) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n673", err_n673, et_n673);
    if (err_n872) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n872", err_n872, et_n872);
    if (err_n495) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n495", err_n495, et_n495);
    if (err_n966) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n966", err_n966, et_n966);
    if (err_n751) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n751", err_n751, et_n751);
    if (err_n254) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n254", err_n254, et_n254);
    if (err_n668) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n668", err_n668, et_n668);
    if (err_n251) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n251", err_n251, et_n251);
    if (err_n021) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n021", err_n021, et_n021);
    if (err_n221) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n221", err_n221, et_n221);
    if (err_n704) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n704", err_n704, et_n704);
    if (err_n547) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n547", err_n547, et_n547);
    if (err_n304) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n304", err_n304, et_n304);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n577) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n577", err_n577, et_n577);
    if (err_n509) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n509", err_n509, et_n509);
    if (err_n295) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n295", err_n295, et_n295);
    if (err_n064) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n064", err_n064, et_n064);
    if (err_n393) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n393", err_n393, et_n393);
    if (err_n305) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n305", err_n305, et_n305);
    if (err_n055) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n055", err_n055, et_n055);
    if (err_n086) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n086", err_n086, et_n086);
    if (err_n026) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n026", err_n026, et_n026);
    if (err_n574) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n574", err_n574, et_n574);
    if (err_n175) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n175", err_n175, et_n175);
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
