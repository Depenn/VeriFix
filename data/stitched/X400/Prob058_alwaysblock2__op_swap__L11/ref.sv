module RefModule (
  input clk,
  input n382,
  input n132,
  input [1:0] n493,
  output [24:0] n088,
  input n456,
  input n409,
  output logic n375,
  input [15:0] n275,
  input n623,
  input n889,
  output n076,
  output n473,
  input [15:0] n856,
  output reg [3:0] n872,
  input n524,
  input n809,
  input n417,
  output [7:0] n833,
  input [4:0] n318,
  input n859,
  input [4:0] n581,
  output n135,
  input n310,
  output n924,
  output n821,
  input n471,
  input [4:0] n138,
  input n392,
  input n433,
  output n959,
  output n499,
  output [7:0] n202,
  output n312,
  input n865,
  output n556,
  output n364,
  input [4:0] n808,
  input n736,
  output reg [3:0] n349,
  input n130,
  input [3:0] n357,
  output [7:0] n439,
  output n681,
  output n227,
  input [2:0] n536,
  output reg [7:0] n368,
  output n585,
  output n450,
  input [1:0] n378,
  input n118,
  output logic [1:0] n950,
  input [7:0] n800,
  output logic n780,
  input n644,
  output [99:0] n440,
  input n532,
  output n113,
  output [7:0] n402,
  input n444,
  output n995,
  output n792,
  output n279,
  output reg [7:0] n894,
  input [99:0] n638,
  input n526,
  output n265,
  output n153,
  output n732,
  input n111,
  output n675,
  input n263,
  input n431,
  input n641,
  input [5:0] n126,
  input [7:0] n539,
  input n652,
  input [255:0] n961,
  input [15:0] n428,
  input n195,
  input n529,
  input n214,
  output logic [15:0] n751,
  input n335,
  input n520,
  output n384,
  output n906,
  input [7:0] n602,
  output reg [3:0] n008,
  output reg n393,
  input n762,
  input [99:0] n425,
  input n988,
  output reg [3:0] n761,
  input n588,
  output [3:0] n636,
  output reg n103,
  output n948,
  input [4:0] n398,
  output n047,
  output reg [3:0] n373,
  input n566,
  output n787,
  output n612,
  input n255,
  output n785,
  input n709,
  output logic n484,
  input n166,
  output reg [2:0] n718,
  input n454,
  input n916,
  input n648,
  input n811,
  input [1:0] n567,
  input [4:0] n671,
  output [3:0] n337,
  output n506,
  input n534,
  output [3:0] n023,
  output [7:0] n074,
  output n475,
  output n923,
  output reg [15:0] n458,
  output reg n546,
  input n934,
  input n791,
  output reg n866,
  output n009,
  output n746,
  input n479,
  input [3:0] n864,
  output [3:0] n358,
  output reg n385,
  output logic n197,
  input [3:0] n061
);

  parameter n210=0, n898=1;
  wire n331, n813;
  reg [7:0] n886;
  reg n694;
  parameter n822=0, n565=1;
  parameter n032=0, n656=1, n527=2, n232=3;
  reg n403;
  reg [2:0] n818 = 0;
  reg [3:0] n504;
  reg n271;
  reg n971;

  assign n636[0] = n736 | n450;

  always @(posedge clk) begin
    if (n948)
      n886 <= {n886[6:0], n506};
  end

  assign n113 = ~&( {n103, n335, n103, n227} );

  assign n506 = n227&n623;

  assign {n074[0],n074[1],n074[2],n074[3],n074[4],n074[5],n074[6],n074[7]} = n539;

  assign n872[n032] = (n337[n032] | n337[n527]) & ~n906;

  assign n473 = ~(n103^n227);

  assign n787 = n384 & n865;

  assign n440 = n130 ? n425 : n638;

  always @(posedge clk)
    if (n382 || n761 == 9)
      n761 <= 0;
    else
      n761 <= n761+1;

  assign n872[n656] = (n337[n032] | n337[n656] | n337[n232]) & n906;

  assign n872[n527] = (n337[n656] | n337[n232]) & ~n906;

  always_comb begin
    case (n694)
      n210: n971 = n265 ? n898 : n210;
      n898: n971 = n532 ? n210: n898;
    endcase
  end

  assign n475 = n227|n623;

  always @(posedge clk) begin
    if (!n889)
      n458 <= 0;
    else begin
      if (n567[0])
        n458[7:0] <= n856[7:0];
      if (n567[1])
        n458[15:8] <= n856[15:8];
    end
  end

  always @(posedge clk, posedge n214) begin
    if (n214) n694 <= n210;
      else n694 <= n971;
  end

  assign n792 = n506&n524 | ~n279&~n456&n506;

  assign n780 = n746 & ~n393;

  assign n732 = n493[1:0]==n378[1:0];

  always @(posedge clk) begin
    n818 <= { n818[2] ^ n279, ~n818[1] & n279, ~n818[0] | n279 };
  end

  assign n023[2:0] = n864[2:0] & n864[3:1];

  assign n364 = n473 ^ n433;

  assign n312 = (n694==n210);

  assign n135 = &n358;

  assign n924 = &{n484, n409, n385} | &{n585, n809, n479};

  always @(*) begin
    case (n536)
      3'h0: n008 = n061;
      3'h1: n008 = n337;
      3'h2: n008 = n358;
      3'h3: n008 = n761;
      3'h4: n008 = n373;
      3'h5: n008 = n761;
      default: n008 = 4'b0;
    endcase
  end

  assign n821 = &{n959, n811} | &{n417, n166};

  assign n337[3:1]  = n864[2:0] | n864[3:1];

  assign n265 = n961[n800];

  assign n331 = n506 & (~n456|n524)&(~n279|n456);

  always @(*) n866 = n473 ^ n433;

  assign n450 = n227^n623;

  assign n358 = n864^{n864[0], n864[3:1]};

  assign n023[3] = 1'bx;

  assign n636[1] = 0;

  assign n047 = n450&n113;

  assign n813 = n506 & (~n456|n524)&(~n279|n524);

  assign n375 = ~(n444 | n118);

  always @(posedge clk) begin
    if (n153)
      n349 <= { n349[2:0], n312 };
    else if (n988)
      n349 <= n349 - 1'b1;
  end

  assign n636[2] = ~n450;

  assign n959 = |n358;

  assign n923 = n384 ? n641 : n113;

  assign n995 = ^n358;

  always @(posedge clk)
    if (n392)
      n103 <= n227;
    else if (n227)
      n103 <= n566;

  assign n153 = (n906 | n195 | n471);

  always @(negedge clk)
    if (n648)
      n894 <= 8'h34;
    else
      n894 <= n602;

  assign n872[n232] = n337[n527] & n906;

  assign n585 = (n337[n232]);

  assign n612 = n393 | n375;

  always_comb begin
  case (n403)
    n822: n271 = n263 ? n565 : n822;
    n565: n271 = n153 ? n822 : n565;
  endcase
  end

  always @(*) begin
    n751 = '1;
    case (n008)
      4'h0: n751 = n458;
      4'h1: n751 = n458;
      4'h2: n751 = n458;
      4'h3: n751 = n458;
      4'h4: n751 = n458;
      4'h5: n751 = n458;
      4'h6: n751 = n428;
      4'h7: n751 = n458;
      4'h8: n751 = n275;
    endcase
  end

  always @(posedge clk)
    if (n762)
      n718 <= 4;
    else if (n718 == 6)
      n718 <= 0;
    else
      n718 <= n718 + 1'b1;

  assign n279 = ~&( {n255, n103, n431, n227} );

    always @(posedge clk, posedge n520) begin
    if (n520) n403 <= n822;
        else n403 <= n271;
  end

  assign n337[0]  = 1'bx;

  always @(posedge clk) n385 <= n473 ^ n433;

  assign n675 = (n403==n565);

  assign n556 = ~|n818;

  assign n499 = ~(n475 | n047);

  always @(posedge clk) begin
    if (~n111)
      n504 <= '0;
    else
      n504 <= {n504[2:0], n588};
  end

  assign n948 = ~(n227&n623);

  assign n197 = (~(n279 ^ n009)) ^ n009;

  assign { n402,n202,n833,n439} = {n398,n318,n581,n671,n808,n138,2'b11};

  always @(posedge clk, posedge n709)
    if (n709)
      n368 <= 0;
    else
      n368 <= n202;

  always @(*) n393 = n384 & n865;

  always @(posedge clk, posedge n859) begin
    if (n859)
      n950 <= 1;
    else if (n310) begin
      if(n950 < 3 && n934)
        n950 <= n950 + 1;
      else if(n950 > 0 && !n934)
        n950 <= n950 - 1;
    end
  end

  assign n906 = ~(n227|n623);

  assign n681 = n227^~n623;

  assign n746 = n126[0]&~n644;

  assign n546 = n886[ {n534, n652, n791} ];

  assign n227 = n504[3];

  assign n636[3] = n736&n450;

  assign n088 = ~{ {5{n546}}, {5{n526}}, {5{n454}}, {5{n135}}, {5{n529}} } ^ {5{n546,n526,n454,n135,n529}};

  always_comb begin
    case (n357)
      4'h0: n484 = 1;
      4'h1: n484 = 1;
      4'h2: n484 = 0;
      4'h3: n484 = 0;
      4'h4: n484 = 1;
      4'h5: n484 = 1;
      4'h6: n484 = 1;
      4'h7: n484 = 0;
      4'h8: n484 = 0;
      4'h9: n484 = 0;
      4'ha: n484 = 0;
      4'hb: n484 = 0;
      4'hc: n484 = 1;
      4'hd: n484 = 0;
      4'he: n484 = 1;
      4'hf: n484 = 1;
    endcase
  end

  assign n785 = (n331 == n813) ? n331 : 1'bx;

  assign n076 = n227 & ~n623;

  assign n009 = (n126[1]|n126[2]|n126[4]|n126[5]) & n644;

  always @(posedge clk)
    if (n132 || n373 == 10)
      n373 <= 1;
    else
      n373 <= n373+1;

  assign n384 = (n694==n898);

endmodule
