// bin2gray4.v -- Gray code: neighbors differ in one bit
module bin2gray4 (
    input  [3:0] b,
    output [3:0] g
);
    assign g = b ^ (b >> 1);
endmodule
