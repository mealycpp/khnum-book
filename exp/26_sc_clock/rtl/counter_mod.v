// counter_mod.v -- a mod-N counter with enable, clear and a carry for the next stage
//   counts 0 .. N-1 on each clock where en is 1; carry is 1 when it wraps
module counter_mod #(
    parameter N = 10,
    parameter W = 4                   // bits: enough to hold N-1
)(
    input  wire         clk,
    input  wire         en,
    input  wire         clr,          // clear wins over en
    output reg  [W-1:0] q = 0,
    output wire         carry         // the next stage steps: en, no clear, and q == N-1
);
    assign carry = en & ~clr & (q == N - 1);
    always @(posedge clk) begin
        if (clr)     q <= 0;
        else if (en) q <= (q == N - 1) ? {W{1'b0}} : q + 1'b1;
    end
endmodule
