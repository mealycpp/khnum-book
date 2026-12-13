`timescale 1ns/1ps
module power_budget_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW;
    reg         BTNC = 0;
    wire [15:0] LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [39:0] field;
    integer i, k, bal, en, errors = 0;
    integer n [1:4];
    integer f [1:4];

    power_budget_top #(.SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .BTNC(BTNC),
                                         .LED(LED), .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-017-R%0d gen=%0d load=%0d page=%0d: reads '%s', expected '%s'",
                         q, SW[7:0], SW[15:8], BTNC, text, field);
            end
        end
    endtask

    task check(input [7:0] gen, input [7:0] load);
        begin
            SW = {load, gen};
            bal = gen - load;                   // integers: signed, nothing is cut off
            en  = load * 36;
            BTNC = 0; repeat (64) @(posedge CLK100MHZ);
            $sformat(field, "%5d", bal);        // golden: the sign lands next to the digits
            req(1, text[63:40] === "bAL" && (bal < 0 || text[39:0] === field));
            if (bal < 0) req(2, text[39:0] === field);
            req(4, LED === {(load > gen), 15'b0});
            BTNC = 1; repeat (64) @(posedge CLK100MHZ);
            $sformat(field, "%5d", en);
            req(3, text === {"EcL", field});
            BTNC = 0;
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        check(8'd0,   8'd0);      // C1 nothing in, nothing out: "bAL    0", "EcL    0"
        check(8'd120, 8'd85);     // C2 a healthy margin of 35 W
        check(8'd85,  8'd120);    // C3 a deficit: "bAL  -35"
        check(8'd0,   8'd255);    // C4 the worst deficit: "bAL -255", and 9180 W-min of eclipse
        check(8'd255, 8'd0);      // C5 the best margin: 255
        check(8'd10,  8'd15);     // C6 a one-digit deficit: "bAL   -5"
        check(8'd27,  8'd28);     // C7 the eclipse energy reaches four digits: 1008
        for (i = 0; i < 1500; i = i + 1)     // 1,500 random budgets
            check($random, $random);
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-TLM-017-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
