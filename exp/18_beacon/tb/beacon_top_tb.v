`timescale 1ns/1ps
module beacon_top_tb;
    reg         CLK100MHZ = 0;
    reg  [1:0]  SW = 2'b00;
    wire [6:0]  SEG;
    wire        DP;
    wire [7:0]  AN;
    wire [63:0] text;
    wire [7:0]  dots;
    reg  [63:0] want;
    integer s, k, p, q, errors = 0;
    integer n [1:5];
    integer f [1:5];

    // STEP = 200: the message moves every 200 clocks instead of every 0.3 s
    beacon_top #(.SEL_LSB(2), .STEP(200)) dut (.CLK100MHZ(CLK100MHZ), .SW(SW),
                                               .SEG(SEG), .DP(DP), .AN(AN));
    display_model eye (.an(AN), .seg(SEG), .dp(DP), .text(text), .dots(dots));
    always #5 CLK100MHZ = ~CLK100MHZ;

    // the message as the display shows it: S and 5 look the same, so the model reads S as 5
    localparam [8*24-1:0] SEEN = "nUt-1  bEACon  5AFE     ";

    task req(input integer r, input ok);
        begin
            n[r] = n[r] + 1;
            if (ok !== 1'b1) begin
                f[r] = f[r] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-018-R%0d at position %0d: display reads '%s', expected '%s'",
                         r, p, text, want);
            end
        end
    endtask

    task check_window(input integer r, input integer start);
        begin
            for (k = 0; k < 8; k = k + 1)
                want[8*(7 - k) +: 8] = SEEN[8*(23 - (start + k) % 24) +: 8];
            req(r, text === want);
        end
    endtask

    initial begin
        for (k = 1; k <= 5; k = k + 1) begin n[k] = 0; f[k] = 0; end
        repeat (100) @(posedge CLK100MHZ);
        p = 0; check_window(1, 0);                // R1 at power-up: "nUt-1  b"
        for (s = 1; s <= 30; s = s + 1) begin     // R2 forward 30 steps, wrapping past the end
            repeat (200) @(posedge CLK100MHZ);
            p = (p + 1) % 24; check_window(2, p);
        end
        SW = 2'b01;                                // R3 held: nothing moves
        repeat (1000) @(posedge CLK100MHZ);
        check_window(3, p);
        SW = 2'b10;                                // R4 backward 10 steps, wrapping past the start
        for (s = 1; s <= 10; s = s + 1) begin
            repeat (200) @(posedge CLK100MHZ);
            p = (p + 23) % 24; check_window(4, p);
        end
        // R5 every character of the message has a shape: none reads as '?',
        // and only spaces are dark
        for (q = 0; q < 24; q = q + 1) begin
            n[5] = n[5] + 1;
            if (SEEN[8*(23 - q) +: 8] == "?" ||
                (dut.glyph(dut.char_at(q)) == 7'b111_1111) != (dut.char_at(q) == " ")) begin
                f[5] = f[5] + 1; errors = errors + 1;
                $display("FAIL NUT-TLM-018-R5 character %0d has no glyph", q);
            end
        end
        for (k = 1; k <= 5; k = k + 1)
            $display("REQ NUT-TLM-018-R%0d checks=%0d fails=%0d", k, n[k], f[k]);
        $display("done: %0d errors", errors);
        $finish;
    end
endmodule
