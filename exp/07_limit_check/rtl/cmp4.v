// cmp4.v -- 4-bit comparator: safe values first, then raise one output
module cmp4 (
    input      [3:0] a, b,
    output reg lt, eq, gt
);
    always @(*) begin
        lt = 1'b0; eq = 1'b0; gt = 1'b0;   // safe values first
        if      (a <  b) lt = 1'b1;
        else if (a == b) eq = 1'b1;
        else             gt = 1'b1;
    end
endmodule
