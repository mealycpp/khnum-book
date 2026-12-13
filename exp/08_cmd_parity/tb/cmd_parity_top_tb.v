`timescale 1ns/1ps
module cmd_parity_top_tb;
    reg  [8:0]  SW;
    wire [15:0] LED;
    integer i, k, ones, errors = 0;
    integer n [1:3];
    integer f [1:3];

    cmd_parity_top dut (.SW(SW), .LED(LED));

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-008-R%0d SW=%b LED=%b", q, SW, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 3; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 512; i = i + 1) begin   // every byte, both received parity bits
            SW = i; #10;
            ones = 0;                            // reference: count the ones, no XOR
            for (k = 0; k < 8; k = k + 1) ones = ones + SW[k];
            req(1, LED[0] === ones[0]);          // byte plus parity bit holds an even count
            req(2, LED[1] === LED[0]);           // second design agrees with the first
            req(3, LED[15] === ((ones + SW[8]) % 2 == 1) && LED[14:2] === 13'b0);
        end
        for (k = 1; k <= 3; k = k + 1)
            $display("REQ NUT-GSE-008-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
