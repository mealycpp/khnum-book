// mux4.v -- 4:1 mux, behavioral case
module mux4 (
    input  [3:0] d,      // d[0]..d[3]: the four candidates
    input  [1:0] sel,
    output reg   y
);
    always @(*) begin
        case (sel)
            2'b00:   y = d[0];
            2'b01:   y = d[1];
            2'b10:   y = d[2];
            default: y = d[3];   // covers 11 -- and x/z
        endcase
    end
endmodule
