`timescale 1ns/1ps
module seq_count_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW = 16'h0000;
    reg         BTNC = 0, BTNU = 0;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    integer v = 0, which = 1, r, k, start, got, errors = 0;
    integer n [1:6];
    integer f [1:6];

    // rates shrunk for simulation: DIV0 = 40, DIV1 = 8, DIV2 = 2, and every clock
    seq_count_top #(.DIV0(40), .DIV1(8), .DIV2(2), .SEL_LSB(2)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW),
                    .BTNC(BTNC), .BTNU(BTNU), .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-025-R%0d: counter %h, expected %0d", q, dut.d, v);
            end
        end
    endtask

    function [31:0] bcd8(input integer x);          // 0..99999999 as eight BCD digits
        integer j, y;
        begin
            y = x;
            for (j = 0; j < 8; j = j + 1) begin bcd8[4*j +: 4] = y % 10; y = y / 10; end
        end
    endfunction

    always @(posedge CLK100MHZ) begin               // the reference
        which = 1;
        if (BTNC)      begin v = 0;        which = 5; end
        else if (BTNU) begin v = 99999990; which = 5; end
        else if (SW[15] && dut.rate) begin
            which = (v == 99999999) ? 3 : ((v % 10 == 9) ? 2 : 1);
            v = (v + 1) % 100000000;
        end
    end
    always @(negedge CLK100MHZ) req(which, dut.d === bcd8(v));

    initial begin
        for (k = 1; k <= 6; k = k + 1) begin n[k] = 0; f[k] = 0; end
        // R4: count the steps in 400 clocks at each rate: 10, 50, 200 and 400
        for (r = 0; r < 4; r = r + 1) begin
            @(negedge CLK100MHZ); #1 SW = 16'h0000 | r; BTNC = 1;
            @(negedge CLK100MHZ); #1 BTNC = 0; SW = 16'h8000 | r;
            repeat (400) @(posedge CLK100MHZ);
            @(negedge CLK100MHZ); #1 SW = 16'h0000; got = v;
            req(4, got >= (r == 0 ? 9 : r == 1 ? 49 : r == 2 ? 199 : 400) &&
                   got <= (r == 0 ? 11 : r == 1 ? 51 : r == 2 ? 201 : 401));
        end
        @(negedge CLK100MHZ); #1 BTNU = 1;               // C1 preset 99999990, then every clock: roll over
        @(negedge CLK100MHZ); #1 BTNU = 0; SW = 16'h8003;
        repeat (25) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 16'h8001;          // C2 1000/s, long enough to carry through 3 digits
        repeat (8 * 1100) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 16'h0001;          // C3 stop and read the display: every digit, zeros too
        repeat (70) @(posedge CLK100MHZ);
        $sformat(want, "%08d", v);
        req(6, text === want && dots === 8'b0);
        @(negedge CLK100MHZ); #1 BTNC = 1;               // C4 clear
        @(negedge CLK100MHZ); #1 BTNC = 0;
        repeat (70) @(posedge CLK100MHZ);
        req(6, text === "00000000");
        #2;
        for (k = 1; k <= 6; k = k + 1)
            $display("REQ NUT-CLK-025-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
