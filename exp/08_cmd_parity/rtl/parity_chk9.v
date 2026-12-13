// parity_chk9.v -- receiver side: flag a corrupted word
module parity_chk9 (
    input  [7:0] d,
    input        p,     // the parity bit that traveled with d
    output       err    // 1 = the 9 bits do not add up
);
    assign err = (^d) ^ p;
endmodule
