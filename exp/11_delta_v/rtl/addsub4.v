// addsub4.v -- adder that subtracts: invert b and carry in 1
module addsub4 (
    input  [3:0] a, b,
    input        m,        // 0 = add, 1 = subtract
    output [3:0] r,
    output       cout      // in subtract mode: NOT-borrow
);
    wire [3:0] bx = b ^ {4{m}};      // m=1 flips every bit
    // ... and adds the +1; every operand is 5 bits wide, so the carry lands in cout
    assign {cout, r} = {1'b0, a} + {1'b0, bx} + {4'b0000, m};
endmodule
