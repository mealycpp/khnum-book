// eng_units_top.v -- a raw 10-bit sensor count, in hex on the left and in decimal on the right
//   digits 7..5 = the raw count in hex           R1
//   digit 4     = dark, a gap                    R4
//   digits 3..0 = the count in decimal           R2
//                 leading zeros dark             R3
module eng_units_top #(
    parameter SEL_LSB = 17
)(
    input         CLK100MHZ,
    input  [9:0]  SW,
    output [9:0]  LED,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire [15:0] dec;
    bin2bcd #(.W(10), .D(4)) u_bcd (.bin(SW), .bcd(dec));

    // a leading zero is dark: digit k is blank when it and every digit above it are 0
    wire [3:0] lead;
    assign lead[3] = (dec[15:12] == 4'd0);
    assign lead[2] = lead[3] & (dec[11:8] == 4'd0);
    assign lead[1] = lead[2] & (dec[7:4]  == 4'd0);
    assign lead[0] = 1'b0;                          // the last digit always shows

    display8 #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ),
        .hex({2'b00, SW, 4'h0, dec}),
        .blank({4'b0001, lead}),                     // digit 4 is the gap
        .dp_on(8'b0000_0000),
        .seg(SEG), .dp(DP), .an(AN)
    );
    assign LED = SW;
endmodule
