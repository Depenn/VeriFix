module TopModule (
  input clk,
  input n090,
  output n110,
  input n037,
  input n326,
  output [3:0] n890,
  input n211,
  input n713,
  output n624,
  output logic [1:0] n246,
  input [1:0] n104,
  input n839,
  output n480,
  output reg n544,
  output reg [7:0] n892,
  input n354,
  input n803,
  output logic n663,
  output n038,
  input [3:0] n204,
  output reg n770,
  input n675,
  input [99:0] n160,
  output n919,
  output reg [7:0] n621,
  output n410,
  output reg n955,
  input [3:0] n969,
  output [3:0] n282,
  output reg [15:0] n432,
  output reg [63:0] n629,
  output [3:0] n996,
  output n599,
  input n620,
  output n558,
  output n557,
  input [63:0] n677,
  input [99:0] n710,
  output [3:0] n161,
  output n293,
  input n107,
  input [9:0] n212,
  input [1023:0] n915,
  output n717,
  output reg n727,
  input n091,
  output logic n687,
  output n428,
  input [7:0] n809,
  input n798,
  output reg [99:0] n494,
  output n033,
  output reg n673,
  input n834,
  input n075,
  input n985,
  input n120,
  output reg n614,
  input n284,
  input n671,
  output n836,
  output [3:0] n788,
  input n903,
  input n830,
  input [1:0] n442,
  input [7:0] n291,
  input n305,
  input n168,
  input [7:0] n541,
  input n631,
  input n219,
  output n348,
  output n580,
  input n466,
  output reg [3:0] n159,
  input n320,
  input [511:0] n244,
  output n612,
  output n155,
  output reg [15:0] n780,
  input [3:0] n337,
  input [3:0] n146,
  input n928,
  output n984,
  output n935,
  input [2:0] n685,
  input n805,
  input [3:0] n322,
  input [3:0] n763,
  output [3:1] n179,
  input n775,
  output reg [3:0] n608,
  input n190,
  input n758,
  output n408,
  input n133,
  output reg [511:0] n637,
  output n356,
  input n025,
  input n088,
  input n616,
  input n313
);

  parameter n711=0,n164=1,n226=2;
  parameter n153=0, n338=1;
  parameter n441=0, n799=1, n692=2, n128=3;
  reg n914;
  parameter n079=0, n376=1;
  parameter n383=0, n966=1;
  reg [1:0] n514;
  reg n188;
  logic [9:0] n274;
  parameter n304=0, n496=1;
  reg [7:0] n784;
  wire [3:0] n189 = { n432[11:0]==12'h999, n432[7:0]==8'h99, n432[3:0] == 4'h9, 1'b1};
  reg n566;
  reg n806;
  reg n712;
  parameter n421=0, n886=1, n098=2, n108=3, n303=4;
  reg n641;
  reg n512;
  reg [1:0] n501;
  reg n561;
  reg [1:0] n444;
  reg [2:0] n861, n779;

  always @(*)
    case (n179)
      0: n780 = 4658;
      1: n780 = 44768;
      2: n780 = 10196;
      3: n780 = 23054;
      4: n780 = 8294;
      5: n780 = 25806;
      6: n780 = 50470;
      7: n780 = 12057;
    endcase

  assign n179 = n189[3:1];

  assign n033 = n133 ^ n830;

  always @(*) begin
    case({n293,n219,n354,n284})
      4'h0: n770 = 0;
      4'h1: n770 = 0;
      4'h3: n770 = 1;
      4'h2: n770 = 1;
      4'h4: n770 = 1'bx;
      4'h5: n770 = 0;
      4'h7: n770 = 0;
      4'h6: n770 = 0;
      4'hc: n770 = 1;
      4'hd: n770 = 1'bx;
      4'hf: n770 = 1;
      4'he: n770 = 1;
      4'h8: n770 = 1;
      4'h9: n770 = 1'bx;
      4'hb: n770 = 1;
      4'ha: n770 = 1;
    endcase
  end

  always @(posedge clk)
    if (n798)
      n159 <= 0;
    else
      n159 <= n159+1;

  always @(posedge clk, posedge n091) begin
    if (n091)
      n246 <= 1;
    else if (n428) begin
      if(n246 < 3 && n293)
        n246 <= n246 + 1;
      else if(n246 > 0 && !n293)
        n246 <= n246 - 1;
    end
  end

  assign n836 = &n710;

  always_comb begin
    case (n188)
      n383: n566 = n120 ? n966 : n383;
      n966: n566 = n305 ? n383: n966;
    endcase
  end

  always @(posedge clk) begin
    n784 <= n809;
    n621 <= n809 ^ n784;
  end

  always @(posedge clk, posedge n075) begin
    if (n075)
      n444 <= n711;
    else begin
      case (n444)
        n711: n444 <= n985 ? n226 : n711;
        n164: n444 <= n985 ? n164 : n226;
        n226: n444 <= n985 ? n164 : n226;
      endcase
    end
  end

  assign n557 = n320;

  always @(posedge clk) begin
    if (n805) n861 <= n421;
    else n861 <= n779;
  end

  assign n890[2:0] = n969[2:0] & n969[3:1];

  always @(posedge clk)
    if(n480) n274 <= n212;
    else if(n274 != 0) n274 <= n274 - 1;

  always @(posedge clk)
    n544 <= ~n090;

  always_comb begin
    case (n514)
      n441: n501 = n544 ? n799 : n441;
      n799: n501 = n544 ? n799 : n692;
      n692: n501 = n544 ? n128 : n441;
      n128: n501 = n544 ? n799 : n692;
    endcase
  end

  always @(posedge clk) begin
    if (n803)
      n629 <= n677;
    else if (n168) case (n104)
      2'b00: n629 <= {n629[62:0], 1'b0};
      2'b01: n629 <= {n629[55:0], 8'b0};
      2'b10: n629 <= {n629[63], n629[63:1]};
      2'b11: n629 <= {{8{n629[63]}}, n629[63:8]};
      default: n629 <= 64'hx;
    endcase
  end

  always_comb begin
  case (n712)
    n304: n641 = n903 ? n304 : n496;
    n496: n641 = n903 ? n496 : n304;
  endcase
  end

  assign n996[3:1]  = n969[2:0] | n969[3:1];

  always_comb begin
  case (n914)
    n153: n512 = n717 ? n153 : n338;
    n338: n512 = n717 ? n338 : n153;
  endcase
  end

    always @(posedge clk, posedge n190) begin
    if (n190) n712 <= n496;
        else n712 <= n641;
  end

  assign n788[0] = n110 | n038;

  assign n788[1] = 0;

    always @(posedge clk) begin
    if (n211) n914 <= n338;
        else n914 <= n512;
  end

  always @(posedge clk, posedge n631)
    if (!(n631))
      n892 <= 0;
    else
      n892 <= n291;

  always @(posedge clk, posedge n713) begin
    if (n713) n188 <= n383;
      else n188 <= n566;
  end

  assign n161 = {n915[n541*4+3], n915[n541*4+2], n915[n541*4+1], n915[n541*4+0]};

  assign n663 = ~(n356 | n671);

  always @(posedge clk) begin
    if (n466) n514 <= n441;
      else n514 <= n501;
  end

  assign n428 = (n188==n383);

  always @(posedge clk)
    for (int n596=0;n596<4;n596++) begin
      if (n025 || (n432[n596*4 +:4] == 9 && n189[n596]))
        n432[n596*4 +:4] <= 0;
      else if (n189[n596])
        n432[n596*4 +:4] <= n432[n596*4 +:4]+1;
    end

  assign n935 = n107;

  assign n282 = n969^{n969[0], n969[3:1]};

  always_comb begin
  case (n806)
    n079: n561 = n620 ? n376 : n079;
    n376: n561 = n410 ? n079 : n376;
  endcase
  end

  always @(posedge clk) begin
    if (n428)
      n494 <= n160;
    else if (n442 == 2'h1)
      n494 <= {n494[0], n494[99:1]};
    else if (n442 == 2'h2)
      n494 <= {n494[98:0], n494[99]};
  end

    always @(posedge clk) begin
    if (n758) n806 <= n079;
        else n806 <= n561;
  end

  always @(*) n614 = n133 ^ n830;

  always_comb begin
    case (n861)
      n421: n779 = n037 ? n886 : n421;
      n886: n779 = n037 ? n303 : n886;
      n098: n779 = n037 ? n886 : n098;
      n108: n779 = n037 ? n098 : n886;
      n303: n779 = n037 ? n303 : n108;
      default: n779 = 'x;
    endcase
  end

  assign n038 = (n914==n338);

  always @(posedge clk)
    n955 <= n687&~n955 | ~n410&n955;

  assign n788[2] = ~n038;

  assign n984 = ^n621;

  assign n890[3] = 1'bx;

  assign n624 = |n710;

  assign n580 = ~(n834^n673);

  assign n996[0]  = 1'bx;

  assign {n717, n356} = n544+n675;

  always @(posedge clk) begin
    if (n775)
      n637 <= n244;
    else begin
      n637 <=
      ~((n637[$bits(n637)-1:1] & n637[$bits(n637)-1:0] & {n637[$bits(n637)-2:0], 1'b0}) |
      (~n637[$bits(n637)-1:1] & ~n637[$bits(n637)-1:0] & ~{n637[$bits(n637)-2:0], 1'b0}) |
      (n637[$bits(n637)-1:1] & ~n637[$bits(n637)-1:0] & ~{n637[$bits(n637)-2:0], 1'b0}) )
      ;
    end
  end

  assign n599 = n274 == 0;

  assign n155 = ^n710;

  assign n408 = &{n326, n839, n616} | &{n984, n717, n480};

  assign n673 = (n861 == n108) || (n861 == n303);

  assign n348 = &{n544, n663} | &{n836, n313};

  assign n558 = (n806==n376);

  assign n410 = (n514==n128);

  assign n110 = (n444 == n226);

  assign n612 = (n712==n496);

  always @(*) begin
    case (n685)
      3'h0: n608 = n146;
      3'h1: n608 = n204;
      3'h2: n608 = n788;
      3'h3: n608 = n763;
      3'h4: n608 = n161;
      3'h5: n608 = n322;
      default: n608 = 4'b0;
    endcase
  end

  assign n480 = n544 | n038;

  assign n293 = (n188==n966);

  assign n788[3] = n110&n038;

  always_comb begin
    case (n337)
      4'h0: n687 = 1'bx;
      4'h1: n687 = 1'bx;
      4'h2: n687 = 0;
      4'h3: n687 = 1'bx;
      4'h4: n687 = 1;
      4'h5: n687 = 1'bx;
      4'h6: n687 = 1;
      4'h7: n687 = 0;
      4'h8: n687 = 0;
      4'h9: n687 = 0;
      4'ha: n687 = 1'bx;
      4'hb: n687 = 1;
      4'hc: n687 = 1;
      4'hd: n687 = 1'bx;
      4'he: n687 = 1;
      4'hf: n687 = 1'bx;
    endcase
  end

  always @(posedge clk) n727 <= n133 ^ n830;

  assign n919 = (n088 | n408 | n612);

endmodule
