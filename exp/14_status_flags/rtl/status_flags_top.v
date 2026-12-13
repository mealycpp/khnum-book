// status_flags_top.v -- one decimal telemetry digit with its status flags
//   SW[3:0] = the digit            SW[15] = BLANK: inhibit the display
//   SW[14]  = STALE: data is old, light the dot
//   SW[13]  = LAMP TEST: every segment, dot, digit and LED on, whatever else is set
//   LED[3:0] = SW[3:0] in binary   LED[15] = INVALID: 10..15 is not a decimal digit
module status_flags_top (
    input  [15:0] SW,
    output [15:0] LED,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire       bad;
    wire [6:0] seg_n;          // the pattern when no lamp test is running
    bcd_valid  u_chk   (.d(SW[3:0]), .bad(bad));
    sseg_blank u_digit (.hex(SW[3:0]), .blank(SW[15] | bad), .seg(seg_n));

    wire test = SW[13];
    assign SEG = test ? 7'b000_0000 : seg_n;                 // R5 overrides everything
    assign DP  = test ? 1'b0        : ~SW[14];               // active low: 0 lights the dot
    assign AN  = test ? 8'b0000_0000 : 8'b1111_1110;         // lamp test: all eight digits
    assign LED = test ? 16'hFFFF : {bad, 11'b0, SW[3:0]};
endmodule
