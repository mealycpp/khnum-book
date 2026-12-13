// met_top.v -- NUT-1 mission elapsed time, MM.SS, from four mod-N counters in a chain
//   display: "t   MM.SS"     SW[0] = hold     BTNC held = clear to 00.00
//   LED[0] = RUNNING
module met_top #(
    parameter TICK    = 100_000_000,       // clocks per second
    parameter SEL_LSB = 17
)(
    input        CLK100MHZ,
    input  [0:0] SW,
    input        BTNC,
    output [0:0] LED,
    output [6:0] SEG,
    output       DP,
    output [7:0] AN
);
    wire sec;
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(sec));

    wire run = ~SW[0];
    wire [3:0] s0, s1, m0, m1;
    wire c0, c1, c2, c3;
    // each stage steps when the one below it wraps: 9 -> 0 carries, 5 -> 0 carries
    counter_mod #(.N(10), .W(4)) u_s0 (.clk(CLK100MHZ), .en(sec & run), .clr(BTNC), .q(s0), .carry(c0));
    counter_mod #(.N(6),  .W(4)) u_s1 (.clk(CLK100MHZ), .en(c0),        .clr(BTNC), .q(s1), .carry(c1));
    counter_mod #(.N(10), .W(4)) u_m0 (.clk(CLK100MHZ), .en(c1),        .clr(BTNC), .q(m0), .carry(c2));
    counter_mod #(.N(6),  .W(4)) u_m1 (.clk(CLK100MHZ), .en(c2),        .clr(BTNC), .q(m1), .carry(c3));

    wire [6:0] g_m1, g_m0, g_s1, g_s0;
    sseg_hex u_h3 (.hex(m1), .seg(g_m1));
    sseg_hex u_h2 (.hex(m0), .seg(g_m0));
    sseg_hex u_h1 (.hex(s1), .seg(g_s1));
    sseg_hex u_h0 (.hex(s0), .seg(g_s0));

    localparam [6:0] G_t = 7'b000_0111, G_OFF = 7'b111_1111;
    display8_glyph #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ),
        .glyphs({G_t, G_OFF, G_OFF, G_OFF, g_m1, g_m0, g_s1, g_s0}),
        .dp_on(8'b0000_0100),                      // the dot after the minutes
        .seg(SEG), .dp(DP), .an(AN));

    assign LED[0] = run;
endmodule
