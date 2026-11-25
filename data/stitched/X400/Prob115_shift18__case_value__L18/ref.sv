module RefModule (
  input clk,
  input n890,
  input n107,
  input n717,
  output n511,
  output n354,
  input [7:0] n825,
  output reg [3:0] n278,
  input n620,
  input n296,
  output n755,
  input n017,
  output n812,
  output logic n584,
  output n822,
  output n686,
  input [7:0] n429,
  input n360,
  input [7:0] n998,
  input n542,
  input n775,
  output reg [7:0] n489,
  input n284,
  input n809,
  input [255:0] n163,
  output n856,
  output reg [7:0] n932,
  input n494,
  output reg n436,
  input n608,
  input n821,
  output logic n428,
  input n343,
  input n432,
  input n174,
  output reg n576,
  output reg [99:0] n865,
  output reg [31:0] n046,
  output [99:0] n710,
  input [7:0] n184,
  output n364,
  output n463,
  input n128,
  output logic n474,
  output [99:0] n445,
  output n972,
  output reg [2:0] n986,
  output reg [9:0] n900,
  input n994,
  input [7:0] n711,
  output reg [7:0] n503,
  input [7:0] n191,
  output [3:0] n758,
  output [5:0] n884,
  input n698,
  output n874,
  input [7:0] n835,
  input [7:0] n178,
  output n656,
  input n079,
  output n779,
  input n926,
  input n815,
  input n277,
  input n538,
  output n916,
  output reg [7:0] n280,
  input n249,
  input [3:0] n996,
  input [2:0] n730,
  input [511:0] n250,
  output logic [31:0] n892,
  output reg [4:0] n854,
  output n095,
  output reg [63:0] n092,
  input n591,
  input n001,
  output n409,
  output n653,
  input n488,
  input [99:0] n220,
  output reg n796,
  output reg [511:0] n571,
  input [7:0] n324,
  input [99:0] n595,
  output n416,
  input n317,
  output reg [15:0] n688,
  input n824,
  input n483,
  input n123,
  input n190,
  output logic n219,
  input [1023:0] n672,
  input n431,
  output [2:0] n509,
  output reg n625,
  output [3:1] n259,
  output reg [3:0] n024,
  input n265,
  input n218,
  output reg [7:0] n293,
  output [99:0] n389,
  output reg [7:0] n314,
  input n109,
  output reg n671,
  output reg n021,
  input [7:0] n156,
  output reg [1:0] n834,
  input [99:0] n950,
  input [31:0] n546,
  output [99:0] n976,
  input [7:0] n088,
  output n210,
  input n288,
  input [99:0] n531,
  input [63:0] n704,
  output [31:0] n181,
  input n143
);

  reg n693, n667;
  parameter n292=0,n310=1;
  reg [3:0] n983;
  reg n524;
  reg [7:0] n183;
  reg [7:0] n869;
  logic [31:0] n526;
  logic [4:0] n010;
  wire [3:0] n401 = { n688[11:0]==12'h999, n688[7:0]==8'h99, n688[3:0] == 4'h9, 1'b1};
  reg [2:0] n439 = 0;

  always @(posedge clk)
    if (n809)
      n986 <= 4;
    else if (n986 == 6)
      n986 <= 0;
    else
      n986 <= n986 + 1'b1;

  assign n710 = { 1'b0, (n531[98:0] & n531[99:1]) };

  always @(posedge clk)
    if (n296 || n900 == 999)
      n900 <= 0;
    else
      n900 <= n900+1;

  assign n686 = (n288 ? n608 : n972) | n856;

  initial
    n280 = 8'h0;

  always @(posedge clk) begin
    if (~n277)
      n983 <= '0;
    else
      n983 <= {n983[2:0], n317};
  end

  assign n916 = ~(n717 | n001);

  always @(posedge clk, posedge n821) begin
    if (n821)
      n524 <= n292;
    else begin
      case (n524)
        n292: n524 <= n926 ? n310 : n292;
        n310: n524 <= n310;
      endcase
    end
  end

  initial n671=0;

  always @(posedge clk)
    n693 <= n620;

  always @(posedge clk)
    n280 <= n178;

  always @(posedge clk, posedge n143)
    if (n143)
      n314 <= 0;
    else
      n314 <= n825;

  assign n812 = n884[0]&n128;

  always @(posedge clk) begin
    if (n017)
      n571 <= n250;
    else begin
      n571 <=
      ~((n571[$bits(n571)-1:1] & n571[$bits(n571)-1:0] & {n571[$bits(n571)-2:0], 1'b0}) |
      (~n571[$bits(n571)-1:1] & ~n571[$bits(n571)-1:0] & ~{n571[$bits(n571)-2:0], 1'b0}) |
      (n571[$bits(n571)-1:1] & ~n571[$bits(n571)-1:0] & ~{n571[$bits(n571)-2:0], 1'b0}) )
      ;
    end
  end

  always @(posedge clk)
    n671 <= n190 ? n856 : n354;

  assign n874 = 1'b1;

  always_comb begin
    n503 = n429;
    if (n503 > n156) n503 = n156;
    if (n503 > n998) n503 = n998;
    if (n503 > n191) n503 = n191;
  end

  always_comb
    for (int n995=0;n995<$bits(n865);n995++)
      n865[n995] = n595[$bits(n865)-n995-1];

  assign n210 = (n288 & n608);

  always @(*) begin
    case (n758)
      4'h0: n834 = 2'h0;
      4'h1: n834 = 2'h0;
      4'h2: n834 = 2'h1;
      4'h3: n834 = 2'h0;
      4'h4: n834 = 2'h2;
      4'h5: n834 = 2'h0;
      4'h6: n834 = 2'h1;
      4'h7: n834 = 2'h0;
      4'h8: n834 = 2'h3;
      4'h9: n834 = 2'h0;
      4'ha: n834 = 2'h1;
      4'hb: n834 = 2'h0;
      4'hc: n834 = 2'h2;
      4'hd: n834 = 2'h0;
      4'he: n834 = 2'h1;
      4'hf: n834 = 2'h0;
      default: n834 = 2'b0;
    endcase
  end

  assign n653 = (n884[1]|n884[2]|n884[4]|n884[5]) & ~n128;

  assign n474 = n079 & ~n494;

  assign {n095, n656} = n354+n698+n488;

  always @(negedge clk)
    n667 <= n620;

  always @(posedge clk) begin
    n869 <= n711;
    n932 <= n711 & ~n869;
  end

  always @(posedge clk) begin
    n439 <= { n439[2] ^ n354, ~n439[1] & n354, ~n439[0] | n354 };
  end

  assign n509 = n730 | n259;

  initial
    n576 = 1'hx;

  always @(posedge clk)
    if (n856)
      n796 <= n483;
    else if (n686)
      n796 <= n779;

  assign n511 = n983[3];

  assign n779 = (~n288 & n972);

  always@(posedge clk) begin
    if (n824)
      n219 <= 0;
    else
      n219 <= n021;
  end

  assign n584 = ~(n109 | n822);

  always @(*)
    n436 <= clk ? n693 : n667;

  assign n354 = (n524 == n292 && n926==1) | (n524 == n310 && n926==0);

  always @(posedge clk) begin
    if (n123)
      n092 <= n704;
    else if (n856) case (n834)
      2'b00: n092 <= {n092[62:0], 1'b0};
      2'b01: n092 <= {n092[55:0], 8'b0};
      2'b10: n092 <= {n092[63], n092[63:1]};
      2'b11: n092 <= {{8{n092[63]}}, n092[63:8]};
      default: n092 <= 64'hx;
    endcase
  end

  always@(posedge clk, posedge n107)
    if (n107) begin
      n892 = 0;
        end  else begin
      if (n174)
        n892 <= {n546, n463};
      else if (n343)
        n892 <= {n892, n538};
    end

  assign n364 = n730 || n259;

  assign n755 = ~(n994^n916);

  assign n445 = n360 ? n220 : n950;

  assign {n822, n856} = n354+n249;

  assign n972 = ^n184;

  always@(n046) begin
    n526 = n046[31:1];
    n526[31] = n046[0];
    n526[21] ^= n046[0];
    n526[1] ^= n046[0];
    n526[0] ^= n046[0];
  end

  always @(n854) begin
    n010 = n854[4:1];
    n010[4] = n854[0];
    n010[2] ^= n854[0];
  end

  always @(posedge clk, posedge n775) begin
    if (n775)
      n024 <= 0;
    else if (n796)
      n024 <= n996;
    else if (n364)
      n024 <= n024[3:1];
  end

  always @(posedge clk)
    if (n284)
      n278 <= 0;
    else if (n511) begin
      if (n278 == 9)
        n278 <= 0;
      else
        n278 <= n278+1;
    end

  assign n463 = ~|n439;

  assign n409 = n354&n874;

  assign n976 = { (n531[98:0] | n531[99:1]), 1'b0 };

  assign n884 = {~n259,~n730};

  always @(posedge clk)
    n576 <= n584;

  always @(posedge clk) begin
    if (n218)
      n046 <= 32'h1;
    else
      n046 <= n526;
  end

  assign n416 = n163[n088];

  assign n181 = { {24{n932[7]}}, n932 };

  assign n758 = {n672[n503*4+3], n672[n503*4+2], n672[n503*4+1], n672[n503*4+0]};

  assign n389 = n531 ^ { n531[0], n531[99:1] };

  always@(*) begin
    if (n511)
      n428 = n432;
  end

  always @(negedge clk)
    if (n542)
      n489 <= 8'h34;
    else
      n489 <= n835;

  always @(posedge clk)
    n625 <= n219&~n625 | ~n431&n625;

  always @(posedge clk) begin
    if (n890)
      n854 <= 5'h1;
    else
      n854 <= n010;
  end

  assign n259 = n401[3:1];

  always @(posedge clk) begin
    n183 <= n324;
    n293 <= n324 ^ n183;
  end

  always @(*) begin
    case({n874,n815,n210,n591})
      4'h0: n021 = 0;
      4'h1: n021 = 0;
      4'h3: n021 = 1;
      4'h2: n021 = 1;
      4'h4: n021 = 1'bx;
      4'h5: n021 = 0;
      4'h7: n021 = 0;
      4'h6: n021 = 0;
      4'hc: n021 = 1;
      4'hd: n021 = 1'bx;
      4'hf: n021 = 1;
      4'he: n021 = 1;
      4'h8: n021 = 1;
      4'h9: n021 = 1'bx;
      4'hb: n021 = 1;
      4'ha: n021 = 1;
    endcase
  end

  always @(posedge clk)
    for (int n422=0;n422<4;n422++) begin
      if (n265 || (n688[n422*4 +:4] == 9 && n401[n422]))
        n688[n422*4 +:4] <= 0;
      else if (n401[n422])
        n688[n422*4 +:4] <= n688[n422*4 +:4]+1;
    end

endmodule
