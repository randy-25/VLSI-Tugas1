`timescale 1ns/1ps
module or_diy #(
    parameter width = 32
)(
    input [width-1:0] a,
    input [width-1:0] b,
    output [width-1:0] y
);
    assign y = a | b;
endmodule                   