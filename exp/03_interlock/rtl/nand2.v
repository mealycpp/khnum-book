// nand2.v -- 2-input NAND: the universal gate
module nand2 (
    input  a, b,
    output y
);
    assign y = ~(a & b);
endmodule
