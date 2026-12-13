`timescale 1ns/1ps
module delta_v_top_tb;
    reg  [15:0] SW;
    wire [15:0] LED;
    integer i, m, k, sa, sb, s, u, errors = 0;
    integer n [1:4];
    integer f [1:4];

    delta_v_top dut (.SW(SW), .LED(LED));

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-011-R%0d v=%0d dv=%0d sub=%0d LED=%b", q, sa, sb, m, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (m = 0; m < 2; m = m + 1)
            for (i = 0; i < 256; i = i + 1) begin      // every velocity, every burn
                SW = {m[0], 7'b0, i[7:0]}; #10;
                sa = (i % 16 > 7) ? i % 16 - 16 : i % 16;     // signed value of v
                sb = (i / 16 > 7) ? i / 16 - 16 : i / 16;     // signed value of dv
                s  = m ? sa - sb : sa + sb;                     // the true answer
                u  = m ? (i % 16) + 16 - (i / 16) : (i % 16) + (i / 16);   // unsigned, for carry
                req(1, LED[3:0] === s[3:0] && LED[11:4] === 8'b0);
                req(2, LED[15] === (s < -8 || s > 7));
                req(3, LED[13] === (s[3:0] == 4'd0) && LED[14] === s[3]);
                req(4, LED[12] === (u > 15));
            end
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-GSE-011-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
