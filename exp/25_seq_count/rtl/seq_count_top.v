// seq_count_top.v -- NUT-1 packet sequence count: eight BCD digits, 00000000 to 99999999
//   SW[15] = transmitting: count while up      SW[1:0] = rate: 10/s, 1000/s, 100000/s, every clock
//   BTNC held = clear       BTNU held = preset 99999990 (a ground test of the roll-over)
module seq_count_top #(
    parameter DIV0    = 10_000_000,          // 10 per second
    parameter DIV1    = 100_000,             // 1,000 per second
    parameter DIV2    = 1_000,               // 100,000 per second
    parameter SEL_LSB = 17
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    input         BTNC, BTNU,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire r0, r1, r2;
    tick_gen #(.DIV(DIV0)) u_r0 (.clk(CLK100MHZ), .tick(r0));
    tick_gen #(.DIV(DIV1)) u_r1 (.clk(CLK100MHZ), .tick(r1));
    tick_gen #(.DIV(DIV2)) u_r2 (.clk(CLK100MHZ), .tick(r2));

    // the rate: SW[1:0] picks one of four tick sources
    wire rate = SW[1] ? (SW[0] ? 1'b1 : r2)       // 3: every clock, 100 million a second
                      : (SW[0] ? r1   : r0);

    localparam [31:0] PRESET = 32'h9999_9990;  // BCD: each hex digit is one decimal digit
    wire [31:0] d;                             // eight BCD digits
    wire [8:0]  en;                            // en[k]: digit k steps this clock
    assign en[0] = SW[15] & rate;

    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : digit
            reg [3:0] q = 4'd0;
            assign d[4*k +: 4] = q;
            assign en[k+1] = en[k] & (q == 4'd9);              // 9 -> 0 carries into the next digit
            always @(posedge CLK100MHZ) begin
                if (BTNC)       q <= 4'd0;
                else if (BTNU)  q <= PRESET[4*k +: 4];
                else if (en[k]) q <= (q == 4'd9) ? 4'd0 : q + 1'b1;
            end
        end
    endgenerate

    display8 #(.SEL_LSB(SEL_LSB)) u_disp (
        .clk(CLK100MHZ), .hex(d), .blank(8'b0000_0000), .dp_on(8'b0000_0000),
        .seg(SEG), .dp(DP), .an(AN));
endmodule
