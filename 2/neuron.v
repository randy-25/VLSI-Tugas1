`timescale 1ns/1ps
// y = ReLU( w0*x0 + w1*x1 + w2*x2 + w3*x3 + b )
module neuron #(
    parameter width = 8
)(
    input  wire [width-1:0] x0, x1, x2, x3,
    input  wire [width-1:0] w0, w1, w2, w3,
    input  wire [width-1:0] b,
    output wire [18-1:0]  y_relu
);
    localparam ACCW = 18;  // accumulator width
    
    wire [2*width-1:0] p0, p1, p2, p3;      // 16-bit signed
    multiplier #(.width(width)) M0 (.a(x0), .b(w0), .y(p0));
    multiplier #(.width(width)) M1 (.a(x1), .b(w1), .y(p1));
    multiplier #(.width(width)) M2 (.a(x2), .b(w2), .y(p2));
    multiplier #(.width(width)) M3 (.a(x3), .b(w3), .y(p3));

    wire [ACCW-1:0] p0e, p1e, p2e, p3e, be;
    // -------- sign-extend 18 bit --------
    assign p0e = {{(ACCW-16){p0[15]}}, p0};
    assign p1e = {{(ACCW-16){p1[15]}}, p1};
    assign p2e = {{(ACCW-16){p2[15]}}, p2};
    assign p3e = {{(ACCW-16){p3[15]}}, p3};
    assign be  = {{(ACCW-width){b[width-1]}}, b};
    
    

    // S01 = p0e + p1e
    wire [ACCW-1:0] S01, C01;
    half_adder HA_S01_0 (.a(p0e[0]), .b(p1e[0]), .sum(S01[0]), .carry(C01[0]));
    genvar i;
    generate
        for (i=1; i<ACCW; i=i+1) begin : G_S01
            full_adder FA_S01 (.a(p0e[i]), .b(p1e[i]), .cin(C01[i-1]), .sum(S01[i]), .cout(C01[i]));
        end
    endgenerate

    // S012 = S01 + p2e
    wire [ACCW-1:0] S012, C012;
    half_adder HA_S012_0 (.a(S01[0]), .b(p2e[0]), .sum(S012[0]), .carry(C012[0]));
    generate
        for (i=1; i<ACCW; i=i+1) begin : G_S012
            full_adder FA_S012 (.a(S01[i]), .b(p2e[i]), .cin(C012[i-1]), .sum(S012[i]), .cout(C012[i]));
        end
    endgenerate

    // S0123 = S012 + p3e
    wire [ACCW-1:0] S0123, C0123;
    half_adder HA_S0123_0 (.a(S012[0]), .b(p3e[0]), .sum(S0123[0]), .carry(C0123[0]));
    generate
        for (i=1; i<ACCW; i=i+1) begin : G_S0123
            full_adder FA_S0123 (.a(S012[i]), .b(p3e[i]), .cin(C0123[i-1]), .sum(S0123[i]), .cout(C0123[i]));
        end
    endgenerate

    // SUM = S0123 + be (bias)
    wire [ACCW-1:0] SUM, CFIN;
    half_adder HA_SUM_0 (.a(S0123[0]), .b(be[0]), .sum(SUM[0]), .carry(CFIN[0]));
    generate
        for (i=1; i<ACCW; i=i+1) begin : G_SUM
            full_adder FA_SUM (.a(S0123[i]), .b(be[i]), .cin(CFIN[i-1]), .sum(SUM[i]), .cout(CFIN[i]));
        end
    endgenerate

    // -------- ReLU --------
    assign y_relu = SUM[ACCW-1] ? {ACCW{1'b0}} : SUM;  // if negative -> 0
endmodule
