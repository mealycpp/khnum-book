// sc_clock_top.v -- NUT-1 spacecraft clock, HH.MM.SS, 24-hour, with set buttons
//   BTNU held = hours step at 4 Hz    BTNR held = minutes step at 4 Hz    BTNC held = seconds stay 00
//   display: "  HH.MM.SS"
module sc_clock_top #(
    parameter TICK    = 100_000_000,          // clocks per second
    parameter SET     = 25_000_000,           // clocks per set step: 4 Hz
    parameter SEL_LSB = 17
)(
    input        CLK100MHZ,
    input        BTNU, BTNR, BTNC,
    output [6:0] SEG,
    output       DP,
    output [7:0] AN
);
    wire sec, set;
    tick_gen #(.DIV(TICK)) u_sec (.clk(CLK100MHZ), .tick(sec));
    tick_gen #(.DIV(SET))  u_set (.clk(CLK100MHZ), .tick(set));

    wire [3:0] s0, s1, m0, m1;
    wire cs0, cs1, cm0, cm1;
    counter_mod #(.N(10), .W(4)) u_s0 (.clk(CLK100MHZ), .en(sec),  .clr(BTNC), .q(s0), .carry(cs0));
    counter_mod #(.N(6),  .W(4)) u_s1 (.clk(CLK100MHZ), .en(cs0),  .clr(BTNC), .q(s1), .carry(cs1));
    wire set_m = set & BTNR;
    counter_mod #(.N(10), .W(4)) u_m0 (.clk(CLK100MHZ), .en(cs1 | set_m), .clr(1'b0), .q(m0), .carry(cm0));
    counter_mod #(.N(6),  .W(4)) u_m1 (.clk(CLK100MHZ), .en(cm0),         .clr(1'b0), .q(m1), .carry(cm1));

    // hours: two BCD digits that wrap at 23, not at 99, so a plain mod-N pair will not do
    reg  [3:0] h0 = 4'd0, h1 = 4'd0;
    wire h_en   = (cm1 & ~set_m) | (set & BTNU);   // setting minutes never carries into hours
    wire h_last = (h1 == 4'd2) && (h0 == 4'd3);
    always @(posedge CLK100MHZ) begin
        if (h_en) begin
            if (h_last)            begin h1 <= 4'd0; h0 <= 4'd0; end
            else if (h0 == 4'd9)   begin h1 <= h1 + 1'b1; h0 <= 4'd0; end
            else                   h0 <= h0 + 1'b1;
        end
    end

    display8 #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ),
        .hex({8'h00, h1, h0, m1, m0, s1, s0}),
        .blank(8'b1100_0000),
        .dp_on(8'b0001_0100),                    // HH.MM.SS
        .seg(SEG), .dp(DP), .an(AN));
endmodule
