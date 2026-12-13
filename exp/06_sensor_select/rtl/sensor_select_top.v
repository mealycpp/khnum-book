// sensor_select_top.v -- NUT-1 redundant sun-sensor select, built three dissimilar ways
//   SW[3:0] = the "sun seen" bit from sensors 0..3, SW[5:4] = which sensor is prime
//   LED[0] = selected bit, case statement        R1
//   LED[1] = selected bit, tree of 2:1 muxes     R1
//   LED[2] = selected bit, one indexed line      R1
//   LED[3] = CROSS-CHECK OK: all three agree     R2
module sensor_select_top (
    input  [5:0] SW,
    output [3:0] LED
);
    wire [3:0] d   = SW[3:0];
    wire [1:0] sel = SW[5:4];
    wire y_case, y_tree, y_index;

    mux4        u_case (.d(d), .sel(sel), .y(y_case));
    mux4_struct u_tree (.d(d), .sel(sel), .y(y_tree));
    assign y_index = d[sel];

    assign LED[0] = y_case;
    assign LED[1] = y_tree;
    assign LED[2] = y_index;
    assign LED[3] = (y_case == y_tree) && (y_tree == y_index);
endmodule
