// array_angle_top.v -- NUT-1 solar array angle from a 4-bit Gray-coded shaft encoder
//   16 positions, 22.5 degrees apart
//   SW[3:0] = Gray code read from the encoder  -> LED[3:0] = position number   R1
//   SW[7:4] = commanded position number        -> LED[7:4] = its Gray code     R2
//   LED[11:8] = the commanded position sent to Gray and back again
//   LED[15]   = ROUND TRIP OK                                                  R3
module array_angle_top (
    input  [7:0]  SW,
    output [15:0] LED
);
    wire [3:0] pos, gcmd, back;

    gray2bin4 u_read (.g(SW[3:0]), .b(pos));
    bin2gray4 u_cmd  (.b(SW[7:4]), .g(gcmd));
    gray2bin4 u_back (.g(gcmd),    .b(back));

    assign LED[3:0]   = pos;
    assign LED[7:4]   = gcmd;
    assign LED[11:8]  = back;
    assign LED[14:12] = 3'b0;
    assign LED[15]    = (back == SW[7:4]);
endmodule
