// delta_v_top.v -- NUT-1 signed velocity update, 4-bit two's complement (-8..+7)
//   velocity v = SW[3:0], burn dv = SW[7:4], SW[15] = 0 add the burn / 1 subtract it
//   LED[3:0] = new velocity                  R1
//   LED[12]  = carry (NOT-borrow on subtract) R4
//   LED[13]  = ZERO     LED[14] = NEGATIVE    R3
//   LED[15]  = OVERFLOW: do not trust LED[3:0] R2
module delta_v_top (
    input  [15:0] SW,
    output [15:0] LED
);
    wire [3:0] a = SW[3:0];
    wire [3:0] b = SW[7:4];
    wire       m = SW[15];
    wire [3:0] r;
    wire       cout, zero, neg;

    addsub4 u_as   (.a(a), .b(b), .m(m), .r(r), .cout(cout));
    flags4  u_flag (.a(r), .zero(zero), .neg(neg));

    // overflow: both numbers going in have the same sign (after b is flipped
    // for a subtract), and the result has the other sign
    wire bs  = b[3] ^ m;
    wire ovf = (a[3] == bs) && (r[3] != a[3]);

    assign LED[3:0]  = r;
    assign LED[11:4] = 8'b0;
    assign LED[12]   = cout;
    assign LED[13]   = zero;
    assign LED[14]   = neg;
    assign LED[15]   = ovf;
endmodule
