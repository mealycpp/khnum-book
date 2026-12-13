// xor_from_nand.v -- XOR built from four NAND gates only
module xor_from_nand (
    input  a, b,
    output y
);
    wire n1, n2, n3;
    nand2 g1 (.a(a),  .b(b),  .y(n1));   // n1 = NOT(a AND b)
    nand2 g2 (.a(a),  .b(n1), .y(n2));
    nand2 g3 (.a(b),  .b(n1), .y(n3));
    nand2 g4 (.a(n2), .b(n3), .y(y));    // y  = a XOR b
endmodule
