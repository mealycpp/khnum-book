// countdown_top.v -- NUT-1 burn countdown with an audible T-0
//   SW[7:0] = start, in seconds    BTNC held = load it    SW[15] = ARMED: count down
//   display "t-   123" while counting; "    bUrn" once it reaches 0 by counting
//   at T-0: a 1 kHz tone on the audio jack for one second
//   LED[7:0] = seconds left   LED[14] = FIRED   LED[15] = ARMED
module countdown_top #(
    parameter TICK     = 100_000_000,          // clocks per second
    parameter TONE_DIV = 50_000,               // half a tone period: 1 kHz
    parameter SEL_LSB  = 17
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    input         BTNC,
    output [15:0] LED,
    output        AUD_PWM,
    output        AUD_SD,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire sec;
    tick_gen #(.DIV(TICK)) u_sec (.clk(CLK100MHZ), .tick(sec));

    wire armed = SW[15];
    reg  [7:0] cnt   = 8'd0;
    reg        fired = 1'b0;
    reg  [$clog2(TICK)-1:0] ring = 0;          // clocks of tone left
    always @(posedge CLK100MHZ) begin
        if (BTNC) begin                         // R1: load, and forget any earlier burn
            cnt <= SW[7:0]; fired <= 1'b0; ring <= 0;
        end else begin
            if (sec && armed && cnt != 8'd0) begin   // R2, R3: down by one, never below 0
                cnt <= cnt - 1'b1;
                if (cnt == 8'd1) begin fired <= 1'b1; ring <= TICK - 1; end
            end else if (ring != 0)
                ring <= ring - 1'b1;
        end
    end

    // the tone: a square wave, toggled every TONE_DIV clocks
    reg [$clog2(TONE_DIV)-1:0] tc = 0;
    reg tone = 1'b0;
    always @(posedge CLK100MHZ) begin
        if (tc == TONE_DIV - 1) begin tc <= 0; tone <= ~tone; end
        else tc <= tc + 1'b1;
    end
    wire ringing = (ring != 0);
    // the board's audio input must be pulled low or released, never driven high
    assign AUD_PWM = (ringing & tone) ? 1'bz : 1'b0;
    assign AUD_SD  = ringing;                  // the amplifier is on only while it rings

    // the display
    wire [11:0] dec;
    wire [2:0]  lead;
    bin2bcd   #(.W(8), .D(3)) u_bcd (.bin(cnt), .bcd(dec));
    lead_blank #(.D(3))       u_lb  (.bcd(dec), .blank(lead));
    wire [6:0] g2, g1, g0;
    sseg_hex u_h2 (.hex(dec[11:8]), .seg(g2));
    sseg_hex u_h1 (.hex(dec[7:4]),  .seg(g1));
    sseg_hex u_h0 (.hex(dec[3:0]),  .seg(g0));
    localparam [6:0] G_OFF = 7'b111_1111, G_t = 7'b000_0111, G_MINUS = 7'b011_1111;
    localparam [6:0] G_b = 7'b000_0011, G_U = 7'b100_0001, G_r = 7'b010_1111, G_n = 7'b010_1011;
    wire [55:0] counting = {G_t, G_MINUS, G_OFF, G_OFF, G_OFF,
                            lead[2] ? G_OFF : g2, lead[1] ? G_OFF : g1, g0};
    wire [55:0] burn     = {G_OFF, G_OFF, G_OFF, G_OFF, G_b, G_U, G_r, G_n};
    display8_glyph #(.SEL_LSB(SEL_LSB)) u_disp (.clk(CLK100MHZ), .glyphs(fired ? burn : counting),
                                                .dp_on(8'b0000_0000), .seg(SEG), .dp(DP), .an(AN));

    assign LED = {armed, fired, 6'b0, cnt};
endmodule
