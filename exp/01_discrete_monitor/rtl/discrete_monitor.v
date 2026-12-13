// discrete_monitor.v -- NUT-1 ground support panel, first light
//   Each switch stands in for one discrete line from a subsystem.
//   Each LED is that line's status lamp.            NUT-GSE-001-R1, R2
module discrete_monitor (
    input  [15:0] SW,     // discrete inputs 0..15
    output [15:0] LED     // status lamps 0..15
);
    assign LED = SW;      // one wire per discrete, nothing else
endmodule
