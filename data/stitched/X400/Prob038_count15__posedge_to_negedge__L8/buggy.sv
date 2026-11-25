module TopModule (
  input clk,
  input [15:0] n438,
  input [2:0] n689,
  output n436,
  input n309,
  input n131,
  input n755,
  output reg [31:0] n890,
  input n980,
  input n485,
  output n682,
  output n737,
  input [3:0] n871,
  input n818,
  output reg n534,
  output reg [4:0] n469,
  output n864,
  input n258,
  output reg n395,
  input [7:0] n653,
  output reg n199,
  input n321,
  input [4:0] n020,
  input n641,
  input [4:0] n450,
  output [5:0] n947,
  input n965,
  output logic n721,
  output [7:0] n983,
  input n642,
  input n260,
  input n236,
  output n211,
  output n913,
  input n683,
  output n234,
  input n564,
  input n336,
  input [7:0] n313,
  output reg [2:0] n267,
  output reg [7:0] n002,
  input [4:0] n639,
  input n025,
  input [3:0] n860,
  output reg [3:0] n829,
  input [2:0] n728,
  input n452,
  output reg [7:0] n325,
  input n445,
  output n647,
  output n995,
  input [1:0] n261,
  output logic n517,
  output n509,
  input n127,
  output reg [3:0] n521,
  output n759,
  input n970,
  output reg n945,
  output reg [63:0] n889,
  input n303,
  output n098,
  input [4:0] n339,
  input n174,
  output n848,
  input n495,
  input n593,
  input [5:0] n401,
  output n691,
  output reg n834,
  input [4:0] n553,
  output [2:0] n541,
  output n532,
  output n176,
  input [3:0] n960,
  input n798,
  input [31:0] n662,
  input n592,
  input n307,
  input n160,
  input n299,
  input n045,
  input n085,
  output reg n741,
  input n933,
  output [7:0] n058,
  output reg n091,
  input n924,
  output [7:0] n878,
  output logic [31:0] n907,
  output logic [1:0] n398,
  output [1:0] n657,
  output n940,
  input [4:0] n731,
  output n059,
  input n466,
  input n010,
  input n163,
  output [24:0] n367,
  input n476,
  output reg n710,
  output n075,
  input n877,
  output reg [9:0] n416,
  output reg [15:0] n099,
  output logic n523,
  input n028,
  output reg [31:0] n077,
  input n967,
  input n935,
  output reg n805,
  input [63:0] n082,
  input n845,
  output [4:0] n631,
  input n129,
  output [7:0] n969,
  output [3:1] n909
);

  parameter n568=0, n831=1, n946=2, n771=3, n473=4;
  logic [31:0] n362;
  parameter n507=0, n390=1;
  reg n817;
  reg [7:0] n615;
  wire [3:0] n101 = { n099[11:0]==12'h999, n099[7:0]==8'h99, n099[3:0] == 4'h9, 1'b1};
  parameter n191=0, n122=1, n003=2, n902=3;
  reg [31:0] n738;
  reg [1:0] n169;
  reg [1:0] n406;
  logic [4:0] n255;
  reg n388;
  reg n962, n060;
  reg [2:0] n113, n034;

  always@(posedge clk) begin
    if (n091)
      n721 <= 0;
    else
      n721 <= n755;
  end

  assign { n878,n983,n969,n058} = {n639,n450,n339,n553,n020,n731,2'b11};

  initial
    n517 = 0;

  always @(posedge clk) begin
    if (n593) n113 <= n568;
    else n113 <= n034;
  end

  always@(posedge clk) begin
    n517 <= n945 ^ n517;
  end

  assign n541 = n909 | n728;

  assign n532 = ~n710;

  assign n940 = n401[0]&~n336;

  always@(n890) begin
    n362 = n890[31:1];
    n362[31] = n890[0];
    n362[21] ^= n890[0];
    n362[1] ^= n890[0];
    n362[0] ^= n890[0];
  end

  always @(posedge clk) begin
    if (n299)
      n890 <= 32'h1;
    else
      n890 <= n362;
  end

  assign n848 = &{n691, n980, n025} | &{n028, n933, n091};

  always @(posedge clk)
    n962 <= n010;

  assign n367 = ~{ {5{n965}}, {5{n445}}, {5{n321}}, {5{n848}}, {5{n098}} } ^ {5{n965,n445,n321,n848,n098}};

  always_comb begin
    case (n817)
      n507: n388 = n864 ? n390 : n507;
      n390: n388 = n260 ? n507: n390;
    endcase
  end

  assign n234 = &n860;

  always @(posedge clk, posedge n924) begin
    if (n924) n817 <= n507;
      else n817 <= n388;
  end

  assign n631 = n521+n871;

  assign n913 = n909 || n728;

  assign n211 = n466 ^ n476;

  always_comb begin
    case (n113)
      n568: n034 = n691 ? n831 : n568;
      n831: n034 = n691 ? n473 : n831;
      n946: n034 = n691 ? n831 : n946;
      n771: n034 = n691 ? n946 : n831;
      n473: n034 = n691 ? n473 : n771;
      default: n034 = 'x;
    endcase
  end

  assign n176 = (n817==n507);

  assign n759 = |n860;

  always@(posedge clk, posedge n160)
    if (n160) begin
      n907 = 0;
        end  else begin
      if (n091)
        n907 <= {n662, n236};
      else if (n523)
        n907 <= {n907, n075};
    end

  always @(n469) begin
    n255 = n469[4:1];
    n255[4] = n469[0];
    n255[2] ^= n469[0];
  end

  assign n647 = 1'b0;

  assign n098 = &{n174, n564} | &{n798, n045};

  assign n909 = n101[3:1];

  always_comb begin
    case (n960)
      4'h0: n523 = 1'bx;
      4'h1: n523 = 1'bx;
      4'h2: n523 = 0;
      4'h3: n523 = 1'bx;
      4'h4: n523 = 1;
      4'h5: n523 = 1'bx;
      4'h6: n523 = 1;
      4'h7: n523 = 0;
      4'h8: n523 = 0;
      4'h9: n523 = 0;
      4'ha: n523 = 1'bx;
      4'hb: n523 = 1;
      4'hc: n523 = 1;
      4'hd: n523 = 1'bx;
      4'he: n523 = 1;
      4'hf: n523 = 1'bx;
    endcase
  end

  assign n657 = n689[0]+n689[1]+n689[2];

  always @(posedge clk) begin
    if (n211)
      n889 <= n082;
    else if (n940) case (n261)
      2'b00: n889 <= {n889[62:0], 1'b0};
      2'b01: n889 <= {n889[55:0], 8'b0};
      2'b10: n889 <= {n889[63], n889[63:1]};
      2'b11: n889 <= {{8{n889[63]}}, n889[63:8]};
      default: n889 <= 64'hx;
    endcase
  end

  always @(posedge clk) begin
    if (n199)
      n521 <= { n521[2:0], n935 };
    else if (n967)
      n521 <= n521 - 1'b1;
  end

  assign n691 = ~n877^n129^n163^n641;

  always @(posedge clk)
    for (int n851=0;n851<4;n851++) begin
      if (n452 || (n099[n851*4 +:4] == 9 && n101[n851]))
        n099[n851*4 +:4] <= 0;
      else if (n101[n851])
        n099[n851*4 +:4] <= n099[n851*4 +:4]+1;
    end

  always @(posedge clk)
    if (n970)
      n002 <= 0;
    else
      n002 <= n313;

  always_comb begin
  case (n169)
    n191: n406 = n495 ? n122 : n191;
    n122: n406 = n495 ? n122 : n003;
    n003: n406 = n495 ? n902 : n191;
    n902: n406 = n495 ? n122 : n003;
  endcase
  end

  always @(*) n805 = n466 ^ n476;

  assign n075 = n592 & ~n945;

  assign n534 = (n113 == n771) || (n113 == n473);

  assign n682 = ^n860;

  always @(*) begin
    {n945, n091, n395, n199} = 0;
    case (n438)
      16'he06b: n091 = 1;
      16'he072: n395 = 1;
      16'he074: n199 = 1;
      16'he075: n945 = 1;
    endcase
  end

  always @(*) begin
    casez (n653)
      default : n267 = 2'h0;
      8'bzzzzzzz1: n267 = 3'h0;
      8'bzzzzzz1z: n267 = 3'h1;
      8'bzzzzz1zz: n267 = 3'h2;
      8'bzzzz1zzz: n267 = 3'h3;
      8'bzzz1zzzz: n267 = 3'h4;
      8'bzz1zzzzz: n267 = 3'h5;
      8'bz1zzzzzz: n267 = 3'h6;
      8'b1zzzzzzz: n267 = 3'h7;
    endcase
  end

  always @(posedge clk) begin
    n738 <= n907;
    if (n131)
      n077 <= '0;
    else
      n077 <= n077 | (~n907 & n738);
  end

  always @(*) begin
    case({n940,n098,n845,n945})
      4'h0: n834 = 0;
      4'h1: n834 = 1;
      4'h3: n834 = 0;
      4'h2: n834 = 1;
      4'h4: n834 = 1;
      4'h5: n834 = 0;
      4'h7: n834 = 1;
      4'h6: n834 = 0;
      4'hc: n834 = 0;
      4'hd: n834 = 1;
      4'hf: n834 = 0;
      4'he: n834 = 1;
      4'h8: n834 = 1;
      4'h9: n834 = 0;
      4'hb: n834 = 1;
      4'ha: n834 = 0;
    endcase
  end

  assign n864 = ( ~n940 & n485 & ~n307 ) |
        ( ~n940 & n485 & n307 ) |
        ( n940 & ~n485 & n307 ) |
        ( n940 & n485 & n307 ) ;

  always @(posedge clk, posedge n127) begin
    if (n127) n169 <= n191;
      else n169 <= n406;
  end

  assign n995 = (n169==n902);

  assign n059 = (n817==n390);

  always @(negedge clk)
    if (n258)
      n829 <= 0;
    else
      n829 <= n829+1;

  assign n947 = {~n728,~n909};

  assign n737 = n592 & n945;

  always @(posedge clk) begin
    if (n642)
      n469 <= 5'h1;
    else
      n469 <= n255;
  end

  assign n509 = (n401[1]|n401[2]|n401[4]|n401[5]) & n336;

  always @(negedge clk)
    n060 <= n010;

  always @(posedge clk, posedge n818) begin
    if (n818)
      n398 <= 1;
    else if (n303) begin
      if(n398 < 3 && n309)
        n398 <= n398 + 1;
      else if(n398 > 0 && !n309)
        n398 <= n398 - 1;
    end
  end

  always @(posedge clk) n741 <= n466 ^ n476;

  always @(posedge clk) begin
    n615 <= n969;
    n325 <= n969 ^ n615;
  end

  assign n436 = n995 & n683;

  always @(*)
    n710 <= clk ? n962 : n060;

  always @(posedge clk)
    if (n085 || n416 == 999)
      n416 <= 0;
    else
      n416 <= n416+1;

endmodule
