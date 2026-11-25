module TopModule (
  input clk,
  output reg [7:0] n536,
  input n990,
  output reg [31:0] n462,
  input [7:0] n683,
  output n181,
  output logic n361,
  output n838,
  output reg [3:0] n510,
  output n143,
  input n722,
  output n009,
  output [24:0] n371,
  input [5:0] n437,
  output reg [31:0] n265,
  output n645,
  input [2:0] n916,
  output [7:0] n989,
  output n365,
  input n918,
  input [7:0] n832,
  input n419,
  input [3:0] n211,
  output n800,
  input n076,
  input n737,
  output reg n648,
  input n842,
  output [3:0] n168,
  input n140,
  output n796,
  input n631,
  output reg n917,
  input n897,
  input n342,
  output [3:0] n976,
  output n608,
  input n032,
  input n247,
  input n855,
  input n929,
  input n154,
  input n439,
  output n873,
  input n169,
  output [3:0] n261,
  input n264,
  output n553,
  output [99:0] n529,
  input n844,
  input n597,
  input n030,
  input [3:0] n435,
  output logic n530,
  output [4:0] n231,
  input [1:0] n948,
  input [7:0] n429,
  input [31:0] n210,
  output reg n998,
  input [7:0] n377,
  input n649,
  input n669,
  output n657,
  output [99:0] n568,
  output n953,
  input n240,
  output n804,
  input [3:0] n503,
  output n863,
  input n461,
  input n970,
  output [3:0] n886,
  output n833,
  input n641,
  output reg [7:0] n889,
  input n720,
  output n748,
  output logic [1:0] n928,
  input n014,
  output n303,
  input n443,
  input [99:0] n481,
  input n100,
  output n010,
  input [3:0] n682,
  input [3:0] n602,
  output n326,
  output n580,
  output n537,
  output n995,
  output n465,
  output n845,
  input n335,
  output reg [3:0] n965,
  input [7:0] n390,
  output reg n382,
  output reg [1:0] n546,
  output logic n016,
  output n332,
  input n292,
  input n277,
  output reg [2:0] n934,
  output reg [1:0] n524,
  output [2:0] n253,
  input n872,
  output [1:0] n550,
  input n217,
  input n132,
  output n288,
  input n827,
  output n490,
  output [99:0] n262,
  output n059,
  input n374,
  output [31:0] n060
);

  parameter n318=0, n469=1, n501=2, n776=3;
  parameter n988=0, n980=1, n558=2, n309=3, n408=4;
  parameter n055=0, n199=1, n366=2, n456=3;
  parameter n589=0, n736=1, n982=2, n549=3, n302=4;
  reg [31:0] n117;
  reg [1:0] n203;
  logic [31:0] n876;
  parameter n562=0,n197=1;
  reg [1:0] n665;
  reg [2:0] n545, n369;
  reg [2:0] n700, n109;
  reg n933;
  parameter n415=0, n666=1, n354=2, n784=3;
  reg [1:0] n119;
  reg [1:0] n555;
  reg n458, n156;

  always_comb begin
    case (n545)
      n589: n369 = n736;
      n736: n369 = n982;
      n982: n369 = n549;
      n549: n369 = n302;
      n302: n369 = n302;
    endcase
  end

  always_comb begin
    case (n948)
      n415: n524 = n032 ? n666 : n415;
      n666: n524 = n032 ? n666 : n354;
      n354: n524 = n032 ? n784 : n415;
      n784: n524 = n032 ? n666 : n354;
    endcase
  end

  assign n530 = n855 & ~n277;

  always @(*) begin
    case (n976)
      4'h0: n546 = 2'h0;
      4'h1: n546 = 2'h0;
      4'h2: n546 = 2'h1;
      4'h3: n546 = 2'h0;
      4'h4: n546 = 2'h2;
      4'h5: n546 = 2'h0;
      4'h6: n546 = 2'h1;
      4'h7: n546 = 2'h0;
      4'h8: n546 = 2'h3;
      4'h9: n546 = 2'h0;
      4'ha: n546 = 2'h1;
      4'hb: n546 = 2'h0;
      4'hc: n546 = 2'h2;
      4'hd: n546 = 2'h0;
      4'he: n546 = 2'h1;
      4'hf: n546 = 2'h0;
      default: n546 = 2'b0;
    endcase
  end

  assign n465 = &n262;

  assign n804 = n597 ^ n169;

  always@(n265) begin
    n876 = n265[31:1];
    n876[31] = n265[0];
    n876[21] ^= n265[0];
    n876[1] ^= n265[0];
    n876[0] ^= n265[0];
  end

  assign n976[0] = n419 | n995;

  always @(posedge clk, posedge n872) begin
    if (n872)
      n933 <= n562;
    else begin
      case (n933)
        n562: n933 <= n631 ? n197 : n562;
        n197: n933 <= n197;
      endcase
    end
  end

  always @(posedge clk)
    n458 <= n059;

  always @(posedge clk)
    n382 <= n645&~n382 | ~n641&n382;

  always @(posedge clk) begin
    if (n030)
      n510 <= { n510[2:0], n990 };
    else if (n845)
      n510 <= n510 - 1'b1;
  end

  assign n537 = (n100^n365) & n100;

  assign n863 = n437[0]&n833;

  always @(posedge clk, posedge n240)
    if (n240)
      n536 <= 0;
    else
      n536 <= n832;

  always @(posedge clk)
    if (n530)
      n934 <= 4;
    else if (n934 == 6)
      n934 <= 0;
    else
      n934 <= n934 + 1'b1;

  always_comb begin
  case (n665)
    n318: n119 = n365 ? n469 : n318;
    n469: n119 = n365 ? n469 : n501;
    n501: n119 = n365 ? n776 : n318;
    n776: n119 = n365 ? n469 : n501;
  endcase
  end

  assign n365 = (n648 | n998 | n737);

  assign n833 = n929;

  assign n490 = (n933 == n562 && n631==1) | (n933 == n197 && n631==0);

  always @(*) begin
    case (n934)
      3'h0: n965 = n976;
      3'h1: n965 = n682;
      3'h2: n965 = n510;
      3'h3: n965 = n510;
      3'h4: n965 = n510;
      3'h5: n965 = n261;
      default: n965 = 4'b0;
    endcase
  end

  assign n231 = n602+n211;

  assign n168[2:0] = n503[2:0] & n503[3:1];

  always_comb begin
    case (n700)
      n988: n109 = n461 ? n980: n988;
      n980: n109 = n461 ? n558: n988;
      n558: n109 = n461 ? n558 : n309;
      n309: n109 = n461 ? n408 : n988;
      n408: n109 = n408;
    endcase
  end

  always @(posedge clk)
    if (n264) n545 <= n589;
    else n545 <= n369;

  assign n332 = (n948==n784);

  always@(posedge clk) begin
    if (n722)
      n016 <= 0;
    else
      n016 <= n648;
  end

  always @(posedge clk) begin
    n117 <= n210;
    if (n844)
      n462 <= '0;
    else
      n462 <= n462 | (~n210 & n117);
  end

  always_comb begin
    case (n203)
      n055: n555 = n648 ? n199 : n055;
      n199: n555 = n648 ? n199 : n366;
      n366: n555 = n648 ? n456 : n055;
      n456: n555 = n648 ? n199 : n366;
    endcase
  end

  assign n568 = { 1'b0, (n481[98:0] & n481[99:1]) };

  assign n748 = ~n154;

  assign n645 = n143;

  assign n953 = (n545 == n589 || n545 == n736 || n545 == n982 || n545 == n549);

  always @(posedge clk) begin
    if (n649) n203 <= n055;
      else n203 <= n555;
  end

  assign n060 = {n265[7:0], n265[15:8], n265[23:16], n265[31:24]};

  always @(posedge clk, posedge n132) begin
    if (n132) n665 <= n318;
      else n665 <= n119;
  end

  always @(*) n998 = n597 ^ n169;

  assign n796 = ( ~n465 & n217 & ~n014 ) |
        ( ~n465 & n217 & n014 ) |
        ( n465 & ~n217 & n014 ) |
        ( n465 & n217 & n014 ) ;

  assign n886[3:1]  = n503[2:0] | n503[3:1];

  assign n261 = n503^{n503[0], n503[3:1]};

  always @(posedge clk) begin
    if (n918)
      n265 <= 32'h1;
    else
      n265 <= n876;
  end

  always_comb begin
    case (n435)
      4'h0: n361 = 1'bx;
      4'h1: n361 = 1'bx;
      4'h2: n361 = 0;
      4'h3: n361 = 1'bx;
      4'h4: n361 = 1;
      4'h5: n361 = 1'bx;
      4'h6: n361 = 1;
      4'h7: n361 = 0;
      4'h8: n361 = 0;
      4'h9: n361 = 0;
      4'ha: n361 = 1'bx;
      4'hb: n361 = 1;
      4'hc: n361 = 1;
      4'hd: n361 = 1'bx;
      4'he: n361 = 1;
      4'hf: n361 = 1'bx;
    endcase
  end

  assign n529 = { (n481[98:0] | n481[99:1]), 1'b0 };

  assign n838 = ~&( {n970, n140, n669, n897} );

  assign n976[1] = 0;

  assign n550 = n934[0]+n934[1]+n934[2];

  always_comb begin
    n889 = n429;
    if (n889 > n683) n889 = n683;
    if (n889 > n377) n889 = n377;
    if (n889 > n989) n889 = n989;
  end

  always @(posedge clk)
    if (n247) n700 <= n988;
    else n700 <= n109;

  assign n253 = n916;

  assign n009 = (n665==n776);

  assign n181 = (~n800 & ~n998) | (~n796&~n374) | (n374&n800&n796) | (n998&n800&n796);

  assign n371 = ~{ {5{n292}}, {5{n804}}, {5{n076}}, {5{n998}}, {5{n804}} } ^ {5{n292,n804,n076,n998,n804}};

  assign {n326, n995, n845} = n916;

  assign n976[2] = ~n995;

  assign n168[3] = 1'bx;

  assign n288 = ~&( {n720, n439, n365, n800} );

  always @(posedge clk, posedge n335) begin
    if (n335)
      n928 <= 1;
    else if (n443) begin
      if(n928 < 3 && n842)
        n928 <= n928 + 1;
      else if(n928 > 0 && !n842)
        n928 <= n928 - 1;
    end
  end

  assign n873 = n845 & ~n827;

  always @(negedge clk)
    n156 <= n059;

  assign n303 = (n437[1]|n437[2]|n437[4]|n437[5]) & ~n833;

  assign n800 = n845 & n827;

  assign n886[0]  = 1'bx;

  always @(*)
    n917 <= clk ? n458 : n156;

  always @(posedge clk) n648 <= n597 ^ n169;

  assign {n989[0],n989[1],n989[2],n989[3],n989[4],n989[5],n989[6],n989[7]} = n390;

  assign n059 = |n262;

  assign n262 = ~(n481 ^ { n481[0], n481[99:1] });

  assign n580 = 1'b1;

  assign n608 = ^n262;

  assign n976[3] = n419&n995;

  assign n010 = n700 == n408;

  assign n657 = 1'b0;

  assign n143 = (n203==n456);

  assign n553 = n342 & n143;

endmodule
