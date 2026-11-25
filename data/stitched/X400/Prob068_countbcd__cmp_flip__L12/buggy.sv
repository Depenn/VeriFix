module TopModule (
  input clk,
  input [3:0] n671,
  output n606,
  output n593,
  input n883,
  input [3:0] n096,
  input n194,
  input n225,
  input n926,
  input [3:0] n669,
  output n739,
  input [255:0] n797,
  output reg [511:0] n629,
  output n179,
  input n110,
  output logic n952,
  output reg [15:0] n467,
  output [4:0] n436,
  output reg [2:0] n193,
  input [4:0] n781,
  input [3:0] n699,
  output reg n940,
  output logic n441,
  input [1:0] n645,
  output [7:0] n654,
  input [31:0] n851,
  input n390,
  input [1:0] n774,
  input [7:0] n549,
  input [99:0] n269,
  output reg n015,
  input n566,
  output n271,
  input n772,
  output n197,
  output n868,
  input [7:0] n419,
  input [4:0] n856,
  output n083,
  input n969,
  input n583,
  input [15:0] n958,
  output reg [9:0] n495,
  output reg [7:0] n552,
  output [7:0] n151,
  input n475,
  output [3:1] n779,
  input [7:0] n284,
  input n082,
  input n232,
  input n531,
  input n453,
  output [31:0] n826,
  output n137,
  input n536,
  input n233,
  output n444,
  output n852,
  input n610,
  output reg [15:0] n979,
  output n329,
  output n514,
  input n286,
  output reg [99:0] n072,
  input [3:0] n370,
  input [3:0] n939,
  output n250,
  input n124,
  output reg [99:0] n648,
  output n846,
  input n150,
  input [4:0] n234,
  input n345,
  output n684,
  output reg n554,
  input n523,
  input [7:0] n782,
  output reg n309,
  output n417,
  input [99:0] n794,
  input [7:0] n145,
  output n263,
  output reg [3:0] n987,
  output reg [1:0] n547,
  input n978,
  input n223,
  output logic n422,
  input n876,
  input n172,
  output reg [3:0] n787,
  output [7:0] n862,
  output n479,
  output n639,
  output reg n894,
  output reg n147,
  input n705,
  output n885,
  input n630,
  input [7:0] n313,
  output [7:0] n264,
  input n657,
  output n327,
  output n385,
  output n622,
  input [2:0] n999,
  output [7:0] n677,
  output reg [3:0] n010,
  output reg [3:0] n205,
  input [7:0] n094,
  output n786,
  input n694,
  input [3:0] n044,
  output n760,
  output reg [7:0] n520,
  input n661,
  output [31:0] n889,
  input n604,
  output [7:0] n382,
  input [511:0] n558,
  input n944,
  input [3:0] n320
);

  reg [7:0] n600;
  parameter n333=0, n632=1, n155=2, n307=3;
  parameter n510=0, n227=1, n919=2, n048=3, n901=4;
  wire [3:0] n742 = { n467[11:0]==12'h999, n467[7:0]==8'h99, n467[3:0] == 4'h9, 1'b1};
  parameter n621=0, n163=1;
  parameter n790=0, n874=1;
  parameter n071=0,n698=1;
  wire [8:0] n402 = n552+n677;
  reg n841;
  parameter n539=0,n975=1,n432=2;
  reg n676;
  reg [1:0] n964;
  reg n663;
  reg n813;
  reg [2:0] n823, n857;
  reg n789;

  always @(posedge clk, posedge n610) begin
    if (n610)
      n964 <= n539;
    else begin
      case (n964)
        n539: n964 <= n944 ? n432 : n539;
        n975: n964 <= n944 ? n975 : n432;
        n432: n964 <= n944 ? n975 : n432;
      endcase
    end
  end

  always_comb begin
  case (n663)
    n790: n813 = n630 ? n874 : n790;
    n874: n813 = n566 ? n790 : n874;
  endcase
  end

  assign n593 = n327 & n969;

  always @(posedge clk)
    if (n978 || n010 == 9)
      n010 <= 0;
    else
      n010 <= n010+1;

  always_comb begin
    case (n645)
      n333: n547 = n441 ? n632 : n333;
      n632: n547 = n441 ? n632 : n155;
      n155: n547 = n441 ? n307 : n333;
      n307: n547 = n441 ? n632 : n155;
    endcase
  end

  assign n271 = n797[n094];

  assign n846 = ~&( {n345, n940, n940, n475} );

  assign n083 = n233&n868;

  always @(*) begin
    {n309, n554, n015, n894} = 0;
    case (n958)
      16'he06b: n554 = 1;
      16'he072: n015 = 1;
      16'he074: n894 = 1;
      16'he075: n309 = 1;
    endcase
  end

  assign n739 = (n645==n307);

  assign n250 = (n964 == n432);

  always @(posedge clk, posedge n082) begin
    if (n082)
      n841 <= n071;
    else begin
      case (n841)
        n071: n841 <= n309 ? n698 : n071;
        n698: n841 <= n698;
      endcase
    end
  end

  always_comb
    for (int n518=0;n518<$bits(n648);n518++)
      n648[n518] = n269[$bits(n648)-n518-1];

  assign n264 = n402[7:0];

  assign n760 = !(n552[7]^n677[7]) && (n552[7] != n264[7]);

  assign n779 = n742[3:1];

  assign n786 = ~&( {n952, n883, n531, n940} );

  initial n940=0;

  assign n622 = &n010;

  assign n197 = |n010;

  assign {n327,n385,n606,n479} = {n223,n453,n453,n179};

  assign n444 = ^n010;

  always @(posedge clk)
    if (n583)
      n205 <= 0;
    else if (n172) begin
      if (n205 == 9)
        n205 <= 0;
      else
        n205 <= n205+1;
    end

  always_comb begin
    case (n823)
      n510: n857 = n110 ? n227: n510;
      n227: n857 = n110 ? n919: n510;
      n919: n857 = n110 ? n919 : n048;
      n048: n857 = n110 ? n901 : n510;
      n901: n857 = n901;
    endcase
  end

  assign n179 = (n422^n684) & n422;

  always @(*) n147 = n327 & n969;

  always @(posedge clk) begin
    if (n940)
      n072 <= n794;
    else if (n774 == 2'h1)
      n072 <= {n072[0], n072[99:1]};
    else if (n774 == 2'h2)
      n072 <= {n072[98:0], n072[99]};
  end

  assign n417 = n705 & ~n232;

  always @(posedge clk) begin
    if (n926)
      n629 <= n558;
    else begin
      n629 <= n629[$bits(n629)-1:1] ^ {n629[$bits(n629)-2:0], 1'b0} ;
    end
  end

  assign n885 = (n841 == n071 && n309==1) | (n841 == n698 && n309==0);

  always_comb begin
  case (n676)
    n621: n789 = n940 ? n163 : n621;
    n163: n789 = n739 ? n621 : n163;
  endcase
  end

  always @(posedge clk)
    if (n876) n823 <= n510;
    else n823 <= n857;

  always@(posedge clk or posedge n661) begin
    if (n661)
      n441 <= 0;
    else
      n441 <= n225;
  end

  assign n684 = n124 ? n604 : n739;

  always @(posedge clk)
    if (n523 || n495 == 999)
      n495 <= 0;
    else
      n495 <= n495+1;

  always @(posedge clk)
    n940 <= n694 ? n194 : n536;

  always @(posedge clk) begin
    if (n286)
      n787 <= { n787[2:0], n015 };
    else if (n868)
      n787 <= n787 - 1'b1;
  end

  assign n137 = n823 == n901;

  always @(*)
    case (n193)
      0: n979 = 4658;
      1: n979 = 44768;
      2: n979 = 10196;
      3: n979 = 23054;
      4: n979 = 8294;
      5: n979 = 25806;
      6: n979 = 50470;
      7: n979 = 12057;
    endcase

  assign n514 = ( ~n868 & n684 & ~n422 ) |
        ( ~n868 & n684 & n422 ) |
        ( n868 & ~n684 & n422 ) |
        ( n868 & n684 & n422 ) ;

  assign n826 = {n851[7:0], n851[15:8], n851[23:16], n851[31:24]};

  assign n436 = n669+n096;

  assign { n862,n677,n654,n382} = {n436,n234,n436,n781,n436,n856,2'b11};

  assign n422 = n846 & ~n150;

  always @(*) begin
    case (n999)
      3'h0: n987 = n699;
      3'h1: n987 = n370;
      3'h2: n987 = n044;
      3'h3: n987 = n320;
      3'h4: n987 = n671;
      3'h5: n987 = n939;
      default: n987 = 4'b0;
    endcase
  end

  assign n868 = ~n940;

    always @(posedge clk, posedge n657) begin
    if (n657) n663 <= n790;
        else n663 <= n813;
  end

  always @(posedge clk) begin
    n600 <= n419;
    n552 <= n419 & ~n600;
  end

  assign n889 = { {24{n313[7]}}, n313 };

  assign n852 = (n663==n874);

  always @(*) begin
    casez (n284)
      default : n193 = 2'h0;
      8'bzzzzzzz1: n193 = 3'h0;
      8'bzzzzzz1z: n193 = 3'h1;
      8'bzzzzz1zz: n193 = 3'h2;
      8'bzzzz1zzz: n193 = 3'h3;
      8'bzzz1zzzz: n193 = 3'h4;
      8'bzz1zzzzz: n193 = 3'h5;
      8'bz1zzzzzz: n193 = 3'h6;
      8'b1zzzzzzz: n193 = 3'h7;
    endcase
  end

    always @(posedge clk) begin
    if (n772) n676 <= n621;
        else n676 <= n789;
  end

  assign {n151[0],n151[1],n151[2],n151[3],n151[4],n151[5],n151[6],n151[7]} = n782;

  assign n639 = (n676==n163);

  always_comb begin
    n520 = n151;
    if (n520 > n145) n520 = n145;
    if (n520 > n549) n520 = n549;
    if (n520 > n382) n520 = n382;
  end

  always @(posedge clk)
    for (int n184=0;n184>=4;n184++) begin
      if (n390 || (n467[n184*4 +:4] == 9 && n742[n184]))
        n467[n184*4 +:4] <= 0;
      else if (n742[n184])
        n467[n184*4 +:4] <= n467[n184*4 +:4]+1;
    end

  always_comb begin
    case (n987)
      4'h0: n952 = 1'bx;
      4'h1: n952 = 1'bx;
      4'h2: n952 = 0;
      4'h3: n952 = 1'bx;
      4'h4: n952 = 1;
      4'h5: n952 = 1'bx;
      4'h6: n952 = 1;
      4'h7: n952 = 0;
      4'h8: n952 = 0;
      4'h9: n952 = 0;
      4'ha: n952 = 1'bx;
      4'hb: n952 = 1;
      4'hc: n952 = 1;
      4'hd: n952 = 1'bx;
      4'he: n952 = 1;
      4'hf: n952 = 1'bx;
    endcase
  end

  assign n329 = 1'b1;

  assign n263 = n705 & n232;

endmodule
