`timescale 1ns/1ps
module hk_panel_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW = 16'h0000;
    wire [3:0]  LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    integer c [0:3];
    integer which = 1, wrap = 0, i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    hk_panel_top #(.TICK(4), .SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .LED(LED),
                                              .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-024-R%0d: counters %h, expected %0d %0d %0d %0d", q, dut.digits, c[3], c[2], c[1], c[0]);
            end
        end
    endtask

    function [7:0] bcd2(input integer v);          // 0..99 as two BCD digits
        begin
            bcd2[7:4] = (v / 10) % 10;
            bcd2[3:0] = v % 10;
        end
    endfunction

    always @(posedge CLK100MHZ) begin               // the reference
        which = 1; wrap = 0;
        if (SW[15]) begin
            for (k = 0; k < 4; k = k + 1) c[k] = 0;
            which = 3;
        end else if (dut.tick)
            for (k = 0; k < 4; k = k + 1)
                if (SW[k]) begin
                    if (c[k] == 99) wrap = 1;
                    c[k] = (c[k] + 1) % 100;
                end
    end
    always @(negedge CLK100MHZ) begin
        req(wrap ? 2 : which, dut.digits === {bcd2(c[3]), bcd2(c[2]), bcd2(c[1]), bcd2(c[0])});
        req(1, LED === SW[3:0]);
    end

    initial begin
        for (k = 0; k < 4; k = k + 1) c[k] = 0;
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        SW = 16'h0001; repeat (4 * 230) @(posedge CLK100MHZ);   // C1 counter 0 alone, past 99 twice
        for (i = 0; i < 80; i = i + 1) begin                    // C2 random event lines
            @(negedge CLK100MHZ); #1 SW = $random & 16'h000F;
            repeat (($random & 63) + 4) @(posedge CLK100MHZ);
        end
        @(negedge CLK100MHZ); #1 SW = 16'h0000;                 // C3 quiet: read the display
        repeat (70) @(posedge CLK100MHZ);
        $sformat(want, "%0d%0d%0d%0d%0d%0d%0d%0d", c[3] / 10, c[3] % 10, c[2] / 10, c[2] % 10,
                                                   c[1] / 10, c[1] % 10, c[0] / 10, c[0] % 10);
        req(4, text === want && dots === 8'b0101_0100);
        @(negedge CLK100MHZ); #1 SW = 16'h800F;                 // C4 clear, while all lines are active
        repeat (20) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 16'h0000;
        repeat (70) @(posedge CLK100MHZ);
        req(4, text === "00000000" && dots === 8'b0101_0100);
        #2;
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-CLK-024-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
