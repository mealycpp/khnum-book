// checksum_top.v -- NUT-1 checksum adder: add the next byte into the running sum
//   running sum = SW[7:0], next byte = SW[15:8], carry in = BTNC
//   LED[7:0] = new sum (mod 256)   R1      LED[8] = carry out   R2
module checksum_top (
    input  [15:0] SW,
    input         BTNC,
    output [8:0]  LED
);
    rippleN #(.N(8)) u_add (
        .a(SW[7:0]), .b(SW[15:8]), .cin(BTNC),
        .sum(LED[7:0]), .cout(LED[8])
    );
endmodule
