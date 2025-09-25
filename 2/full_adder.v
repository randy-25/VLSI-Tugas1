`timescale 1ns/1ps
module full_adder(
    input  [1-1:0] a,
    input  [1-1:0] b,
    input  [1-1:0] cin,
    output [1-1:0] sum,
    output [1-1:0] cout
);
    wire [1-1:0] axorb;
    wire [1-1:0] aandb;
    wire [1-1:0] axorbcin;

    xor_diy #(
        .width(1)
    ) xor1 (
        .a(a),
        .b(b),
        .y(axorb)
    );

    xor_diy #(
        .width(1)
    ) xor2 (
        .a(axorb),
        .b(cin),
        .y(sum)
    );

    and_diy #(
        .width(1)
    ) and1 (
        .a(a),
        .b(b),
        .y(aandb)
    );

    and_diy #(
        .width(1)
    ) and2 (
        .a(axorb),
        .b(cin),
        .y(axorbcin)
    );

    or_diy #(
        .width(1)
    ) or1 (
        .a(aandb),
        .b(axorbcin),
        .y(cout)
    );
endmodule