`timescale 1ns/1ps
module half_adder(
    input [1-1:0] a,
    input [1-1:0] b,
    output [1-1:0] sum,
    output [1-1:0] carry
);
    xor_diy #(
        .width(1)
    ) u_xor (
        .a(a),
        .b(b),
        .y(sum)
    );

    and_diy #(
        .width(1)
    ) u_and (
        .a(a),
        .b(b),
        .y(carry)
    );
endmodule