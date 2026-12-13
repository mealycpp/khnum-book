// parity_gen8.v -- even-parity bit for an 8-bit word
module parity_gen8 (
    input  [7:0] d,
    output p          // makes the 9-bit word hold an even 1-count
);
    assign p = ^d;
endmodule
