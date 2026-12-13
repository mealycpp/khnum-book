`timescale 1ns/1ps
module gray_events_top_tb;
    reg         CLK100MHZ = 0;
    reg  [0:0]  SW = 1'b1;
    wire [7:0]  LED;
    reg  [3:0]  g_old, d;
    integer events = 0, stepped = 0, wrapped = 0, i, k, bits, errors = 0;
    integer n [1:3];
    integer f [1:3];

    gray_events_top #(.TICK(4)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW), .LED(LED));
    always #5 CLK100MHZ = ~CLK100MHZ;

    task req(input integer q, input ok);
        begin
            n[q] = n[q] + 1;
            if (ok !== 1'b1) begin
                f[q] = f[q] + 1; errors = errors + 1;
                $display("FAIL NUT-CLK-023-R%0d: gray=%b binary=%0d after %0d events", q, LED[3:0], LED[7:4], events);
            end
        end
    endtask

    always @(posedge CLK100MHZ) begin
        g_old = LED[3:0]; stepped = 0;
        if (dut.tick && SW[0]) begin
            wrapped = (LED[7:4] == 4'd15);
            events = events + 1; stepped = 1;
        end
    end
    always @(negedge CLK100MHZ) begin
        d = g_old ^ LED[3:0];
        bits = d[0] + d[1] + d[2] + d[3];
        if (stepped) req(wrapped ? 3 : 1, bits == 1);   // R1, R3: one bit per event
        else         req(1, bits == 0);                  // and none between events
        req(2, LED[7:4] == events % 16);                 // R2: the binary view counts events
        req(2, LED[3:0] == (LED[7:4] ^ (LED[7:4] >> 1)));
    end

    initial begin
        for (k = 1; k <= 3; k = k + 1) begin n[k] = 0; f[k] = 0; end
        for (i = 0; i < 60; i = i + 1) begin             // events on and off, 60 stretches
            @(negedge CLK100MHZ); #1 SW = $random;
            repeat (($random & 31) + 4) @(posedge CLK100MHZ);
        end
        @(negedge CLK100MHZ); #1 SW = 1'b1;
        repeat (4 * 40) @(posedge CLK100MHZ);             // 40 events in a row: 15 -> 0 twice
        #2;
        for (k = 1; k <= 3; k = k + 1)
            $display("REQ NUT-CLK-023-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
