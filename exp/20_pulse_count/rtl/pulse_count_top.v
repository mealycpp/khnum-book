// pulse_count_top.v -- NUT-1 thruster pulse counter: up, down, load, and a saturating mode
//   one step per 10 Hz tick while a button is held
//   BTNC = load SW[7:0]   BTNU = up   BTND = down   SW[15] = 1: stop at the limits, 0: wrap
//   LED[7:0] = the count   LED[14] = AT LIMIT (saturating mode only)   LED[15] = SW[15]
module pulse_count_top #(
    parameter TICK = 10_000_000
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    input         BTNC, BTNU, BTND,
    output [15:0] LED
);
    wire tick;
    tick_gen #(.DIV(TICK)) u_tick (.clk(CLK100MHZ), .tick(tick));

    wire       sat = SW[15];
    reg  [7:0] cnt = 8'd0;
    wire       top = (cnt == 8'd255);
    wire       bot = (cnt == 8'd0);

    always @(posedge CLK100MHZ) begin
        if (tick) begin                                    // R5: nothing moves between ticks
            if (BTNC)                                      // R1: load outranks up and down
                cnt <= SW[7:0];
            else if (BTNU && !BTND)                        // R2: up alone
                cnt <= (sat && top) ? cnt : cnt + 1'b1;    // R3 wrap / R4 saturate
            else if (BTND && !BTNU)                        // R2: down alone
                cnt <= (sat && bot) ? cnt : cnt - 1'b1;
        end
    end

    assign LED = {sat, sat & (top | bot), 6'b0, cnt};
endmodule
