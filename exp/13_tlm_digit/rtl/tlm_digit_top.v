// tlm_digit_top.v -- NUT-1 shows its 4-bit mode code as one hex digit
//   SW[3:0] = the mode code, shown on the rightmost digit      R1, R2
//   LED[3:0] = the same code in binary, for comparison          R3
module tlm_digit_top (
    input  [3:0] SW,
    output [3:0] LED,
    output [6:0] SEG,      // {g,f,e,d,c,b,a}, active low
    output       DP,       // active low
    output [7:0] AN        // digit enables, active low
);
    sseg_hex u_hex (.hex(SW), .seg(SEG));
    assign LED = SW;
    assign DP  = 1'b1;            // 1 = the dot stays dark
    assign AN  = 8'b1111_1110;    // only digit 0 (the rightmost) is on
endmodule
