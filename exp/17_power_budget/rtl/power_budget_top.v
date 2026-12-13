// power_budget_top.v -- NUT-1 power budget on two display pages
//   solar generation = SW[7:0] watts, load = SW[15:8] watts
//   page 0 (BTNC up):   "bAL" and the balance, generation - load, in decimal    R1, R2
//   page 1 (BTNC held): "EcL" and the eclipse energy, load x 36 minutes,
//                       in watt-minutes                                       R3
//   LED[15] = DEFICIT: the load is larger than the generation                  R4
module power_budget_top #(
    parameter SEL_LSB = 17
)(
    input         CLK100MHZ,
    input  [15:0] SW,
    input         BTNC,
    output [15:0] LED,
    output [6:0]  SEG,
    output        DP,
    output [7:0]  AN
);
    wire [7:0] gen  = SW[7:0];
    wire [7:0] load = SW[15:8];

    // page 0: the balance as a sign and a size, so it always fits in 8 bits
    wire       neg = (load > gen);
    wire [7:0] mag = neg ? load - gen : gen - load;
    // page 1: 255 W x 36 min = 9180 needs 14 bits. An 8-bit wire would keep only
    // the low 8 bits of the product, and nothing would warn you.
    wire [13:0] energy = load * 6'd36;

    wire [11:0] mag_dec;
    wire [15:0] en_dec;
    wire [2:0]  mag_lead;
    wire [3:0]  en_lead;
    bin2bcd   #(.W(8),  .D(3)) u_b1 (.bin(mag),    .bcd(mag_dec));
    bin2bcd   #(.W(14), .D(4)) u_b2 (.bin(energy), .bcd(en_dec));
    lead_blank #(.D(3))        u_l1 (.bcd(mag_dec), .blank(mag_lead));
    lead_blank #(.D(4))        u_l2 (.bcd(en_dec),  .blank(en_lead));

    // the four value digits (3..0) of the page being shown
    wire [15:0] val  = BTNC ? en_dec  : {4'h0, mag_dec};
    wire [3:0]  dark = BTNC ? en_lead : {1'b1, mag_lead};

    // the minus sign sits in the dark digit just left of the first digit shown
    wire [3:0] minus;
    assign minus[3] = neg & ~mag_lead[2];
    assign minus[2] = neg &  mag_lead[2] & ~mag_lead[1];
    assign minus[1] = neg &  mag_lead[2] &  mag_lead[1];
    assign minus[0] = 1'b0;

    localparam [6:0] G_BLANK = 7'b111_1111, G_MINUS = 7'b011_1111;   // gfedcba, active low
    localparam [6:0] G_b = 7'b000_0011, G_A = 7'b000_1000, G_L = 7'b100_0111;
    localparam [6:0] G_E = 7'b000_0110, G_c = 7'b010_0111;

    wire [27:0] vglyph;              // digits 3..0
    genvar k;
    generate
        for (k = 0; k < 4; k = k + 1) begin : digit
            wire [6:0] hex_g;
            sseg_hex u_hex (.hex(val[4*k +: 4]), .seg(hex_g));
            assign vglyph[7*k +: 7] = (!BTNC && minus[k]) ? G_MINUS
                                    : dark[k]             ? G_BLANK
                                    :                       hex_g;
        end
    endgenerate

    wire [27:0] label = BTNC ? {G_E, G_c, G_L, G_BLANK}      // digits 7..4
                             : {G_b, G_A, G_L, G_BLANK};

    display8_raw #(.SEL_LSB(SEL_LSB)) u_disp (.clk(CLK100MHZ), .glyphs({label, vglyph}),
                                              .seg(SEG), .dp(DP), .an(AN));
    assign LED = {neg, 15'b0};
endmodule
