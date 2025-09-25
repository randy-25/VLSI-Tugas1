module inverter2input_tb;

localparam width = 32;
reg [width-1:0] in1;
reg [width-1:0] in2;
wire [width-1:0] out1;
wire [width-1:0] out2;

integer test_count;
integer pass_count;

inverter2input #(
    .width(width)
) dut (
    .in1(in1),
    .in2(in2),
    .out1(out1),
    .out2(out2)
);

initial begin
    // Dump waveform
    $dumpfile("inverter2input_tb.vcd");
    $dumpvars(0, inverter2input_tb);
    
    test_count = 0;
    pass_count = 0;
    
    $display("Starting Inverter2Input Testbench");
    $display("====================================");
    
    // Test case 1
    in1 = 32'b00000000000000000000000000001111; // 15
    in2 = 32'b00000000000000000000000011110000; // 240
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 1: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 1: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    // Test case 2
    in1 = 32'b11111111111111111111111111111111; // 4294967295
    in2 = 32'b00000000000000000000000000000000; // 0
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 2: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 2: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    // Test case 3
    in1 = 32'b10101010101010101010101010101010; // Alternating pattern
    in2 = 32'b01010101010101010101010101010101; // Inverse alternating
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 3: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 3: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    // Test case 4
    in1 = 32'h12345678; // Random hex value
    in2 = 32'h87654321; // Another hex value
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 4: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 4: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    // Test case 5
    in1 = 32'b00000000000000000000000000000001; // Only LSB
    in2 = 32'b10000000000000000000000000000000; // Only MSB
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 5: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 5: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    // Test case 6
    in1 = 32'hF0F0F0F0; // Nibble pattern
    in2 = 32'h0F0F0F0F; // Inverse nibble pattern
    #10;
    test_count = test_count + 1;
    if (out1 == ~in1 && out2 == ~in2) begin
        $display("Test case 6: PASSED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 6: FAILED - in1 = %h, in2 = %h, out1 = %h, out2 = %h", in1, in2, out1, out2);
        $display("              Expected: out1 = %h, out2 = %h", ~in1, ~in2);
    end
    
    // Test summary
    $display("\n====================================");
    $display("Test Summary:");
    $display("Total tests: %d", test_count);
    $display("Passed: %d", pass_count);
    $display("Failed: %d", test_count - pass_count);
    if (pass_count == test_count) begin
        $display("ALL TESTS PASSED!");
    end else begin
        $display("SOME TESTS FAILED!");
    end
    $display("====================================");
    
    $finish;
end

endmodule