// tick_gen.v -- a one-clock pulse every DIV clocks: slow time from a fast clock
//   DIV = 10_000_000 at 100 MHz gives 10 ticks a second. DIV must be 2 or more.
module tick_gen #(
    parameter DIV = 10_000_000
)(
    input  wire clk,
    output reg  tick = 1'b0          // high for exactly one clock
);
    reg [$clog2(DIV)-1:0] n = 0;     // counts 0 .. DIV-1
    always @(posedge clk) begin
        if (n == DIV - 1) begin
            n    <= 0;
            tick <= 1'b1;
        end else begin
            n    <= n + 1'b1;
            tick <= 1'b0;
        end
    end
endmodule
