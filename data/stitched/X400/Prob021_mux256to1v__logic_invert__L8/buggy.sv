module TopModule (
  input clk,
  input n978,
  input n595,
  output [4:0] n547,
  input n386,
  output reg [3:0] n619,
  input n365,
  input [5:0] n302,
  input n521,
  input n607,
  output logic n781,
  input [7:0] n463,
  output logic n308,
  output reg [7:0] n105,
  output n298,
  output n990,
  output logic n349,
  input n092,
  input n873,
  output reg n672,
  output reg [7:0] n541,
  output reg [31:0] n439,
  output n094,
  output [7:0] n812,
  output reg [15:0] n467,
  output [31:0] n716,
  input n120,
  input n625,
  input [3:0] n659,
  input [31:0] n488,
  input n406,
  output [7:0] n027,
  input n759,
  output reg [9:0] n153,
  input n911,
  input [99:0] n173,
  output n814,
  input n458,
  input [99:0] n438,
  input n408,
  input [7:0] n095,
  input [99:0] n954,
  output n520,
  output n040,
  input n465,
  output n148,
  input [99:0] n707,
  output [99:0] n966,
  input [511:0] n683,
  input n206,
  input n283,
  input n887,
  input [7:0] n257,
  input n345,
  output [99:0] n703,
  output [99:0] n025,
  output n354,
  input n274,
  output n563,
  input n771,
  output n152,
  input n101,
  input [3:0] n532,
  input [4:0] n340,
  output reg [3:0] n394,
  output n985,
  input n842,
  output n947,
  input [99:0] n444,
  input n287,
  output reg [3:0] n282,
  input n660,
  input [4:0] n769,
  output n373,
  input [15:0] n300,
  output logic n883,
  input [4:0] n217,
  output reg [7:0] n516,
  output [3:1] n628,
  output n311,
  output [7:0] n044,
  input n312,
  input n691,
  output [7:0] n484,
  input n901,
  output [7:0] n714,
  input [9:0] n931,
  input n945,
  output [99:0] n292,
  input [7:0] n846,
  input n601,
  input [7:0] n677,
  output logic n986,
  output [3:0] n053,
  output n149,
  input [1:0] n443,
  output reg [15:0] n782,
  input n126,
  input [4:0] n698,
  output reg [31:0] n155,
  output reg [99:0] n269,
  input [7:0] n639,
  input [5:0] n640,
  input [1023:0] n322,
  output n793,
  input n008,
  input n326,
  output logic [1:0] n432,
  output n787,
  input [4:0] n876,
  output n544,
  output reg [511:0] n818,
  output reg n425,
  input n509,
  input [4:0] n108,
  output reg [2:0] n145,
  input n082,
  output n776
);

  wire [3:0] n803 = { n782[11:0]==12'h999, n782[7:0]==8'h99, n782[3:0] == 4'h9, 1'b1};
  reg [31:0] n344;
  logic [31:0] n160;
  wire [8:0] n404 = n027+n257;
  parameter n139=0, n718=1;
  parameter n609=0, n130=1;
  parameter n994=0,n733=1,n015=2;
  reg n747;
  reg n830;
  reg n700;
  reg n670;
  logic [9:0] n240;
  parameter n189=0, n629=1, n523=2, n987=3, n233=4;
  reg [1:0] n900;
  reg [2:0] n679, n258;

  always@(posedge clk or posedge n326) begin
    if (n326)
      n883 <= 0;
    else
      n883 <= n040;
  end

  always @(posedge clk)
    if (n465)
      n145 <= 4;
    else if (n145 == 6)
      n145 <= 0;
    else
      n145 <= n145 + 1'b1;

  assign n152 = ~&( {n349, n126, n901, n408} );

  assign n520 = (n887 ? n308 : n349) | n509;

  always @(posedge clk)
    if(n986) n240 <= n931;
    else if(n240 != 0) n240 <= n240 - 1;

  always @(posedge clk) begin
    if (n625) n679 <= n189;
    else n679 <= n258;
  end

  assign n814 = n302[0]&~n349;

  always @(posedge clk, posedge n101)
    if (n101)
      n541 <= 0;
    else
      n541 <= n463;

  assign n373 = (n302[1]|n302[2]|n302[4]|n302[5]) & n349;

  always_comb begin
    case (n679)
      n189: n258 = n040 ? n629 : n189;
      n629: n258 = n040 ? n233 : n629;
      n523: n258 = n040 ? n629 : n523;
      n987: n258 = n040 ? n523 : n629;
      n233: n258 = n040 ? n233 : n987;
      default: n258 = 'x;
    endcase
  end

  assign n966 = { 1'b0, (n954[98:0] & n954[99:1]) };

  always @(posedge clk, posedge n842) begin
    if (n842)
      n432 <= 1;
    else if (n814) begin
      if(n432 < 3 && n672)
        n432 <= n432 + 1;
      else if(n432 > 0 && !n672)
        n432 <= n432 - 1;
    end
  end

  always_comb begin
    case (n659)
      4'h0: n349 = 1;
      4'h1: n349 = 1;
      4'h2: n349 = 0;
      4'h3: n349 = 0;
      4'h4: n349 = 1;
      4'h5: n349 = 1;
      4'h6: n349 = 1;
      4'h7: n349 = 0;
      4'h8: n349 = 0;
      4'h9: n349 = 0;
      4'ha: n349 = 0;
      4'hb: n349 = 0;
      4'hc: n349 = 1;
      4'hd: n349 = 0;
      4'he: n349 = 1;
      4'hf: n349 = 1;
    endcase
  end

  always@(n155) begin
    n160 = n155[31:1];
    n160[31] = n155[0];
    n160[21] ^= n155[0];
    n160[1] ^= n155[0];
    n160[0] ^= n155[0];
  end

  assign n793 = (n008|n544) & (n274|n458);

  always_comb begin
  case (n830)
    n139: n700 = n986 ? n718 : n139;
    n718: n700 = n312 ? n139 : n718;
  endcase
  end

  always @(posedge clk, posedge n287) begin
    if (n287)
      n900 <= n994;
    else begin
      case (n900)
        n994: n900 <= n990 ? n015 : n994;
        n733: n900 <= n990 ? n733 : n015;
        n015: n900 <= n990 ? n733 : n015;
      endcase
    end
  end

  assign n053 = ~({n322[n541*4+3], n322[n541*4+2], n322[n541*4+1], n322[n541*4+0]});

  always_comb begin
    n105 = n095;
    if (n105 > n846) n105 = n846;
    if (n105 > n714) n105 = n714;
    if (n105 > n714) n105 = n714;
  end

  always @(posedge clk) begin
    if (n521)
      n155 <= 32'h1;
    else
      n155 <= n160;
  end

  always@(*) begin
    if (n152)
      n986 = n152;
  end

  assign n628 = n803[3:1];

  always @(posedge clk)
    if (n206)
      n516 <= 0;
    else
      n516 <= n677;

  assign n781 = n298 & ~n040;

  assign n716 = { {24{n639[7]}}, n639 };

    always @(posedge clk) begin
    if (n771) n830 <= n139;
        else n830 <= n700;
  end

  assign n547 = n532+n053;

  assign n311 = (n830==n718);

  assign n787 = n640[0]&n311;

  assign n703 = { (n954[98:0] | n954[99:1]), 1'b0 };

  assign n672 = (n679 == n987) || (n679 == n233);

  always_comb begin
  case (n747)
    n609: n670 = n082 ? n130 : n609;
    n130: n670 = n945 ? n609 : n130;
  endcase
  end

  assign n298 = &n707;

  assign n044 = n404[7:0];

  assign n563 = (n887 & n308);

  assign n148 = |n707;

  always @(*) begin
    n394 = 0;
    n425 = 1;
    case (n541)
      8'h45: n394 = 0;
      8'h16: n394 = 1;
      8'h1e: n394 = 2;
      8'h26: n394 = 3;
      8'h25: n394 = 4;
      8'h2e: n394 = 5;
      8'h36: n394 = 6;
      8'h3d: n394 = 7;
      8'h3e: n394 = 8;
      8'h46: n394 = 9;
      default: n425 = 0;
    endcase
  end

  assign n308 = (~(n349 ^ n660)) ^ n759;

  assign n025 = n120 ? n444 : n438;

  assign n544 = !(n027[7]^n257[7]) && (n027[7] != n044[7]);

  always @(posedge clk)
    for (int n796=0;n796<4;n796++) begin
      if (n345 || (n782[n796*4 +:4] == 9 && n803[n796]))
        n782[n796*4 +:4] <= 0;
      else if (n803[n796])
        n782[n796*4 +:4] <= n782[n796*4 +:4]+1;
    end

  assign n292 = n954 ^ { n954[0], n954[99:1] };

  always @(posedge clk) begin
    if (n883)
      n282 <= { n282[2:0], n911 };
    else if (n365)
      n282 <= n282 - 1'b1;
  end

  always @(posedge clk)
    if (n607 || n153 == 999)
      n153 <= 0;
    else
      n153 <= n153+1;

  assign n990 = ~(n308^n040);

    always @(posedge clk, posedge n873) begin
    if (n873) n747 <= n609;
        else n747 <= n670;
  end

  always @(posedge clk) begin
    n344 <= n488;
    if (n283)
      n439 <= '0;
    else
      n439 <= n439 | (~n488 & n344);
  end

  assign n354 = (n747==n130);

  assign n040 = ~&( {n092, n691, n406, n349} );

  always @(posedge clk) begin
    if (!n595)
      n467 <= 0;
    else begin
      if (n443[0])
        n467[7:0] <= n300[7:0];
      if (n443[1])
        n467[15:8] <= n300[15:8];
    end
  end

  assign n947 = (n640[1]|n640[2]|n640[4]|n640[5]) & ~n311;

  always @(posedge clk) begin
    if (n563)
      n269 <= n173;
    else if (n432 == 2'h1)
      n269 <= {n269[0], n269[99:1]};
    else if (n432 == 2'h2)
      n269 <= {n269[98:0], n269[99]};
  end

  always @(posedge clk) begin
    if (n978)
      n818 <= n683;
    else begin
      n818 <=
      ~((n818[$bits(n818)-1:1] & n818[$bits(n818)-1:0] & {n818[$bits(n818)-2:0], 1'b0}) |
      (~n818[$bits(n818)-1:1] & ~n818[$bits(n818)-1:0] & ~{n818[$bits(n818)-2:0], 1'b0}) |
      (n818[$bits(n818)-1:1] & ~n818[$bits(n818)-1:0] & ~{n818[$bits(n818)-2:0], 1'b0}) )
      ;
    end
  end

  assign n094 = n240 == 0;

  always @(posedge clk)
    if (n601)
      n619 <= 0;
    else if (n386) begin
      if (n619 == 9)
        n619 <= 0;
      else
        n619 <= n619+1;
    end

  assign n985 = ^n707;

  assign n776 = (~n887 & n349);

  assign n149 = (n900 == n015);

  assign { n812,n027,n714,n484} = {n217,n769,n698,n108,n340,n876,2'b11};

endmodule
