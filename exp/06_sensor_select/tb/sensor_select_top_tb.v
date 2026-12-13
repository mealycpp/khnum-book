`timescale 1ns/1ps
module sensor_select_top_tb;
    reg  [5:0] SW;
    wire [3:0] LED;
    reg        want;
    integer i, errors = 0;
    integer n1 = 0, f1 = 0, n2 = 0, f2 = 0;

    sensor_select_top dut (.SW(SW), .LED(LED));

    initial begin
        for (i = 0; i < 64; i = i + 1) begin    // every sensor pattern, every prime choice
            SW = i; #10;
            want = SW[SW[5:4]];
            n1 = n1 + 1;                         // R1: all three outputs carry the prime sensor
            if (LED[2:0] !== {3{want}}) begin
                f1 = f1 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-006-R1 SW=%b LED=%b", SW, LED);
            end
            n2 = n2 + 1;                         // R2: the cross-check lamp stays lit
            if (LED[3] !== 1'b1) begin
                f2 = f2 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-006-R2 SW=%b LED=%b", SW, LED);
            end
        end
        $display("REQ NUT-GSE-006-R1 checks=%0d fails=%0d", n1, f1);
        $display("REQ NUT-GSE-006-R2 checks=%0d fails=%0d", n2, f2);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
