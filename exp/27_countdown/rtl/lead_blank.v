// lead_blank.v -- which digits of a decimal number are leading zeros (and so stay dark)
//   bcd holds D digits, the top digit first; digit 0 always shows
module lead_blank #(
    parameter D = 4
)(
    input  [4*D-1:0] bcd,
    output [D-1:0]   blank
);
    genvar k;
    generate
        for (k = D - 1; k >= 1; k = k - 1) begin : g
            if (k == D - 1) begin : top           // the top digit: dark if it is 0
                assign blank[k] = (bcd[4*k +: 4] == 4'd0);
            end else begin : below                // below it: dark if 0 and everything above is dark
                assign blank[k] = blank[k+1] & (bcd[4*k +: 4] == 4'd0);
            end
        end
    endgenerate
    assign blank[0] = 1'b0;
endmodule
