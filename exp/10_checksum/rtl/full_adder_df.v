// full_adder_df.v -- full adder from its two equations
module full_adder_df (
    input  a, b, cin,
    output s, co
);
    assign s  = a ^ b ^ cin;
    assign co = (a & b) | (a & cin) | (b & cin);
endmodule
