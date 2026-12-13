// time_base_top.v -- NUT-1 mission time base: a 10 Hz tick and a 1 Hz tick from the 100 MHz clock
//   LED[7:4] = deciseconds, 0..9                      R2
//   LED[0]   = HEARTBEAT: changes state once a second  R4
module time_base_top #(
    parameter TICK = 10_000_000           // clocks per 10 Hz tick
)(
    input         CLK100MHZ,
    output [15:0] LED
);
    wire t10;                                       // 10 Hz: one clock wide     R1
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(t10));

    reg [3:0] ds = 4'd0;                            // deciseconds
    wire      t1 = t10 & (ds == 4'd9);              // 1 Hz: the tick that wraps ds   R3
    reg       beat = 1'b0;

    always @(posedge CLK100MHZ) begin
        if (t10) ds <= (ds == 4'd9) ? 4'd0 : ds + 1'b1;
        if (t1)  beat <= ~beat;
    end

    assign LED = {8'b0, ds, 3'b0, beat};            // R5: the rest stay dark
endmodule
