// eqN.v -- N-bit equality: XNOR the bits, AND the answers
module eqN #(
    parameter N = 8
)(
    input  [N-1:0] a, b,
    output eq
);
    wire [N-1:0] same;

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : cmp
            assign same[i] = ~(a[i] ^ b[i]);
        end
    endgenerate

    assign eq = &same;
endmodule
