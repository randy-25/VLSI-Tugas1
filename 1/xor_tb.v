module xor_tb;

localparam width = 32;
reg [width-1:0] a;
reg [width-1:0] b;
wire [width-1:0] y;

// Test counters
integer test_count;
integer pass_count;

xor_diy #(
    .width(width)
) dut (
    .a(a),
    .b(b),
    .y(y)
);

initial begin
    // Initialize counters
    test_count = 0;
    pass_count = 0;
    
    // Dump waveform
    $dumpfile("xor_tb.vcd");
    $dumpvars(0, xor_tb);
    
    $display("Starting XOR Testbench");
    $display("=====================");
    
    // Test case 1
    a = 32'b00000000000000000000000000001111; // 15
    b = 32'b00000000000000000000000011110000; // 240
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 1: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 1: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    // Test case 2
    a = 32'b11111111111111111111111111111111; // 4294967295
    b = 32'b00000000000000000000000000000000; // 0
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 2: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 2: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    // Test case 3
    a = 32'b10101010101010101010101010101010; // Alternating pattern
    b = 32'b01010101010101010101010101010101; // Inverse alternating
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 3: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 3: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    // Test case 4
    a = 32'h12345678; // Random hex value
    b = 32'h87654321; // Another hex value
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 4: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 4: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    // Test case 5
    a = 32'b11110000111100001111000011110000; // Repeated pattern
    b = 32'b00001111000011110000111100001111; // Inverse repeated
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 5: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 5: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    // Test case 6
    a = 32'hF0F0F0F0; // Nibble pattern
    b = 32'h0F0F0F0F; // Inverse nibble pattern
    #10;
    test_count = test_count + 1;
    if (y == (a ^ b)) begin
        $display("Test case 6: PASSED - a = %h, b = %h, y = %h", a, b, y);
        pass_count = pass_count + 1;
    end else begin
        $display("Test case 6: FAILED - a = %h, b = %h, y = %h", a, b, y);
        $display("              Expected: y = %h", a ^ b);
    end
    
    // Test summary
    $display("\n=====================");
    $display("Test Summary:");
    $display("Total tests: %d", test_count);
    $display("Passed: %d", pass_count);
    $display("Failed: %d", test_count - pass_count);
    if (pass_count == test_count) begin
        $display("ALL TESTS PASSED!");
    end else begin
        $display("SOME TESTS FAILED!");
    end
    $display("=====================");
    
    $finish;
end
endmodule