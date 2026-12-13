// interlock_top.v -- NUT-1 interlock lamps on two arm switches
//   ARM = SW[0], ENABLE = SW[1]; one gate primitive per lamp
module interlock_top (
    input  [1:0] SW,
    output [7:0] LED
);
    wire arm = SW[0];
    wire en  = SW[1];

    not  g0 (LED[0], arm);        // SAFE: the arm switch is down        R2
    and  g1 (LED[1], arm, en);    // FIRE PERMIT: both are thrown        R1
    or   g2 (LED[2], arm, en);    // CAUTION: at least one is thrown
    nand g3 (LED[3], arm, en);    // INHIBIT: firing is blocked
    nor  g4 (LED[4], arm, en);    // ALL SAFE: neither is thrown
    xor  g5 (LED[5], arm, en);    // DISAGREE: one thrown, not the other
    xnor g6 (LED[6], arm, en);    // AGREE
    xor_from_nand g7 (.a(arm), .b(en), .y(LED[7]));   // DISAGREE again, NANDs only  R4
endmodule
