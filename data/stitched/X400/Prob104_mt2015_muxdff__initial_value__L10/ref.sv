module RefModule (
  input clk,
  output [7:0] n441,
  input n953,
  output n134,
  input n418,
  input n344,
  output [3:0] n890,
  input n482,
  output [7:0] n946,
  output reg n152,
  input n156,
  input n589,
  input n103,
  input n069,
  output n493,
  input n737,
  output logic n836,
  input [4:0] n311,
  output n498,
  output reg n111,
  input [99:0] n429,
  input [2:0] n945,
  output n933,
  output [99:0] n955,
  input n866,
  input n692,
  output reg n879,
  output [7:0] n973,
  input n433,
  input [99:0] n005,
  input n909,
  output n403,
  input n801,
  input n099,
  input n008,
  output n117,
  output n057,
  output [3:0] n547,
  input [3:0] n811,
  input [1:0] n852,
  input n504,
  input n078,
  input n534,
  input n911,
  input n775,
  input [511:0] n037,
  input [4:0] n351,
  output reg [511:0] n746,
  input n634,
  output reg [2:0] n653,
  input n472,
  input n384,
  output n958,
  input [7:0] n819,
  input n050,
  output [7:0] n658,
  output n250,
  input n183,
  input n175,
  output n064,
  input [4:0] n239,
  input n048,
  output reg [511:0] n628,
  input n149,
  output reg [7:0] n042,
  input n059,
  input [4:0] n335,
  output n588,
  input n519,
  output [3:0] n394,
  output [2:0] n088,
  output reg n539,
  output n171,
  output reg n110,
  output reg [15:0] n865,
  output reg [31:0] n743,
  input [7:0] n672,
  output n562,
  output reg [7:0] n925,
  input [7:0] n490,
  output n302,
  input [31:0] n346,
  output n359,
  input n248,
  input [255:0] n086,
  input n287,
  output [31:0] n314,
  input n101,
  output n455,
  output n451,
  input [2:0] n905,
  output reg n972,
  output n232,
  output [5:0] n755,
  output n740,
  input [3:0] n164,
  output reg [3:0] n501,
  output reg n393,
  input n829,
  input [4:0] n914,
  input n922,
  output n095,
  input n415,
  input [4:0] n733,
  output [2:0] n036,
  output logic [31:0] n127,
  output logic n897,
  input [63:0] n273,
  output n481,
  output n396,
  output n468,
  output [7:0] n977,
  output n345,
  input n798,
  output reg [99:0] n888,
  input [2:0] n065,
  input n242,
  input n216,
  input n994,
  input [7:0] n727,
  input n387,
  output logic n982,
  output reg [63:0] n293,
  input n640,
  output n537,
  input [3:0] n024,
  output n659
);

  parameter n577=0, n704=1;
  parameter n449=0, n934=1;
  parameter n712=0, n023=1, n521=2, n174=3, n969=4;
  parameter n594=0, n783=1, n301=2, n550=3;
  parameter n454=0,n306=1;
  reg [7:0] n442;
  reg [1:0] n297;
  reg n660;
  wire n055, n163;
  reg [2:0] n062, n980;
  reg [31:0] n848;
  reg n710;
  reg n395;
  reg n619;
  reg n631;
  wire [8:0] n643 = n925+n490;
  reg [3:0] n904;
  reg [1:0] n533;
  reg n137, n162;

  assign n359 = &{n183, n403, n110} | &{n588, n152, n922};

  always_comb begin
  case (n660)
    n449: n631 = n829 ? n449 : n934;
    n934: n631 = n829 ? n934 : n449;
  endcase
  end

  always @(*) begin
    casez (n925)
      default : n653 = 2'h0;
      8'bzzzzzzz1: n653 = 3'h0;
      8'bzzzzzz1z: n653 = 3'h1;
      8'bzzzzz1zz: n653 = 3'h2;
      8'bzzzz1zzz: n653 = 3'h3;
      8'bzzz1zzzz: n653 = 3'h4;
      8'bzz1zzzzz: n653 = 3'h5;
      8'bz1zzzzzz: n653 = 3'h6;
      8'b1zzzzzzz: n653 = 3'h7;
    endcase
  end

  assign n134 = n099 & n387;

  always@(*) begin
    if (n156)
      n897 = n972;
  end

  assign n493 = n095 ^ n134;

  assign n468 = (n482 ? n493 : n152) | n050;

  always_comb begin
  case (n395)
    n577: n619 = n994 ? n704 : n577;
    n704: n619 = n798 ? n577 : n704;
  endcase
  end

  assign n345 = (n482 & n493);

  always @(posedge clk)
    if (n069 || n501 == 9)
      n501 <= 0;
    else
      n501 <= n501+1;

  assign n481 = 1'b0;

  assign n055 = n171&n101;

  always @(posedge clk)
    n137 <= n171;

  assign n088 = n065 | n905;

  always @(posedge clk) begin
    if (n640)
      n746 <= n037;
    else begin
      n746 <= n746[$bits(n746)-1:1] ^ {n746[$bits(n746)-2:0], 1'b0} ;
    end
  end

  assign n441 = n643[7:0];

  always @(posedge clk) begin
    n848 <= n314;
    if (n344)
      n743 <= '0;
    else
      n743 <= n743 | (~n314 & n848);
  end

  assign n955 = n451 ? n429 : n888;

  always @(negedge clk)
    n162 <= n171;

  initial n152=0;

  assign n171 = &n024;

  always @(*) n972 = n095 ^ n134;

  always_comb begin
  case (n297)
    n594: n533 = n537 ? n783 : n594;
    n783: n533 = n537 ? n783 : n301;
    n301: n533 = n537 ? n550 : n594;
    n550: n533 = n537 ? n783 : n301;
  endcase
  end

  always_comb begin
    case (n062)
      n712: n980 = n287 ? n023: n712;
      n023: n980 = n287 ? n521: n712;
      n521: n980 = n287 ? n521 : n174;
      n174: n980 = n287 ? n969 : n712;
      n969: n980 = n969;
    endcase
  end

  always @(*)
    n879 <= clk ? n137 : n162;

  assign n036 = n653;

  always@(posedge clk, posedge n103)
    if (n103) begin
      n127 = 0;
        end  else begin
      if (n539)
        n127 <= {n346, n539};
      else if (n433)
        n127 <= {n127, n171};
    end

  always @(posedge clk)
    n152 <= n415 ? n149 : n519;

  assign n117 = &{n634, n909} | &{n589, n059};

  assign n659 = n065 || n905;

  always @(posedge clk) begin
    if (n134)
      n293 <= n273;
    else if (n534) case (n852)
      2'b00: n293 <= {n293[62:0], 1'b0};
      2'b01: n293 <= {n293[55:0], 8'b0};
      2'b10: n293 <= {n293[63], n293[63:1]};
      2'b11: n293 <= {{8{n293[63]}}, n293[63:8]};
      default: n293 <= 64'hx;
    endcase
  end

  always @(*) n110 = n099 & n387;

  assign { n973,n977,n658,n946} = {n239,n335,n311,n733,n914,n351,2'b11};

  assign n890[2:0] = n811[2:0] & n811[3:1];

  always @(posedge clk, posedge n775)
    if (n775)
      n042 <= 0;
    else
      n042 <= n925;

    always @(posedge clk) begin
    if (n048) n395 <= n577;
        else n395 <= n619;
  end

  always @(posedge clk) begin
    if (~n692)
      n904 <= '0;
    else
      n904 <= {n904[2:0], n403};
  end

  assign n396 = n086[n672];

  assign n394[3:1]  = n811[2:0] | n811[3:1];

  always @(posedge clk, posedge n737) begin
    if (n737) n297 <= n594;
      else n297 <= n533;
  end

  assign n755 = {~n905,~n065};

  always @(posedge clk)
    if (n472) n062 <= n712;
    else n062 <= n980;

  assign n547 = n811^{n811[0], n811[3:1]};

  assign n095 = |n024;

  always @(*)
    case (n945)
      0: n865 = 4658;
      1: n865 = 44768;
      2: n865 = 10196;
      3: n865 = 23054;
      4: n865 = 8294;
      5: n865 = 25806;
      6: n865 = 50470;
      7: n865 = 12057;
    endcase

  assign n562 = n062 == n969;

  assign n933 = (~n482 & n152);

  assign n232 = (n297==n550);

  assign {n588, n958, n740} = n653;

    always @(posedge clk, posedge n242) begin
    if (n242) n660 <= n934;
        else n660 <= n631;
  end

  always @(posedge clk, posedge n008) begin
    if (n008)
      n710 <= n454;
    else begin
      case (n710)
        n454: n710 <= n953 ? n306 : n454;
        n306: n710 <= n306;
      endcase
    end
  end

  assign n451 = (n395==n704);

  assign n890[3] = 1'bx;

  always @(posedge clk) begin
    if (n232)
      n442 <= {n442[6:0], n384};
  end

  assign n314 = { {24{n819[7]}}, n819 };

  assign n537 = (n660==n934);

  always @(posedge clk) n111 <= n095 ^ n134;

  assign n455 = !(n925[7]^n490[7]) && (n925[7] != n441[7]);

  assign n163 = n801&n866;

  assign n394[0]  = 1'bx;

  assign n057 = (n710 == n454 && n953==1) | (n710 == n306 && n953==0);

  assign n836 = n504 & ~n418;

  always @(negedge clk)
    if (n216)
      n925 <= 8'h34;
    else
      n925 <= n727;

  assign n302 = n055|n163;

  always_comb
    for (int n391=0;n391<$bits(n888);n391++)
      n888[n391] = n005[$bits(n888)-n391-1];

  assign n250 = ~n302;

  always @(posedge clk)
    n539 <= ~n110;

  assign n403 = ^n024;

  assign n064 = ~(n078^n248);

  assign n498 = n904[3];

  always_comb begin
    case (n164)
      4'h0: n982 = 1'bx;
      4'h1: n982 = 1'bx;
      4'h2: n982 = 0;
      4'h3: n982 = 1'bx;
      4'h4: n982 = 1;
      4'h5: n982 = 1'bx;
      4'h6: n982 = 1;
      4'h7: n982 = 0;
      4'h8: n982 = 0;
      4'h9: n982 = 0;
      4'ha: n982 = 1'bx;
      4'hb: n982 = 1;
      4'hc: n982 = 1;
      4'hd: n982 = 1'bx;
      4'he: n982 = 1;
      4'hf: n982 = 1'bx;
    endcase
  end

  assign n393 = n442[ {n537, n911, n451} ];

  always @(posedge clk) begin
    if (n175)
      n628 <= n746;
    else begin
      n628 <=
      ~((n628[$bits(n628)-1:1] & n628[$bits(n628)-1:0] & {n628[$bits(n628)-2:0], 1'b0}) |
      (~n628[$bits(n628)-1:1] & ~n628[$bits(n628)-1:0] & ~{n628[$bits(n628)-2:0], 1'b0}) |
      (n628[$bits(n628)-1:1] & ~n628[$bits(n628)-1:0] & ~{n628[$bits(n628)-2:0], 1'b0}) )
      ;
    end
  end

endmodule
