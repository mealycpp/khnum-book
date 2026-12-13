// hk_panel_top.v -- NUT-1 housekeeping panel: four event counters, 00..99 each, side by side
//   SW[k] = event line k (one event per 10 Hz tick while up)    SW[15] = clear all four
//   display: counter 3 on digits 7-6 ... counter 0 on digits 1-0, dots between them
//   LED[3:0] = which event lines are active
module hk_panel_top #(
    parameter TICK    = 10_000_000,
    parameter SEL_LSB = 17
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    output [3:0]  LED,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire tick;
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(tick));

    wire [31:0] digits;                     // 8 BCD digits, counter 3 at the top
    genvar k;
    generate
        for (k = 0; k < 4; k = k + 1) begin : hk
            wire c_lo, c_hi;
            counter_mod #(.N(10), .W(4)) u_lo (.clk(CLK100MHZ), .en(tick & SW[k]), .clr(SW[15]),
                                               .q(digits[8*k +: 4]),     .carry(c_lo));
            counter_mod #(.N(10), .W(4)) u_hi (.clk(CLK100MHZ), .en(c_lo),         .clr(SW[15]),
                                               .q(digits[8*k + 4 +: 4]), .carry(c_hi));
        end
    endgenerate

    display8 #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ), .hex(digits), .blank(8'b0000_0000),
        .dp_on(8'b0101_0100),                // dots after digits 6, 4 and 2
        .seg(SEG), .dp(DP), .an(AN));

    assign LED = SW[3:0];
endmodule
