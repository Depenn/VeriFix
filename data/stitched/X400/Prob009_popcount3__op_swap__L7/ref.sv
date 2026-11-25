module RefModule (
  input clk,
  input n213,
  output n045,
  input [2:0] n093,
  input [15:0] n105,
  input [7:0] n090,
  output reg [4:0] n890,
  input n823,
  input n337,
  output n157,
  input n285,
  output [1:0] n680,
  input [15:0] n325,
  input n456,
  input n104,
  input [15:0] n260,
  output n453,
  input n322,
  output n668,
  output n287,
  input n525,
  output reg [7:0] n612,
  input n682,
  input n483,
  input [7:0] n326,
  output n555,
  input n946,
  output reg [3:0] n028,
  input n231,
  input n066,
  output n226,
  output n461,
  input n123,
  input n942,
  input n353,
  output n114,
  input [15:0] n377,
  input n016,
  output n484,
  input [3:0] n915,
  input [255:0] n838,
  output n216,
  input n496,
  output reg n476,
  output reg [31:0] n076,
  input n037,
  output n173,
  output n011,
  input [3:0] n629,
  output reg [1:0] n143,
  input [7:0] n847,
  input n546,
  output reg n534,
  input n438,
  output [99:0] n422,
  input [99:0] n499,
  output n595,
  output reg [15:0] n184,
  input n263,
  input [7:0] n721,
  input n404,
  output reg n937,
  input n405,
  input n972,
  output n562,
  input n658,
  output n060,
  output n878,
  output n416,
  input n478,
  output n551,
  output n307,
  input [15:0] n697,
  input n482,
  input [7:0] n533,
  input n112,
  output n709,
  output n492,
  input n538,
  output n366,
  output reg n989,
  input [15:0] n473,
  output [2:0] n390,
  input [2:0] n882,
  input n947,
  output n964,
  output n455,
  output n726,
  input n575,
  input [2:0] n165,
  output n703,
  output reg [3:0] n578,
  output logic [15:0] n500,
  input n354,
  input n448,
  output n328,
  output n598,
  output n333,
  output reg n259,
  output reg n179,
  input [99:0] n352,
  output reg [7:0] n723,
  input [3:0] n553,
  input n893,
  input n888,
  input n783,
  input n427,
  output n841
);

  parameter n613=0, n810=1;
  logic [31:0] n873;
  parameter n718=0, n761=1, n190=2, n995=3, n128=4;
  parameter n510=0, n539=1;
  parameter n806=0,n900=1,n419=2;
  parameter n884=0, n934=1, n639=2, n008=3;
  reg [1:0] n641;
  parameter n889=0, n883=1;
  reg n267;
  parameter n409=0, n168=1;
  reg n808;
  reg n681;
  reg n175;
  reg [3:0] n299;
  reg [2:0] n586, n150;
  reg [1:0] n583;
  reg n850;
  logic [4:0] n428;
  reg n386;
  reg n647;
  reg [1:0] n892;
  wire n608, n561;
  reg n515;

  assign n680 = n882[0]+n882[1]+n882[2];

  assign n726 = ~(n263^n179);

  assign n216 = ~(n448^n478);

  always@(n076) begin
    n873 = n076[31:1];
    n873[31] = n076[0];
    n873[21] ^= n076[0];
    n873[1] ^= n076[0];
    n873[0] ^= n076[0];
  end

  always @(posedge clk) begin
    if (n322)
      n076 <= 32'h1;
    else
      n076 <= n873;
  end

  assign n841 = ( ~n888 & n285 & ~n016 ) |
        ( ~n888 & n285 & n016 ) |
        ( n888 & ~n285 & n016 ) |
        ( n888 & n285 & n016 ) ;

  assign n287 = &n578;

  always_comb begin
    case (n586)
      n718: n150 = n761;
      n761: n150 = n190;
      n190: n150 = n995;
      n995: n150 = n128;
      n128: n150 = n128;
    endcase
  end

  always_comb begin
    case (n681)
      n409: n175 = n259 ? n168 : n409;
      n168: n175 = n114 ? n409: n168;
    endcase
  end

  assign n455 = (n226 ? n173 : n427) | n226;

  always @(posedge clk) begin
    if (~n893)
      n299 <= '0;
    else
      n299 <= {n299[2:0], n123};
  end

  assign n333 = (n226 & n173);

  always @(posedge clk, posedge n405) begin
    if (n405) n681 <= n409;
      else n681 <= n175;
  end

  always @(*)
    case (n093)
      0: n184 = 4658;
      1: n184 = 44768;
      2: n184 = 10196;
      3: n184 = 23054;
      4: n184 = 8294;
      5: n184 = 25806;
      6: n184 = 50470;
      7: n184 = 12057;
    endcase

  always @(n890) begin
    n428 = n890[4:1];
    n428[4] = n890[0];
    n428[2] ^= n890[0];
  end

  always_comb begin
  case (n267)
    n510: n386 = n066 ? n510 : n539;
    n539: n386 = n066 ? n539 : n510;
  endcase
  end

  always_comb begin
  case (n808)
    n889: n647 = n179 ? n883 : n889;
    n883: n647 = n353 ? n889 : n883;
  endcase
  end

  assign n608 = n783&n483;

  always @(posedge clk, posedge n037) begin
    if (n037)
      n892 <= n806;
    else begin
      case (n892)
        n806: n892 <= n337 ? n419 : n806;
        n900: n892 <= n337 ? n900 : n419;
        n419: n892 <= n337 ? n900 : n419;
      endcase
    end
  end

  assign n045 = (n681==n409);

  assign n416 = |n578;

  always @(*) begin
    n500 = '1;
    case (n578)
      4'h0: n500 = n184;
      4'h1: n500 = n184;
      4'h2: n500 = n697;
      4'h3: n500 = n377;
      4'h4: n500 = n473;
      4'h5: n500 = n325;
      4'h6: n500 = n184;
      4'h7: n500 = n105;
      4'h8: n500 = n184;
    endcase
  end

  always @(negedge clk)
    if (n213)
      n612 <= 8'h34;
    else
      n612 <= n721;

  always @(posedge clk)
    if (n482) n586 <= n718;
    else n586 <= n150;

  always @(posedge clk) begin
    if (n546)
      n890 <= 5'h1;
    else
      n890 <= n428;
  end

  assign n561 = n259&n476;

  assign n422 = n226 ? n352 : n499;

    always @(posedge clk, posedge n538) begin
    if (n538) n267 <= n539;
        else n267 <= n386;
  end

  always @(posedge clk) begin
    if (n179)
      n578 <= { n578[2:0], n823 };
    else if (n476)
      n578 <= n578 - 1'b1;
  end

  always_comb begin
  case (n850)
    n613: n515 = n946 ? n613 : n810;
    n810: n515 = n946 ? n810 : n613;
  endcase
  end

  always_comb begin
    n723 = n612;
    if (n723 > n533) n723 = n533;
    if (n723 > n847) n723 = n847;
    if (n723 > n326) n723 = n326;
  end

    always @(posedge clk) begin
    if (n947) n850 <= n810;
        else n850 <= n515;
  end

  always_comb begin
  case (n641)
    n884: n583 = n456 ? n934 : n884;
    n934: n583 = n456 ? n934 : n639;
    n639: n583 = n456 ? n008 : n884;
    n008: n583 = n456 ? n934 : n639;
  endcase
  end

  assign n668 = (n586 == n718 || n586 == n761 || n586 == n190 || n586 == n995);

  assign n703 = ~&( {n575, n942, n658, n231} );

    always @(posedge clk) begin
    if (n496) n808 <= n889;
        else n808 <= n647;
  end

  assign n878 = ~n525^n989^n484^n416;

  always @(posedge clk, posedge n972) begin
    if (n972) n641 <= n884;
      else n641 <= n583;
  end

  assign n461 = ~&( {n404, n534, n112, n534} );

  assign n390 = n165;

  assign n114 = (n892 == n419);

  assign n595 = (n681==n168);

  always @(posedge clk)
    n989 <= n216&~n989 | ~n179&n989;

  always @(posedge clk)
    n937 <= ~n438;

  always @(*) begin
    case (n390)
      3'h0: n028 = n629;
      3'h1: n028 = n553;
      3'h2: n028 = n578;
      3'h3: n028 = n578;
      3'h4: n028 = n578;
      3'h5: n028 = n915;
      default: n028 = 4'b0;
    endcase
  end

  assign n011 = ^n612;

  assign n598 = (~n226 & n427);

  assign n060 = n608|n561;

  assign n307 = ^n578;

  assign n366 = ~(n703 | n682);

  assign n226 = (n267==n539);

  assign n492 = &{n287, n104, n595} | &{n534, n354, n011};

  assign n562 = &{n157, n011} | &{n226, n307};

  assign n484 = ~n060;

  assign n709 = n838[n090];

  assign n173 = n299[3];

  assign n555 = (n808==n883);

  always @(*) begin
    {n179, n476, n534, n259} = 0;
    case (n260)
      16'he06b: n476 = 1;
      16'he072: n534 = 1;
      16'he074: n259 = 1;
      16'he075: n179 = 1;
    endcase
  end

  assign n964 = (n641==n008);

  always @(*) begin
    case (n578)
      4'h0: n143 = 2'h0;
      4'h1: n143 = 2'h0;
      4'h2: n143 = 2'h1;
      4'h3: n143 = 2'h0;
      4'h4: n143 = 2'h2;
      4'h5: n143 = 2'h0;
      4'h6: n143 = 2'h1;
      4'h7: n143 = 2'h0;
      4'h8: n143 = 2'h3;
      4'h9: n143 = 2'h0;
      4'ha: n143 = 2'h1;
      4'hb: n143 = 2'h0;
      4'hc: n143 = 2'h2;
      4'hd: n143 = 2'h0;
      4'he: n143 = 2'h1;
      4'hf: n143 = 2'h0;
      default: n143 = 2'b0;
    endcase
  end

  assign n328 = (n850==n810);

  assign {n551, n453, n157} = n165;

endmodule
