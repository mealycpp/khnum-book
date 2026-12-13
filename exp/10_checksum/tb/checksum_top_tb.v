`timescale 1ns/1ps
module checksum_top_tb;
    reg  [15:0] SW;
    reg         BTNC;
    wire [8:0]  LED;
    integer i, c, total, errors = 0;
    integer n1 = 0, f1 = 0, n2 = 0, f2 = 0;

    checksum_top dut (.SW(SW), .BTNC(BTNC), .LED(LED));

    initial begin
        for (c = 0; c < 2; c = c + 1)
            for (i = 0; i < 65536; i = i + 1) begin   // every sum, every byte, both carries
                SW = i; BTNC = c; #10;
                total = SW[7:0] + SW[15:8] + c;        // integer: no width trap here
                n1 = n1 + 1;
                if (LED[7:0] !== total[7:0]) begin
                    f1 = f1 + 1; errors = errors + 1;
                    $display("FAIL NUT-GSE-010-R1 SW=%h cin=%0d LED=%h", SW, c, LED);
                end
                n2 = n2 + 1;
                if (LED[8] !== total[8]) begin
                    f2 = f2 + 1; errors = errors + 1;
                    $display("FAIL NUT-GSE-010-R2 SW=%h cin=%0d LED=%h", SW, c, LED);
                end
            end
        $display("REQ NUT-GSE-010-R1 checks=%0d fails=%0d", n1, f1);
        $display("REQ NUT-GSE-010-R2 checks=%0d fails=%0d", n2, f2);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
