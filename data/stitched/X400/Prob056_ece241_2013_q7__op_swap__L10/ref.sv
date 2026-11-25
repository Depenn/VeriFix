module RefModule (
  input clk,
  input [7:0] n381,
  input [7:0] n225,
  output n470,
  output [31:0] n565,
  input n563,
  output n677,
  output reg [3:0] n792,
  output n848,
  output [7:0] n157,
  output logic n944,
  input n350,
  input [99:0] n407,
  input n634,
  input n382,
  input [3:0] n331,
  output reg [1:0] n865,
  output n140,
  output logic n419,
  input n743,
  output n095,
  input n935,
  input [7:0] n500,
  output reg [7:0] n432,
  output reg [15:0] n477,
  output n411,
  output [7:0] n536,
  input n283,
  output reg [99:0] n657,
  output reg n304,
  input n007,
  input [3:0] n793,
  input n332,
  input n068,
  input n901,
  input n906,
  input [2:0] n256,
  output n513,
  output [7:0] n136,
  output logic n076,
  input [3:0] n992,
  output reg n089,
  output [24:0] n399,
  output n838,
  output n863,
  output logic n316,
  input [99:0] n973,
  output [7:0] n800,
  output n326,
  output reg n750,
  input n246,
  output [7:0] n997,
  output logic n603,
  output n632,
  input n881,
  input [3:0] n371,
  output n056,
  input n927,
  output n578,
  output [3:0] n259,
  output n486,
  output n850,
  input n344,
  output n439,
  input [3:0] n447,
  input n313,
  input [2:0] n862,
  input n388,
  output reg [7:0] n322,
  output n118,
  output n090,
  output [3:0] n989,
  input n960,
  output [3:0] n260,
  output reg [9:0] n815,
  input n622,
  input n456,
  output reg [7:0] n591,
  input n269,
  input [15:0] n601,
  output [7:0] n976,
  output reg [99:0] n587,
  output n075,
  input n688,
  output [2:0] n265,
  output n593,
  output reg [31:0] n054,
  output reg n035,
  output logic n748,
  input [7:0] n515,
  input [4:0] n554,
  input n556,
  input n987,
  output n783,
  output n946,
  output reg [31:0] n119,
  output [4:0] n697,
  input n724,
  input n795,
  output reg n583,
  input [5:0] n880,
  input n091,
  input [7:0] n490,
  output n972,
  output n847,
  output [3:0] n670,
  output n137,
  output reg [1:0] n485,
  input [1:0] n908,
  input n665,
  output reg n403,
  input n465,
  input n300,
  input n429,
  input [7:0] n345,
  output reg n820
);

  reg [3:0] n488;
  reg n996, n664;
  parameter n640=0,n660=1;
  parameter n586=0, n415=1;
  parameter n502=0, n097=1, n589=2, n037=3, n711=4;
  reg n534;
  reg n843;
  reg [2:0] n777, n461;
  parameter n161=0, n112=1, n835=2, n756=3;
  logic [31:0] n537;
  reg n426;
  reg [31:0] n066;
  reg [7:0] n596;

  always_comb begin
    case (n793)
      4'h0: n748 = 1'bx;
      4'h1: n748 = 1'bx;
      4'h2: n748 = 0;
      4'h3: n748 = 1'bx;
      4'h4: n748 = 1;
      4'h5: n748 = 1'bx;
      4'h6: n748 = 1;
      4'h7: n748 = 0;
      4'h8: n748 = 0;
      4'h9: n748 = 0;
      4'ha: n748 = 1'bx;
      4'hb: n748 = 1;
      4'hc: n748 = 1;
      4'hd: n748 = 1'bx;
      4'he: n748 = 1;
      4'hf: n748 = 1'bx;
    endcase
  end

  always_comb begin
    case (n989)
      4'h0: n603 = 1;
      4'h1: n603 = 1;
      4'h2: n603 = 0;
      4'h3: n603 = 0;
      4'h4: n603 = 1;
      4'h5: n603 = 1;
      4'h6: n603 = 1;
      4'h7: n603 = 0;
      4'h8: n603 = 0;
      4'h9: n603 = 0;
      4'ha: n603 = 0;
      4'hb: n603 = 0;
      4'hc: n603 = 1;
      4'hd: n603 = 0;
      4'he: n603 = 1;
      4'hf: n603 = 1;
    endcase
  end

  always_comb begin
    case (n843)
      n586: n426 = n944 ? n415 : n586;
      n415: n426 = n748 ? n586: n415;
    endcase
  end

  always@(n054) begin
    n537 = n054[31:1];
    n537[31] = n054[0];
    n537[21] ^= n054[0];
    n537[1] ^= n054[0];
    n537[0] ^= n054[0];
  end

  assign n399 = ~{ {5{n486}}, {5{n486}}, {5{n137}}, {5{n350}}, {5{n486}} } ^ {5{n486,n486,n137,n350,n486}};

  always @(posedge clk)
    n996 <= n300;

  assign n847 = 1'b1;

  assign n056 = ~(n344^n382);

  assign n697 = n371+n447;

  always @(posedge clk, posedge n987) begin
    if (n987)
      n534 <= n640;
    else begin
      case (n534)
        n640: n534 <= n419 ? n660 : n640;
        n660: n534 <= n660;
      endcase
    end
  end

  always_comb begin
    case (n777)
      n502: n461 = n935 ? n097: n502;
      n097: n461 = n935 ? n589: n502;
      n589: n461 = n935 ? n589 : n037;
      n037: n461 = n935 ? n711 : n502;
      n711: n461 = n711;
    endcase
  end

  assign n578 = (n419 & n076) ? n850 : n848;

  assign n565 = {n119[7:0], n119[15:8], n119[23:16], n119[31:24]};

  assign n265 = n256;

  assign { n157,n976,n136,n536} = {n697,n697,n697,n554,n697,n697,2'b11};

  assign n783 = (n534 == n640 && n419==1) | (n534 == n660 && n419==0);

  always @(posedge clk)
    if (n927) n777 <= n502;
    else n777 <= n461;

  assign n946 = ~(n439^n578);

  assign {n137, n972, n593} = n256;

  always @(posedge clk, posedge n724) begin
    if (n724) n843 <= n586;
      else n843 <= n426;
  end

  always @(*) begin
    case (n992)
      4'h0: n865 = 2'h0;
      4'h1: n865 = 2'h0;
      4'h2: n865 = 2'h1;
      4'h3: n865 = 2'h0;
      4'h4: n865 = 2'h2;
      4'h5: n865 = 2'h0;
      4'h6: n865 = 2'h1;
      4'h7: n865 = 2'h0;
      4'h8: n865 = 2'h3;
      4'h9: n865 = 2'h0;
      4'ha: n865 = 2'h1;
      4'hb: n865 = 2'h0;
      4'hc: n865 = 2'h2;
      4'hd: n865 = 2'h0;
      4'he: n865 = 2'h1;
      4'hf: n865 = 2'h0;
      default: n865 = 2'b0;
    endcase
  end

  always@(*) begin
    if (n439)
      n076 = n513;
  end

  always @(*) begin
    {n750, n304, n583, n035} = 0;
    case (n477)
      16'he06b: n304 = 1;
      16'he072: n583 = 1;
      16'he074: n035 = 1;
      16'he075: n750 = 1;
    endcase
  end

  assign n259[0] = n563 | n972;

  always @(posedge clk) begin
    if (~n906)
      n488 <= '0;
    else
      n488 <= {n488[2:0], n901};
  end

  always_comb begin
    n591 = n381;
    if (n591 > n515) n591 = n515;
    if (n591 > n490) n591 = n490;
    if (n591 > n500) n591 = n500;
  end

  always @(posedge clk)
    if (n622 || n815 == 999)
      n815 <= 0;
    else
      n815 <= n815+1;

  assign n989[2:0] = n331[2:0] & n331[3:1];

  assign n260[3:1]  = n331[2:0] | n331[3:1];

  assign {n848,n513,n095,n470} = {n283,n748,n748,n465};

  assign n486 = ~&( {n634, n578, n095, n403} );

  assign n850 = (n843==n586);

  assign n670 = n331^{n331[0], n331[3:1]};

  always @(posedge clk) begin
    if (n313)
      n792 <= { n792[2:0], n881 };
    else if (n332)
      n792 <= n792 - 1'b1;
  end

  always @(negedge clk)
    n664 <= n300;

  always @(*)
    case (n862)
      0: n477 = 4658;
      1: n477 = 44768;
      2: n477 = 10196;
      3: n477 = 23054;
      4: n477 = 8294;
      5: n477 = 25806;
      6: n477 = 50470;
      7: n477 = 12057;
    endcase

  assign n632 = ~&( {n795, n578, n246, n388} );

  always @(*)
    n820 <= clk ? n996 : n664;

  assign n259[1] = 0;

  assign n259[2] = ~n972;

  always @(*) n403 = (n419 & n076) ? n850 : n848;

  always @(posedge clk) begin
    if (n007)
      n657 <= n973;
    else if (n908 == 2'h1)
      n657 <= {n657[0], n657[99:1]};
    else if (n908 == 2'h2)
      n657 <= {n657[98:0], n657[99]};
  end

  assign {n997, n800} = n601;

  assign n140 = n632&n783;

  always_comb begin
    case (n865)
      n161: n485 = n688 ? n112 : n161;
      n112: n485 = n688 ? n112 : n835;
      n835: n485 = n688 ? n756 : n161;
      n756: n485 = n688 ? n112 : n835;
    endcase
  end

  always @(posedge clk) begin
    if (n269)
      n054 <= 32'h1;
    else
      n054 <= n537;
  end

  assign n439 = n326;

  assign n838 = (n843==n415);

  assign n316 = n665 & ~n470;

  initial
    n322 = 8'h0;

  always_comb
    for (int n050=0;n050<$bits(n587);n050++)
      n587[n050] = n407[$bits(n587)-n050-1];

  assign n075 = n488[3];

  assign n259[3] = n563&n972;

  assign n677 = ~(n960 | n578);

  assign n944 = (~(n748 ^ n090)) ^ n411;

  assign n118 = n777 == n711;

  assign n989[3] = 1'bx;

  assign n863 = (n865==n756);

  always @(posedge clk)
    n322 <= n225;

  always @(posedge clk)
    n089 <= n748&~n089 | ~n743&n089;

  assign n326 = (~n456 & ~n556) | (~n748&~n850) | (n850&n456&n748) | (n556&n456&n748);

  assign n090 = n880[0]&~n429;

  always @(posedge clk) begin
    n066 <= n054;
    if (n091)
      n119 <= '0;
    else
      n119 <= n119 | (~n054 & n066);
  end

  always @(posedge clk) begin
    n596 <= n345;
    n432 <= n345 & ~n596;
  end

  assign n260[0]  = 1'bx;

  assign n419 = ~(n068 | n411);

  assign n411 = (n880[1]|n880[2]|n880[4]|n880[5]) & n429;

endmodule
