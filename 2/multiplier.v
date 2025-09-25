`timescale 1ns/1ps
module multiplier #(
    parameter width = 8
)(
    input  wire [width-1:0]      a,
    input  wire [width-1:0]      b,
    output wire [(2*width)-1:0]  y
);
    localparam N  = width;
    localparam W2 = 2*width;

    // pp[r][c] = a[c] * b[r]
    // Complement if r==N-1 or c==N-1 (sign row/column), except (N-1,N-1)
    wire [N-1:0] pp [0:N-1];

    genvar r, c;
    generate
        for (r = 0; r < N; r = r + 1) begin : gen_pp_rows
            for (c = 0; c < N; c = c + 1) begin : gen_pp_cols
                if (r == N-1 && c == N-1) begin
                    // A_{N-1}B_{N-1} : NOT complemented
                    and_diy  #(.width(1)) u_and_pp (.a(a[c]), .b(b[r]), .y(pp[r][c]));
                end else if (r == N-1 || c == N-1) begin
                    // Sign row/column terms : COMPLEMENTED
                    nand_diy #(.width(1)) u_nand_pp (.a(a[c]), .b(b[r]), .y(pp[r][c]));
                end else begin
                    // Regular terms
                    and_diy  #(.width(1)) u_and_pp (.a(a[c]), .b(b[r]), .y(pp[r][c]));
                end
            end
        end
    endgenerate


    wire [W2-1:0] row_sh [0:N-1];

    generate
        for (r = 0; r < N; r = r + 1) begin : gen_shift_rows
            // lower zeros
            for (c = 0; c < r; c = c + 1) begin : gen_lowz
                assign row_sh[r][c] = 1'b0;
            end
            // N pp bits starting at bit r
            for (c = 0; c < N; c = c + 1) begin : gen_place
                assign row_sh[r][r + c] = pp[r][c];
            end
            // upper zeros
            for (c = r + N; c < W2; c = c + 1) begin : gen_highz
                assign row_sh[r][c] = 1'b0;
            end
        end
    endgenerate


    wire [W2-1:0] acc [0:N-1];
    assign acc[0] = row_sh[0];

    genvar k, i;
    generate
        for (k = 1; k < N; k = k + 1) begin : gen_add_rows
            wire [W2-1:0] s;
            wire [W2-1:0] carry;

            // bit 0
            half_adder HA0 (
                .a(acc[k-1][0]),
                .b(row_sh[k][0]),
                .sum(s[0]),
                .carry(carry[0])
            );

            for (i = 1; i < W2; i = i + 1) begin : gen_rca_bits
                full_adder FAi (
                    .a   (acc[k-1][i]),
                    .b   (row_sh[k][i]),
                    .cin (carry[i-1]),
                    .sum (s[i]),
                    .cout(carry[i])
                );
            end

            assign acc[k] = s; 
        end
    endgenerate

    wire [W2-1:0] sum_corr;
    wire [W2-1:0] c_corr;

    // bit 0
    half_adder HA_corr0 (
        .a(acc[N-1][0]),
        .b(1'b0),
        .sum(sum_corr[0]),
        .carry(c_corr[0])
    );

    generate
        for (i = 1; i < W2; i = i + 1) begin : gen_corr_bits
            wire zbit = (i == N) ? 1'b1 :
                        (i == (W2-1)) ? 1'b1 : 1'b0;

            full_adder FA_corr (
                .a   (acc[N-1][i]),
                .b   (zbit),
                .cin (c_corr[i-1]),
                .sum (sum_corr[i]),
                .cout(c_corr[i])
            );
        end
    endgenerate
    assign y = sum_corr;

endmodule
