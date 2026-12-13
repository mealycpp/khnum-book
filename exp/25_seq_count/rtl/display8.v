// display8.v -- drives all eight digits by taking turns (time multiplexing).
// Each digit can show 0-F, be blank, and light its dot.
// The Nexys A7 display is common anode: 0 = ON for AN, SEG and DP.
module display8 #(
    parameter SEL_LSB = 17          // digit = refresh[19:17]: each digit gets 1.31 ms
)(
    input  wire        clk,
    input  wire [31:0] hex,         // digit 7 = hex[31:28] ... digit 0 = hex[3:0]
    input  wire [7:0]  blank,       // 1 = digit dark
    input  wire [7:0]  dp_on,       // 1 = decimal point lit
    output reg  [6:0]  seg,         // {g,f,e,d,c,b,a}, active low
    output reg         dp,          // active low
    output reg  [7:0]  an           // active low
);
    reg [SEL_LSB+2:0] refresh = 0;
    always @(posedge clk) refresh <= refresh + 1'b1;
    wire [2:0] sel = refresh[SEL_LSB+2:SEL_LSB];   // whose turn it is
    wire [3:0] nib = hex[sel*4 +: 4];                // that digit's value
    always @(*) begin
        an = ~(8'b1 << sel);
        dp = ~dp_on[sel];
        if (blank[sel]) begin
            seg = 7'b111_1111;
        end else begin
            case (nib)                    //  gfedcba
                4'h0: seg = 7'b100_0000;
                4'h1: seg = 7'b111_1001;
                4'h2: seg = 7'b010_0100;
                4'h3: seg = 7'b011_0000;
                4'h4: seg = 7'b001_1001;
                4'h5: seg = 7'b001_0010;
                4'h6: seg = 7'b000_0010;
                4'h7: seg = 7'b111_1000;
                4'h8: seg = 7'b000_0000;
                4'h9: seg = 7'b001_0000;
                4'hA: seg = 7'b000_1000;
                4'hB: seg = 7'b000_0011;
                4'hC: seg = 7'b100_0110;
                4'hD: seg = 7'b010_0001;
                4'hE: seg = 7'b000_0110;
                default: seg = 7'b000_1110;   // F
            endcase
        end
    end
endmodule
