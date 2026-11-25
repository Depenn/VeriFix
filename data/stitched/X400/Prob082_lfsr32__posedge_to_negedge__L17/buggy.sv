module TopModule (
  input clk,
  output logic [1:0] n969,
  output n376,
  output logic n818,
  input n195,
  input n638,
  input n232,
  output n240,
  output reg n473,
  input [2:0] n482,
  output reg n350,
  input n828,
  output logic n407,
  input n143,
  input n480,
  output reg [3:0] n859,
  input n569,
  output reg [31:0] n351,
  output n824,
  output reg [9:0] n910,
  input n821,
  output [4:0] n570,
  output n279,
  output [5:0] n478,
  input n059,
  output n342,
  input n825,
  input [7:0] n661,
  output reg n689,
  input n008,
  input n449,
  input n660,
  output n419,
  input n649,
  output reg [2:0] n382,
  output [31:0] n558,
  input n836,
  input n830,
  input n367,
  input n079,
  output n034,
  input n578,
  output n713,
  output reg [3:0] n891,
  output reg [3:0] n679,
  output n609,
  input [2:0] n520,
  output n606,
  output n228,
  output n433,
  input n792,
  input n677,
  output n652,
  input n753,
  input n534,
  output n465,
  input n387,
  output n461,
  input n915,
  output n933,
  input n612,
  output n748,
  output reg [4:0] n773,
  output reg n047,
  input n283,
  input n591,
  output n595,
  input n795,
  input [3:0] n403,
  input n874,
  output n774,
  output reg [3:0] n295,
  output logic [31:0] n764,
  output reg n607,
  output reg n657,
  output reg n757,
  input n103,
  input n667,
  output n265,
  output reg [2:0] n019,
  output n872,
  output n389,
  input n434,
  input n700,
  output n565,
  output [2:0] n925,
  input n665,
  input n780,
  output n684,
  output n460,
  input n323,
  input n963,
  output reg n514,
  output n204,
  output n358,
  output n515,
  input n747,
  output n675,
  output reg [7:0] n742,
  output n131,
  output n165,
  input n876,
  output n945,
  input [5:0] n782,
  input n590,
  output n254,
  input n943,
  input n118,
  input n022,
  output n605,
  output n777,
  input [7:0] n161,
  input n901,
  input n919,
  input [7:0] n486,
  input n129
);

  parameter n734=0, n492=1, n626=2, n060=3, n693=4;
  reg [3:0] n556;
  parameter n711=0,n889=1;
  parameter n237=0, n162=1;
  reg [2:0] n319 = 0;
  parameter n090=0, n098=1, n475=2, n262=3;
  logic [31:0] n787;
  reg n589;
  reg n738;
  parameter n903=0, n125=1, n290=2, n867=3;
  reg [2:0] n594, n394;
  reg [1:0] n101;
  reg [1:0] n973;
  logic [4:0] n155;
  reg n328;

  assign n228 = n342 ^ n595;

  assign {n279, n419} = n232+n649;

  assign n131 = ~&( {n605, n254, n254, n605} );

  assign n407 = n915 & ~n034;

  assign n358 = n534&n283;

  always @(posedge clk)
    if (n059 || n910 == 999)
      n910 <= 0;
    else
      n910 <= n910+1;

  assign n515 = ~(n034 | n747);

  always_comb begin
    case (n594)
      n734: n394 = n492;
      n492: n394 = n626;
      n626: n394 = n060;
      n060: n394 = n693;
      n693: n394 = n693;
    endcase
  end

  always @(posedge clk) begin
    if (~n836)
      n556 <= '0;
    else
      n556 <= {n556[2:0], n143};
  end

  always @(posedge clk)
    if (n129)
      n679 <= 0;
    else
      n679 <= n679+1;

  always@(n351) begin
    n787 = n351[31:1];
    n787[31] = n351[0];
    n787[21] ^= n351[0];
    n787[1] ^= n351[0];
    n787[0] ^= n351[0];
  end

  always @(*) n757 = n342 ^ n595;

  always@(posedge clk, posedge n665)
    if (n665) begin
      n764 = 0;
        end  else begin
      if (n901)
        n764 <= {n351, n945};
      else if (n265)
        n764 <= {n764, n449};
    end

  assign n240 = &n295;

  always @(n773) begin
    n155 = n773[4:1];
    n155[4] = n773[0];
    n155[2] ^= n773[0];
  end

  always_comb begin
  case (n101)
    n903: n973 = n079 ? n125 : n903;
    n125: n973 = n079 ? n125 : n290;
    n290: n973 = n079 ? n867 : n903;
    n867: n973 = n079 ? n125 : n290;
  endcase
  end

  assign n818 = (~(n590 ^ n609)) ^ n165;

  always @(posedge clk)
    n350 <= ~n376;

  assign n684 = n782[0]&n933;

  assign n570 = n679+n403;

  assign n925 = n482 | n520;

  always @(posedge clk, posedge n591) begin
    if (n591)
      n589 <= n711;
    else begin
      case (n589)
        n711: n589 <= n195 ? n889 : n711;
        n889: n589 <= n889;
      endcase
    end
  end

  assign n891[n090] = (n679[n090] | n679[n475]) & ~n943;

  always @(posedge clk, posedge n434) begin
    if (n434)
      n969 <= 1;
    else if (n828) begin
      if(n969 < 3 && n595)
        n969 <= n969 + 1;
      else if(n969 > 0 && !n595)
        n969 <= n969 - 1;
    end
  end

  assign n265 = ~&( {n254, n254, n254, n605} );

  always @(posedge clk)
    if (n677) n594 <= n734;
    else n594 <= n394;

  always @(posedge clk) begin
    if (n919)
      n773 <= 5'h1;
    else
      n773 <= n155;
  end

  assign n342 = n482 || n520;

  always @(posedge clk)
    if (n367 || n859 == 10)
      n859 <= 1;
    else
      n859 <= n859+1;

  initial n657=0;

  assign n558 = { {24{n486[7]}}, n486 };

  assign {n204,n389,n433,n460} = {n876,n700,n700,n825};

  assign n891[n098] = (n679[n090] | n679[n098] | n679[n262]) & n943;

  always @(posedge clk) begin
    n319 <= { n319[2] ^ n963, ~n319[1] & n963, ~n319[0] | n963 };
  end

  initial
    n689 = 1'hx;

  always @(posedge clk) n514 <= n342 ^ n595;

  assign n254 = n780;

  always @(posedge clk)
    n689 <= n279;

  assign n034 = (n565|n265) & (n774|n824);

  always @(posedge clk)
    if (n118 || n295 == 9)
      n295 <= 0;
    else
      n295 <= n295+1;

  assign n945 = ~|n319;

  assign n652 = n534|n283;

  assign n891[n475] = (n679[n098] | n679[n262]) & ~n943;

  assign n774 = n534^n283;

  assign n461 = n595 & ~n323;

  always @(negedge clk)
    if (n795)
      n742 <= 8'h34;
    else
      n742 <= n161;

  always @(negedge clk) begin
    if (n387)
      n351 <= 32'h1;
    else
      n351 <= n787;
  end

  assign n478 = {~n520,~n482};

  always_comb begin
  case (n738)
    n237: n328 = n228 ? n162 : n237;
    n162: n328 = n638 ? n237 : n162;
  endcase
  end

  assign n748 = |n295;

  always @(posedge clk)
    if (n874)
      n382 <= 4;
    else if (n382 == 6)
      n382 <= 0;
    else
      n382 <= n382 + 1'b1;

  always @(posedge clk, posedge n569) begin
    if (n569) n101 <= n903;
      else n101 <= n973;
  end

  always @(*) begin
    case({n753,n667,n830,n279})
      4'h0: n607 = 0;
      4'h1: n607 = 1;
      4'h3: n607 = 0;
      4'h2: n607 = 1;
      4'h4: n607 = 1;
      4'h5: n607 = 0;
      4'h7: n607 = 1;
      4'h6: n607 = 0;
      4'hc: n607 = 0;
      4'hd: n607 = 1;
      4'hf: n607 = 0;
      4'he: n607 = 1;
      4'h8: n607 = 1;
      4'h9: n607 = 0;
      4'hb: n607 = 1;
      4'ha: n607 = 0;
    endcase
  end

  assign n777 = ^n295;

  assign n872 = (n782[1]|n782[2]|n782[4]|n782[5]) & ~n933;

  always @(*) begin
    casez (n661)
      default : n019 = 2'h0;
      8'bzzzzzzz1: n019 = 3'h0;
      8'bzzzzzz1z: n019 = 3'h1;
      8'bzzzzz1zz: n019 = 3'h2;
      8'bzzzz1zzz: n019 = 3'h3;
      8'bzzz1zzzz: n019 = 3'h4;
      8'bzz1zzzzz: n019 = 3'h5;
      8'bz1zzzzzz: n019 = 3'h6;
      8'b1zzzzzzz: n019 = 3'h7;
    endcase
  end

  assign n565 = (n589 == n711 && n195==1) | (n589 == n889 && n195==0);

  assign n891[n262] = n679[n475] & n943;

  assign n713 = ~(n534&n283);

  assign n609 = n821;

  always @(posedge clk)
    if (n605)
      n047 <= n279;
    else if (n103)
      n047 <= n480;

  assign n675 = n556[3];

  assign n376 = n595 & n323;

  assign n165 = ~(n534|n283);

  assign n606 = (n679[n262]);

  assign n824 = (n101==n867);

  assign n933 = n534^~n283;

  assign n605 = (n594 == n734 || n594 == n492 || n594 == n626 || n594 == n060);

    always @(posedge clk) begin
    if (n660) n738 <= n237;
        else n738 <= n328;
  end

  assign n595 = n534 & ~n283;

  always @(*) begin
    case({n792,n605,n578,n612})
      4'h0: n473 = 0;
      4'h1: n473 = 0;
      4'h3: n473 = 1;
      4'h2: n473 = 1;
      4'h4: n473 = 1'bx;
      4'h5: n473 = 0;
      4'h7: n473 = 0;
      4'h6: n473 = 0;
      4'hc: n473 = 1;
      4'hd: n473 = 1'bx;
      4'hf: n473 = 1;
      4'he: n473 = 1;
      4'h8: n473 = 1;
      4'h9: n473 = 1'bx;
      4'hb: n473 = 1;
      4'ha: n473 = 1;
    endcase
  end

  always @(posedge clk)
    n657 <= n022 ? n034 : n008;

  assign n465 = (n738==n162);

endmodule
