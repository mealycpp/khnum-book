// gray_events_top.v -- NUT-1 event counter that is safe to read at any moment: it counts in Gray code
//   SW[0] = the event line: one event per 10 Hz tick while it is up
//   LED[3:0] = the Gray register itself    R1, R3
//   LED[7:4] = its value in binary         R2
module gray_events_top #(
    parameter TICK = 10_000_000
)(
    input        CLK100MHZ,
    input  [0:0] SW,
    output [7:0] LED
);
    wire tick;
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(tick));

    reg  [3:0] g = 4'b0000;                 // the register holds Gray code, not binary
    wire [3:0] b, g_next;
    gray2bin4 u_dec (.g(g), .b(b));          // experiment 9's converters, reused
    bin2gray4 u_enc (.b(b + 4'd1), .g(g_next));

    always @(posedge CLK100MHZ)
        if (tick && SW[0]) g <= g_next;     // one register load: only one bit flips

    assign LED = {b, g};
endmodule
