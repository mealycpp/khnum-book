`timescale 1ns/1ps
module sc_clock_top_tb;
    reg         CLK100MHZ = 0;
    reg         BTNU = 0, BTNR = 0, BTNC = 0;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    integer h = 0, m = 0, s = 0, which = 1, k, errors = 0;
    reg  s_wrap, m_en, m_wrap, h_en, set_m;
    integer n [1:7];
    integer f [1:7];

    // TICK = 8: a "second" every 8 clocks; SET = 3: a set step every 3 clocks
    sc_clock_top #(.TICK(8), .SET(3), .SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .BTNU(BTNU), .BTNR(BTNR), .BTNC(BTNC),
                                                       .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-026-R%0d: clock %0d%0d:%0d%0d:%0d%0d, expected %0d:%0d:%0d", q,
                         dut.h1, dut.h0, dut.m1, dut.m0, dut.s1, dut.s0, h, m, s);
            end
        end
    endtask

    always @(posedge CLK100MHZ) begin               // the reference, step by step like the hardware
        which = 1;
        set_m  = dut.set && BTNR;
        s_wrap = dut.sec && !BTNC && s == 59;
        if (BTNC) begin s = 0; which = 6; end
        else if (dut.sec) s = (s + 1) % 60;
        m_en   = s_wrap || set_m;
        m_wrap = m_en && m == 59;
        if (m_en) begin m = (m + 1) % 60; if (s_wrap) which = 2; if (set_m) which = 5; end
        h_en = (m_wrap && !set_m) || (dut.set && BTNU);
        if (h_en) begin
            which = (h == 23 && m_wrap) ? 3 : (BTNU && dut.set ? 4 : 2);
            h = (h + 1) % 24;
        end
    end
    always @(negedge CLK100MHZ)
        req(which, dut.s0 == s % 10 && dut.s1 == s / 10 && dut.m0 == m % 10 && dut.m1 == m / 10 &&
                   dut.h0 == h % 10 && dut.h1 == h / 10);

    task press(input u, input r, input c, input integer clocks);
        begin
            @(negedge CLK100MHZ); #1 BTNU = u; BTNR = r; BTNC = c;
            repeat (clocks) @(posedge CLK100MHZ);
            @(negedge CLK100MHZ); #1 BTNU = 0; BTNR = 0; BTNC = 0;
        end
    endtask

    initial begin
        for (k = 1; k <= 7; k = k + 1) begin n[k] = 0; f[k] = 0; end
        repeat (8 * 130) @(posedge CLK100MHZ);     // C1 run 130 s: minutes carry twice
        press(1, 0, 0, 3 * 30);                      // C2 set hours: 30 steps, wraps past 23
        press(0, 1, 0, 3 * 75);                      // C3 set minutes: past 59, hours untouched
        press(0, 0, 1, 40);                          // C4 hold seconds at 00
        // C5 23:59:xx -> 00:00:00 by itself: set 23 h and 59 min, then let it run
        while (h != 23) press(1, 0, 0, 3);
        while (m != 59) press(0, 1, 0, 3);
        repeat (8 * 70) @(posedge CLK100MHZ);
        // C6 read the display: "  HH.MM.SS", the dots after the hours and the minutes
        press(0, 0, 1, 70);
        $sformat(want, "  %0d%0d%0d%0d00", h / 10, h % 10, m / 10, m % 10);
        req(7, text === want && dots === 8'b0001_0100);
        #2;
        for (k = 1; k <= 7; k = k + 1)
            $display("REQ NUT-CLK-026-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
