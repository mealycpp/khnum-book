`timescale 1ns/1ps
// display_model.v -- the eight-digit display, modelled for testbenches.
// It watches AN, SEG and DP the way your eye does and remembers what each
// digit showed last.  text holds 8 characters, digit 7 (left) first.
module display_model (
    input      [7:0]  an,          // active low, one digit at a time
    input      [6:0]  seg,         // {g,f,e,d,c,b,a}, active low
    input             dp,          // active low
    output reg [63:0] text,        // what you would read off the board
    output reg [7:0]  dots         // 1 = that digit's dot is lit
);
    initial begin text = "????????"; dots = 8'b0; end

    // turn a segment pattern back into the character it shows
    function [7:0] to_char(input [6:0] s);
        case (s)
            7'b1000000: to_char = "0";   7'b1111001: to_char = "1";
            7'b0100100: to_char = "2";   7'b0110000: to_char = "3";
            7'b0011001: to_char = "4";   7'b0010010: to_char = "5";
            7'b0000010: to_char = "6";   7'b1111000: to_char = "7";
            7'b0000000: to_char = "8";   7'b0010000: to_char = "9";
            7'b0001000: to_char = "A";   7'b0000011: to_char = "b";
            7'b1000110: to_char = "C";   7'b0100001: to_char = "d";
            7'b0000110: to_char = "E";   7'b0001110: to_char = "F";
            7'b1000010: to_char = "G";   7'b0001001: to_char = "H";
            7'b1000111: to_char = "L";   7'b0001100: to_char = "P";
            7'b0000111: to_char = "t";   7'b0111111: to_char = "-";
            7'b0101011: to_char = "n";   7'b1000001: to_char = "U";
            7'b0100011: to_char = "o";   7'b0100111: to_char = "c";
            7'b0101111: to_char = "r";   7'b0010001: to_char = "y";
            7'b1111111: to_char = " ";
            default:    to_char = "?";   // a pattern that is no character
        endcase
    endfunction

    // AN and SEG change together, but not in the same instant: if the model
    // read at once it could pair the new pattern with the old digit. So it waits
    // 1 ns for both to settle, the way your eye only sees the steady picture.
    integer k;
    always @(an or seg or dp) begin
        #1;
        for (k = 0; k < 8; k = k + 1)
            if (an == ~(8'b1 << k)) begin          // exactly digit k is on
                text[8*k +: 8] = to_char(seg);
                dots[k]        = ~dp;
            end
    end
endmodule
