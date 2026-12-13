`timescale 1ns/1ps
module eng_units_top_tb;
    reg         CLK100MHZ = 0;
    reg  [9:0]  SW;
    wire [9:0]  LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [31:0] dec_part;
    reg  [23:0] hex_part;
    integer i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    eng_units_top #(.SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .LED(LED),
                                      .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    localparam [127:0] HEX = "0123456789AbCdEF";

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-016-R%0d count=%0d: display reads '%s'", q, SW, text);
            end
        end
    endtask

    task check(input [9:0] v);
        begin
            SW = v;
            repeat (64) @(posedge CLK100MHZ);
            hex_part = {HEX[8*(15 - v[9:8]) +: 8], HEX[8*(15 - v[7:4]) +: 8], HEX[8*(15 - v[3:0]) +: 8]};
            $sformat(dec_part, "%4d", v);           // decimal, right-aligned, spaces in front
            req(1, text[63:40] === hex_part);
            req(4, text[39:32] === " " && dots === 8'b0);
            // R2: the digits that show carry the decimal value; R3: the places in front are dark
            for (k = 0; k < 4; k = k + 1)
                if (dec_part[8*k +: 8] == " ") req(3, text[8*k +: 8] === " ");
                else                           req(2, text[8*k +: 8] === dec_part[8*k +: 8]);
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        check(10'd0);        // C1 zero: only the last decimal digit shows
        check(10'd9);        // C2 the largest one-digit count
        check(10'd10);       // C3 the first two-digit count
        check(10'd999);      // C4 the largest three-digit count
        check(10'd1023);     // C5 the largest count: 3FF and 1023
        for (i = 0; i < 1024; i = i + 1)   // sweep: every count
            check(i);
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-TLM-016-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
