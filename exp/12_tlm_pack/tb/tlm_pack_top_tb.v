`timescale 1ns/1ps
module tlm_pack_top_tb;
    reg  [11:0] SW;
    wire [15:0] LED;
    reg  [15:0] dbl;
    reg  [7:0]  rot;
    reg  [3:0]  l, r;
    integer i, s, k, errors = 0;
    integer n [1:3];
    integer f [1:3];

    tlm_pack_top dut (.SW(SW), .LED(LED));

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-012-R%0d SW=%b LED=%b", q, SW, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 3; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (s = 0; s < 4; s = s + 1)
            for (i = 0; i < 256; i = i + 1) begin    // every byte, every amount
                SW = {s[1:0], 2'b00, i[7:0]}; #10;
                dbl = {i[7:0], i[7:0]} << s;          // reference rotate: shift a doubled copy
                rot = dbl[15:8];
                l = (i % 16) * (1 << s);              // reference shifts: arithmetic, no << or >>
                r = (i % 16) / (1 << s);
                req(1, LED[7:0] === rot);
                req(2, LED[11:8] === l);
                req(3, LED[15:12] === r);
            end
        for (k = 1; k <= 3; k = k + 1)
            $display("REQ NUT-GSE-012-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
