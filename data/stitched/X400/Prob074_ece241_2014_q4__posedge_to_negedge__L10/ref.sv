module RefModule (
  input clk,
  input n395,
  output [99:0] n583,
  input [1023:0] n540,
  output reg [2:0] n963,
  input n519,
  input n170,
  input [15:0] n817,
  output reg n481,
  output reg [3:0] n714,
  output n682,
  output [7:0] n136,
  input [7:0] n992,
  input [2:0] n494,
  input [7:0] n570,
  input n135,
  input n412,
  output n921,
  output n438,
  output n554,
  output n705,
  input n946,
  input n966,
  input n274,
  output n434,
  input n308,
  output n028,
  output n571,
  input n014,
  output reg n771,
  input [99:0] n190,
  input n013,
  output [7:0] n788,
  output [3:0] n962,
  output [99:0] n900,
  output n011,
  input [511:0] n018,
  output logic n884,
  output [7:0] n312,
  output reg [1:0] n845,
  output [2:0] n198,
  input n529,
  output n207,
  input n556,
  input n847,
  output n868,
  output reg n263,
  input [5:0] n750,
  input n452,
  output n885,
  output n926,
  input n414,
  output reg [511:0] n161,
  output reg n341,
  output reg n049,
  input [15:0] n957,
  input n859,
  output n233,
  output n604,
  output [31:0] n052,
  input [7:0] n144,
  input [3:0] n151,
  input [255:0] n141,
  output [7:0] n743,
  input n146,
  input n323,
  input [31:0] n350,
  output reg n409,
  output [3:0] n958,
  input [3:0] n918,
  input n724,
  input [2:0] n121,
  input n674,
  output reg [4:0] n193,
  input [3:0] n910,
  output [24:0] n600,
  output n117,
  output logic n956,
  input n505,
  input [9:0] n006,
  input n919,
  input n206,
  input n960,
  output n342,
  output n293,
  input [1:0] n120,
  output n029,
  output n269,
  input n869,
  output n314,
  output n959,
  output n780,
  input [3:0] n840,
  output reg [15:0] n197,
  input n860,
  output n779,
  output n186,
  input n417,
  input n711,
  input n297,
  output reg n367,
  output [99:0] n360,
  input n371,
  input [3:0] n874,
  input [1:0] n450,
  output n515,
  output reg [31:0] n107,
  input n318,
  output reg [31:0] n629,
  output n632,
  output reg n878,
  input n090,
  output logic n444,
  output n422,
  output n510,
  output reg [9:0] n666
);

  logic [4:0] n033;
  reg [7:0] n520;
  parameter n733=0, n814=1, n389=2, n601=3, n871=4;
  logic [9:0] n185;
  reg [2:0] n594 = 0;
  reg [31:0] n839;
  wire n471, n478;
  parameter n567=0,n772=1,n214=2;
  reg [2:0] n637, n767;
  parameter n460=0, n670=1, n400=2, n243=3;
  wire [8:0] n968 = n743+n992;
  reg [1:0] n625;
  reg [1:0] n092;
  reg [1:0] n709;
  logic [31:0] n182;

  assign n780 = n919 & n556;

  always @(*)
    case (n198)
      0: n197 = 4658;
      1: n197 = 44768;
      2: n197 = 10196;
      3: n197 = 23054;
      4: n197 = 8294;
      5: n197 = 25806;
      6: n197 = 50470;
      7: n197 = 12057;
    endcase

  assign n207 = (~n859 & ~n674) | (~n297&~n341) | (n341&n859&n297) | (n674&n859&n297);

  always @(posedge clk) begin
    if (n519) n637 <= n733;
    else n637 <= n767;
  end

  assign n269 = n013;

  assign n959 = ~(n117 | n371);

  assign n471 = n884&n571;

  always_comb begin
  case (n625)
    n460: n092 = n960 ? n670 : n460;
    n670: n092 = n960 ? n670 : n400;
    n400: n092 = n960 ? n243 : n460;
    n243: n092 = n960 ? n670 : n400;
  endcase
  end

  assign n360 = { 1'b0, (n190[98:0] & n190[99:1]) };

  assign n958[0] = n946 | n966;

  assign n583 = { (n190[98:0] | n190[99:1]), 1'b0 };

  assign n478 = n959&n779;

  always @(*) begin
    case (n151)
      4'h0: n845 = 2'h0;
      4'h1: n845 = 2'h0;
      4'h2: n845 = 2'h1;
      4'h3: n845 = 2'h0;
      4'h4: n845 = 2'h2;
      4'h5: n845 = 2'h0;
      4'h6: n845 = 2'h1;
      4'h7: n845 = 2'h0;
      4'h8: n845 = 2'h3;
      4'h9: n845 = 2'h0;
      4'ha: n845 = 2'h1;
      4'hb: n845 = 2'h0;
      4'hc: n845 = 2'h2;
      4'hd: n845 = 2'h0;
      4'he: n845 = 2'h1;
      4'hf: n845 = 2'h0;
      default: n845 = 2'b0;
    endcase
  end

  always @(posedge clk) begin
    if (n926)
      n520 <= {n520[6:0], n029};
  end

  always_comb begin
    case (n637)
      n733: n767 = n878 ? n814 : n733;
      n814: n767 = n878 ? n871 : n814;
      n389: n767 = n878 ? n814 : n389;
      n601: n767 = n878 ? n389 : n814;
      n871: n767 = n878 ? n871 : n601;
      default: n767 = 'x;
    endcase
  end

  assign n434 = &n910;

  assign n604 = |n910;

  always @(posedge clk) begin
    n594 <= { n594[2] ^ n869, ~n594[1] & n869, ~n594[0] | n869 };
  end

  assign n049 = n520[ {n515, n926, n885} ];

  always@(n629) begin
    n182 = n629[31:1];
    n182[31] = n629[0];
    n182[21] ^= n629[0];
    n182[1] ^= n629[0];
    n182[0] ^= n629[0];
  end

  always @(posedge clk)
    if (n452)
      n409 <= n571;
    else if (n395)
      n409 <= n959;

  assign n956 = n090 & ~n711;

  assign n515 = n750[0]&~n417;

  always @(posedge clk, posedge n170) begin
    if (n170)
      n709 <= n567;
    else begin
      case (n709)
        n567: n709 <= n571 ? n214 : n567;
        n772: n709 <= n571 ? n772 : n214;
        n214: n709 <= n571 ? n772 : n214;
      endcase
    end
  end

  assign n342 = n471|n478;

  always @(posedge clk) begin
    if (n135)
      n629 <= 32'h1;
    else
      n629 <= n182;
  end

  assign n682 = 1'b0;

  always @(posedge clk, posedge n323) begin
    if (n323) n625 <= n460;
      else n625 <= n092;
  end

  assign {n233,n011,n117,n921} = {n885,n206,n206,n885};

  assign n705 = (n750[1]|n750[2]|n750[4]|n750[5]) & n417;

  always @(posedge clk) begin
    n839 <= n350;
    if (n318)
      n107 <= '0;
    else
      n107 <= n107 | (~n350 & n839);
  end

  assign n438 = n450[1:0]==n120[1:0];

  assign n422 = (n625==n243);

  assign n052 = { {24{n144[7]}}, n144 };

  assign n788 = n968[7:0];

  assign n868 = (n878|n779) & (n926|n959);

  always @(posedge clk) begin
    if (n505)
      n161 <= n018;
    else begin
      n161 <=
      ~((n161[$bits(n161)-1:1] & n161[$bits(n161)-1:0] & {n161[$bits(n161)-2:0], 1'b0}) |
      (~n161[$bits(n161)-1:1] & ~n161[$bits(n161)-1:0] & ~{n161[$bits(n161)-2:0], 1'b0}) |
      (n161[$bits(n161)-1:1] & ~n161[$bits(n161)-1:0] & ~{n161[$bits(n161)-2:0], 1'b0}) )
      ;
    end
  end

  always @(n193) begin
    n033 = n193[4:1];
    n033[4] = n193[0];
    n033[2] ^= n193[0];
  end

  assign n900 = n190 ^ { n190[0], n190[99:1] };

  assign n600 = ~{ {5{n779}}, {5{n412}}, {5{n409}}, {5{n308}}, {5{n014}} } ^ {5{n779,n412,n409,n308,n014}};

  assign n028 = n141[n570];

  assign n314 = ~n342;

  always @(posedge clk)
    if (n274 || n666 == 999)
      n666 <= 0;
    else
      n666 <= n666+1;

  assign {n312, n743} = n817;

  always @(posedge clk)
    if(n724) n185 <= n006;
    else if(n185 != 0) n185 <= n185 - 1;

  always_comb begin
    case (n918)
      4'h0: n444 = 1'bx;
      4'h1: n444 = 1'bx;
      4'h2: n444 = 0;
      4'h3: n444 = 1'bx;
      4'h4: n444 = 1;
      4'h5: n444 = 1'bx;
      4'h6: n444 = 1;
      4'h7: n444 = 0;
      4'h8: n444 = 0;
      4'h9: n444 = 0;
      4'ha: n444 = 1'bx;
      4'hb: n444 = 1;
      4'hc: n444 = 1;
      4'hd: n444 = 1'bx;
      4'he: n444 = 1;
      4'hf: n444 = 1'bx;
    endcase
  end

  assign n293 = ~|n594;

  always@(posedge clk) begin
    if (n117)
      n884 <= 0;
    else
      n884 <= n117;
  end

  assign {n136[0],n136[1],n136[2],n136[3],n136[4],n136[5],n136[6],n136[7]} = n788;

  assign n926 = n529 | n314;

  assign n198 = n494;

  assign n510 = (n709 == n214);

  always @(*) begin
    casez (n312)
      default : n963 = 2'h0;
      8'bzzzzzzz1: n963 = 3'h0;
      8'bzzzzzz1z: n963 = 3'h1;
      8'bzzzzz1zz: n963 = 3'h2;
      8'bzzzz1zzz: n963 = 3'h3;
      8'bzzz1zzzz: n963 = 3'h4;
      8'bzz1zzzzz: n963 = 3'h5;
      8'bz1zzzzzz: n963 = 3'h6;
      8'b1zzzzzzz: n963 = 3'h7;
    endcase
  end

  assign n962 = {n540[n312*4+3], n540[n312*4+2], n540[n312*4+1], n540[n312*4+0]};

  assign n481 = (n637 == n601) || (n637 == n871);

  assign n958[1] = 0;

  always @(*) begin
    {n263, n341, n367, n878} = 0;
    case (n957)
      16'he06b: n341 = 1;
      16'he072: n367 = 1;
      16'he074: n878 = 1;
      16'he075: n263 = 1;
    endcase
  end

  assign n554 = !(n743[7]^n992[7]) && (n743[7] != n788[7]);

  assign n779 = n185 == 0;

  always @(*) n771 = n919 & n556;

  assign n885 = ^n910;

  assign n958[2] = ~n966;

  assign n958[3] = n946&n966;

  always @(*) begin
    case (n121)
      3'h0: n714 = n840;
      3'h1: n714 = n962;
      3'h2: n714 = n962;
      3'h3: n714 = n958;
      3'h4: n714 = n958;
      3'h5: n714 = n874;
      default: n714 = 4'b0;
    endcase
  end

  always @(posedge clk) begin
    if (n847)
      n193 <= 5'h1;
    else
      n193 <= n033;
  end

  assign n571 = ~(n860^n414);

  assign {n029, n632, n186} = n494;

endmodule
