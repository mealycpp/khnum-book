// beacon_top.v -- NUT-1's beacon: its callsign and mode scroll across the eight digits
//   SW[0] = hold the beacon still    SW[1] = scroll the other way
module beacon_top #(
    parameter SEL_LSB = 17,
    parameter STEP    = 30_000_000       // clocks per scroll step: 0.3 s at 100 MHz
)(
    input        CLK100MHZ,
    input  [1:0] SW,
    output [6:0] SEG,
    output       DP,
    output [7:0] AN
);
    localparam [4:0] LEN = 5'd24;         // characters in the message
    localparam [8*LEN-1:0] MSG = "nUt-1  bEACon  SAFE     ";

    // one character of the message, by position (0 = the first character)
    function [7:0] char_at(input [4:0] i);
        char_at = MSG[8*(LEN - 1 - i) +: 8];
    endfunction

    // the seven-segment alphabet: a character in, an active-low pattern out.
    // K, M, V, W and X have no shape on seven segments; that is why the satellite is NUT.
    function [6:0] glyph(input [7:0] c);
        case (c)                             //  gfedcba
            "1":      glyph = 7'b111_1001;
            "A":      glyph = 7'b000_1000;
            "b":      glyph = 7'b000_0011;
            "C":      glyph = 7'b100_0110;
            "E":      glyph = 7'b000_0110;
            "F":      glyph = 7'b000_1110;
            "n":      glyph = 7'b010_1011;
            "o":      glyph = 7'b010_0011;
            "S":      glyph = 7'b001_0010;   // the same shape as 5
            "t":      glyph = 7'b000_0111;
            "U":      glyph = 7'b100_0001;
            "-":      glyph = 7'b011_1111;
            default:  glyph = 7'b111_1111;   // anything else: dark
        endcase
    endfunction

    // the scroll position moves one step every STEP clocks
    reg [$clog2(STEP)-1:0] count = 0;
    reg [4:0]              pos   = 0;
    always @(posedge CLK100MHZ) begin
        if (count == STEP - 1) begin
            count <= 0;
            if (!SW[0])                                   // not held
                pos <= SW[1] ? (pos == 0 ? LEN - 1 : pos - 1)
                             : (pos == LEN - 1 ? 0 : pos + 1);
        end else
            count <= count + 1'b1;
    end

    // the eight characters in the window, digit 7 (left) = character pos.
    // A generate of assigns, not always @(*): an assign is evaluated at time 0,
    // so the very first picture is right in simulation as well as on the board.
    wire [55:0] glyphs;
    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : window
            assign glyphs[7*(7 - k) +: 7] = glyph(char_at((pos + k) % LEN));
        end
    endgenerate

    display8_raw #(.SEL_LSB(SEL_LSB)) u_disp (.clk(CLK100MHZ), .glyphs(glyphs),
                                              .seg(SEG), .dp(DP), .an(AN));
endmodule
