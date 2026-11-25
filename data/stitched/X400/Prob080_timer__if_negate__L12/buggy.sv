module TopModule (
  input clk,
  output reg [2:0] n918,
  input n091,
  output reg [7:0] n108,
  output reg n086,
  output reg [7:0] n502,
  output n934,
  input n780,
  input n611,
  input n991,
  input n739,
  input [4:0] n474,
  output n843,
  output [7:0] n302,
  output reg n467,
  output [3:1] n176,
  output n414,
  input [1:0] n245,
  output reg [7:0] n553,
  input n943,
  output n042,
  output n772,
  input n538,
  input n740,
  input n795,
  input n838,
  input [1:0] n899,
  output [7:0] n329,
  output n379,
  output [31:0] n911,
  input n970,
  input n999,
  input n380,
  output [7:0] n989,
  input n577,
  output n986,
  output logic n802,
  input n851,
  output reg n546,
  input n950,
  input n822,
  output reg [3:0] n183,
  input n063,
  input [4:0] n159,
  output logic [1:0] n450,
  output n497,
  input [7:0] n227,
  input [2:0] n028,
  input [7:0] n901,
  input n111,
  output reg [3:0] n599,
  input [3:0] n663,
  output reg [31:0] n473,
  input n715,
  input n253,
  output reg [7:0] n098,
  input n616,
  output reg [15:0] n881,
  input [4:0] n927,
  input n756,
  input n435,
  input [4:0] n603,
  output n332,
  output n482,
  input [9:0] n303,
  output n161,
  input n877,
  input n017,
  input n487,
  input n135,
  output n965,
  input [4:0] n788,
  output n079,
  input n955,
  output n677,
  output n848,
  output n006,
  input n033,
  output n297,
  output n125,
  output [3:0] n289,
  output [7:0] n087,
  output reg n871,
  output reg [3:0] n268,
  output logic n216,
  output [3:0] n925,
  input [7:0] n278,
  input [3:0] n140,
  input [7:0] n348,
  input n651,
  output n733,
  input n623,
  output n826,
  output reg n906,
  input [31:0] n745,
  output n460,
  output n818,
  output n015,
  output [3:0] n299,
  input n092,
  input n269,
  input [7:0] n610,
  input [4:0] n588,
  output reg [1:0] n529,
  output n430,
  output reg n752,
  output reg [15:0] n439,
  input n292,
  output n682,
  output logic n714,
  input n158,
  input n237,
  output reg [3:0] n506,
  output reg n036
);

  parameter n875=0, n672=1, n742=2, n075=3, n544=4;
  parameter n236=0,n007=1;
  parameter n488=0, n120=1, n627=2, n920=3, n976=4;
  parameter n103=0, n175=1, n219=2, n281=3;
  parameter n732=0, n892=1, n820=2, n419=3;
  wire [3:0] n208 = { n881[11:0]==12'h999, n881[7:0]==8'h99, n881[3:0] == 4'h9, 1'b1};
  reg [2:0] n527, n232;
  logic [31:0] n459;
  reg [2:0] n774, n505;
  reg [1:0] n378;
  reg [7:0] n956;
  reg [1:0] n787;
  reg n581;
  logic [9:0] n949;
  reg [7:0] n655;

  assign n772 = n092&n818;

  initial
    n108 = 8'h0;

  always @(posedge clk, posedge n943) begin
    if (n943)
      n599 <= 0;
    else if (n269)
      n599 <= n506;
    else if (n111)
      n599 <= n599[3:1];
  end

  always @(posedge clk)
    if(!(n487)) n949 <= n303;
    else if(n949 != 0) n949 <= n949 - 1;

  assign n911 = {n745[7:0], n745[15:8], n745[23:16], n745[31:24]};

  always @(posedge clk, posedge n538) begin
    if (n538)
      n450 <= 1;
    else if (n677) begin
      if(n450 < 3 && n292)
        n450 <= n450 + 1;
      else if(n450 > 0 && !n292)
        n450 <= n450 - 1;
    end
  end

  always @(posedge clk) begin
    n655 <= n901;
    n502 <= n901 & ~n655;
  end

  assign n460 = (n822|n740) & (n577|n965);

  assign n848 = (~n999 & ~n380) | (~n818&~n682) | (n682&n999&n818) | (n380&n999&n818);

  assign n216 = (~(n017 ^ n091)) ^ n015;

  assign n183[n732] = (n506[n732] | n506[n820]) & ~n877;

  always @(posedge clk)
    n108 <= n227;

  always @(*) begin
    n506 = 0;
    n036 = 1;
    case (n348)
      8'h45: n506 = 0;
      8'h16: n506 = 1;
      8'h1e: n506 = 2;
      8'h26: n506 = 3;
      8'h25: n506 = 4;
      8'h2e: n506 = 5;
      8'h36: n506 = 6;
      8'h3d: n506 = 7;
      8'h3e: n506 = 8;
      8'h46: n506 = 9;
      default: n036 = 0;
    endcase
  end

  assign n986 = n092|n818;

  assign n934 = &n140;

  assign n843 = n092^n818;

  assign n299[2:0] = n599[2:0] & n599[3:1];

  assign { n087,n329,n302,n989} = {n159,n927,n588,n474,n603,n788,2'b11};

  assign n682 = ~&( {n851, n253, n036, n955} );

  assign n733 = n899[1:0]==n245[1:0];

  assign n183[n892] = (n506[n732] | n506[n892] | n506[n419]) & n877;

  assign n925[3:1]  = n599[2:0] | n599[3:1];

  assign n042 = ~(n092&n818);

  always @(posedge clk, posedge n756) begin
    if (n756)
      n581 <= n236;
    else begin
      case (n581)
        n236: n581 <= n135 ? n007 : n236;
        n007: n581 <= n007;
      endcase
    end
  end

  always@(n473) begin
    n459 = n473[31:1];
    n459[31] = n473[0];
    n459[21] ^= n473[0];
    n459[1] ^= n473[0];
    n459[0] ^= n473[0];
  end

  always_comb begin
    case (n378)
      n103: n787 = n460 ? n175 : n103;
      n175: n787 = n460 ? n175 : n219;
      n219: n787 = n460 ? n281 : n103;
      n281: n787 = n460 ? n175 : n219;
    endcase
  end

  assign n379 = ~(n092|n818);

  assign n289 = n599^{n599[0], n599[3:1]};

  always @(posedge clk) begin
    n956 <= n108;
    n553 <= n108 ^ n956;
  end

  always @(posedge clk) begin
    if (n623) n527 <= n488;
    else n527 <= n232;
  end

  assign n826 = n616;

  initial
    n714 = 0;

  assign n006 = ~n715;

  assign n176 = n208[3:1];

  assign n818 = n949 == 0;

  always_comb begin
    case (n774)
      n875: n505 = n672;
      n672: n505 = n742;
      n742: n505 = n075;
      n075: n505 = n544;
      n544: n505 = n544;
    endcase
  end

  assign n183[n820] = (n506[n892] | n506[n419]) & ~n877;

  initial
    n871 = 1'hx;

  always_comb begin
    case (n527)
      n488: n232 = n297 ? n120 : n488;
      n120: n232 = n297 ? n976 : n120;
      n627: n232 = n297 ? n120 : n627;
      n920: n232 = n297 ? n627 : n120;
      n976: n232 = n297 ? n976 : n920;
      default: n232 = 'x;
    endcase
  end

  always @(posedge clk)
    if (n435) n774 <= n875;
    else n774 <= n505;

  assign n482 = (n774 == n875 || n774 == n672 || n774 == n742 || n774 == n075);

  assign n414 = ~&( {n965, n006, n033, n651} );

  assign n297 = n092^~n818;

  always @(posedge clk)
    if (n739 || n268 == 9)
      n268 <= 0;
    else
      n268 <= n268+1;

  assign n497 = (n581 == n236 && n135==1) | (n581 == n007 && n135==0);

  always @(*) begin
    case({n795,n216,n216,n467})
      4'h0: n086 = 0;
      4'h1: n086 = 1;
      4'h3: n086 = 0;
      4'h2: n086 = 1;
      4'h4: n086 = 1;
      4'h5: n086 = 0;
      4'h7: n086 = 1;
      4'h6: n086 = 0;
      4'hc: n086 = 0;
      4'hd: n086 = 1;
      4'hf: n086 = 0;
      4'he: n086 = 1;
      4'h8: n086 = 1;
      4'h9: n086 = 0;
      4'hb: n086 = 1;
      4'ha: n086 = 0;
    endcase
  end

  always @(posedge clk) begin
    if (n237) n378 <= n103;
      else n378 <= n787;
  end

  always @(posedge clk)
    n871 <= n802;

  always @(*)
    case (n028)
      0: n439 = 4658;
      1: n439 = 44768;
      2: n439 = 10196;
      3: n439 = 23054;
      4: n439 = 8294;
      5: n439 = 25806;
      6: n439 = 50470;
      7: n439 = 12057;
    endcase

  always @(posedge clk)
    if (n125)
      n918 <= 4;
    else if (n918 == 6)
      n918 <= 0;
    else
      n918 <= n918 + 1'b1;

  always @(posedge clk) begin
    if (n950)
      n473 <= 32'h1;
    else
      n473 <= n459;
  end

  assign n802 = ~(n158 | n006);

  always@(posedge clk) begin
    n714 <= n611 ^ n714;
  end

  assign n079 = n838 ^ n682;

  always @(posedge clk)
    n467 <= n772&~n467 | ~n970&n467;

  assign n430 = |n140;

  assign n299[3] = 1'bx;

  assign n183[n419] = n506[n820] & n877;

  always @(*) begin
    case (n663)
      4'h0: n529 = 2'h0;
      4'h1: n529 = 2'h0;
      4'h2: n529 = 2'h1;
      4'h3: n529 = 2'h0;
      4'h4: n529 = 2'h2;
      4'h5: n529 = 2'h0;
      4'h6: n529 = 2'h1;
      4'h7: n529 = 2'h0;
      4'h8: n529 = 2'h3;
      4'h9: n529 = 2'h0;
      4'ha: n529 = 2'h1;
      4'hb: n529 = 2'h0;
      4'hc: n529 = 2'h2;
      4'hd: n529 = 2'h0;
      4'he: n529 = 2'h1;
      4'hf: n529 = 2'h0;
      default: n529 = 2'b0;
    endcase
  end

  assign n332 = ^n140;

  assign n965 = n092 & ~n818;

  assign n925[0]  = 1'bx;

  always_comb begin
    n098 = n108;
    if (n098 > n553) n098 = n553;
    if (n098 > n610) n098 = n610;
    if (n098 > n278) n098 = n278;
  end

  assign n677 = (n378==n281);

  always @(*) n752 = n838 ^ n682;

  always @(posedge clk)
    for (int n041=0;n041<4;n041++) begin
      if (n780 || (n881[n041*4 +:4] == 9 && n208[n041]))
        n881[n041*4 +:4] <= 0;
      else if (n208[n041])
        n881[n041*4 +:4] <= n881[n041*4 +:4]+1;
    end

  assign n906 = (n527 == n920) || (n527 == n976);

  always @(posedge clk) n546 <= n838 ^ n682;

  assign n161 = n015 & n063;

  assign n125 = (n991^n818) & n991;

  assign n015 = (n506[n419]);

endmodule
