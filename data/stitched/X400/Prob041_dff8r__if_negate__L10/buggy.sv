module TopModule (
  input clk,
  input n476,
  input n356,
  output reg [3:0] n032,
  input n469,
  output reg [7:0] n817,
  input [7:0] n331,
  output n764,
  output logic n682,
  input n387,
  output reg [7:0] n070,
  input [2:0] n611,
  output reg [3:0] n963,
  input n254,
  input n760,
  input n016,
  input n031,
  input n605,
  input n189,
  input [31:0] n154,
  output n007,
  input n561,
  output n258,
  input n310,
  input [63:0] n518,
  output logic n027,
  input [7:0] n702,
  input n501,
  input n038,
  input n903,
  output reg [3:0] n247,
  input [99:0] n911,
  input [7:0] n784,
  input [7:0] n996,
  input n199,
  output [7:0] n779,
  input n693,
  output [7:0] n418,
  output [24:0] n375,
  input n725,
  input [7:0] n933,
  output n781,
  output reg [2:0] n908,
  output [3:0] n898,
  output [2:0] n043,
  input n350,
  output reg [99:0] n094,
  input n125,
  input n213,
  output n662,
  output n836,
  output n450,
  input [15:0] n422,
  output reg [511:0] n840,
  output n413,
  output reg [9:0] n065,
  output logic n535,
  input n058,
  input [1:0] n322,
  output reg [3:0] n807,
  output n051,
  output reg n771,
  input n842,
  output logic [1:0] n984,
  input n438,
  input n246,
  input [511:0] n244,
  output reg [7:0] n373,
  input n958,
  input n083,
  output n678,
  output n538,
  input [3:0] n135,
  input n465,
  output reg [4:0] n183,
  input [7:0] n144,
  input [2:0] n729,
  output n188,
  output [31:0] n718,
  input n902,
  output n551,
  output [5:0] n951,
  output n776,
  input [2:0] n624,
  input [3:0] n943,
  output reg [99:0] n835,
  output n583,
  output [3:0] n308,
  output reg [3:0] n524,
  output [3:0] n654,
  output n105,
  input n549,
  input n456,
  input n981,
  input n570,
  output reg n555,
  output n893,
  output n221,
  output n514,
  output n734,
  input n792,
  input n803,
  output [99:0] n437,
  output reg [2:0] n009,
  input [3:0] n757,
  input n859,
  input n864,
  input n166,
  output n164,
  output n147,
  output reg [7:0] n566,
  input n123,
  input n801,
  output reg n896,
  output n140,
  output n627,
  input n299,
  input n798,
  output n003,
  output n490,
  input n088,
  input n256,
  input [3:0] n203,
  input n950,
  output reg [63:0] n398,
  input [3:0] n236,
  input n565,
  input n050,
  output [3:0] n713,
  input n758
);

  wire n978, n687;
  parameter n035=0, n773=1;
  reg [7:0] n522;
  parameter n459=0, n936=1;
  parameter n026=0, n664=1, n178=2, n881=3, n906=4;
  reg [2:0] n309 = 0;
  logic [4:0] n579;
  reg n650;
  reg n844;
  reg n037;
  reg n752;
  reg [2:0] n297, n629;

  assign n776 = 1'b0;

  assign n978 = n725&n221;

  always @(posedge clk)
    n555 <= ~n836;

  always_comb begin
  case (n650)
    n459: n752 = n950 ? n459 : n936;
    n936: n752 = n950 ? n936 : n459;
  endcase
  end

  assign n043 = n611 | n729;

  assign n375 = ~{ {5{n836}}, {5{n213}}, {5{n893}}, {5{n801}}, {5{n549}} } ^ {5{n836,n213,n893,n801,n549}};

    always @(posedge clk, posedge n350) begin
    if (n350) n650 <= n936;
        else n650 <= n752;
  end

  assign n221 = n555 | n792;

  always @(n183) begin
    n579 = n183[4:1];
    n579[4] = n183[0];
    n579[2] ^= n183[0];
  end

  always_comb begin
    n817 = n702;
    if (n817 > n933) n817 = n933;
    if (n817 > n784) n817 = n784;
    if (n817 > n418) n817 = n418;
  end

  assign n437 = n221 ? n835 : n835;

  assign n713[2:0] = n807[2:0] & n807[3:1];

  always @(posedge clk) begin
    if (n221)
      n840 <= n244;
    else begin
      n840 <=
      ~((n840[$bits(n840)-1:1] & n840[$bits(n840)-1:0] & {n840[$bits(n840)-2:0], 1'b0}) |
      (~n840[$bits(n840)-1:1] & ~n840[$bits(n840)-1:0] & ~{n840[$bits(n840)-2:0], 1'b0}) |
      (n840[$bits(n840)-1:1] & ~n840[$bits(n840)-1:0] & ~{n840[$bits(n840)-2:0], 1'b0}) )
      ;
    end
  end

  assign n147 = &n757;

  assign n514 = (n299 | n535 | n535);

  assign {n734,n551,n258,n188} = {n246,n166,n166,n469};

  assign n007 = n050 & n189;

  always @(posedge clk)
    n896 <= n147&~n896 | ~n413&n896;

  always_comb begin
    case (n297)
      n026: n629 = n664;
      n664: n629 = n178;
      n178: n629 = n881;
      n881: n629 = n906;
      n906: n629 = n906;
    endcase
  end

  always @(posedge clk) begin
    if (n561)
      n835 <= n911;
    else if (n984 == 2'h1)
      n835 <= {n835[0], n835[99:1]};
    else if (n984 == 2'h2)
      n835 <= {n835[98:0], n835[99]};
  end

  always @(posedge clk) begin
    n309 <= { n309[2] ^ n535, ~n309[1] & n535, ~n309[0] | n535 };
  end

  assign n898[3:1]  = n807[2:0] | n807[3:1];

  always @(posedge clk)
    if (!(n693))
      n566 <= 0;
    else
      n566 <= n144;

  assign n764 = (n650==n936);

  assign n308[0] = n859 | n058;

  assign n105 = ~n627;

  assign n308[1] = 0;

  assign n003 = n611 || n729;

  assign n718 = {n154[7:0], n154[15:8], n154[23:16], n154[31:24]};

  always @(posedge clk, posedge n031) begin
    if (n031)
      n984 <= 1;
    else if (n758) begin
      if(n984 < 3 && n476)
        n984 <= n984 + 1;
      else if(n984 > 0 && !n476)
        n984 <= n984 - 1;
    end
  end

  assign n164 = |n757;

  always@(*) begin
    if (n140)
      n027 = n387;
  end

  assign n781 = (n007 & n538) ? n125 : n490;

  assign n583 = (n038|n864) & (n016|n535);

  assign {n779, n418} = n422;

  always @(posedge clk)
    if (n140)
      n908 <= 4;
    else if (n908 == 6)
      n908 <= 0;
    else
      n908 <= n908 + 1'b1;

  assign n654 = n807^{n807[0], n807[3:1]};

  assign n687 = n438&n565;

  assign n308[2] = ~n058;

  assign n308[3] = n859&n058;

  always @(posedge clk)
    if (n760) n297 <= n026;
    else n297 <= n629;

  always_comb begin
  case (n844)
    n035: n037 = n570 ? n035 : n773;
    n773: n037 = n570 ? n773 : n035;
  endcase
  end

  assign n951 = {~n729,~n611};

  assign n713[3] = 1'bx;

  assign n538 = (n297 == n026 || n297 == n664 || n297 == n178 || n297 == n881);

  always @(posedge clk) begin
    if (n627)
      n963 <= { n963[2:0], n538 };
    else if (n803)
      n963 <= n963 - 1'b1;
  end

  always @(*) begin
    case (n624)
      3'h0: n032 = n135;
      3'h1: n032 = n203;
      3'h2: n032 = n807;
      3'h3: n032 = n236;
      3'h4: n032 = n963;
      3'h5: n032 = n963;
      default: n032 = 4'b0;
    endcase
  end

    always @(posedge clk) begin
    if (n123) n844 <= n773;
        else n844 <= n037;
  end

  always @(*) n771 = (n007 & n538) ? n125 : n490;

  always_comb
    for (int n046=0;n046<$bits(n094);n046++)
      n094[n046] = n835[$bits(n094)-n046-1];

  always@(posedge clk or posedge n199) begin
    if (n199)
      n535 <= 0;
    else
      n535 <= n256;
  end

  assign n140 = n514 ? n310 : n555;

  assign n627 = ( ~n538 & n682 & ~n538 ) |
        ( ~n538 & n682 & n538 ) |
        ( n538 & ~n682 & n538 ) |
        ( n538 & n682 & n538 ) ;

  initial
    n070 = 8'h0;

  always @(posedge clk) begin
    if (n465)
      n398 <= n518;
    else if (n605) case (n322)
      2'b00: n398 <= {n398[62:0], 1'b0};
      2'b01: n398 <= {n398[55:0], 8'b0};
      2'b10: n398 <= {n398[63], n398[63:1]};
      2'b11: n398 <= {{8{n398[63]}}, n398[63:8]};
      default: n398 <= 64'hx;
    endcase
  end

  always @(posedge clk)
    if (n254 || n065 == 999)
      n065 <= 0;
    else
      n065 <= n065+1;

  always @(posedge clk)
    if (n088)
      n247 <= 0;
    else
      n247 <= n247+1;

  always @(*) begin
    casez (n566)
      default : n009 = 2'h0;
      8'bzzzzzzz1: n009 = 3'h0;
      8'bzzzzzz1z: n009 = 3'h1;
      8'bzzzzz1zz: n009 = 3'h2;
      8'bzzzz1zzz: n009 = 3'h3;
      8'bzzz1zzzz: n009 = 3'h4;
      8'bzz1zzzzz: n009 = 3'h5;
      8'bz1zzzzzz: n009 = 3'h6;
      8'b1zzzzzzz: n009 = 3'h7;
    endcase
  end

  assign n893 = n978|n687;

  assign n662 = ~n893;

  assign n678 = ~|n309;

  always @(posedge clk) begin
    if (n083)
      n183 <= 5'h1;
    else
      n183 <= n579;
  end

  assign n898[0]  = 1'bx;

  assign n450 = 1'b0;

  always @(posedge clk)
    n070 <= n996;

  assign n051 = ^n757;

  assign n836 = n456;

  always @(posedge clk) begin
    n522 <= n331;
    n373 <= n331 ^ n522;
  end

  assign n682 = (~(n356 ^ n903)) ^ n842;

  always @(posedge clk)
    if (n958 || n524 == 9)
      n524 <= 0;
    else
      n524 <= n524+1;

  always @(posedge clk, posedge n501) begin
    if (n501)
      n807 <= 0;
    else if (n836)
      n807 <= n943;
    else if (n627)
      n807 <= n807[3:1];
  end

  assign n413 = (n844==n773);

  assign n490 = ~(n981^n902);

endmodule
