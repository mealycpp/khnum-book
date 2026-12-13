// display8_raw.v -- the eight-digit driver, but each digit gets its own raw
// segment pattern instead of a hex value: any glyph you can draw, it can show
module display8_raw #(
    parameter SEL_LSB = 17
)(
    input  wire        clk,
    input  wire [55:0] glyphs,      // digit 7 = glyphs[55:49] ... digit 0 = glyphs[6:0]
    output wire [6:0]  seg,         // {g,f,e,d,c,b,a}, active low
    output wire        dp,
    output wire [7:0]  an
);
    reg [SEL_LSB+2:0] refresh = 0;
    always @(posedge clk) refresh <= refresh + 1'b1;
    wire [2:0] sel = refresh[SEL_LSB+2:SEL_LSB];
    assign an  = ~(8'b1 << sel);
    assign seg = glyphs[7*sel +: 7];
    assign dp  = 1'b1;
endmodule
