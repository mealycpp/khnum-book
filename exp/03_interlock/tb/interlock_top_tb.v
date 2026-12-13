`timescale 1ns/1ps
module interlock_top_tb;
    reg  [1:0] SW;
    wire [7:0] LED;
    reg  [7:0] expected;
    reg        arm, en;
    integer i, k, errors = 0;
    integer n [1:4];
    integer f [1:4];

    interlock_top dut (.SW(SW), .LED(LED));

    task req(input integer r, input ok);
        begin
            n[r] = n[r] + 1;
            if (ok !== 1'b1) begin
                f[r] = f[r] + 1; errors = errors + 1;
                $display("FAIL NUT-GSE-003-R%0d ARM=%b EN=%b LED=%b", r, arm, en, LED);
            end
        end
    endtask

    initial begin
        for (k = 1; k <= 4; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 4; i = i + 1) begin     // all four switch states
            SW = i; arm = SW[0]; en = SW[1]; #10;
            expected = {arm ^ en, ~(arm ^ en), arm ^ en, ~(arm | en),
                        ~(arm & en), arm | en, arm & en, ~arm};
            req(1, LED[1] === (arm & en));      // permit only when both are thrown
            req(2, LED[0] === ~arm);            // SAFE whenever ARM is down
            req(3, LED === expected);           // every lamp follows its gate
            req(4, LED[7] === LED[5]);          // NAND-only XOR agrees with the primitive
        end
        for (k = 1; k <= 4; k = k + 1)
            $display("REQ NUT-GSE-003-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
