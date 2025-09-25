`timescale 1ns/1ps

module neuron_tb;
  localparam W   = 8;
  localparam ACC = 18;

  // Clock
  reg clk = 0;
  always #5 clk = ~clk;

  // DUT I/O
  reg  [W-1:0] x0, x1, x2, x3;
  reg  [W-1:0] w0, w1, w2, w3;
  reg  [W-1:0] b;
  wire [ACC-1:0] y_relu;

  neuron #(.width(W)) DUT (
      .x0(x0), .x1(x1), .x2(x2), .x3(x3),
      .w0(w0), .w1(w1), .w2(w2), .w3(w3),
      .b(b),
      .y_relu(y_relu)
  );

  wire signed [31:0] ref_sum =
        $signed(x0)*$signed(w0)
      + $signed(x1)*$signed(w1)
      + $signed(x2)*$signed(w2)
      + $signed(x3)*$signed(w3)
      + $signed(b);

  wire [ACC-1:0] yref = ref_sum[31] ? {ACC{1'b0}} : ref_sum[ACC-1:0];

  integer i, errors;

  task drive_and_check(
      input [7:0] tx0, input [7:0] tx1, input [7:0] tx2, input [7:0] tx3,
      input [7:0] tw0, input [7:0] tw1, input [7:0] tw2, input [7:0] tw3,
      input [7:0] tbias
  );
  begin
    @(negedge clk);
    x0 = tx0; x1 = tx1; x2 = tx2; x3 = tx3;
    w0 = tw0; w1 = tw1; w2 = tw2; w3 = tw3;
    b  = tbias;

    @(posedge clk); 
    #1;

    $display("x=[%4d %4d %4d %4d]  w=[%4d %4d %4d %4d]  b=%4d  | DUT=%6d  EXP=%6d  -> %s",
      $signed(x0), $signed(x1), $signed(x2), $signed(x3),
      $signed(w0), $signed(w1), $signed(w2), $signed(w3),
      $signed(b),
      $signed(y_relu), $signed(yref),
      (y_relu===yref) ? "PASS" : "FAIL");

    if (y_relu !== yref) errors = errors + 1;
  end
  endtask

  initial begin
    $dumpfile("neuron_tb.vcd");
    $dumpvars(0, neuron_tb);
    // init
    x0=0; x1=0; x2=0; x3=0; w0=0; w1=0; w2=0; w3=0; b=0;
    errors = 0;

    // Header
    $display("---- Neuron Test: inputs, outputs, expected, verdict ----");

    // Directed cases ( Edge Case )
    drive_and_check(   0,   0,   0,   0,    0,   0,   0,   0,    0);
    drive_and_check(   1,   2,   3,   4,    5,   6,   7,   8,    9);
    drive_and_check(  -1,  -2,  -3,  -4,    5,   6,   7,   8,  -10);
    drive_and_check(-128,-128,-128,-128, -128,-128,-128,-128, 127);
    drive_and_check( 127, 127, 127, 127,  127, 127, 127, 127, 127);

    // Random regression
    for (i=0; i<200; i=i+1)
      drive_and_check($random, $random, $random, $random,
                      $random, $random, $random, $random,
                      $random);

    $display("---------------------------------------------------------");
    if (errors==0) $display("RESULT: ALL TESTS PASSED");
    else           $display("RESULT: %0d test(s) FAILED", errors);

    $finish;
  end
endmodule
