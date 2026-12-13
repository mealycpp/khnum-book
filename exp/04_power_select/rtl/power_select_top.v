// power_select_top.v -- NUT-1 power switching: SW[3:0] names one of 16 loads,
//   and exactly that load's power lamp lights              NUT-GSE-004-R1, R2
module power_select_top (
    input  [3:0]  SW,
    output [15:0] LED
);
    decoder4x16 u_dec (.a(SW), .y(LED));
endmodule
