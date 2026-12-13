`timescale 1ns/1ps
module sequencer_top_tb;
    reg         CLK100MHZ = 0;
    reg  [0:0]  SW = 1'b1;
    wire [15:0] LED;
    reg  [7:0]  r_want = 8'b0000_0001, j_want = 8'b0000_0000;
    reg  [7:0]  j_start;
    integer which = 2, steps = 0, k, ones, period = 0, errors = 0;
    integer n [1:4];
    integer f [1:4];

    sequencer_top #(.TICK(4)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .LED(LED));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-022-R%0d: ring=%b johnson=%b, expected %b %b", q, LED[7:0], LED[15:8], r_want, j_want);
            end
        end
    endtask

    always @(posedge CLK100MHZ) begin               // the reference, from the values before the edge
        which = SW[0] ? 2 : 4;
        if (dut.tick && SW[0]) begin
            r_want = {LED[6:0], LED[7]};
            j_want = {LED[14:8], ~LED[15]};
            steps = steps + 1;
        end
    end
    always @(negedge CLK100MHZ) begin
        ones = 0;
        for (k = 0; k < 8; k = k + 1) ones = ones + LED[k];
        req(1, ones == 1);                          // R1: always exactly one subsystem
        req(which, LED[7:0] === r_want);            // R2 (or R4 while held)
        req(which == 2 ? 3 : 4, LED[15:8] === j_want);
    end

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        repeat (4 * 40) @(posedge CLK100MHZ);        // C1 40 steps: the ring goes round 5 times
        @(negedge CLK100MHZ); #1 SW = 1'b0;          // C2 hold
        repeat (100) @(posedge CLK100MHZ);
        @(negedge CLK100MHZ); #1 SW = 1'b1;
        // C3 R3: the Johnson counter comes back to where it started after exactly 16 steps
        @(posedge dut.tick); @(negedge CLK100MHZ); j_start = LED[15:8];
        period = 0;
        repeat (40) begin
            @(posedge dut.tick); @(negedge CLK100MHZ); period = period + 1;
            if (LED[15:8] == j_start && period < 16) req(3, 1'b0);
            if (period == 16) req(3, LED[15:8] == j_start);
        end
        #2;
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-CLK-022-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
