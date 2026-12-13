`timescale 1ns/1ps
module power_select_top_tb;
    reg  [3:0]  SW;
    wire [15:0] LED;
    integer i, j, ones, errors = 0;
    integer n1 = 0, f1 = 0, n2 = 0, f2 = 0;

    power_select_top dut (.SW(SW), .LED(LED));

    initial begin
        for (i = 0; i < 16; i = i + 1) begin    // every load code
            SW = i; #10;
            n1 = n1 + 1;                         // R1: load k gets power for code k
            if (LED[i] !== 1'b1) begin
                f1 = f1 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-004-R1 code=%0d LED=%b", i, LED);
            end
            ones = 0;                            // R2: no other load is powered
            for (j = 0; j < 16; j = j + 1)
                if (LED[j] === 1'b1) ones = ones + 1;
            n2 = n2 + 1;
            if (ones != 1) begin
                f2 = f2 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-004-R2 code=%0d LED=%b (%0d lamps)", i, LED, ones);
            end
        end
        $display("REQ NUT-GSE-004-R1 checks=%0d fails=%0d", n1, f1);
        $display("REQ NUT-GSE-004-R2 checks=%0d fails=%0d", n2, f2);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
