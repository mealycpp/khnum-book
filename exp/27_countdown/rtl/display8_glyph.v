// display8_glyph.v -- the eight-digit driver for raw glyphs, with a dot per digit
//   glyphs: digit 7 = glyphs[55:49] ... digit 0 = glyphs[6:0], each {g,f,e,d,c,b,a} active low
module display8_glyph #(
    parameter SEL_LSB = 17
)(
    input  wire        clk,
    input  wire [55:0] glyphs,
    input  wire [7:0]  dp_on,       // 1 = that digit's dot is lit
    output wire [6:0]  seg,
    output wire        dp,
    output wire [7:0]  an
);
    reg [SEL_LSB+2:0] refresh = 0;
    always @(posedge clk) refresh <= refresh + 1'b1;
    wire [2:0] sel = refresh[SEL_LSB+2:SEL_LSB];
    assign an  = ~(8'b1 << sel);
    assign seg = glyphs[7*sel +: 7];
    assign dp  = ~dp_on[sel];
endmodule
