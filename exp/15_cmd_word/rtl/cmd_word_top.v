// cmd_word_top.v -- a 16-bit command word and its complement on all eight digits
//   digits 3..0 = SW[15:0] in hex              R1
//   digits 7..4 = ~SW[15:0], the check copy    R2
//   the dot on digit 4 separates the halves    R3
module cmd_word_top #(
    parameter SEL_LSB = 17                 // the testbench makes this small
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    output [15:0] LED,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    display8 #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ),
        .hex({~SW, SW}),
        .blank(8'b0000_0000),
        .dp_on(8'b0001_0000),
        .seg(SEG), .dp(DP), .an(AN)
    );
    assign LED = SW;
endmodule
