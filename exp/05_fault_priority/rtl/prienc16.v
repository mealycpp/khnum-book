// prienc16.v -- 16-input priority encoder: the highest raised input wins
module prienc16 (
    input      [15:0] r,       // r[15] outranks them all
    output reg [3:0]  y,       // number of the winner
    output reg        valid    // 0 = nobody is asking
);
    integer i;
    always @(*) begin
        y = 4'd0; valid = 1'b0;             // safe values first: no latch
        for (i = 0; i < 16; i = i + 1)      // walk upward: the last hit is the highest
            if (r[i]) begin
                y = i[3:0]; valid = 1'b1;   // i counts 0..15: its low 4 bits are the number
            end
    end
endmodule
