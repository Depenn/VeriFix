`timescale 1 ps/1 ps

module tb();

  reg clk = 0;
  initial forever #5 clk = ~clk;
  integer sd = 42;
  reg n953;
  reg n418;
  reg n344;
  reg n482;
  reg n156;
  reg n589;
  reg n103;
  reg n069;
  reg n737;
  reg [4:0] n311;
  reg [99:0] n429;
  reg [2:0] n945;
  reg n866;
  reg n692;
  reg n433;
  reg [99:0] n005;
  reg n909;
  reg n801;
  reg n099;
  reg n008;
  reg [3:0] n811;
  reg [1:0] n852;
  reg n504;
  reg n078;
  reg n534;
  reg n911;
  reg n775;
  reg [511:0] n037;
  reg [4:0] n351;
  reg n634;
  reg n472;
  reg n384;
  reg [7:0] n819;
  reg n050;
  reg n183;
  reg n175;
  reg [4:0] n239;
  reg n048;
  reg n149;
  reg n059;
  reg [4:0] n335;
  reg n519;
  reg [7:0] n672;
  reg [7:0] n490;
  reg [31:0] n346;
  reg n248;
  reg [255:0] n086;
  reg n287;
  reg n101;
  reg [2:0] n905;
  reg [3:0] n164;
  reg n829;
  reg [4:0] n914;
  reg n922;
  reg n415;
  reg [4:0] n733;
  reg [63:0] n273;
  reg n798;
  reg [2:0] n065;
  reg n242;
  reg n216;
  reg n994;
  reg [7:0] n727;
  reg n387;
  reg n640;
  reg [3:0] n024;
  wire [7:0] n441_ref;
  wire [7:0] n441_dut;
  wire n134_ref;
  wire n134_dut;
  wire [3:0] n890_ref;
  wire [3:0] n890_dut;
  wire [7:0] n946_ref;
  wire [7:0] n946_dut;
  wire n152_ref;
  wire n152_dut;
  wire n493_ref;
  wire n493_dut;
  wire n836_ref;
  wire n836_dut;
  wire n498_ref;
  wire n498_dut;
  wire n111_ref;
  wire n111_dut;
  wire n933_ref;
  wire n933_dut;
  wire [99:0] n955_ref;
  wire [99:0] n955_dut;
  wire n879_ref;
  wire n879_dut;
  wire [7:0] n973_ref;
  wire [7:0] n973_dut;
  wire n403_ref;
  wire n403_dut;
  wire n117_ref;
  wire n117_dut;
  wire n057_ref;
  wire n057_dut;
  wire [3:0] n547_ref;
  wire [3:0] n547_dut;
  wire [511:0] n746_ref;
  wire [511:0] n746_dut;
  wire [2:0] n653_ref;
  wire [2:0] n653_dut;
  wire n958_ref;
  wire n958_dut;
  wire [7:0] n658_ref;
  wire [7:0] n658_dut;
  wire n250_ref;
  wire n250_dut;
  wire n064_ref;
  wire n064_dut;
  wire [511:0] n628_ref;
  wire [511:0] n628_dut;
  wire [7:0] n042_ref;
  wire [7:0] n042_dut;
  wire n588_ref;
  wire n588_dut;
  wire [3:0] n394_ref;
  wire [3:0] n394_dut;
  wire [2:0] n088_ref;
  wire [2:0] n088_dut;
  wire n539_ref;
  wire n539_dut;
  wire n171_ref;
  wire n171_dut;
  wire n110_ref;
  wire n110_dut;
  wire [15:0] n865_ref;
  wire [15:0] n865_dut;
  wire [31:0] n743_ref;
  wire [31:0] n743_dut;
  wire n562_ref;
  wire n562_dut;
  wire [7:0] n925_ref;
  wire [7:0] n925_dut;
  wire n302_ref;
  wire n302_dut;
  wire n359_ref;
  wire n359_dut;
  wire [31:0] n314_ref;
  wire [31:0] n314_dut;
  wire n455_ref;
  wire n455_dut;
  wire n451_ref;
  wire n451_dut;
  wire n972_ref;
  wire n972_dut;
  wire n232_ref;
  wire n232_dut;
  wire [5:0] n755_ref;
  wire [5:0] n755_dut;
  wire n740_ref;
  wire n740_dut;
  wire [3:0] n501_ref;
  wire [3:0] n501_dut;
  wire n393_ref;
  wire n393_dut;
  wire n095_ref;
  wire n095_dut;
  wire [2:0] n036_ref;
  wire [2:0] n036_dut;
  wire [31:0] n127_ref;
  wire [31:0] n127_dut;
  wire n897_ref;
  wire n897_dut;
  wire n481_ref;
  wire n481_dut;
  wire n396_ref;
  wire n396_dut;
  wire n468_ref;
  wire n468_dut;
  wire [7:0] n977_ref;
  wire [7:0] n977_dut;
  wire n345_ref;
  wire n345_dut;
  wire [99:0] n888_ref;
  wire [99:0] n888_dut;
  wire n982_ref;
  wire n982_dut;
  wire [63:0] n293_ref;
  wire [63:0] n293_dut;
  wire n537_ref;
  wire n537_dut;
  wire n659_ref;
  wire n659_dut;

  RefModule good1 (.clk(clk), .n953(n953), .n418(n418), .n344(n344), .n482(n482), .n156(n156), .n589(n589), .n103(n103), .n069(n069), .n737(n737), .n311(n311), .n429(n429), .n945(n945), .n866(n866), .n692(n692), .n433(n433), .n005(n005), .n909(n909), .n801(n801), .n099(n099), .n008(n008), .n811(n811), .n852(n852), .n504(n504), .n078(n078), .n534(n534), .n911(n911), .n775(n775), .n037(n037), .n351(n351), .n634(n634), .n472(n472), .n384(n384), .n819(n819), .n050(n050), .n183(n183), .n175(n175), .n239(n239), .n048(n048), .n149(n149), .n059(n059), .n335(n335), .n519(n519), .n672(n672), .n490(n490), .n346(n346), .n248(n248), .n086(n086), .n287(n287), .n101(n101), .n905(n905), .n164(n164), .n829(n829), .n914(n914), .n922(n922), .n415(n415), .n733(n733), .n273(n273), .n798(n798), .n065(n065), .n242(n242), .n216(n216), .n994(n994), .n727(n727), .n387(n387), .n640(n640), .n024(n024), .n441(n441_ref), .n134(n134_ref), .n890(n890_ref), .n946(n946_ref), .n152(n152_ref), .n493(n493_ref), .n836(n836_ref), .n498(n498_ref), .n111(n111_ref), .n933(n933_ref), .n955(n955_ref), .n879(n879_ref), .n973(n973_ref), .n403(n403_ref), .n117(n117_ref), .n057(n057_ref), .n547(n547_ref), .n746(n746_ref), .n653(n653_ref), .n958(n958_ref), .n658(n658_ref), .n250(n250_ref), .n064(n064_ref), .n628(n628_ref), .n042(n042_ref), .n588(n588_ref), .n394(n394_ref), .n088(n088_ref), .n539(n539_ref), .n171(n171_ref), .n110(n110_ref), .n865(n865_ref), .n743(n743_ref), .n562(n562_ref), .n925(n925_ref), .n302(n302_ref), .n359(n359_ref), .n314(n314_ref), .n455(n455_ref), .n451(n451_ref), .n972(n972_ref), .n232(n232_ref), .n755(n755_ref), .n740(n740_ref), .n501(n501_ref), .n393(n393_ref), .n095(n095_ref), .n036(n036_ref), .n127(n127_ref), .n897(n897_ref), .n481(n481_ref), .n396(n396_ref), .n468(n468_ref), .n977(n977_ref), .n345(n345_ref), .n888(n888_ref), .n982(n982_ref), .n293(n293_ref), .n537(n537_ref), .n659(n659_ref));
  TopModule top_module1 (.clk(clk), .n953(n953), .n418(n418), .n344(n344), .n482(n482), .n156(n156), .n589(n589), .n103(n103), .n069(n069), .n737(n737), .n311(n311), .n429(n429), .n945(n945), .n866(n866), .n692(n692), .n433(n433), .n005(n005), .n909(n909), .n801(n801), .n099(n099), .n008(n008), .n811(n811), .n852(n852), .n504(n504), .n078(n078), .n534(n534), .n911(n911), .n775(n775), .n037(n037), .n351(n351), .n634(n634), .n472(n472), .n384(n384), .n819(n819), .n050(n050), .n183(n183), .n175(n175), .n239(n239), .n048(n048), .n149(n149), .n059(n059), .n335(n335), .n519(n519), .n672(n672), .n490(n490), .n346(n346), .n248(n248), .n086(n086), .n287(n287), .n101(n101), .n905(n905), .n164(n164), .n829(n829), .n914(n914), .n922(n922), .n415(n415), .n733(n733), .n273(n273), .n798(n798), .n065(n065), .n242(n242), .n216(n216), .n994(n994), .n727(n727), .n387(n387), .n640(n640), .n024(n024), .n441(n441_dut), .n134(n134_dut), .n890(n890_dut), .n946(n946_dut), .n152(n152_dut), .n493(n493_dut), .n836(n836_dut), .n498(n498_dut), .n111(n111_dut), .n933(n933_dut), .n955(n955_dut), .n879(n879_dut), .n973(n973_dut), .n403(n403_dut), .n117(n117_dut), .n057(n057_dut), .n547(n547_dut), .n746(n746_dut), .n653(n653_dut), .n958(n958_dut), .n658(n658_dut), .n250(n250_dut), .n064(n064_dut), .n628(n628_dut), .n042(n042_dut), .n588(n588_dut), .n394(n394_dut), .n088(n088_dut), .n539(n539_dut), .n171(n171_dut), .n110(n110_dut), .n865(n865_dut), .n743(n743_dut), .n562(n562_dut), .n925(n925_dut), .n302(n302_dut), .n359(n359_dut), .n314(n314_dut), .n455(n455_dut), .n451(n451_dut), .n972(n972_dut), .n232(n232_dut), .n755(n755_dut), .n740(n740_dut), .n501(n501_dut), .n393(n393_dut), .n095(n095_dut), .n036(n036_dut), .n127(n127_dut), .n897(n897_dut), .n481(n481_dut), .n396(n396_dut), .n468(n468_dut), .n977(n977_dut), .n345(n345_dut), .n888(n888_dut), .n982(n982_dut), .n293(n293_dut), .n537(n537_dut), .n659(n659_dut));

  initial begin
    n953 = $random(sd);
    n418 = $random(sd);
    n344 = 1'b1;
    n482 = $random(sd);
    n156 = $random(sd);
    n589 = $random(sd);
    n103 = 1'b1;
    n069 = 1'b1;
    n737 = 1'b1;
    n311 = $random(sd);
    n429 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n945 = $random(sd);
    n866 = $random(sd);
    n692 = 1'b0;
    n433 = $random(sd);
    n005 = {$random(sd), $random(sd), $random(sd), $random(sd)};
    n909 = $random(sd);
    n801 = $random(sd);
    n099 = $random(sd);
    n008 = 1'b1;
    n811 = $random(sd);
    n852 = $random(sd);
    n504 = $random(sd);
    n078 = $random(sd);
    n534 = $random(sd);
    n911 = $random(sd);
    n775 = 1'b1;
    n037 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n351 = $random(sd);
    n634 = $random(sd);
    n472 = 1'b1;
    n384 = $random(sd);
    n819 = $random(sd);
    n050 = $random(sd);
    n183 = $random(sd);
    n175 = $random(sd);
    n239 = $random(sd);
    n048 = 1'b1;
    n149 = $random(sd);
    n059 = $random(sd);
    n335 = $random(sd);
    n519 = $random(sd);
    n672 = $random(sd);
    n490 = $random(sd);
    n346 = $random(sd);
    n248 = $random(sd);
    n086 = {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
    n287 = $random(sd);
    n101 = $random(sd);
    n905 = $random(sd);
    n164 = $random(sd);
    n829 = $random(sd);
    n914 = $random(sd);
    n922 = $random(sd);
    n415 = $random(sd);
    n733 = $random(sd);
    n273 = {$random(sd), $random(sd)};
    n798 = $random(sd);
    n065 = $random(sd);
    n242 = 1'b1;
    n216 = 1'b1;
    n994 = $random(sd);
    n727 = $random(sd);
    n387 = $random(sd);
    n640 = $random(sd);
    n024 = $random(sd);
    repeat (2) @(posedge clk);
    repeat (400) @(posedge clk) begin
      n953 <= $random(sd);
      n418 <= $random(sd);
      n344 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n482 <= $random(sd);
      n156 <= $random(sd);
      n589 <= $random(sd);
      n103 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n069 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n737 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n311 <= $random(sd);
      n429 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n945 <= $random(sd);
      n866 <= $random(sd);
      n692 <= (($random(sd) & 15) == 0) ? 1'b0 : 1'b1;
      n433 <= $random(sd);
      n005 <= {$random(sd), $random(sd), $random(sd), $random(sd)};
      n909 <= $random(sd);
      n801 <= $random(sd);
      n099 <= $random(sd);
      n008 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n811 <= $random(sd);
      n852 <= $random(sd);
      n504 <= $random(sd);
      n078 <= $random(sd);
      n534 <= $random(sd);
      n911 <= $random(sd);
      n775 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n037 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n351 <= $random(sd);
      n634 <= $random(sd);
      n472 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n384 <= $random(sd);
      n819 <= $random(sd);
      n050 <= $random(sd);
      n183 <= $random(sd);
      n175 <= $random(sd);
      n239 <= $random(sd);
      n048 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n149 <= $random(sd);
      n059 <= $random(sd);
      n335 <= $random(sd);
      n519 <= $random(sd);
      n672 <= $random(sd);
      n490 <= $random(sd);
      n346 <= $random(sd);
      n248 <= $random(sd);
      n086 <= {$random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd), $random(sd)};
      n287 <= $random(sd);
      n101 <= $random(sd);
      n905 <= $random(sd);
      n164 <= $random(sd);
      n829 <= $random(sd);
      n914 <= $random(sd);
      n922 <= $random(sd);
      n415 <= $random(sd);
      n733 <= $random(sd);
      n273 <= {$random(sd), $random(sd)};
      n798 <= $random(sd);
      n065 <= $random(sd);
      n242 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n216 <= (($random(sd) & 15) == 0) ? 1'b1 : 1'b0;
      n994 <= $random(sd);
      n727 <= $random(sd);
      n387 <= $random(sd);
      n640 <= $random(sd);
      n024 <= $random(sd);
    end
    #1 $finish;
  end

  integer clocks = 0, errors = 0, errortime = 0;
  integer err_n441 = 0, et_n441 = 0;
  integer err_n134 = 0, et_n134 = 0;
  integer err_n890 = 0, et_n890 = 0;
  integer err_n946 = 0, et_n946 = 0;
  integer err_n152 = 0, et_n152 = 0;
  integer err_n493 = 0, et_n493 = 0;
  integer err_n836 = 0, et_n836 = 0;
  integer err_n498 = 0, et_n498 = 0;
  integer err_n111 = 0, et_n111 = 0;
  integer err_n933 = 0, et_n933 = 0;
  integer err_n955 = 0, et_n955 = 0;
  integer err_n879 = 0, et_n879 = 0;
  integer err_n973 = 0, et_n973 = 0;
  integer err_n403 = 0, et_n403 = 0;
  integer err_n117 = 0, et_n117 = 0;
  integer err_n057 = 0, et_n057 = 0;
  integer err_n547 = 0, et_n547 = 0;
  integer err_n746 = 0, et_n746 = 0;
  integer err_n653 = 0, et_n653 = 0;
  integer err_n958 = 0, et_n958 = 0;
  integer err_n658 = 0, et_n658 = 0;
  integer err_n250 = 0, et_n250 = 0;
  integer err_n064 = 0, et_n064 = 0;
  integer err_n628 = 0, et_n628 = 0;
  integer err_n042 = 0, et_n042 = 0;
  integer err_n588 = 0, et_n588 = 0;
  integer err_n394 = 0, et_n394 = 0;
  integer err_n088 = 0, et_n088 = 0;
  integer err_n539 = 0, et_n539 = 0;
  integer err_n171 = 0, et_n171 = 0;
  integer err_n110 = 0, et_n110 = 0;
  integer err_n865 = 0, et_n865 = 0;
  integer err_n743 = 0, et_n743 = 0;
  integer err_n562 = 0, et_n562 = 0;
  integer err_n925 = 0, et_n925 = 0;
  integer err_n302 = 0, et_n302 = 0;
  integer err_n359 = 0, et_n359 = 0;
  integer err_n314 = 0, et_n314 = 0;
  integer err_n455 = 0, et_n455 = 0;
  integer err_n451 = 0, et_n451 = 0;
  integer err_n972 = 0, et_n972 = 0;
  integer err_n232 = 0, et_n232 = 0;
  integer err_n755 = 0, et_n755 = 0;
  integer err_n740 = 0, et_n740 = 0;
  integer err_n501 = 0, et_n501 = 0;
  integer err_n393 = 0, et_n393 = 0;
  integer err_n095 = 0, et_n095 = 0;
  integer err_n036 = 0, et_n036 = 0;
  integer err_n127 = 0, et_n127 = 0;
  integer err_n897 = 0, et_n897 = 0;
  integer err_n481 = 0, et_n481 = 0;
  integer err_n396 = 0, et_n396 = 0;
  integer err_n468 = 0, et_n468 = 0;
  integer err_n977 = 0, et_n977 = 0;
  integer err_n345 = 0, et_n345 = 0;
  integer err_n888 = 0, et_n888 = 0;
  integer err_n982 = 0, et_n982 = 0;
  integer err_n293 = 0, et_n293 = 0;
  integer err_n537 = 0, et_n537 = 0;
  integer err_n659 = 0, et_n659 = 0;
  reg bad;
  always @(posedge clk, negedge clk) begin
    clocks = clocks + 1;
    bad = 0;
    if (n441_ref !== (n441_ref ^ n441_dut ^ n441_ref)) begin
      if (err_n441 == 0) et_n441 = $time;
      err_n441 = err_n441 + 1;
      bad = 1;
    end
    if (n134_ref !== (n134_ref ^ n134_dut ^ n134_ref)) begin
      if (err_n134 == 0) et_n134 = $time;
      err_n134 = err_n134 + 1;
      bad = 1;
    end
    if (n890_ref !== (n890_ref ^ n890_dut ^ n890_ref)) begin
      if (err_n890 == 0) et_n890 = $time;
      err_n890 = err_n890 + 1;
      bad = 1;
    end
    if (n946_ref !== (n946_ref ^ n946_dut ^ n946_ref)) begin
      if (err_n946 == 0) et_n946 = $time;
      err_n946 = err_n946 + 1;
      bad = 1;
    end
    if (n152_ref !== (n152_ref ^ n152_dut ^ n152_ref)) begin
      if (err_n152 == 0) et_n152 = $time;
      err_n152 = err_n152 + 1;
      bad = 1;
    end
    if (n493_ref !== (n493_ref ^ n493_dut ^ n493_ref)) begin
      if (err_n493 == 0) et_n493 = $time;
      err_n493 = err_n493 + 1;
      bad = 1;
    end
    if (n836_ref !== (n836_ref ^ n836_dut ^ n836_ref)) begin
      if (err_n836 == 0) et_n836 = $time;
      err_n836 = err_n836 + 1;
      bad = 1;
    end
    if (n498_ref !== (n498_ref ^ n498_dut ^ n498_ref)) begin
      if (err_n498 == 0) et_n498 = $time;
      err_n498 = err_n498 + 1;
      bad = 1;
    end
    if (n111_ref !== (n111_ref ^ n111_dut ^ n111_ref)) begin
      if (err_n111 == 0) et_n111 = $time;
      err_n111 = err_n111 + 1;
      bad = 1;
    end
    if (n933_ref !== (n933_ref ^ n933_dut ^ n933_ref)) begin
      if (err_n933 == 0) et_n933 = $time;
      err_n933 = err_n933 + 1;
      bad = 1;
    end
    if (n955_ref !== (n955_ref ^ n955_dut ^ n955_ref)) begin
      if (err_n955 == 0) et_n955 = $time;
      err_n955 = err_n955 + 1;
      bad = 1;
    end
    if (n879_ref !== (n879_ref ^ n879_dut ^ n879_ref)) begin
      if (err_n879 == 0) et_n879 = $time;
      err_n879 = err_n879 + 1;
      bad = 1;
    end
    if (n973_ref !== (n973_ref ^ n973_dut ^ n973_ref)) begin
      if (err_n973 == 0) et_n973 = $time;
      err_n973 = err_n973 + 1;
      bad = 1;
    end
    if (n403_ref !== (n403_ref ^ n403_dut ^ n403_ref)) begin
      if (err_n403 == 0) et_n403 = $time;
      err_n403 = err_n403 + 1;
      bad = 1;
    end
    if (n117_ref !== (n117_ref ^ n117_dut ^ n117_ref)) begin
      if (err_n117 == 0) et_n117 = $time;
      err_n117 = err_n117 + 1;
      bad = 1;
    end
    if (n057_ref !== (n057_ref ^ n057_dut ^ n057_ref)) begin
      if (err_n057 == 0) et_n057 = $time;
      err_n057 = err_n057 + 1;
      bad = 1;
    end
    if (n547_ref !== (n547_ref ^ n547_dut ^ n547_ref)) begin
      if (err_n547 == 0) et_n547 = $time;
      err_n547 = err_n547 + 1;
      bad = 1;
    end
    if (n746_ref !== (n746_ref ^ n746_dut ^ n746_ref)) begin
      if (err_n746 == 0) et_n746 = $time;
      err_n746 = err_n746 + 1;
      bad = 1;
    end
    if (n653_ref !== (n653_ref ^ n653_dut ^ n653_ref)) begin
      if (err_n653 == 0) et_n653 = $time;
      err_n653 = err_n653 + 1;
      bad = 1;
    end
    if (n958_ref !== (n958_ref ^ n958_dut ^ n958_ref)) begin
      if (err_n958 == 0) et_n958 = $time;
      err_n958 = err_n958 + 1;
      bad = 1;
    end
    if (n658_ref !== (n658_ref ^ n658_dut ^ n658_ref)) begin
      if (err_n658 == 0) et_n658 = $time;
      err_n658 = err_n658 + 1;
      bad = 1;
    end
    if (n250_ref !== (n250_ref ^ n250_dut ^ n250_ref)) begin
      if (err_n250 == 0) et_n250 = $time;
      err_n250 = err_n250 + 1;
      bad = 1;
    end
    if (n064_ref !== (n064_ref ^ n064_dut ^ n064_ref)) begin
      if (err_n064 == 0) et_n064 = $time;
      err_n064 = err_n064 + 1;
      bad = 1;
    end
    if (n628_ref !== (n628_ref ^ n628_dut ^ n628_ref)) begin
      if (err_n628 == 0) et_n628 = $time;
      err_n628 = err_n628 + 1;
      bad = 1;
    end
    if (n042_ref !== (n042_ref ^ n042_dut ^ n042_ref)) begin
      if (err_n042 == 0) et_n042 = $time;
      err_n042 = err_n042 + 1;
      bad = 1;
    end
    if (n588_ref !== (n588_ref ^ n588_dut ^ n588_ref)) begin
      if (err_n588 == 0) et_n588 = $time;
      err_n588 = err_n588 + 1;
      bad = 1;
    end
    if (n394_ref !== (n394_ref ^ n394_dut ^ n394_ref)) begin
      if (err_n394 == 0) et_n394 = $time;
      err_n394 = err_n394 + 1;
      bad = 1;
    end
    if (n088_ref !== (n088_ref ^ n088_dut ^ n088_ref)) begin
      if (err_n088 == 0) et_n088 = $time;
      err_n088 = err_n088 + 1;
      bad = 1;
    end
    if (n539_ref !== (n539_ref ^ n539_dut ^ n539_ref)) begin
      if (err_n539 == 0) et_n539 = $time;
      err_n539 = err_n539 + 1;
      bad = 1;
    end
    if (n171_ref !== (n171_ref ^ n171_dut ^ n171_ref)) begin
      if (err_n171 == 0) et_n171 = $time;
      err_n171 = err_n171 + 1;
      bad = 1;
    end
    if (n110_ref !== (n110_ref ^ n110_dut ^ n110_ref)) begin
      if (err_n110 == 0) et_n110 = $time;
      err_n110 = err_n110 + 1;
      bad = 1;
    end
    if (n865_ref !== (n865_ref ^ n865_dut ^ n865_ref)) begin
      if (err_n865 == 0) et_n865 = $time;
      err_n865 = err_n865 + 1;
      bad = 1;
    end
    if (n743_ref !== (n743_ref ^ n743_dut ^ n743_ref)) begin
      if (err_n743 == 0) et_n743 = $time;
      err_n743 = err_n743 + 1;
      bad = 1;
    end
    if (n562_ref !== (n562_ref ^ n562_dut ^ n562_ref)) begin
      if (err_n562 == 0) et_n562 = $time;
      err_n562 = err_n562 + 1;
      bad = 1;
    end
    if (n925_ref !== (n925_ref ^ n925_dut ^ n925_ref)) begin
      if (err_n925 == 0) et_n925 = $time;
      err_n925 = err_n925 + 1;
      bad = 1;
    end
    if (n302_ref !== (n302_ref ^ n302_dut ^ n302_ref)) begin
      if (err_n302 == 0) et_n302 = $time;
      err_n302 = err_n302 + 1;
      bad = 1;
    end
    if (n359_ref !== (n359_ref ^ n359_dut ^ n359_ref)) begin
      if (err_n359 == 0) et_n359 = $time;
      err_n359 = err_n359 + 1;
      bad = 1;
    end
    if (n314_ref !== (n314_ref ^ n314_dut ^ n314_ref)) begin
      if (err_n314 == 0) et_n314 = $time;
      err_n314 = err_n314 + 1;
      bad = 1;
    end
    if (n455_ref !== (n455_ref ^ n455_dut ^ n455_ref)) begin
      if (err_n455 == 0) et_n455 = $time;
      err_n455 = err_n455 + 1;
      bad = 1;
    end
    if (n451_ref !== (n451_ref ^ n451_dut ^ n451_ref)) begin
      if (err_n451 == 0) et_n451 = $time;
      err_n451 = err_n451 + 1;
      bad = 1;
    end
    if (n972_ref !== (n972_ref ^ n972_dut ^ n972_ref)) begin
      if (err_n972 == 0) et_n972 = $time;
      err_n972 = err_n972 + 1;
      bad = 1;
    end
    if (n232_ref !== (n232_ref ^ n232_dut ^ n232_ref)) begin
      if (err_n232 == 0) et_n232 = $time;
      err_n232 = err_n232 + 1;
      bad = 1;
    end
    if (n755_ref !== (n755_ref ^ n755_dut ^ n755_ref)) begin
      if (err_n755 == 0) et_n755 = $time;
      err_n755 = err_n755 + 1;
      bad = 1;
    end
    if (n740_ref !== (n740_ref ^ n740_dut ^ n740_ref)) begin
      if (err_n740 == 0) et_n740 = $time;
      err_n740 = err_n740 + 1;
      bad = 1;
    end
    if (n501_ref !== (n501_ref ^ n501_dut ^ n501_ref)) begin
      if (err_n501 == 0) et_n501 = $time;
      err_n501 = err_n501 + 1;
      bad = 1;
    end
    if (n393_ref !== (n393_ref ^ n393_dut ^ n393_ref)) begin
      if (err_n393 == 0) et_n393 = $time;
      err_n393 = err_n393 + 1;
      bad = 1;
    end
    if (n095_ref !== (n095_ref ^ n095_dut ^ n095_ref)) begin
      if (err_n095 == 0) et_n095 = $time;
      err_n095 = err_n095 + 1;
      bad = 1;
    end
    if (n036_ref !== (n036_ref ^ n036_dut ^ n036_ref)) begin
      if (err_n036 == 0) et_n036 = $time;
      err_n036 = err_n036 + 1;
      bad = 1;
    end
    if (n127_ref !== (n127_ref ^ n127_dut ^ n127_ref)) begin
      if (err_n127 == 0) et_n127 = $time;
      err_n127 = err_n127 + 1;
      bad = 1;
    end
    if (n897_ref !== (n897_ref ^ n897_dut ^ n897_ref)) begin
      if (err_n897 == 0) et_n897 = $time;
      err_n897 = err_n897 + 1;
      bad = 1;
    end
    if (n481_ref !== (n481_ref ^ n481_dut ^ n481_ref)) begin
      if (err_n481 == 0) et_n481 = $time;
      err_n481 = err_n481 + 1;
      bad = 1;
    end
    if (n396_ref !== (n396_ref ^ n396_dut ^ n396_ref)) begin
      if (err_n396 == 0) et_n396 = $time;
      err_n396 = err_n396 + 1;
      bad = 1;
    end
    if (n468_ref !== (n468_ref ^ n468_dut ^ n468_ref)) begin
      if (err_n468 == 0) et_n468 = $time;
      err_n468 = err_n468 + 1;
      bad = 1;
    end
    if (n977_ref !== (n977_ref ^ n977_dut ^ n977_ref)) begin
      if (err_n977 == 0) et_n977 = $time;
      err_n977 = err_n977 + 1;
      bad = 1;
    end
    if (n345_ref !== (n345_ref ^ n345_dut ^ n345_ref)) begin
      if (err_n345 == 0) et_n345 = $time;
      err_n345 = err_n345 + 1;
      bad = 1;
    end
    if (n888_ref !== (n888_ref ^ n888_dut ^ n888_ref)) begin
      if (err_n888 == 0) et_n888 = $time;
      err_n888 = err_n888 + 1;
      bad = 1;
    end
    if (n982_ref !== (n982_ref ^ n982_dut ^ n982_ref)) begin
      if (err_n982 == 0) et_n982 = $time;
      err_n982 = err_n982 + 1;
      bad = 1;
    end
    if (n293_ref !== (n293_ref ^ n293_dut ^ n293_ref)) begin
      if (err_n293 == 0) et_n293 = $time;
      err_n293 = err_n293 + 1;
      bad = 1;
    end
    if (n537_ref !== (n537_ref ^ n537_dut ^ n537_ref)) begin
      if (err_n537 == 0) et_n537 = $time;
      err_n537 = err_n537 + 1;
      bad = 1;
    end
    if (n659_ref !== (n659_ref ^ n659_dut ^ n659_ref)) begin
      if (err_n659 == 0) et_n659 = $time;
      err_n659 = err_n659 + 1;
      bad = 1;
    end
    if (bad) begin
      if (errors == 0) errortime = $time;
      errors = errors + 1;
    end
  end

  final begin
    if (err_n441) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n441", err_n441, et_n441);
    if (err_n134) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n134", err_n134, et_n134);
    if (err_n890) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n890", err_n890, et_n890);
    if (err_n946) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n946", err_n946, et_n946);
    if (err_n152) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n152", err_n152, et_n152);
    if (err_n493) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n493", err_n493, et_n493);
    if (err_n836) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n836", err_n836, et_n836);
    if (err_n498) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n498", err_n498, et_n498);
    if (err_n111) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n111", err_n111, et_n111);
    if (err_n933) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n933", err_n933, et_n933);
    if (err_n955) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n955", err_n955, et_n955);
    if (err_n879) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n879", err_n879, et_n879);
    if (err_n973) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n973", err_n973, et_n973);
    if (err_n403) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n403", err_n403, et_n403);
    if (err_n117) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n117", err_n117, et_n117);
    if (err_n057) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n057", err_n057, et_n057);
    if (err_n547) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n547", err_n547, et_n547);
    if (err_n746) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n746", err_n746, et_n746);
    if (err_n653) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n653", err_n653, et_n653);
    if (err_n958) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n958", err_n958, et_n958);
    if (err_n658) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n658", err_n658, et_n658);
    if (err_n250) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n250", err_n250, et_n250);
    if (err_n064) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n064", err_n064, et_n064);
    if (err_n628) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n628", err_n628, et_n628);
    if (err_n042) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n042", err_n042, et_n042);
    if (err_n588) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n588", err_n588, et_n588);
    if (err_n394) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n394", err_n394, et_n394);
    if (err_n088) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n088", err_n088, et_n088);
    if (err_n539) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n539", err_n539, et_n539);
    if (err_n171) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n171", err_n171, et_n171);
    if (err_n110) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n110", err_n110, et_n110);
    if (err_n865) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n865", err_n865, et_n865);
    if (err_n743) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n743", err_n743, et_n743);
    if (err_n562) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n562", err_n562, et_n562);
    if (err_n925) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n925", err_n925, et_n925);
    if (err_n302) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n302", err_n302, et_n302);
    if (err_n359) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n359", err_n359, et_n359);
    if (err_n314) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n314", err_n314, et_n314);
    if (err_n455) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n455", err_n455, et_n455);
    if (err_n451) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n451", err_n451, et_n451);
    if (err_n972) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n972", err_n972, et_n972);
    if (err_n232) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n232", err_n232, et_n232);
    if (err_n755) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n755", err_n755, et_n755);
    if (err_n740) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n740", err_n740, et_n740);
    if (err_n501) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n501", err_n501, et_n501);
    if (err_n393) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n393", err_n393, et_n393);
    if (err_n095) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n095", err_n095, et_n095);
    if (err_n036) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n036", err_n036, et_n036);
    if (err_n127) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n127", err_n127, et_n127);
    if (err_n897) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n897", err_n897, et_n897);
    if (err_n481) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n481", err_n481, et_n481);
    if (err_n396) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n396", err_n396, et_n396);
    if (err_n468) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n468", err_n468, et_n468);
    if (err_n977) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n977", err_n977, et_n977);
    if (err_n345) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n345", err_n345, et_n345);
    if (err_n888) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n888", err_n888, et_n888);
    if (err_n982) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n982", err_n982, et_n982);
    if (err_n293) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n293", err_n293, et_n293);
    if (err_n537) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n537", err_n537, et_n537);
    if (err_n659) $display("Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.", "n659", err_n659, et_n659);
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
