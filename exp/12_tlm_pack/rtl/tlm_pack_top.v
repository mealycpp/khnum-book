// tlm_pack_top.v -- NUT-1 telemetry field packing: move a field 0 to 3 places
//   byte = SW[7:0], amount = SW[11:10]
//   LED[7:0]   = the byte rotated left: no bit is lost            R1
//   LED[11:8]  = SW[3:0] << amount: zeros enter on the right       R2
//   LED[15:12] = SW[3:0] >> amount: zeros enter on the left        R3
module tlm_pack_top (
    input  [11:0] SW,
    output [15:0] LED
);
    wire [1:0] s = SW[11:10];
    rotl8   u_rot (.a(SW[7:0]), .s(s), .y(LED[7:0]));
    shifts4 u_sh  (.a(SW[3:0]), .s(s), .l(LED[11:8]), .r(LED[15:12]));
endmodule
