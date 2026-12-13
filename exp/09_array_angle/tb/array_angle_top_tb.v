`timescale 1ns/1ps
module array_angle_top_tb;
    reg  [7:0]  SW;
    wire [15:0] LED;
    reg  [3:0]  g_prev, d;
    integer i, k, p, bits, errors = 0;
    integer n [1:3];
    integer f [1:3];

    array_angle_top dut (.SW(SW), .LED(LED));

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-009-R%0d SW=%b LED=%b", q, SW, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 3; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 256; i = i + 1) begin   // every encoder reading, every command
            SW = i; #10;
            for (p = 0; p < 16; p = p + 1)       // R1: find the position whose Gray code was read
                if ((p ^ (p >> 1)) == SW[3:0]) req(1, LED[3:0] === p[3:0]);
            req(3, LED[15] === 1'b1 && LED[11:8] === SW[7:4]);
        end
        SW = 8'h00; #10; g_prev = LED[7:4];
        for (p = 1; p <= 16; p = p + 1) begin   // R2: each step of the array, one bit changes
            SW = {p[3:0], 4'h0}; #10;            // p = 16 wraps to 0: 15 -> 0 is a step too
            d = g_prev ^ LED[7:4]; bits = d[0] + d[1] + d[2] + d[3];
            req(2, bits == 1);
            g_prev = LED[7:4];
        end
        for (k = 1; k <= 3; k = k + 1)
            $display("REQ NUT-GSE-009-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
