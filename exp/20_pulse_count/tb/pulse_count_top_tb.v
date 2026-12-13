`timescale 1ns/1ps
module pulse_count_top_tb;
    reg         CLK100MHZ = 0;
    reg  [15:0] SW = 16'h0000;
    reg         BTNC = 0, BTNU = 0, BTND = 0;
    wire [15:0] LED;
    reg  [7:0]  want = 8'd0;
    integer which = 5, i, k, errors = 0;
    integer n [1:5];
    integer f [1:5];

    // TICK = 4: one step every 4 clocks instead of every 0.1 s
    pulse_count_top #(.TICK(4)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .BTNC(BTNC), .BTNU(BTNU), .BTND(BTND), .LED(LED));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-020-R%0d: count=%0d expected %0d (SW=%h C=%b U=%b D=%b)", q, LED[7:0], want, SW, BTNC, BTNU, BTND);
            end
        end
    endtask

    // the reference: at each clock edge, read the values just before it, and say what comes next
    always @(posedge CLK100MHZ) begin
        want = LED[7:0]; which = 5;
        if (dut.tick) begin
            if (BTNC) begin want = SW[7:0]; which = 1; end
            else if (BTNU && !BTND) begin
                which = (LED[7:0] == 8'd255) ? (SW[15] ? 4 : 3) : 2;
                want  = (SW[15] && LED[7:0] == 8'd255) ? LED[7:0] : LED[7:0] + 8'd1;
            end else if (BTND && !BTNU) begin
                which = (LED[7:0] == 8'd0) ? (SW[15] ? 4 : 3) : 2;
                want  = (SW[15] && LED[7:0] == 8'd0) ? LED[7:0] : LED[7:0] - 8'd1;
            end else which = 2;                      // no button, or both: no change
        end
    end
    always @(negedge CLK100MHZ) begin
        req(which, LED[7:0] === want);
        if (SW[15]) req(4, LED[14] === (LED[7:0] == 8'd0 || LED[7:0] == 8'd255));
        else        req(3, LED[14] === 1'b0);
        req(5, LED[15] === SW[15] && LED[13:8] === 6'b0);
    end

    task hold(input c, input u, input d, input integer ticks);
        begin
            @(negedge CLK100MHZ); #1 BTNC = c; BTNU = u; BTND = d;
            repeat (4 * ticks) @(posedge CLK100MHZ);
            @(negedge CLK100MHZ); #1 BTNC = 0; BTNU = 0; BTND = 0;
        end
    endtask

    initial begin
        for (k = 1; k <= 5; k = k + 1) begin n[k] = 0; f[k] = 0; end
        SW = 16'h00FA; hold(1, 0, 0, 2);        // C1 load 250
        hold(0, 1, 0, 10);                      // C2 up past 255: wraps to 0
        hold(0, 0, 1, 10);                      // C3 down past 0: wraps to 255
        SW = 16'h80FD; hold(1, 0, 0, 2);        // C4 saturating mode, load 253
        hold(0, 1, 0, 6);                       // C5 up: stops at 255
        SW = 16'h8002; hold(1, 0, 0, 2);        // C6 load 2
        hold(0, 0, 1, 5);                       // C7 down: stops at 0
        hold(0, 1, 1, 3);                       // C8 both held: no change
        SW = 16'h0077; hold(1, 1, 0, 2);        // C9 load and up together: load wins
        for (i = 0; i < 400; i = i + 1) begin   // sweep: random buttons, switches and mode
            @(negedge CLK100MHZ); #1 {BTNC, BTNU, BTND} = $random; SW = $random;
            repeat ($random & 7) @(posedge CLK100MHZ);
        end
        @(negedge CLK100MHZ); #2;
        for (k = 1; k <= 5; k = k + 1)
            $display("REQ NUT-CLK-020-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
