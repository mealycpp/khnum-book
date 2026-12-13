`timescale 1ns/1ps
module discrete_monitor_tb;
    reg  [15:0] SW;
    wire [15:0] LED;
    integer i, errors = 0;
    integer n1 = 0, f1 = 0, n2 = 0, f2 = 0;

    discrete_monitor dut (.SW(SW), .LED(LED));

    // R1: every lamp shows its own discrete
    task check(input [15:0] sw);
        begin
            SW = sw; #10;
            n1 = n1 + 1;
            if (LED !== sw) begin
                f1 = f1 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-001-R1 SW=%b LED=%b", sw, LED);
            end
        end
    endtask

    initial begin
        check(16'h0000);                 // C1 all discretes low
        check(16'hFFFF);                 // C2 all discretes high
        check(16'h0300);                 // C3 SW9 and SW8: the two 1.8 V switches
        for (i = 0; i < 16; i = i + 1) begin   // C4 walking one: R2, no crossed channels
            SW = 16'd1 << i; #10;
            n2 = n2 + 1;
            if (LED !== (16'd1 << i)) begin
                f2 = f2 + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-001-R2 discrete %0d LED=%b", i, LED);
            end
        end
        $display("REQ NUT-GSE-001-R1 checks=%0d fails=%0d", n1, f1);
        $display("REQ NUT-GSE-001-R2 checks=%0d fails=%0d", n2, f2);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
