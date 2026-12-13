// flags4.v -- two status flags every ALU carries
module flags4 (
    input  [3:0] a,
    output zero,      // every bit is 0
    output neg       // MSB, read as two's-complement sign
);
    assign zero = ~|a;
    assign neg  = a[3];
endmodule
