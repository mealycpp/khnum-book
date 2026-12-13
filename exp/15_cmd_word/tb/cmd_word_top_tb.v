`timescale 1ns/1ps
module cmd_word_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW;
    wire [15:0] LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    reg  [7:0]  seen;
    integer i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    // SEL_LSB = 2: each digit gets 4 clocks instead of 131,072, so a whole
    // sweep of the display takes 32 clocks in simulation
    cmd_word_top #(.SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .LED(LED),
                                     .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));

    always #5 CLK100MHZ = ~CLK100MHZ;           // 100 MHz

    localparam [127:0] HEX = "0123456789AbCdEF";
    function [63:0] expect_text(input [15:0] sw);
        reg [31:0] v;
        begin
            v = {~sw, sw};
            for (k = 0; k < 8; k = k + 1)
                expect_text[8*k +: 8] = HEX[8*(15 - v[4*k +: 4]) +: 8];
        end
    endfunction

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-015-R%0d SW=%h: display reads '%s', expected '%s'", q, SW, text, want);
            end
        end
    endtask

    // R4: watch AN for one full sweep: exactly one digit on at a time, and every digit gets a turn
    task sweep;
        begin
            seen = 8'b0;
            for (k = 0; k < 32; k = k + 1) begin
                @(posedge CLK100MHZ); #1;
                req(4, (AN == 8'b0111_1111) || (AN == 8'b1011_1111) || (AN == 8'b1101_1111) ||
                       (AN == 8'b1110_1111) || (AN == 8'b1111_0111) || (AN == 8'b1111_1011) ||
                       (AN == 8'b1111_1101) || (AN == 8'b1111_1110));
                seen = seen | ~AN;
            end
            req(4, seen == 8'hFF);
        end
    endtask

    task check(input [15:0] sw);
        begin
            SW = sw;
            repeat (64) @(posedge CLK100MHZ);  // two full sweeps
            want = expect_text(sw);
            req(1, text[31:0]  === want[31:0]);
            req(2, text[63:32] === want[63:32]);
            req(3, dots === 8'b0001_0000);
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        check(16'h0000);     // C1 right half 0000, left half FFFF
        check(16'h1234);     // C2 every digit different: EdCb.1234
        check(16'hA5C3);     // C3 letters on both halves
        sweep;
        for (i = 0; i < 40; i = i + 1)       // 40 random command words
            check($random);
        $display("REQ NUT-TLM-015-R1 checks=%0d fails=%0d", n[1], f[1]);
        $display("REQ NUT-TLM-015-R2 checks=%0d fails=%0d", n[2], f[2]);
        $display("REQ NUT-TLM-015-R3 checks=%0d fails=%0d", n[3], f[3]);
        $display("REQ NUT-TLM-015-R4 checks=%0d fails=%0d", n[4], f[4]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
