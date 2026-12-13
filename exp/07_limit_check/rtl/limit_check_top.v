// limit_check_top.v -- NUT-1 telemetry limit checker
//   reading r = SW[3:0], low limit = SW[7:4], high limit = SW[11:8],
//   ground prediction = SW[15:12]
//   LED[0]  = BELOW LOW      r <  low                         R1
//   LED[1]  = IN LIMITS      low <= r <= high                 R1, R2
//   LED[2]  = ABOVE HIGH     r >  high                        R1
//   LED[3]  = LIMIT TABLE ERROR: low > high                   R3
//   LED[15] = PREDICTION MATCH: r equals the ground prediction R4
module limit_check_top (
    input  [15:0] SW,
    output [15:0] LED
);
    wire [3:0] r  = SW[3:0];
    wire [3:0] lo = SW[7:4];
    wire [3:0] hi = SW[11:8];
    wire below, above, bad;
    wire lo_eq, lo_gt, hi_lt, hi_eq, t_lt, t_eq;   // comparator outputs not used here

    cmp4 u_lo  (.a(r),  .b(lo), .lt(below), .eq(lo_eq), .gt(lo_gt));
    cmp4 u_hi  (.a(r),  .b(hi), .lt(hi_lt), .eq(hi_eq), .gt(above));
    cmp4 u_tab (.a(lo), .b(hi), .lt(t_lt),  .eq(t_eq),  .gt(bad));
    eqN #(.N(4)) u_pred (.a(r), .b(SW[15:12]), .eq(LED[15]));

    assign LED[0]    = below;
    assign LED[1]    = ~below & ~above;
    assign LED[2]    = above;
    assign LED[3]    = bad;
    assign LED[14:4] = 11'b0;            // unused lamps stay dark
endmodule
