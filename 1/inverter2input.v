module inverter2input #(
    parameter width = 32
)(
    input [width-1:0] in1,
    input [width-1:0] in2,
    output [width-1:0] out1,
    output [width-1:0] out2
);
    assign out1 = ~in1;
    assign out2 = ~in2;
endmodule