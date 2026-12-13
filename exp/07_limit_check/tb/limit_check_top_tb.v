`timescale 1ns/1ps
module limit_check_top_tb;
    reg  [15:0] SW;
    wire [15:0] LED;
    reg  [3:0]  r, lo, hi, p;
    integer i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    limit_check_top dut (.SW(SW), .LED(LED));

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-007-R%0d r=%0d lo=%0d hi=%0d LED=%b", q, r, lo, hi, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 65536; i = i + 1) begin      // every reading, limit pair and prediction
            SW = i; r = SW[3:0]; lo = SW[7:4]; hi = SW[11:8]; p = SW[15:12]; #10;
            req(1, LED[0] === (r < lo) && LED[2] === (r > hi)
                   && LED[1] === (r >= lo && r <= hi));
            if (lo <= hi)                              // R2: a valid table lights one lamp
                req(2, (LED[0] + LED[1] + LED[2]) == 1);
            req(3, LED[3] === (lo > hi));
            req(4, LED[15] === (r == p) && LED[14:4] === 11'b0);
        end
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-GSE-007-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
