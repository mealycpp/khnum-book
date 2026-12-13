// sequencer_top.v -- NUT-1 power-up sequencer: a ring counter and a Johnson counter
//   LED[7:0]  = ring: which of 8 subsystems has its turn, one at a time   R1, R2
//   LED[15:8] = Johnson: 8 power rails come up one by one, then go down    R3
//   SW[0] = run (up) or hold (down), one step per 10 Hz tick               R4
module sequencer_top #(
    parameter TICK = 10_000_000
)(
    input         CLK100MHZ,
    input  [0:0]  SW,
    output [15:0] LED
);
    wire tick;
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(tick));

    reg [7:0] ring = 8'b0000_0001;          // exactly one 1, from power-up on
    reg [7:0] john = 8'b0000_0000;

    always @(posedge CLK100MHZ) begin
        if (tick && SW[0]) begin
            ring <= {ring[6:0], ring[7]};   // rotate: the 1 walks left and wraps
            john <= {john[6:0], ~john[7]};  // shift in the inverse of the top bit
        end
    end

    assign LED = {john, ring};
endmodule
