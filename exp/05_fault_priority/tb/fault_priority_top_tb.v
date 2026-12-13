`timescale 1ns/1ps
module fault_priority_top_tb;
    reg  [15:0] SW;
    wire [4:0]  LED;
    integer i, j, top, errors = 0;
    integer n1 = 0, f1 = 0, n2 = 0, f2 = 0, n3 = 0, f3 = 0;

    fault_priority_top dut (.SW(SW), .LED(LED));

    initial begin
        for (i = 0; i < 65536; i = i + 1) begin    // every fault pattern
            SW = i; #10;
            top = -1;                               // reference: scan down from 15
            for (j = 15; j >= 0; j = j - 1)
                if (top < 0 && SW[j]) top = j;
            n2 = n2 + 1;                            // R2: caution iff any fault
            if (LED[4] !== (SW != 16'd0)) begin
                f2 = f2 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-005-R2 SW=%b LED=%b", SW, LED);
            end
            if (top >= 0) begin                     // R1: most serious fault reported
                n1 = n1 + 1;
                if (LED[3:0] !== top[3:0]) begin
                    f1 = f1 + 1; errors = errors + 1;
                    $display("FAIL NUT-GSE-005-R1 SW=%b LED=%b expected %0d", SW, LED, top);
                end
            end else begin                          // R3: a quiet panel reads 0
                n3 = n3 + 1;
                if (LED !== 5'b0) begin
                    f3 = f3 + 1; errors = errors + 1;
                    $display("FAIL NUT-GSE-005-R3 LED=%b", LED);
                end
            end
        end
        $display("REQ NUT-GSE-005-R1 checks=%0d fails=%0d", n1, f1);
        $display("REQ NUT-GSE-005-R2 checks=%0d fails=%0d", n2, f2);
        $display("REQ NUT-GSE-005-R3 checks=%0d fails=%0d", n3, f3);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
