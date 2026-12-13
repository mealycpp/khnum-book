`timescale 1ns/1ps
module tlm_digit_top_tb;
    reg  [3:0]  SW;
    wire [3:0]  LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [7:0]  want;
    integer i, k, errors = 0;
    integer n [1:3];
    integer f [1:3];

    tlm_digit_top dut (.SW(SW), .LED(LED), .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));

    localparam [127:0] HEX = "0123456789AbCdEF";   // what each code must look like

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-013-R%0d code=%h shows '%s' SEG=%b AN=%b", q, SW, text[7:0], SEG, AN);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 3; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 16; i = i + 1) begin       // every mode code, 0 to F
            SW = i; #10;
            want = HEX[8*(15 - i) +: 8];
            req(1, text[7:0] === want);
            req(2, AN === 8'b1111_1110 && dots === 8'b0 && DP === 1'b1);
            req(3, LED === SW);
        end
        for (k = 1; k <= 3; k = k + 1)
            $display("REQ NUT-TLM-013-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
