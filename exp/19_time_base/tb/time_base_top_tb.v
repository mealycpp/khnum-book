`timescale 1ns/1ps
module time_base_top_tb;
    reg         CLK100MHZ = 0;
    wire [15:0] LED;
    integer cyc = 0, last10 = -1, last1 = -1, k, errors = 0;
    reg     prev10 = 0, prev1 = 0, prevbeat = 0;
    reg [3:0] prevds = 0;
    integer n [1:5];
    integer f [1:5];

    // TICK = 8: a "10 Hz" tick every 8 clocks, so a "second" is 80 clocks
    time_base_top #(.TICK(8)) dut (.CLK100MHZ(CLK100MHZ), .LED(LED));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-019-R%0d at clock %0d: LED=%b", q, cyc, LED);
            end
        end
    endtask

    // look at the design in the middle of every clock period, when nothing is changing
    always @(negedge CLK100MHZ) begin
        cyc = cyc + 1;
        if (dut.t10) begin                                   // R1: one clock wide, every 8 clocks
            req(1, !prev10);
            if (last10 >= 0) req(1, cyc - last10 == 8);
            last10 = cyc;
        end
        req(2, LED[7:4] == (prev10 ? (prevds + 1) % 10 : prevds));   // R2: one step per tick
        req(3, dut.t1 == (dut.t10 && LED[7:4] == 4'd9));             // R3: the tick that wraps
        if (dut.t1) begin
            if (last1 >= 0) req(3, cyc - last1 == 80);
            last1 = cyc;
        end
        req(4, LED[0] == (prev1 ? ~prevbeat : prevbeat));             // R4: one change a second
        req(5, LED[15:8] == 8'b0 && LED[3:1] == 3'b0);
        prev10 = dut.t10; prev1 = dut.t1; prevds = LED[7:4]; prevbeat = LED[0];
    end

    initial begin
        for (k = 1; k <= 5; k = k + 1) begin n[k] = 0; f[k] = 0; end
        repeat (2000) @(posedge CLK100MHZ);                  // 25 "seconds"
        #1;
        for (k = 1; k <= 5; k = k + 1)
            $display("REQ NUT-CLK-019-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
