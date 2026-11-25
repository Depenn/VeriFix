module TopModule (
  input clk,
  output n987,
  output [7:0] n364,
  output reg [4:0] n964,
  output n005,
  input [7:0] n382,
  output reg [7:0] n258,
  input [2:0] n039,
  input n997,
  output n230,
  input n132,
  output n051,
  input [99:0] n794,
  output n175,
  input n861,
  output reg [3:0] n720,
  output logic n462,
  output reg n371,
  output n441,
  output n543,
  output n907,
  input n116,
  input [7:0] n580,
  input [5:0] n699,
  input n514,
  output reg [7:0] n625,
  output n990,
  input [15:0] n432,
  output n291,
  output n262,
  output reg [511:0] n581,
  input n461,
  output reg [3:0] n891,
  input n073,
  output n128,
  input [511:0] n442,
  output n327,
  input n905,
  input n912,
  input [7:0] n235,
  input n668,
  input n898,
  output [99:0] n114,
  input [3:0] n957,
  input n788,
  output logic [1:0] n009,
  input n893,
  input [9:0] n583,
  output reg [15:0] n807,
  output logic n203,
  output logic n693,
  input [3:0] n848,
  output n046,
  input n792,
  input n136,
  output n612,
  output n626,
  output [3:0] n477,
  input n868,
  output n585,
  output n736,
  output n941,
  input n261,
  input n821,
  input n464,
  output n639,
  output n072,
  input n204,
  output reg [3:0] n933,
  output n942,
  output reg [99:0] n921,
  output n539,
  output [99:0] n134,
  input n162,
  output logic n263,
  output n746,
  input n700,
  input [7:0] n021,
  output n266,
  output [7:0] n333,
  input n773,
  output reg [7:0] n207,
  input n400,
  output [31:0] n876,
  output reg n735,
  output n662,
  input n180,
  output [99:0] n867,
  output logic n254,
  input [5:0] n484,
  output [3:0] n681,
  input n654,
  input [7:0] n334,
  output n058,
  input [3:0] n655,
  output n097,
  input [1:0] n243,
  output [3:0] n836,
  input n332,
  output reg n044,
  output n188,
  input [3:0] n510,
  output [3:0] n392,
  input n522
);

  reg [2:0] n336 = 0;
  parameter n811=0, n819=1;
  reg [7:0] n314;
  logic [9:0] n952;
  parameter n370=0, n702=1, n930=2, n562=3;
  reg n708;
  parameter n901=0, n528=1, n199=2, n137=3, n658=4;
  wire [8:0] n215 = n334+n258;
  reg [2:0] n509, n507;
  logic [4:0] n542;
  reg n587;
  parameter n825=0,n672=1;
  reg n222;
  parameter n201=0,n082=1,n453=2;
  reg [1:0] n337;

  always_comb begin
    case (n720)
      4'h0: n263 = 1;
      4'h1: n263 = 1;
      4'h2: n263 = 0;
      4'h3: n263 = 0;
      4'h4: n263 = 1;
      4'h5: n263 = 1;
      4'h6: n263 = 1;
      4'h7: n263 = 0;
      4'h8: n263 = 0;
      4'h9: n263 = 0;
      4'ha: n263 = 0;
      4'hb: n263 = 0;
      4'hc: n263 = 1;
      4'hd: n263 = 0;
      4'he: n263 = 1;
      4'hf: n263 = 1;
    endcase
  end

  always_comb begin
    case (n720)
      4'h0: n462 = 1'bx;
      4'h1: n462 = 1'bx;
      4'h2: n462 = 0;
      4'h3: n462 = 1'bx;
      4'h4: n462 = 1;
      4'h5: n462 = 1'bx;
      4'h6: n462 = 1;
      4'h7: n462 = 0;
      4'h8: n462 = 0;
      4'h9: n462 = 0;
      4'ha: n462 = 1'bx;
      4'hb: n462 = 1;
      4'hc: n462 = 1;
      4'hd: n462 = 1'bx;
      4'he: n462 = 1;
      4'hf: n462 = 1'bx;
    endcase
  end

  assign n114 = { 1'b0, (n921[98:0] & n921[99:1]) };

  always @(posedge clk)
    if(n773) n952 <= n583;
    else if(n952 != 0) n952 <= n952 - 1;

  always @(n964) begin
    n542 = n964[4:1];
    n542[4] = n964[0];
    n542[2] ^= n964[0];
  end

  initial
    n044 = 1'hx;

  always @(posedge clk, posedge n073)
    if (n073)
      n207 <= 0;
    else
      n207 <= n382;

  assign n005 = n128&n051;

  assign n933[n370] = (n720[n370] | n720[n930]) & ~n400;

  assign n867 = { (n921[98:0] | n921[99:1]), 1'b0 };

  assign n836[2:0] = n655[2:0] & n655[3:1];

  always_comb begin
    case (n509)
      n901: n507 = n254 ? n528: n901;
      n528: n507 = n254 ? n199: n901;
      n199: n507 = n254 ? n199 : n137;
      n137: n507 = n254 ? n658 : n901;
      n658: n507 = n658;
    endcase
  end

  always_comb begin
  case (n708)
    n811: n587 = n912 ? n819 : n811;
    n819: n587 = n693 ? n811 : n819;
  endcase
  end

  assign n876 = { {24{n207[7]}}, n207 };

  assign n327 = n180;

  always @(posedge clk, posedge n898) begin
    if (n898)
      n337 <= n201;
    else begin
      case (n337)
        n201: n337 <= n162 ? n453 : n201;
        n082: n337 <= n162 ? n082 : n453;
        n453: n337 <= n162 ? n082 : n453;
      endcase
    end
  end

  assign n933[n702] = (n720[n370] | n720[n702] | n720[n562]) & n400;

  always @(posedge clk) begin
    n314 <= n235;
    n625 <= n235 ^ n314;
  end

  assign n175 = n128|n051;

  assign n639 = (n175 ? n327 : n128) | n905;

  assign n097 = n484[0]&~n514;

  assign n941 = (n461^n821) & n461;

  assign n942 = (n175 & n327);

  always_comb begin
    n258 = n580;
    if (n258 > n207) n258 = n207;
    if (n258 > n021) n258 = n021;
    if (n258 > n625) n258 = n625;
  end

  assign n681[0] = n700 | n128;

  always @(posedge clk) begin
    n336 <= { n336[2] ^ n188, ~n336[1] & n188, ~n336[0] | n188 };
  end

  assign n058 = (n337 == n453);

  assign n333 = n215[7:0];

  always @(posedge clk)
    n044 <= n128;

  assign n128 = ~(n699[0]&n997);

  always @(*) begin
    case (n039)
      3'h0: n891 = n392;
      3'h1: n891 = n957;
      3'h2: n891 = n681;
      3'h3: n891 = n848;
      3'h4: n891 = n720;
      3'h5: n891 = n510;
      default: n891 = 4'b0;
    endcase
  end

  always @(*) begin
    case({n128,n441,n046,n136})
      4'h0: n371 = 0;
      4'h1: n371 = 0;
      4'h3: n371 = 1;
      4'h2: n371 = 1;
      4'h4: n371 = 1'bx;
      4'h5: n371 = 0;
      4'h7: n371 = 0;
      4'h6: n371 = 0;
      4'hc: n371 = 1;
      4'hd: n371 = 1'bx;
      4'hf: n371 = 1;
      4'he: n371 = 1;
      4'h8: n371 = 1;
      4'h9: n371 = 1'bx;
      4'hb: n371 = 1;
      4'ha: n371 = 1;
    endcase
  end

  always @(posedge clk) begin
    if (!n261)
      n807 <= 0;
    else begin
      if (n243[0])
        n807[7:0] <= n432[7:0];
      if (n243[1])
        n807[15:8] <= n432[15:8];
    end
  end

  always @(posedge clk, posedge n868) begin
    if (n868)
      n009 <= 1;
    else if (n175) begin
      if(n009 < 3 && n266)
        n009 <= n009 + 1;
      else if(n009 > 0 && !n266)
        n009 <= n009 - 1;
    end
  end

  assign n477[3:1]  = n655[2:0] | n655[3:1];

  assign n539 = n128^n051;

  assign n681[1] = 0;

  initial
    n693 = 0;

  assign {n364[0],n364[1],n364[2],n364[3],n364[4],n364[5],n364[6],n364[7]} = n258;

  always @(posedge clk, posedge n116) begin
    if (n116)
      n222 <= n825;
    else begin
      case (n222)
        n825: n222 <= n044 ? n672 : n825;
        n672: n222 <= n672;
      endcase
    end
  end

  assign n072 = ^n207;

  assign n203 = ~(n332 | n204);

  assign n907 = ~(n128&n051);

    always @(posedge clk) begin
    if (n861) n708 <= n811;
        else n708 <= n587;
  end

  assign n230 = n952 == 0;

  assign n987 = 1'b1;

  assign n933[n930] = (n720[n702] | n720[n562]) & ~n400;

  assign n441 = (n222 == n825 && n044==1) | (n222 == n672 && n044==0);

  assign n612 = n132;

  assign n392 = n655^{n655[0], n655[3:1]};

  assign n188 = ~(n128|n051);

  always @(posedge clk)
    if (n788) n509 <= n901;
    else n509 <= n507;

  always @(posedge clk) begin
    if (n522)
      n581 <= n442;
    else begin
      n581 <= n581[$bits(n581)-1:1] ^ {n581[$bits(n581)-2:0], 1'b0} ;
    end
  end

  assign n990 = (n708==n819);

  assign n746 = n128^~n051;

  always_comb
    for (int n633=0;n633<$bits(n921);n633++)
      n921[n633] = n794[$bits(n921)-n633-1];

  assign n836[3] = 1'bx;

  assign n933[n562] = n720[n930] & n400;

  always@(posedge clk) begin
    n693 <= n464 ^ n693;
  end

  assign n046 = n509 == n658;

  assign n266 = (n720[n562]);

  assign n291 = ~(n539^n893);

  always @(posedge clk) begin
    if (n668)
      n964 <= 5'h1;
    else
      n964 <= n542;
  end

  assign n662 = ~|n336;

  always @(posedge clk)
    n735 <= n254&~n735 | ~n907&n735;

  assign n254 = n654 & ~n128;

  always @(posedge clk)
    if (n792 || n720 == 9)
      n720 <= 0;
    else
      n720 <= n720+1;

  assign n477[0]  = 1'bx;

  assign n736 = (n484[1]|n484[2]|n484[4]|n484[5]) & n514;

  assign n585 = (~n175 & n128);

  assign n134 = n921 ^ { n921[0], n921[99:1] };

  assign n681[2] = ~n128;

  assign n262 = !(n334[7]^n258[7]) && (n334[7] != n333[7]);

  assign n681[3] = n700&n128;

  assign n051 = (n699[1]|n699[2]|n699[4]|n699[5]) & ~n997;

  assign n626 = n128 & ~n051;

  assign n543 = n639 | n626;

endmodule
