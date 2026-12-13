`timescale 1ns/1ps
module dual_channel_top_tb;
    reg  [7:0]  SW;
    wire [15:0] LED;
    reg  [3:0]  a, b;
    integer i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    dual_channel_top dut (.SW(SW), .LED(LED));

    task req(input integer r, input ok);
        begin
            n[r] = n[r] + 1;
            if (ok !== 1'b1) begin
                f[r] = f[r] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-002-R%0d A=%b B=%b LED=%b", r, a, b, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 256; i = i + 1) begin   // every pair of channel words
            SW = i; a = SW[3:0]; b = SW[7:4]; #10;
            req(1, LED[3:0]   === (a & b));
            req(2, LED[7:4]   === (a | b));
            req(3, LED[11:8]  === (a ^ b));
            req(4, LED[15:12] === ~(a ^ b));
        end
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-GSE-002-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
