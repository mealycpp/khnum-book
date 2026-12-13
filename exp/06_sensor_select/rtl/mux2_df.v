// mux2_df.v -- 2:1 mux, dataflow
module mux2_df (
    input  a, b, sel,
    output y
);
    assign y = sel ? b : a;
endmodule
