// bin2bcd.v -- binary to decimal digits by double dabble (shift and add 3)
//   W bits in, D decimal digits out: bcd = {digit D-1, ..., digit 0}, 4 bits each
module bin2bcd #(
    parameter W = 10,                 // width of the binary number
    parameter D = 4                   // decimal digits: 10 bits need 4 (up to 1023)
)(
    input      [W-1:0]   bin,
    output reg [4*D-1:0] bcd
);
    integer i, k;
    reg [4*D+W-1:0] work;             // {decimal digits, binary number}
    always @(*) begin
        work = {{(4*D){1'b0}}, bin};
        for (i = 0; i < W; i = i + 1) begin
            // before every shift, any decimal digit of 5 or more gets 3 added
            for (k = 0; k < D; k = k + 1)
                if (work[W + 4*k +: 4] >= 4'd5)
                    work[W + 4*k +: 4] = work[W + 4*k +: 4] + 4'd3;
            work = work << 1;
        end
        bcd = work[4*D+W-1 -: 4*D];
    end
endmodule
