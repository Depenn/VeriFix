module TopModule (
  input clk,
  input n032,
  input n035,
  input n404,
  output n580,
  input [15:0] n867,
  output reg [15:0] n962,
  input n529,
  input n542,
  output reg [1:0] n887,
  output n086,
  output n416,
  output n090,
  output [7:0] n364,
  output reg n464,
  output n774,
  input [7:0] n785,
  input n055,
  input [7:0] n730,
  output [7:0] n792,
  output n682,
  input n796,
  input [99:0] n921,
  input n327,
  input [7:0] n114,
  output [31:0] n939,
  output n810,
  input n346,
  input [3:0] n043,
  output n767,
  output reg n908,
  input [7:0] n769,
  output [3:0] n617,
  input n022,
  input [3:0] n664,
  input [31:0] n876,
  output n518,
  input n703,
  output n020,
  input [15:0] n225,
  output n840,
  output n064,
  input n173,
  output n875,
  input n423,
  output n691,
  input n583,
  input n428,
  output logic n044,
  output n291,
  output [99:0] n612,
  output n918,
  output reg n899,
  output reg [3:0] n574,
  input n528,
  output n348,
  input n686,
  input n213,
  input n589,
  output n146,
  output n934,
  output reg n128,
  input n947,
  output n342,
  input n303,
  input n419,
  input n011,
  input n652,
  input [99:0] n930,
  output reg [31:0] n052,
  output reg [7:0] n401,
  output logic n337,
  output n443,
  output logic n174,
  output n228,
  input n465,
  output reg [7:0] n152,
  output n727,
  input n614,
  input n901,
  output n526,
  input [3:0] n523,
  input n384,
  input n845,
  input [9:0] n418,
  output [3:0] n083,
  input n750,
  input n476,
  output n130,
  input n717,
  output [3:1] n940,
  input n239,
  input [1:0] n642,
  output [24:0] n818,
  input n984,
  output reg n359,
  output logic n724,
  output n633,
  input n405,
  output reg [2:0] n260,
  input n891,
  input [99:0] n276,
  output logic [31:0] n495,
  output [7:0] n569,
  input n560,
  output n819,
  output reg n236,
  output n544,
  output n949,
  output [3:0] n169,
  output n204,
  output n207,
  input n923,
  input n938,
  input [5:0] n242,
  input n357,
  output reg [7:0] n474,
  input n293
);

  logic [9:0] n187;
  parameter n913=0, n992=1;
  parameter n753=0, n321=1;
  parameter n351=0, n332=1, n309=2, n858=3, n834=4;
  reg n602;
  parameter n141=0,n609=1,n969=2;
  parameter n431=0, n237=1;
  reg [1:0] n634;
  reg [7:0] n062;
  reg [31:0] n092;
  wire [3:0] n728 = { n962[11:0]==12'h999, n962[7:0]==8'h99, n962[3:0] == 4'h9, 1'b1};
  reg n014;
  reg n885;
  reg n265;
  reg n708;
  reg n002;
  wire n190, n341;
  parameter n726=0, n848=1, n288=2, n831=3;
  reg [2:0] n915, n186;

  assign n934 = &{n529, n293, n727} | &{n727, n899, n236};

  assign n580 = 1'b0;

  assign n617[2:0] = n574[2:0] & n574[3:1];

  initial
    n724 = 0;

  assign n064 = ~(n146^n476);

  assign n342 = n086 ? n044 : n938;

  always @(posedge clk, posedge n419) begin
    if (n419)
      n634 <= n141;
    else begin
      case (n634)
        n141: n634 <= n583 ? n969 : n141;
        n609: n634 <= n583 ? n609 : n969;
        n969: n634 <= n583 ? n609 : n969;
      endcase
    end
  end

  always_comb begin
    case (n642)
      n726: n887 = n011 ? n848 : n726;
      n848: n887 = n011 ? n848 : n288;
      n288: n887 = n011 ? n831 : n726;
      n831: n887 = n011 ? n848 : n288;
    endcase
  end

  always_comb begin
    case (n043)
      4'h0: n174 = 1;
      4'h1: n174 = 1;
      4'h2: n174 = 0;
      4'h3: n174 = 0;
      4'h4: n174 = 1;
      4'h5: n174 = 1;
      4'h6: n174 = 1;
      4'h7: n174 = 0;
      4'h8: n174 = 0;
      4'h9: n174 = 0;
      4'ha: n174 = 0;
      4'hb: n174 = 0;
      4'hc: n174 = 1;
      4'hd: n174 = 0;
      4'he: n174 = 1;
      4'hf: n174 = 1;
    endcase
  end

  always @(posedge clk)
    n236 <= n239&~n236 | ~n035&n236;

  assign n819 = (n634 == n969);

  assign n130 = n242[0]&n359;

  assign n633 = (n642==n831);

  assign n818 = ~{ {5{n984}}, {5{n405}}, {5{n416}}, {5{n207}}, {5{n359}} } ^ {5{n984,n405,n416,n207,n359}};

  always_comb begin
  case (n602)
    n913: n708 = n934 ? n913 : n992;
    n992: n708 = n934 ? n992 : n913;
  endcase
  end

  always @(*) begin
    {n128, n359, n908, n464} = 0;
    case (n867)
      16'he06b: n359 = 1;
      16'he072: n908 = 1;
      16'he074: n464 = 1;
      16'he075: n128 = 1;
    endcase
  end

  always @(posedge clk)
    if(n303) n187 <= n418;
    else if(n187 != 0) n187 <= n187 - 1;

  assign n682 = ~&( {n064, n236, n464, n173} );

  assign n090 = n717;

  always @(posedge clk)
    if (n291)
      n260 <= 4;
    else if (n260 == 6)
      n260 <= 0;
    else
      n260 <= n260 + 1'b1;

  always_comb begin
    case (n169)
      4'h0: n337 = 1'bx;
      4'h1: n337 = 1'bx;
      4'h2: n337 = 0;
      4'h3: n337 = 1'bx;
      4'h4: n337 = 1;
      4'h5: n337 = 1'bx;
      4'h6: n337 = 1;
      4'h7: n337 = 0;
      4'h8: n337 = 0;
      4'h9: n337 = 0;
      4'ha: n337 = 1'bx;
      4'hb: n337 = 1;
      4'hc: n337 = 1;
      4'hd: n337 = 1'bx;
      4'he: n337 = 1;
      4'hf: n337 = 1'bx;
    endcase
  end

  assign n727 = n901 & n236;

    always @(posedge clk, posedge n346) begin
    if (n346) n602 <= n992;
        else n602 <= n708;
  end

  always_comb begin
    case (n915)
      n351: n186 = n332;
      n332: n186 = n309;
      n309: n186 = n858;
      n858: n186 = n834;
      n834: n186 = n834;
    endcase
  end

  assign {n364, n792} = n225;

  initial
    n152 = 8'h0;

  assign n169[3:1]  = n574[2:0] | n574[3:1];

  assign n291 = &n523;

  assign n774 = n187 == 0;

  assign n146 = n727&n416 | ~n947&~n174&n727;

  always_comb begin
  case (n265)
    n753: n002 = n146 ? n321 : n753;
    n321: n002 = n423 ? n753 : n321;
  endcase
  end

  assign n940 = n728[3:1];

  always@(posedge clk, posedge n542)
    if (n542) begin
      n495 = 0;
        end  else begin
      if (n652)
        n495 <= {n876, n934};
      else if (n899)
        n495 <= {n495, n022};
    end

  assign n416 = (n602==n992);

  assign n228 = &n276;

  always @(posedge clk)
    if (n357) n915 <= n351;
    else n915 <= n186;

  always_comb begin
    case (n014)
      n431: n885 = n528 ? n237 : n431;
      n237: n885 = n174 ? n431: n237;
    endcase
  end

  assign {n569[0],n569[1],n569[2],n569[3],n569[4],n569[5],n569[6],n569[7]} = n769;

  assign n875 = &{n899, n899} | &{n891, n796};

  assign n190 = n727 & (~n174|n416)&(~n947|n174);

  assign n348 = |n276;

  assign n086 = ~n934^n875^n899^n443;

    always @(posedge clk, posedge n614) begin
    if (n614) n265 <= n753;
        else n265 <= n002;
  end

  always @(posedge clk, posedge n750) begin
    if (n750) n014 <= n431;
      else n014 <= n885;
  end

  assign n918 = (n014==n431);

  always @(*) n899 = n901 & n236;

  always @(posedge clk, posedge n465) begin
    if (n465)
      n574 <= 0;
    else if (n213)
      n574 <= n664;
    else if (n236)
      n574 <= n574[3:1];
  end

  assign n083 = n574^{n574[0], n574[3:1]};

  always @(negedge clk)
    n152 <= n364;

  assign n840 = ~(n327 | n703);

  assign n518 = |n523;

  assign n949 = ~(n727^n044);

  assign n617[3] = 1'bx;

  always @(posedge clk) begin
    n092 <= n495;
    if (n560)
      n052 <= '0;
    else
      n052 <= n052 | (~n495 & n092);
  end

  assign n544 = (n242[1]|n242[2]|n242[4]|n242[5]) & ~n359;

  assign n044 = (~(n032 ^ n589)) ^ n236;

  assign n341 = n727 & (~n174|n416)&(~n947|n416);

  assign n939 = { {24{n730[7]}}, n730 };

  assign n020 = ^n276;

  assign n612 = n404 ? n921 : n930;

  assign n204 = (n014==n237);

  assign n526 = (n190 == n341) ? n190 : 1'bx;

  assign n810 = ~&( {n518, n918, n544, n428} );

  assign n767 = ^n523;

  always @(posedge clk) begin
    n062 <= n785;
    n474 <= n785 & ~n062;
  end

  assign n207 = (n265==n321);

  always@(posedge clk) begin
    n724 <= n086 ^ n724;
  end

  assign n443 = (n923 | n384 | n845);

  always @(posedge clk)
    if (n055)
      n401 <= 0;
    else
      n401 <= n114;

  assign n691 = (n915 == n351 || n915 == n332 || n915 == n309 || n915 == n858);

  assign n169[0]  = 1'bx;

  always @(posedge clk)
    for (int n592=0;n592<4;n592++) begin
      if (n686 || (n962[n592*4 +:4] == 9 && n728[n592]))
        n962[n592*4 +:4] <= 0;
      else if (n728[n592])
        n962[n592*4 +:4] <= n962[n592*4 +:4]+1;
    end

endmodule
