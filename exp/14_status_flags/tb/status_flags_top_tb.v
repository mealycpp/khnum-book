`timescale 1ns/1ps
module status_flags_top_tb;
    reg  [15:0] SW;
    wire [15:0] LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [7:0]  want;
    reg  [2:0]  flags;
    integer i, v, k, errors = 0;
    integer n [1:5];
    integer f [1:5];

    status_flags_top dut (.SW(SW), .LED(LED), .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));

    localparam [79:0] DEC = "0123456789";

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-014-R%0d SW=%h shows '%s' SEG=%b DP=%b AN=%b LED=%h",
                         q, SW, text[7:0], SEG, DP, AN, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 5; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 8; i = i + 1)                 // every mix of the three flag switches
            for (v = 0; v < 16; v = v + 1) begin      // every digit value
                flags = i;
                SW = {flags, 9'b0, v[3:0]}; #10;
                if (flags[0]) begin                   // SW13: lamp test overrides all
                    req(5, SEG === 7'b0 && DP === 1'b0 && AN === 8'b0 && LED === 16'hFFFF);
                end else begin
                    if (v < 10 && !flags[2]) begin    // a valid digit, not blanked
                        want = DEC[8*(9 - v) +: 8];
                        req(1, text[7:0] === want && AN === 8'b1111_1110);
                    end
                    if (v >= 10)                      // not a decimal digit
                        req(2, text[7:0] === " " && LED[15] === 1'b1);
                    else
                        req(2, LED[15] === 1'b0);
                    if (flags[2])                     // SW15: blank
                        req(3, text[7:0] === " ");
                    req(4, DP === ~flags[1] && LED[14:0] === {11'b0, v[3:0]});
                end
            end
        for (k = 1; k <= 5; k = k + 1)
            $display("REQ NUT-TLM-014-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
