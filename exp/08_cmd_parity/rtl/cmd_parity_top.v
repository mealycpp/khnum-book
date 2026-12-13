// cmd_parity_top.v -- NUT-1 command parity
//   command byte = SW[7:0], parity bit that arrived with it = SW[8]
//   LED[0]  = parity bit to send, reduction XOR                R1
//   LED[1]  = parity bit to send, XOR tree (second design)     R2
//   LED[15] = PARITY ERROR: the 9 received bits do not add up  R3
module cmd_parity_top (
    input  [8:0]  SW,
    output [15:0] LED
);
    parity_gen8  u_gen  (.d(SW[7:0]), .p(LED[0]));
    parity_tree8 u_tree (.a(SW[7:0]), .p(LED[1]));
    parity_chk9  u_chk  (.d(SW[7:0]), .p(SW[8]), .err(LED[15]));
    assign LED[14:2] = 13'b0;
endmodule
