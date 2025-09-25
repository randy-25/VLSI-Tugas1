`timescale 1ns/1ps
module multiplier_tb;

parameter width = 8;
reg signed [width-1:0] a;
reg signed [width-1:0] b;
wire signed [2*width-1:0] y;
wire signed [2*width-1:0] expected;

// Instantiate the multiplier
multiplier #(
    .width(width)
) dut (
    .a(a),
    .b(b),
    .y(y)
);

// Calculate expected result for verification
assign expected = a * b;

initial begin
    // Dump waveform
    $dumpfile("multiplier_tb.vcd");
    $dumpvars(0, multiplier_tb);
    
    $display("Starting 8-bit signed multiplier testbench...");
    $display("Time\t A\t\t B\t\t Y\t\t\t Expected\t Match");
    $display("----\t --\t\t --\t\t --\t\t\t --------\t -----");
    
    // Test case 1: Simple positive numbers
    a = 8'd3; b = 8'd5;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 2: One negative number
    a = -8'd3; b = 8'd5;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 3: Both negative numbers
    a = -8'd3; b = -8'd5;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 4: Zero multiplication
    a = 8'd0; b = 8'd7;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 5: Maximum positive number
    a = 8'd127; b = 8'd1;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 6: Maximum negative number
    a = -8'd128; b = 8'd1;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 7: Large positive multiplication
    a = 8'd15; b = 8'd15;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 8: Large negative multiplication
    a = -8'd15; b = 8'd15;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 9: Edge case - max positive * max positive
    a = 8'd127; b = 8'd127;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 10: Edge case - max negative * max negative
    a = -8'd128; b = -8'd128;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 11: Powers of 2
    a = 8'd8; b = 8'd4;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 12: Negative powers of 2
    a = -8'd8; b = 8'd4;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");

    // Test case 13: Multiplication by 1
    a = 8'd42; b = 8'd1;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 14: Multiplication by -1
    a = 8'd42; b = -8'd1;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 15: Small negative × small positive
    a = -8'd7; b = 8'd3;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 16: Medium values
    a = 8'd64; b = 8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 17: Medium negative values
    a = -8'd64; b = 8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 18: Both medium negative
    a = -8'd32; b = -8'd4;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 19: Larger multiplication
    a = 8'd100; b = 8'd50;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 20: Edge case near max positive
    a = 8'd126; b = 8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 21: Edge case near max negative
    a = -8'd127; b = 8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 22: Max negative × small positive
    a = -8'd128; b = 8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 23: Max positive × small negative
    a = 8'd127; b = -8'd2;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 24: Zero × negative
    a = 8'd0; b = -8'd25;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 25: Commutative property test 1
    a = 8'd12; b = 8'd7;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 26: Commutative property test 2 (swapped)
    a = 8'd7; b = 8'd12;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 27: Random mid-range values
    a = 8'd37; b = 8'd23;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 28: Random with negative
    a = -8'd37; b = 8'd23;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 29: Both random negative
    a = -8'd29; b = -8'd11;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    // Test case 30: Final edge case
    a = 8'd63; b = 8'd63;
    #10;
    $display("%0t\t %d\t\t %d\t\t %d\t\t %d\t\t %s", 
             $time, a, b, y, expected, (y == expected) ? "PASS" : "FAIL");
    
    $display("\nTestbench completed with 30 test cases!");
    $display("Waveform saved to multiplier_tb.vcd");
    $finish;
end

endmodule