// fault_priority_top.v -- NUT-1 fault annunciator
//   SW[k] = fault flag k (fault 15 is the most serious)
//   LED[3:0] = number of the most serious raised fault       R1, R3
//   LED[4]   = MASTER CAUTION: at least one fault is raised  R2
module fault_priority_top (
    input  [15:0] SW,
    output [4:0]  LED
);
    prienc16 u_enc (.r(SW), .y(LED[3:0]), .valid(LED[4]));
endmodule
