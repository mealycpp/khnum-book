`timescale 1ns/1ps
module countdown_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW = 16'h0000;
    reg         BTNC = 0;
    wire [15:0] LED;
    wire        AUD_PWM, AUD_SD;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    reg  [7:0]  cnt = 0;
    reg         fired = 0, last_pwm = 0;
    integer ring = 0, which = 2, edges = 0, k, errors = 0;
    integer n [1:6];
    integer f [1:6];

    // TICK = 20: a "second" is 20 clocks. TONE_DIV = 2: the tone flips every 2 clocks
    countdown_top #(.TICK(20), .TONE_DIV(2), .SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .BTNC(BTNC),
                    .LED(LED), .AUD_PWM(AUD_PWM), .AUD_SD(AUD_SD), .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-027-R%0d: LED=%b AUD_PWM=%b AUD_SD=%b, expected count %0d fired %0d ring %0d",
                         q, LED, AUD_PWM, AUD_SD, cnt, fired, ring);
            end
        end
    endtask

    always @(posedge CLK100MHZ) begin               // the reference
        which = SW[15] ? 2 : 6;
        if (BTNC) begin cnt = SW[7:0]; fired = 0; ring = 0; which = 1; end
        else if (dut.sec && SW[15] && cnt != 0) begin
            if (cnt == 1) begin fired = 1; ring = 19; which = 4; end
            cnt = cnt - 1;
        end else begin
            if (ring != 0) ring = ring - 1;
            if (SW[15] && cnt == 0) which = 3;
        end
    end
    always @(negedge CLK100MHZ) begin
        req(which, LED[7:0] === cnt && LED[14] === fired && LED[15] === SW[15] && LED[13:8] === 6'b0);
        // R5: the amplifier is on, and the tone alternates, only while it rings; the pin is never driven high
        req(5, AUD_SD === (ring != 0) && AUD_PWM !== 1'b1);
        if (ring == 0) req(5, AUD_PWM === 1'b0);
        if (ring != 0 && AUD_PWM !== last_pwm) edges = edges + 1;
        last_pwm = AUD_PWM;
    end

    initial begin
        for (k = 1; k <= 6; k = k + 1) begin n[k] = 0; f[k] = 0; end
        @(negedge CLK100MHZ); #1 SW = 16'h0005; BTNC = 1;     // C1 load 5 s
        repeat (3) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 BTNC = 0;
        repeat (60) @(posedge CLK100MHZ);                       // C2 not armed: nothing moves
        req(4, text === "t-     5");
        @(negedge CLK100MHZ); #1 SW = 16'h8005;               // C3 armed: 5, 4, 3, 2, 1, burn
        repeat (20 * 5 + 10) @(posedge CLK100MHZ);
        repeat (40) @(posedge CLK100MHZ);                       // the tone, then silence
        req(4, text === "    bUrn");
        req(5, edges >= 8);                                     // about 19 clocks of tone, a flip every 2
        repeat (100) @(posedge CLK100MHZ);                      // C4 stays at 0: no wrap to 255
        @(negedge CLK100MHZ); #1 SW = 16'h80C8; BTNC = 1;     // C5 load 200 while armed
        @(negedge CLK100MHZ); #1 BTNC = 0;
        repeat (20 * 7) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 16'h00C8;               // C6 disarm at 193: hold
        repeat (100) @(posedge CLK100MHZ);
        req(6, text === "t-   193");
        #2;
        for (k = 1; k <= 6; k = k + 1)
            $display("REQ NUT-CLK-027-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
