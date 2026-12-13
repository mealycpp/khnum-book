// bcd_valid.v -- flag a nibble that is not a decimal digit
module bcd_valid (
    input  [3:0] d,
    output bad          // 1 for A..F
);
    assign bad = (d > 4'd9);
endmodule
