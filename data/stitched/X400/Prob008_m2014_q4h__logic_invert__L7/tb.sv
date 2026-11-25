`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n536;
  reg n332;
  reg n451;
  reg n566;
  reg [9:0] n271;
  reg n268;
  reg n107;
  reg [4:0] n650;
  reg n834;
  reg [254:0] n953;
  reg [4:0] n419;
  reg n739;
  reg n213;
  reg [4:0] n718;
  reg [4:0] n512;
  reg [4:0] n688;
  reg n874;
  reg [15:0] n583;
  reg n292;
  reg [31:0] n285;
  reg n205;
  reg n333;
  reg n522;
  reg n365;
  reg [3:0] n276;
  reg n238;
  reg n290;
  reg n415;
  reg [5:0] n685;
  reg [3:0] n447;
  reg n759;
  reg [4:0] n468;
  reg n961;
  reg n956;
  reg [1:0] n022;
  reg n527;
  reg n828;
  reg n877;
  reg n393;
  reg n313;
  reg n940;
  reg n223;
  reg n569;
  reg [63:0] n699;
  reg n480;
  reg n754;
  reg n787;
  reg n274;
  reg n628;
  reg n201;
  reg [3:0] n381;
  reg [2:0] n939;
  reg n723;
  reg n471;
  wire n799_ref;
  wire n799_dut;
  wire [3:0] n737_ref;
  wire [3:0] n737_dut;
  wire n548_ref;
  wire n548_dut;
  wire [3:0] n963_ref;
  wire [3:0] n963_dut;
  wire n281_ref;
  wire n281_dut;
  wire [3:0] n531_ref;
  wire [3:0] n531_dut;
  wire [7:0] n206_ref;
  wire [7:0] n206_dut;
  wire n286_ref;
  wire n286_dut;
  wire n407_ref;
  wire n407_dut;
  wire [2:0] n598_ref;
  wire [2:0] n598_dut;
  wire n230_ref;
  wire n230_dut;
  wire n427_ref;
  wire n427_dut;
  wire n716_ref;
  wire n716_dut;
  wire n871_ref;
  wire n871_dut;
  wire n928_ref;
  wire n928_dut;
  wire [7:0] n175_ref;
  wire [7:0] n175_dut;
  wire [3:0] n482_ref;
  wire [3:0] n482_dut;
  wire [1:0] n501_ref;
  wire [1:0] n501_dut;
  wire [3:0] n691_ref;
  wire [3:0] n691_dut;
  wire n595_ref;
  wire n595_dut;
  wire [7:0] n694_ref;
  wire [7:0] n694_dut;
  wire [4:0] n890_ref;
  wire [4:0] n890_dut;
  wire n833_ref;
  wire n833_dut;
  wire n113_ref;
  wire n113_dut;
  wire [9:0] n555_ref;
  wire [9:0] n555_dut;
  wire [7:0] n586_ref;
  wire [7:0] n586_dut;
  wire n798_ref;
  wire n798_dut;
  wire n007_ref;
  wire n007_dut;
  wire [15:0] n151_ref;
  wire [15:0] n151_dut;
  wire n288_ref;
  wire n288_dut;
  wire n058_ref;
  wire n058_dut;
  wire n843_ref;
  wire n843_dut;
  wire n731_ref;
  wire n731_dut;
  wire [2:0] n320_ref;
  wire [2:0] n320_dut;
  wire [7:0] n111_ref;
  wire [7:0] n111_dut;
  wire n899_ref;
  wire n899_dut;
  wire n711_ref;
  wire n711_dut;
  wire n612_ref;
  wire n612_dut;
  wire [3:0] n606_ref;
  wire [3:0] n606_dut;
  wire n627_ref;
  wire n627_dut;
  wire n344_ref;
  wire n344_dut;
  wire [3:0] n412_ref;
  wire [3:0] n412_dut;
  wire [7:0] n790_ref;
  wire [7:0] n790_dut;
  wire [24:0] n408_ref;
  wire [24:0] n408_dut;
  wire n153_ref;
  wire n153_dut;
  wire [63:0] n434_ref;
  wire [63:0] n434_dut;
  wire n695_ref;
  wire n695_dut;
  wire n154_ref;
  wire n154_dut;
  wire n910_ref;
  wire n910_dut;
  wire n096_ref;
  wire n096_dut;
  wire n537_ref;
  wire n537_dut;
  wire n653_ref;
  wire n653_dut;
  wire n051_ref;
  wire n051_dut;
  wire n544_ref;
  wire n544_dut;
  wire [31:0] n302_ref;
  wire [31:0] n302_dut;
  wire n258_ref;
  wire n258_dut;
  wire n523_ref;
  wire n523_dut;

  RefModule good1 (.clk(clk), .n536(n536), .n332(n332), .n451(n451), .n566(n566), .n271(n271), .n268(n268), .n107(n107), .n650(n650), .n834(n834), .n953(n953), .n419(n419), .n739(n739), .n213(n213), .n718(n718), .n512(n512), .n688(n688), .n874(n874), .n583(n583), .n292(n292), .n285(n285), .n205(n205), .n333(n333), .n522(n522), .n365(n365), .n276(n276), .n238(n238), .n290(n290), .n415(n415), .n685(n685), .n447(n447), .n759(n759), .n468(n468), .n961(n961), .n956(n956), .n022(n022), .n527(n527), .n828(n828), .n877(n877), .n393(n393), .n313(n313), .n940(n940), .n223(n223), .n569(n569), .n699(n699), .n480(n480), .n754(n754), .n787(n787), .n274(n274), .n628(n628), .n201(n201), .n381(n381), .n939(n939), .n723(n723), .n471(n471), .n799(n799_ref), .n737(n737_ref), .n548(n548_ref), .n963(n963_ref), .n281(n281_ref), .n531(n531_ref), .n206(n206_ref), .n286(n286_ref), .n407(n407_ref), .n598(n598_ref), .n230(n230_ref), .n427(n427_ref), .n716(n716_ref), .n871(n871_ref), .n928(n928_ref), .n175(n175_ref), .n482(n482_ref), .n501(n501_ref), .n691(n691_ref), .n595(n595_ref), .n694(n694_ref), .n890(n890_ref), .n833(n833_ref), .n113(n113_ref), .n555(n555_ref), .n586(n586_ref), .n798(n798_ref), .n007(n007_ref), .n151(n151_ref), .n288(n288_ref), .n058(n058_ref), .n843(n843_ref), .n731(n731_ref), .n320(n320_ref), .n111(n111_ref), .n899(n899_ref), .n711(n711_ref), .n612(n612_ref), .n606(n606_ref), .n627(n627_ref), .n344(n344_ref), .n412(n412_ref), .n790(n790_ref), .n408(n408_ref), .n153(n153_ref), .n434(n434_ref), .n695(n695_ref), .n154(n154_ref), .n910(n910_ref), .n096(n096_ref), .n537(n537_ref), .n653(n653_ref), .n051(n051_ref), .n544(n544_ref), .n302(n302_ref), .n258(n258_ref), .n523(n523_ref));
  TopModule top_module1 (.clk(clk), .n536(n536), .n332(n332), .n451(n451), .n566(n566), .n271(n271), .n268(n268), .n107(n107), .n650(n650), .n834(n834), .n953(n953), .n419(n419), .n739(n739), .n213(n213), .n718(n718), .n512(n512), .n688(n688), .n874(n874), .n583(n583), .n292(n292), .n285(n285), .n205(n205), .n333(n333), .n522(n522), .n365(n365), .n276(n276), .n238(n238), .n290(n290), .n415(n415), .n685(n685), .n447(n447), .n759(n759), .n468(n468), .n961(n961), .n956(n956), .n022(n022), .n527(n527), .n828(n828), .n877(n877), .n393(n393), .n313(n313), .n940(n940), .n223(n223), .n569(n569), .n699(n699), .n480(n480), .n754(n754), .n787(n787), .n274(n274), .n628(n628), .n201(n201), .n381(n381), .n939(n939), .n723(n723), .n471(n471), .n799(n799_dut), .n737(n737_dut), .n548(n548_dut), .n963(n963_dut), .n281(n281_dut), .n531(n531_dut), .n206(n206_dut), .n286(n286_dut), .n407(n407_dut), .n598(n598_dut), .n230(n230_dut), .n427(n427_dut), .n716(n716_dut), .n871(n871_dut), .n928(n928_dut), .n175(n175_dut), .n482(n482_dut), .n501(n501_dut), .n691(n691_dut), .n595(n595_dut), .n694(n694_dut), .n890(n890_dut), .n833(n833_dut), .n113(n113_dut), .n555(n555_dut), .n586(n586_dut), .n798(n798_dut), .n007(n007_dut), .n151(n151_dut), .n288(n288_dut), .n058(n058_dut), .n843(n843_dut), .n731(n731_dut), .n320(n320_dut), .n111(n111_dut), .n899(n899_dut), .n711(n711_dut), .n612(n612_dut), .n606(n606_dut), .n627(n627_dut), .n344(n344_dut), .n412(n412_dut), .n790(n790_dut), .n408(n408_dut), .n153(n153_dut), .n434(n434_dut), .n695(n695_dut), .n154(n154_dut), .n910(n910_dut), .n096(n096_dut), .n537(n537_dut), .n653(n653_dut), .n051(n051_dut), .n544(n544_dut), .n302(n302_dut), .n258(n258_dut), .n523(n523_dut));

  initial begin
    n536 = 1'b1;
    n332 = $random(sd);
    n451 = $random(sd);
    n566 = $random(sd);
    n271 = $random(sd);
    n268 = $random(sd);
    n107 = $random(sd);
    n650 = $random(sd);
    n834 = $random(sd);
    n953 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n419 = $random(sd);
    n739 = 1'b1;
    n213 = $random(sd);
    n718 = $random(sd);
    n512 = $random(sd);
    n688 = $random(sd);
    n874 = $random(sd);
    n583 = $random(sd);
    n292 = $random(sd);
    n285 = $random(sd);
    n205 = 1'b1;
    n333 = $random(sd);
    n522 = $random(sd);
    n365 = $random(sd);
    n276 = $random(sd);
    n238 = $random(sd);
    n290 = $random(sd);
    n415 = 1'b1;
    n685 = $random(sd);
    n447 = $random(sd);
    n759 = $random(sd);
    n468 = $random(sd);
    n961 = $random(sd);
    n956 = $random(sd);
    n022 = $random(sd);
    n527 = $random(sd);
    n828 = 1'b1;
    n877 = 1'b1;
    n393 = 1'b1;
    n313 = $random(sd);
    n940 = 1'b1;
    n223 = 1'b1;
    n569 = $random(sd);
    n699 = {$random(sd), $random(sd)};
    n480 = 1'b1;
    n754 = $random(sd);
    n787 = 1'b1;
    n274 = $random(sd);
    n628 = $random(sd);
    n201 = $random(sd);
    n381 = $random(sd);
    n939 = $random(sd);
    n723 = $random(sd);
    n471 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n536 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n332 <= $random(sd);
      n451 <= $random(sd);
      n566 <= $random(sd);
      n271 <= $random(sd);
      n268 <= $random(sd);
      n107 <= $random(sd);
      n650 <= $random(sd);
      n834 <= $random(sd);
      n953 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n419 <= $random(sd);
      n739 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n213 <= $random(sd);
      n718 <= $random(sd);
      n512 <= $random(sd);
      n688 <= $random(sd);
      n874 <= $random(sd);
      n583 <= $random(sd);
      n292 <= $random(sd);
      n285 <= $random(sd);
      n205 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n333 <= $random(sd);
      n522 <= $random(sd);
      n365 <= $random(sd);
      n276 <= $random(sd);
      n238 <= $random(sd);
      n290 <= $random(sd);
      n415 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n685 <= $random(sd);
      n447 <= $random(sd);
      n759 <= $random(sd);
      n468 <= $random(sd);
      n961 <= $random(sd);
      n956 <= $random(sd);
      n022 <= $random(sd);
      n527 <= $random(sd);
      n828 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n877 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n393 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n313 <= $random(sd);
      n940 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n223 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n569 <= $random(sd);
      n699 <= {$random(sd), $random(sd)};
      n480 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n754 <= $random(sd);
      n787 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n274 <= $random(sd);
      n628 <= $random(sd);
      n201 <= $random(sd);
      n381 <= $random(sd);
      n939 <= $random(sd);
      n723 <= $random(sd);
      n471 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n799 = 0, et_n799 = 0;
  integer err_n737 = 0, et_n737 = 0;
  integer err_n548 = 0, et_n548 = 0;
  integer err_n963 = 0, et_n963 = 0;
  integer err_n281 = 0, et_n281 = 0;
  integer err_n531 = 0, et_n531 = 0;
  integer err_n206 = 0, et_n206 = 0;
  integer err_n286 = 0, et_n286 = 0;
  integer err_n407 = 0, et_n407 = 0;
  integer err_n598 = 0, et_n598 = 0;
  integer err_n230 = 0, et_n230 = 0;
  integer err_n427 = 0, et_n427 = 0;
  integer err_n716 = 0, et_n716 = 0;
  integer err_n871 = 0, et_n871 = 0;
  integer err_n928 = 0, et_n928 = 0;
  integer err_n175 = 0, et_n175 = 0;
  integer err_n482 = 0, et_n482 = 0;
  integer err_n501 = 0, et_n501 = 0;
  integer err_n691 = 0, et_n691 = 0;
  integer err_n595 = 0, et_n595 = 0;
  integer err_n694 = 0, et_n694 = 0;
  integer err_n890 = 0, et_n890 = 0;
  integer err_n833 = 0, et_n833 = 0;
  integer err_n113 = 0, et_n113 = 0;
  integer err_n555 = 0, et_n555 = 0;
  integer err_n586 = 0, et_n586 = 0;
  integer err_n798 = 0, et_n798 = 0;
  integer err_n007 = 0, et_n007 = 0;
  integer err_n151 = 0, et_n151 = 0;
  integer err_n288 = 0, et_n288 = 0;
  integer err_n058 = 0, et_n058 = 0;
  integer err_n843 = 0, et_n843 = 0;
  integer err_n731 = 0, et_n731 = 0;
  integer err_n320 = 0, et_n320 = 0;
  integer err_n111 = 0, et_n111 = 0;
  integer err_n899 = 0, et_n899 = 0;
  integer err_n711 = 0, et_n711 = 0;
  integer err_n612 = 0, et_n612 = 0;
  integer err_n606 = 0, et_n606 = 0;
  integer err_n627 = 0, et_n627 = 0;
  integer err_n344 = 0, et_n344 = 0;
  integer err_n412 = 0, et_n412 = 0;
  integer err_n790 = 0, et_n790 = 0;
  integer err_n408 = 0, et_n408 = 0;
  integer err_n153 = 0, et_n153 = 0;
  integer err_n434 = 0, et_n434 = 0;
  integer err_n695 = 0, et_n695 = 0;
  integer err_n154 = 0, et_n154 = 0;
  integer err_n910 = 0, et_n910 = 0;
  integer err_n096 = 0, et_n096 = 0;
  integer err_n537 = 0, et_n537 = 0;
  integer err_n653 = 0, et_n653 = 0;
  integer err_n051 = 0, et_n051 = 0;
  integer err_n544 = 0, et_n544 = 0;
  integer err_n302 = 0, et_n302 = 0;
  integer err_n258 = 0, et_n258 = 0;
  integer err_n523 = 0, et_n523 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n799_ref !== (n799_ref ^ n799_dut ^ n799_ref)) begin
      if (err_n799 == 0) et_n799 = $time;
      err_n799 = err_n799 + 1;
      bad = 1;
    end
    if (n737_ref !== (n737_ref ^ n737_dut ^ n737_ref)) begin
      if (err_n737 == 0) et_n737 = $time;
      err_n737 = err_n737 + 1;
      bad = 1;
    end
    if (n548_ref !== (n548_ref ^ n548_dut ^ n548_ref)) begin
      if (err_n548 == 0) et_n548 = $time;
      err_n548 = err_n548 + 1;
      bad = 1;
    end
    if (n963_ref !== (n963_ref ^ n963_dut ^ n963_ref)) begin
      if (err_n963 == 0) et_n963 = $time;
      err_n963 = err_n963 + 1;
      bad = 1;
    end
    if (n281_ref !== (n281_ref ^ n281_dut ^ n281_ref)) begin
      if (err_n281 == 0) et_n281 = $time;
      err_n281 = err_n281 + 1;
      bad = 1;
    end
    if (n531_ref !== (n531_ref ^ n531_dut ^ n531_ref)) begin
      if (err_n531 == 0) et_n531 = $time;
      err_n531 = err_n531 + 1;
      bad = 1;
    end
    if (n206_ref !== (n206_ref ^ n206_dut ^ n206_ref)) begin
      if (err_n206 == 0) et_n206 = $time;
      err_n206 = err_n206 + 1;
      bad = 1;
    end
    if (n286_ref !== (n286_ref ^ n286_dut ^ n286_ref)) begin
      if (err_n286 == 0) et_n286 = $time;
      err_n286 = err_n286 + 1;
      bad = 1;
    end
    if (n407_ref !== (n407_ref ^ n407_dut ^ n407_ref)) begin
      if (err_n407 == 0) et_n407 = $time;
      err_n407 = err_n407 + 1;
      bad = 1;
    end
    if (n598_ref !== (n598_ref ^ n598_dut ^ n598_ref)) begin
      if (err_n598 == 0) et_n598 = $time;
      err_n598 = err_n598 + 1;
      bad = 1;
    end
    if (n230_ref !== (n230_ref ^ n230_dut ^ n230_ref)) begin
      if (err_n230 == 0) et_n230 = $time;
      err_n230 = err_n230 + 1;
      bad = 1;
    end
    if (n427_ref !== (n427_ref ^ n427_dut ^ n427_ref)) begin
      if (err_n427 == 0) et_n427 = $time;
      err_n427 = err_n427 + 1;
      bad = 1;
    end
    if (n716_ref !== (n716_ref ^ n716_dut ^ n716_ref)) begin
      if (err_n716 == 0) et_n716 = $time;
      err_n716 = err_n716 + 1;
      bad = 1;
    end
    if (n871_ref !== (n871_ref ^ n871_dut ^ n871_ref)) begin
      if (err_n871 == 0) et_n871 = $time;
      err_n871 = err_n871 + 1;
      bad = 1;
    end
    if (n928_ref !== (n928_ref ^ n928_dut ^ n928_ref)) begin
      if (err_n928 == 0) et_n928 = $time;
      err_n928 = err_n928 + 1;
      bad = 1;
    end
    if (n175_ref !== (n175_ref ^ n175_dut ^ n175_ref)) begin
      if (err_n175 == 0) et_n175 = $time;
      err_n175 = err_n175 + 1;
      bad = 1;
    end
    if (n482_ref !== (n482_ref ^ n482_dut ^ n482_ref)) begin
      if (err_n482 == 0) et_n482 = $time;
      err_n482 = err_n482 + 1;
      bad = 1;
    end
    if (n501_ref !== (n501_ref ^ n501_dut ^ n501_ref)) begin
      if (err_n501 == 0) et_n501 = $time;
      err_n501 = err_n501 + 1;
      bad = 1;
    end
    if (n691_ref !== (n691_ref ^ n691_dut ^ n691_ref)) begin
      if (err_n691 == 0) et_n691 = $time;
      err_n691 = err_n691 + 1;
      bad = 1;
    end
    if (n595_ref !== (n595_ref ^ n595_dut ^ n595_ref)) begin
      if (err_n595 == 0) et_n595 = $time;
      err_n595 = err_n595 + 1;
      bad = 1;
    end
    if (n694_ref !== (n694_ref ^ n694_dut ^ n694_ref)) begin
      if (err_n694 == 0) et_n694 = $time;
      err_n694 = err_n694 + 1;
      bad = 1;
    end
    if (n890_ref !== (n890_ref ^ n890_dut ^ n890_ref)) begin
      if (err_n890 == 0) et_n890 = $time;
      err_n890 = err_n890 + 1;
      bad = 1;
    end
    if (n833_ref !== (n833_ref ^ n833_dut ^ n833_ref)) begin
      if (err_n833 == 0) et_n833 = $time;
      err_n833 = err_n833 + 1;
      bad = 1;
    end
    if (n113_ref !== (n113_ref ^ n113_dut ^ n113_ref)) begin
      if (err_n113 == 0) et_n113 = $time;
      err_n113 = err_n113 + 1;
      bad = 1;
    end
    if (n555_ref !== (n555_ref ^ n555_dut ^ n555_ref)) begin
      if (err_n555 == 0) et_n555 = $time;
      err_n555 = err_n555 + 1;
      bad = 1;
    end
    if (n586_ref !== (n586_ref ^ n586_dut ^ n586_ref)) begin
      if (err_n586 == 0) et_n586 = $time;
      err_n586 = err_n586 + 1;
      bad = 1;
    end
    if (n798_ref !== (n798_ref ^ n798_dut ^ n798_ref)) begin
      if (err_n798 == 0) et_n798 = $time;
      err_n798 = err_n798 + 1;
      bad = 1;
    end
    if (n007_ref !== (n007_ref ^ n007_dut ^ n007_ref)) begin
      if (err_n007 == 0) et_n007 = $time;
      err_n007 = err_n007 + 1;
      bad = 1;
    end
    if (n151_ref !== (n151_ref ^ n151_dut ^ n151_ref)) begin
      if (err_n151 == 0) et_n151 = $time;
      err_n151 = err_n151 + 1;
      bad = 1;
    end
    if (n288_ref !== (n288_ref ^ n288_dut ^ n288_ref)) begin
      if (err_n288 == 0) et_n288 = $time;
      err_n288 = err_n288 + 1;
      bad = 1;
    end
    if (n058_ref !== (n058_ref ^ n058_dut ^ n058_ref)) begin
      if (err_n058 == 0) et_n058 = $time;
      err_n058 = err_n058 + 1;
      bad = 1;
    end
    if (n843_ref !== (n843_ref ^ n843_dut ^ n843_ref)) begin
      if (err_n843 == 0) et_n843 = $time;
      err_n843 = err_n843 + 1;
      bad = 1;
    end
    if (n731_ref !== (n731_ref ^ n731_dut ^ n731_ref)) begin
      if (err_n731 == 0) et_n731 = $time;
      err_n731 = err_n731 + 1;
      bad = 1;
    end
    if (n320_ref !== (n320_ref ^ n320_dut ^ n320_ref)) begin
      if (err_n320 == 0) et_n320 = $time;
      err_n320 = err_n320 + 1;
      bad = 1;
    end
    if (n111_ref !== (n111_ref ^ n111_dut ^ n111_ref)) begin
      if (err_n111 == 0) et_n111 = $time;
      err_n111 = err_n111 + 1;
      bad = 1;
    end
    if (n899_ref !== (n899_ref ^ n899_dut ^ n899_ref)) begin
      if (err_n899 == 0) et_n899 = $time;
      err_n899 = err_n899 + 1;
      bad = 1;
    end
    if (n711_ref !== (n711_ref ^ n711_dut ^ n711_ref)) begin
      if (err_n711 == 0) et_n711 = $time;
      err_n711 = err_n711 + 1;
      bad = 1;
    end
    if (n612_ref !== (n612_ref ^ n612_dut ^ n612_ref)) begin
      if (err_n612 == 0) et_n612 = $time;
      err_n612 = err_n612 + 1;
      bad = 1;
    end
    if (n606_ref !== (n606_ref ^ n606_dut ^ n606_ref)) begin
      if (err_n606 == 0) et_n606 = $time;
      err_n606 = err_n606 + 1;
      bad = 1;
    end
    if (n627_ref !== (n627_ref ^ n627_dut ^ n627_ref)) begin
      if (err_n627 == 0) et_n627 = $time;
      err_n627 = err_n627 + 1;
      bad = 1;
    end
    if (n344_ref !== (n344_ref ^ n344_dut ^ n344_ref)) begin
      if (err_n344 == 0) et_n344 = $time;
      err_n344 = err_n344 + 1;
      bad = 1;
    end
    if (n412_ref !== (n412_ref ^ n412_dut ^ n412_ref)) begin
      if (err_n412 == 0) et_n412 = $time;
      err_n412 = err_n412 + 1;
      bad = 1;
    end
    if (n790_ref !== (n790_ref ^ n790_dut ^ n790_ref)) begin
      if (err_n790 == 0) et_n790 = $time;
      err_n790 = err_n790 + 1;
      bad = 1;
    end
    if (n408_ref !== (n408_ref ^ n408_dut ^ n408_ref)) begin
      if (err_n408 == 0) et_n408 = $time;
      err_n408 = err_n408 + 1;
      bad = 1;
    end
    if (n153_ref !== (n153_ref ^ n153_dut ^ n153_ref)) begin
      if (err_n153 == 0) et_n153 = $time;
      err_n153 = err_n153 + 1;
      bad = 1;
    end
    if (n434_ref !== (n434_ref ^ n434_dut ^ n434_ref)) begin
      if (err_n434 == 0) et_n434 = $time;
      err_n434 = err_n434 + 1;
      bad = 1;
    end
    if (n695_ref !== (n695_ref ^ n695_dut ^ n695_ref)) begin
      if (err_n695 == 0) et_n695 = $time;
      err_n695 = err_n695 + 1;
      bad = 1;
    end
    if (n154_ref !== (n154_ref ^ n154_dut ^ n154_ref)) begin
      if (err_n154 == 0) et_n154 = $time;
      err_n154 = err_n154 + 1;
      bad = 1;
    end
    if (n910_ref !== (n910_ref ^ n910_dut ^ n910_ref)) begin
      if (err_n910 == 0) et_n910 = $time;
      err_n910 = err_n910 + 1;
      bad = 1;
    end
    if (n096_ref !== (n096_ref ^ n096_dut ^ n096_ref)) begin
      if (err_n096 == 0) et_n096 = $time;
      err_n096 = err_n096 + 1;
      bad = 1;
    end
    if (n537_ref !== (n537_ref ^ n537_dut ^ n537_ref)) begin
      if (err_n537 == 0) et_n537 = $time;
      err_n537 = err_n537 + 1;
      bad = 1;
    end
    if (n653_ref !== (n653_ref ^ n653_dut ^ n653_ref)) begin
      if (err_n653 == 0) et_n653 = $time;
      err_n653 = err_n653 + 1;
      bad = 1;
    end
    if (n051_ref !== (n051_ref ^ n051_dut ^ n051_ref)) begin
      if (err_n051 == 0) et_n051 = $time;
      err_n051 = err_n051 + 1;
      bad = 1;
    end
    if (n544_ref !== (n544_ref ^ n544_dut ^ n544_ref)) begin
      if (err_n544 == 0) et_n544 = $time;
      err_n544 = err_n544 + 1;
      bad = 1;
    end
    if (n302_ref !== (n302_ref ^ n302_dut ^ n302_ref)) begin
      if (err_n302 == 0) et_n302 = $time;
      err_n302 = err_n302 + 1;
      bad = 1;
    end
    if (n258_ref !== (n258_ref ^ n258_dut ^ n258_ref)) begin
      if (err_n258 == 0) et_n258 = $time;
      err_n258 = err_n258 + 1;
      bad = 1;
    end
    if (n523_ref !== (n523_ref ^ n523_dut ^ n523_ref)) begin
      if (err_n523 == 0) et_n523 = $time;
      err_n523 = err_n523 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n799) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n799", err_n799, et_n799);
    if (err_n737) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n737", err_n737, et_n737);
    if (err_n548) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n548", err_n548, et_n548);
    if (err_n963) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n963", err_n963, et_n963);
    if (err_n281) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n281", err_n281, et_n281);
    if (err_n531) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n531", err_n531, et_n531);
    if (err_n206) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n206", err_n206, et_n206);
    if (err_n286) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n286", err_n286, et_n286);
    if (err_n407) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n407", err_n407, et_n407);
    if (err_n598) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n598", err_n598, et_n598);
    if (err_n230) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n230", err_n230, et_n230);
    if (err_n427) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n427", err_n427, et_n427);
    if (err_n716) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n716", err_n716, et_n716);
    if (err_n871) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n871", err_n871, et_n871);
    if (err_n928) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n928", err_n928, et_n928);
    if (err_n175) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n175", err_n175, et_n175);
    if (err_n482) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n482", err_n482, et_n482);
    if (err_n501) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n501", err_n501, et_n501);
    if (err_n691) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n691", err_n691, et_n691);
    if (err_n595) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n595", err_n595, et_n595);
    if (err_n694) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n694", err_n694, et_n694);
    if (err_n890) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n890", err_n890, et_n890);
    if (err_n833) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n833", err_n833, et_n833);
    if (err_n113) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n113", err_n113, et_n113);
    if (err_n555) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n555", err_n555, et_n555);
    if (err_n586) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n586", err_n586, et_n586);
    if (err_n798) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n798", err_n798, et_n798);
    if (err_n007) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n007", err_n007, et_n007);
    if (err_n151) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n151", err_n151, et_n151);
    if (err_n288) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n288", err_n288, et_n288);
    if (err_n058) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n058", err_n058, et_n058);
    if (err_n843) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n843", err_n843, et_n843);
    if (err_n731) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n731", err_n731, et_n731);
    if (err_n320) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n320", err_n320, et_n320);
    if (err_n111) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n111", err_n111, et_n111);
    if (err_n899) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n899", err_n899, et_n899);
    if (err_n711) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n711", err_n711, et_n711);
    if (err_n612) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n612", err_n612, et_n612);
    if (err_n606) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n606", err_n606, et_n606);
    if (err_n627) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n627", err_n627, et_n627);
    if (err_n344) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n344", err_n344, et_n344);
    if (err_n412) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n412", err_n412, et_n412);
    if (err_n790) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n790", err_n790, et_n790);
    if (err_n408) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n408", err_n408, et_n408);
    if (err_n153) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n153", err_n153, et_n153);
    if (err_n434) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n434", err_n434, et_n434);
    if (err_n695) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n695", err_n695, et_n695);
    if (err_n154) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n154", err_n154, et_n154);
    if (err_n910) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n910", err_n910, et_n910);
    if (err_n096) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n096", err_n096, et_n096);
    if (err_n537) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n537", err_n537, et_n537);
    if (err_n653) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n653", err_n653, et_n653);
    if (err_n051) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n051", err_n051, et_n051);
    if (err_n544) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n544", err_n544, et_n544);
    if (err_n302) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n302", err_n302, et_n302);
    if (err_n258) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n258", err_n258, et_n258);
    if (err_n523) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n523", err_n523, et_n523);
    $display("Hint: Total mismatched samples is %1d out of %1d samples\n", errors, clocks);
    $display("Simulation finished at %0d ps", $time);
    $display("Mismatches: %1d in %1d samples", errors, clocks);
  end

  initial begin
    #1000000
    $display("TIMEOUT");
    $finish();
  end

endmodule
