`timescale 1ns/1ps
module met_top_tb;
    reg         CLK100MHZ = 0;
    reg  [0:0]  SW = 1'b0;
    reg         BTNC = 0;
    wire [0:0]  LED;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    integer total = 0, step = 0, k, errors = 0;
    integer n [1:6];
    integer f [1:6];

    // TICK = 4: a "second" every 4 clocks. SEL_LSB = 2: a full display sweep in 32 clocks
    met_top #(.TICK(4), .SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .BTNC(BTNC), .LED(LED),
                                          .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-021-R%0d: MET %0d%0d:%0d%0d, expected %0d s", q, dut.m1, dut.m0, dut.s1, dut.s0, total);
            end
        end
    endtask

    // the reference: total seconds, modulo one hour
    always @(posedge CLK100MHZ) begin
        step = 0;
        if (BTNC) begin total = 0; step = 5; end
        else if (dut.sec && !SW[0]) begin
            step = (total == 3599) ? 3 : ((total % 10 == 9) ? 2 : 1);
            total = (total + 1) % 3600;
        end else if (dut.sec) step = 4;            // a second went by while held
    end
    always @(negedge CLK100MHZ) begin
        req(step == 0 ? 1 : step, dut.s0 == total % 10 && dut.s1 == (total / 10) % 6 &&
                                  dut.m0 == (total / 60) % 10 && dut.m1 == (total / 600) % 6);
        if (step == 4) req(4, LED[0] === 1'b0);
    end

    task show(input integer t);                    // R6: hold still, let the display settle, read it
        begin
            $sformat(want, "t   %0d%0d%0d%0d", (t / 600) % 6, (t / 60) % 10, (t / 10) % 6, t % 10);
            repeat (70) @(posedge CLK100MHZ);
            req(6, text === want && dots === 8'b0000_0100);
        end
    endtask

    initial begin
        for (k = 1; k <= 6; k = k + 1) begin n[k] = 0; f[k] = 0; end
        repeat (4 * 3600 + 40) @(posedge CLK100MHZ);   // C1 a full hour and 10 s: 59:59 rolls to 00:00
        @(negedge CLK100MHZ); #1 SW = 1'b1;           // C2 hold
        repeat (200) @(posedge CLK100MHZ);
        show(total);
        @(negedge CLK100MHZ); #1 BTNC = 1'b1;         // C3 clear
        repeat (20) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 BTNC = 1'b0;
        show(0);
        @(negedge CLK100MHZ); #1 SW = 1'b0;           // C4 run on: 754 s, then read 12:34
        repeat (4 * 754) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 1'b1;
        show(total);
        #2;
        for (k = 1; k <= 6; k = k + 1)
            $display("REQ NUT-CLK-021-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
