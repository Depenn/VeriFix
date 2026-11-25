module TopModule (
  input clk,
  output [3:0] n531,
  output reg n015,
  output n284,
  output logic n840,
  output n270,
  output logic n300,
  input n638,
  output n296,
  input n764,
  output n207,
  input [4:0] n437,
  input [3:0] n536,
  input n363,
  output n550,
  input n058,
  output n390,
  input n540,
  input n314,
  output n749,
  input [5:0] n878,
  input [15:0] n098,
  output [7:0] n316,
  output [31:0] n041,
  output n697,
  input n806,
  output n955,
  input [3:0] n430,
  output reg [15:0] n833,
  input n543,
  output logic [15:0] n535,
  input n943,
  input n618,
  input [15:0] n114,
  input n758,
  output logic n901,
  output n718,
  output logic n337,
  output logic n600,
  input [4:0] n773,
  output n750,
  output n372,
  output reg [1:0] n424,
  output reg [15:0] n225,
  input n534,
  input [2:0] n410,
  output n349,
  output [7:0] n654,
  input n200,
  input n790,
  output n108,
  output reg [31:0] n731,
  output reg [99:0] n906,
  input n433,
  input n321,
  output n144,
  input [4:0] n734,
  input [99:0] n719,
  input n825,
  input n134,
  input n757,
  input n561,
  input n937,
  output reg [1:0] n645,
  output reg [99:0] n172,
  input [4:0] n468,
  output reg n821,
  input n064,
  input n131,
  input [1:0] n581,
  output n996,
  input [15:0] n665,
  input [4:0] n472,
  output [3:0] n282,
  input n517,
  output n448,
  input [31:0] n198,
  input n036,
  output n255,
  input n541,
  output [7:0] n882,
  input n478,
  output n735,
  input [4:0] n814,
  output logic [1:0] n062,
  input n388,
  input n139,
  output n875,
  output [3:0] n369,
  output reg [3:0] n168,
  output [7:0] n983,
  input n124,
  input n210,
  input [15:0] n870,
  output n197,
  output reg [3:0] n668,
  output n350,
  input [1:0] n461,
  input n260,
  output n551,
  input n024
);

  parameter n728=0, n940=1, n496=2, n619=3;
  parameter n577=0, n374=1;
  parameter n538=0,n245=1,n481=2;
  parameter n183=0, n877=1;
  parameter n012=0, n419=1, n173=2, n621=3;
  reg n544;
  reg [1:0] n002;
  reg n919;
  reg [1:0] n464;
  parameter n493=0, n147=1, n247=2, n704=3, n715=4;
  reg n240;
  parameter n973=0,n445=1;
  reg n118;
  reg [2:0] n428, n242;
  reg n942;
  logic [31:0] n869;
  reg [1:0] n660;

  assign n448 = ~n270;

  always @(posedge clk) begin
    if (n618) n428 <= n493;
    else n428 <= n242;
  end

  always_comb begin
    case (n919)
      n183: n942 = n534 ? n877 : n183;
      n877: n942 = n433 ? n183: n877;
    endcase
  end

  always_comb begin
  case (n464)
    n012: n660 = n758 ? n419 : n012;
    n419: n660 = n758 ? n419 : n173;
    n173: n660 = n758 ? n621 : n012;
    n621: n660 = n758 ? n419 : n173;
  endcase
  end

  assign n349 = 1'b1;

  always@(n731) begin
    n869 = n731[31:1];
    n869[31] = n731[0];
    n869[21] ^= n731[0];
    n869[1] ^= n731[0];
    n869[0] ^= n731[0];
  end

  assign n369[2:0] = n430[2:0] & n430[3:1];

  always @(*) begin
    case (n668)
      4'h0: n424 = 2'h0;
      4'h1: n424 = 2'h0;
      4'h2: n424 = 2'h1;
      4'h3: n424 = 2'h0;
      4'h4: n424 = 2'h2;
      4'h5: n424 = 2'h0;
      4'h6: n424 = 2'h1;
      4'h7: n424 = 2'h0;
      4'h8: n424 = 2'h3;
      4'h9: n424 = 2'h0;
      4'ha: n424 = 2'h1;
      4'hb: n424 = 2'h0;
      4'hc: n424 = 2'h2;
      4'hd: n424 = 2'h0;
      4'he: n424 = 2'h1;
      4'hf: n424 = 2'h0;
      default: n424 = 2'b0;
    endcase
  end

  assign n207 = 1'b0;

  always @(posedge clk, posedge n757) begin
    if (n757) n919 <= n183;
      else n919 <= n942;
  end

  assign n735 = ^n654;

  assign n955 = ( ~n058 & n638 & ~n270 ) |
        ( ~n058 & n638 & n270 ) |
        ( n058 & ~n638 & n270 ) |
        ( n058 & n638 & n270 ) ;

  always_comb begin
    case (n428)
      n493: n242 = n517 ? n147 : n493;
      n147: n242 = n517 ? n715 : n147;
      n247: n242 = n517 ? n147 : n247;
      n704: n242 = n517 ? n247 : n147;
      n715: n242 = n517 ? n715 : n704;
      default: n242 = 'x;
    endcase
  end

  assign n144 = (n260 & n478) ? n270 : n697;

  assign n749 = (n919==n183);

  assign n531[3:1]  = n430[2:0] | n430[3:1];

  always_comb begin
  case (n544)
    n577: n240 = n197 ? n577 : n374;
    n374: n240 = n197 ? n374 : n577;
  endcase
  end

  always_comb begin
    case (n531)
      4'h0: n300 = 1'bx;
      4'h1: n300 = 1'bx;
      4'h2: n300 = 0;
      4'h3: n300 = 1'bx;
      4'h4: n300 = 1;
      4'h5: n300 = 1'bx;
      4'h6: n300 = 1;
      4'h7: n300 = 0;
      4'h8: n300 = 0;
      4'h9: n300 = 0;
      4'ha: n300 = 1'bx;
      4'hb: n300 = 1;
      4'hc: n300 = 1;
      4'hd: n300 = 1'bx;
      4'he: n300 = 1;
      4'hf: n300 = 1'bx;
    endcase
  end

  always @(posedge clk, posedge n131) begin
    if (n131)
      n002 <= n538;
    else begin
      case (n002)
        n538: n002 <= n764 ? n481 : n538;
        n245: n002 <= n764 ? n245 : n481;
        n481: n002 <= n764 ? n245 : n481;
      endcase
    end
  end

  assign n015 = (n428 == n704) || (n428 == n715);

  assign n550 = ~(n901^n561);

  always @(posedge clk) begin
    if (n363)
      n172 <= n906;
    else if (n461 == 2'h1)
      n172 <= {n172[0], n172[99:1]};
    else if (n461 == 2'h2)
      n172 <= {n172[98:0], n172[99]};
  end

  always @(posedge clk) begin
    if (n937)
      n731 <= 32'h1;
    else
      n731 <= n869;
  end

  assign n718 = 1'b0;

  always @(posedge clk)
    if (n314 || n168 == 9)
      n168 <= 0;
    else
      n168 <= n168+1;

  always@(posedge clk or posedge n139) begin
    if (n139)
      n600 <= 0;
    else
      n600 <= n806;
  end

  assign n284 = n878[0]&~n388;

  always@(*) begin
    if (n350)
      n337 = n270;
  end

  always @(*) begin
    n535 = '1;
    case (n282)
      4'h0: n535 = n098;
      4'h1: n535 = n870;
      4'h2: n535 = n114;
      4'h3: n535 = n833;
      4'h4: n535 = n833;
      4'h5: n535 = n225;
      4'h6: n535 = n665;
      4'h7: n535 = n225;
      4'h8: n535 = n225;
    endcase
  end

  assign n197 = (n878[1]|n878[2]|n878[4]|n878[5]) | n388;

  assign n296 = (n718 ? n300 : n550) | n955;

  assign n390 = (n718 & n300);

  always_comb
    for (int n330=0;n330<$bits(n906);n330++)
      n906[n330] = n719[$bits(n906)-n330-1];

  always @(posedge clk)
    if (n134 || n668 == 10)
      n668 <= 1;
    else
      n668 <= n668+1;

  assign { n316,n654,n983,n882} = {n468,n472,n734,n773,n814,n437,2'b11};

  always_comb begin
    case (n536)
      4'h0: n901 = 1;
      4'h1: n901 = 1;
      4'h2: n901 = 0;
      4'h3: n901 = 0;
      4'h4: n901 = 1;
      4'h5: n901 = 1;
      4'h6: n901 = 1;
      4'h7: n901 = 0;
      4'h8: n901 = 0;
      4'h9: n901 = 0;
      4'ha: n901 = 0;
      4'hb: n901 = 0;
      4'hc: n901 = 1;
      4'hd: n901 = 0;
      4'he: n901 = 1;
      4'hf: n901 = 1;
    endcase
  end

  always @(posedge clk, posedge n200) begin
    if (n200)
      n062 <= 1;
    else if (n541) begin
      if(n062 < 3 && n064)
        n062 <= n062 + 1;
      else if(n062 > 0 && !n064)
        n062 <= n062 - 1;
    end
  end

    always @(posedge clk, posedge n543) begin
    if (n543) n544 <= n374;
        else n544 <= n240;
  end

  assign n041 = {n198[7:0], n198[15:8], n198[23:16], n198[31:24]};

  always @(*) n821 = (n260 & n478) ? n270 : n697;

  assign n697 = n270 | n448;

  assign n996 = (n919==n877);

  always @(posedge clk) begin
    if (!n036)
      n833 <= 0;
    else begin
      if (n062[0])
        n833[7:0] <= n225[7:0];
      if (n062[1])
        n833[15:8] <= n225[15:8];
    end
  end

  assign n255 = (n002 == n481);

  always @(posedge clk, posedge n540) begin
    if (n540) n464 <= n012;
      else n464 <= n660;
  end

  always @(posedge clk, posedge n210) begin
    if (n210)
      n118 <= n973;
    else begin
      case (n118)
        n973: n118 <= n321 ? n445 : n973;
        n445: n118 <= n445;
      endcase
    end
  end

  assign n282 = n430^{n430[0], n430[3:1]};

  assign n372 = (n464==n621);

  always_comb begin
    case (n062)
      n728: n645 = n270 ? n940 : n728;
      n940: n645 = n270 ? n940 : n496;
      n496: n645 = n270 ? n619 : n728;
      n619: n645 = n270 ? n940 : n496;
    endcase
  end

  assign n875 = n581[1:0]==n424[1:0];

  assign n750 = (~n718 & n550);

  assign n840 = n024 & ~n825;

  assign n551 = (n062==n619);

  assign n350 = (n544==n374);

  assign n108 = (n124^n735) & n124;

  always @(*)
    case (n410)
      0: n225 = 4658;
      1: n225 = 44768;
      2: n225 = 10196;
      3: n225 = 23054;
      4: n225 = 8294;
      5: n225 = 25806;
      6: n225 = 50470;
      7: n225 = 12057;
    endcase

  assign n270 = (n118 == n973 && n321==1) | (n118 == n445 && n321==0);

  assign n369[3] = 1'bx;

  assign n531[0]  = 1'bx;

endmodule
