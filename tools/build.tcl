# build.tcl -- non-project Vivado build for the Nexys A7-100T, as used for every experiment in KHNUM
# vivado -mode batch -source tools/build.tcl -tclargs <experiment folder> <top module> <output folder>
set src [file normalize [lindex $argv 0]]; set top [lindex $argv 1]; set out [file normalize [lindex $argv 2]]
file mkdir $out
if {[file exists $src/mig.prj]} {
    # the DDR2 memory controller: generated from mig.prj, its RTL and constraints join the design
    create_project -in_memory -part xc7a100tcsg324-1
    set ipdir $out/ip; file delete -force $ipdir; file mkdir $ipdir
    create_ip -name mig_7series -vendor xilinx.com -library ip -module_name mig_ddr2 -dir $ipdir
    file copy -force $src/mig.prj $ipdir/mig_ddr2/mig.prj
    set_property CONFIG.XML_INPUT_FILE mig.prj [get_ips mig_ddr2]
    set_property generate_synth_checkpoint false [get_files mig_ddr2.xci]
    generate_target all [get_ips mig_ddr2]
} else {
    set_part xc7a100tcsg324-1
}
foreach f [glob -nocomplain $src/rtl/*.v] { read_verilog $f }
foreach f [glob -nocomplain $src/xdc/*.xdc] { read_xdc $f }
synth_design -top $top -part xc7a100tcsg324-1 -flatten_hierarchy rebuilt
opt_design; place_design; route_design
report_timing_summary -max_paths 5 -file $out/timing.rpt
report_utilization -file $out/util.rpt
report_drc -file $out/drc.rpt
write_bitstream -force $out/$top.bit
set wns [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
set whs [get_property SLACK [get_timing_paths -max_paths 1 -hold]]
puts "RESULT top=$top WNS=$wns WHS=$whs"
