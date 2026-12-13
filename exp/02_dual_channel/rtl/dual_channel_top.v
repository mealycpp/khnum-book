// dual_channel_top.v -- NUT-1 dual-channel discretes
//   The same four discretes arrive on two separate harnesses, A and B.
//   A = SW[3:0], B = SW[7:4]
//   LED[3:0]   = A & B     confirmed: high on both channels      R1
//   LED[7:4]   = A | B     high on at least one channel          R2
//   LED[11:8]  = A ^ B     miscompare: the channels disagree     R3
//   LED[15:12] = ~(A ^ B)  the channels agree                    R4
module dual_channel_top (
    input  [7:0]  SW,
    output [15:0] LED
);
    bitops4 u_ops (
        .a(SW[3:0]), .b(SW[7:4]),
        .y_and (LED[3:0]),
        .y_or  (LED[7:4]),
        .y_xor (LED[11:8]),
        .y_xnor(LED[15:12])
    );
endmodule
