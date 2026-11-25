module RefModule (
  input clk,
  input n405,
  input [15:0] n662,
  input [99:0] n496,
  input n492,
  output reg [1:0] n120,
  output n814,
  input [15:0] n278,
  output n652,
  input n498,
  input [99:0] n891,
  input [15:0] n915,
  output n423,
  output n143,
  output n407,
  input n759,
  input n808,
  input n786,
  input n618,
  output n338,
  input n439,
  input n552,
  input n056,
  output [7:0] n395,
  input n483,
  output n087,
  input [15:0] n218,
  output logic [15:0] n447,
  input [3:0] n071,
  output n386,
  output [31:0] n463,
  output reg [3:0] n001,
  input n128,
  input n790,
  output reg n899,
  output reg [7:0] n403,
  input [3:0] n938,
  input n533,
  output [3:0] n799,
  input n285,
  output logic [31:0] n429,
  input n804,
  output reg n249,
  output [24:0] n010,
  input [15:0] n277,
  output n108,
  input [15:0] n117,
  output reg [15:0] n703,
  input [7:0] n006,
  input n981,
  output reg [3:0] n592,
  output n255,
  input n961,
  output reg n173,
  input n396,
  input n656,
  input [15:0] n706,
  output n849,
  input [7:0] n368,
  input n393,
  output n358,
  output reg [7:0] n098,
  input n693,
  input n119,
  input n067,
  input n806,
  output n965,
  input n764,
  input n145,
  input n500,
  input n801,
  input n943,
  input n190,
  output reg [9:0] n361,
  input [3:0] n909,
  input [15:0] n876,
  input n575,
  output [4:0] n507,
  input n474,
  input [31:0] n330,
  input n059,
  output n193,
  output reg [3:0] n372,
  output n315,
  input n021,
  input [15:0] n104,
  input n917,
  input [1:0] n610,
  input [15:0] n264,
  output n921,
  input n189,
  input n225,
  output reg n132,
  input n391,
  output reg n065,
  output reg n170,
  output n519,
  output logic [1:0] n229,
  input n803,
  output logic n942,
  input [15:0] n667,
  input n089,
  output reg [3:0] n886,
  input n023,
  input n235,
  output reg n275,
  input n770,
  input n081,
  input n077,
  input n541,
  output [99:0] n990,
  input n905,
  input [7:0] n724,
  input n066,
  input n872,
  output [3:0] n038,
  output n893,
  output n401,
  input n783,
  input n195,
  input n287,
  input n697,
  output reg [7:0] n070,
  output n842,
  output n660,
  input [255:0] n967,
  output reg [3:0] n925,
  input n532,
  input n453,
  input n080,
  output [3:0] n438,
  input n545,
  output [3:0] n685,
  output n680,
  output reg n160,
  output reg [3:0] n861
);

  parameter n794=0,n620=1,n603=2;
  parameter n717=0, n900=1, n655=2, n763=3;
  wire n710, n216;
  parameter n226=0, n047=1, n314=2, n918=3;
  reg [1:0] n385;
  parameter n501=0, n597=1;
  reg n553;
  reg [1:0] n271;
  reg [1:0] n196;
  parameter n258=0,n161=1;
  wire [8:0] n432 = n724+n403;
  reg n994;
  reg n787;
  reg [7:0] n005;

  always @(negedge clk)
    if (n023)
      n098 <= 8'h34;
    else
      n098 <= n403;

  assign n799[2:0] = n685[2:0] & n685[3:1];

  assign n193 = n089 ? n287 : n764;

  initial
    n065 = 1'hx;

  assign n685[0] = n080 | n533;

  assign n685[1] = 0;

  always @(posedge clk, posedge n575)
    if (n575)
      n403 <= 0;
    else
      n403 <= n006;

  assign n652 = n967[n403];

  always_comb begin
  case (n553)
    n501: n787 = n195 ? n501 : n597;
    n597: n787 = n195 ? n597 : n501;
  endcase
  end

  always @(posedge clk)
    if (n801 || n001 == 10)
      n001 <= 1;
    else
      n001 <= n001+1;

  always @(posedge clk) begin
    if (!n453)
      n703 <= 0;
    else begin
      if (n610[0])
        n703[7:0] <= n264[7:0];
      if (n610[1])
        n703[15:8] <= n264[15:8];
    end
  end

  assign n685[2] = ~n533;

  assign n710 = n981&n965;

  assign n849 = ~&( {n338, n492, n338, n067} );

  always_comb begin
  case (n271)
    n226: n196 = n770 ? n047 : n226;
    n047: n196 = n770 ? n047 : n314;
    n314: n196 = n770 ? n918 : n226;
    n918: n196 = n770 ? n047 : n314;
  endcase
  end

  assign n463 = {n330[7:0], n330[15:8], n330[23:16], n330[31:24]};

  assign n680 = (n552 & n532) ? n439 : n021;

  always @(posedge clk)
    if (n483)
      n861 <= 0;
    else
      n861 <= n861+1;

  assign n038[3:1]  = n685[2:0] | n685[3:1];

  initial n170=0;

  assign n507 = n925+n038;

  always @(posedge clk, posedge n189) begin
    if (n189) n271 <= n226;
      else n271 <= n196;
  end

  assign n395 = n432[7:0];

  assign n338 = (n271==n918);

  assign n401 = n407 & n128;

  assign n592[n717] = (n071[n717] | n071[n655]) & ~n905;

  always @(posedge clk, posedge n697) begin
    if (n697)
      n229 <= 1;
    else if (n401) begin
      if(n229 < 3 && n396)
        n229 <= n229 + 1;
      else if(n229 > 0 && !n396)
        n229 <= n229 - 1;
    end
  end

  always@(posedge clk, posedge n225)
    if (n225) begin
      n429 = 0;
        end  else begin
      if (n132)
        n429 <= {n463, n541};
      else if (n759)
        n429 <= {n429, n921};
    end

  always @(posedge clk)
    n899 <= ~n393;

  assign n216 = n656&n235;

  always @(*) begin
    case (n925)
      4'h0: n120 = 2'h0;
      4'h1: n120 = 2'h0;
      4'h2: n120 = 2'h1;
      4'h3: n120 = 2'h0;
      4'h4: n120 = 2'h2;
      4'h5: n120 = 2'h0;
      4'h6: n120 = 2'h1;
      4'h7: n120 = 2'h0;
      4'h8: n120 = 2'h3;
      4'h9: n120 = 2'h0;
      4'ha: n120 = 2'h1;
      4'hb: n120 = 2'h0;
      4'hc: n120 = 2'h2;
      4'hd: n120 = 2'h0;
      4'he: n120 = 2'h1;
      4'hf: n120 = 2'h0;
      default: n120 = 2'b0;
    endcase
  end

  always @(posedge clk, posedge n081) begin
    if (n081)
      n372 <= 0;
    else if (n804)
      n372 <= n938;
    else if (n145)
      n372 <= n372[3:1];
  end

  always @(posedge clk)
    if (n806)
      n886 <= 0;
    else if (n803) begin
      if (n886 == 9)
        n886 <= 0;
      else
        n886 <= n886+1;
    end

  assign n438 = n685^{n685[0], n685[3:1]};

  always @(posedge clk, posedge n077) begin
    if (n077)
      n385 <= n794;
    else begin
      case (n385)
        n794: n385 <= n921 ? n603 : n794;
        n620: n385 <= n921 ? n620 : n603;
        n603: n385 <= n921 ? n620 : n603;
      endcase
    end
  end

  always @(posedge clk, posedge n500) begin
    if (n500)
      n994 <= n258;
    else begin
      case (n994)
        n258: n994 <= n943 ? n161 : n258;
        n161: n994 <= n161;
      endcase
    end
  end

  assign {n842, n315} = n405+n498;

  assign n255 = (n994 == n258 && n943==1) | (n994 == n161 && n943==0);

  assign n990 = n786 ? n891 : n496;

    always @(posedge clk) begin
    if (n190) n553 <= n597;
        else n553 <= n787;
  end

  assign n407 = n710|n216;

  assign n685[3] = n080&n533;

  always @(posedge clk)
    n065 <= n108;

  always @(*) begin
    {n275, n160, n173, n249} = 0;
    case (n117)
      16'he06b: n160 = 1;
      16'he072: n173 = 1;
      16'he074: n249 = 1;
      16'he075: n275 = 1;
    endcase
  end

  assign n592[n900] = (n071[n717] | n071[n900] | n071[n763]) & n905;

  assign n921 = (n553==n597);

  assign n010 = ~{ {5{n545}}, {5{n108}}, {5{n065}}, {5{n917}}, {5{n066}} } ^ {5{n545,n108,n065,n917,n066}};

  always @(*) n132 = (n552 & n532) ? n439 : n021;

  assign n799[3] = 1'bx;

  always @(posedge clk) begin
    n005 <= n368;
    n070 <= n368 & ~n005;
  end

  always @(posedge clk)
    if (n808 || n361 == 999)
      n361 <= 0;
    else
      n361 <= n361+1;

  assign n038[0]  = 1'bx;

  assign n965 = (n385 == n603);

  assign n592[n655] = (n071[n900] | n071[n763]) & ~n905;

  always @(*) begin
    n447 = '1;
    case (n909)
      4'h0: n447 = n915;
      4'h1: n447 = n104;
      4'h2: n447 = n667;
      4'h3: n447 = n278;
      4'h4: n447 = n218;
      4'h5: n447 = n662;
      4'h6: n447 = n277;
      4'h7: n447 = n706;
      4'h8: n447 = n876;
    endcase
  end

  always @(posedge clk)
    n170 <= n386 ? n872 : n790;

  assign {n358,n087,n893,n660} = {n059,n921,n921,n249};

  always@(posedge clk) begin
    if (n056)
      n942 <= 0;
    else
      n942 <= n693;
  end

  assign n519 = !(n724[7]^n403[7]) && (n724[7] != n395[7]);

  assign n423 = ~n407;

  always @(posedge clk)
    if (n285 || n925 == 9)
      n925 <= 0;
    else
      n925 <= n925+1;

  assign n592[n763] = n071[n655] & n905;

  assign n814 = ( ~n921 & n391 & ~n119 ) |
        ( ~n921 & n391 & n119 ) |
        ( n921 & ~n391 & n119 ) |
        ( n921 & n391 & n119 ) ;

  assign n386 = ~&( {n618, n474, n961, n965} );

  assign n108 = ~(n921^n783);

  assign n143 = (n071[n763]);

endmodule
