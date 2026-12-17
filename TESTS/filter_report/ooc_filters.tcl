# Out-of-context implementation of each filter alone, for the report (resources + timing).
#   vivado -mode batch -source ooc_filters.tcl
# The filters run at 250 kHz in the design; here they are constrained at 100 MHz (10 ns) to show
# the margin. Results: ooc_<filter>_util.rpt, ooc_<filter>_timing.rpt
set here [file dirname [file normalize [info script]]]
set src  [file normalize [file join $here .. record.srcs sources_1 imports {course project sources}]]
set designs [list \
    iir_filter [list [file join $src iir_output iir_coeffs_pkg.vhd] [file join $src wip-w-both-filters iir_filter.vhd]] \
    fir_filter [list [file join $src karlis fir_coeffs_pkg.vhd]      [file join $src karlis fir_filter.vhd]] ]

foreach {top files} $designs {
    create_project -in_memory -part xc7z020clg400-1
    read_vhdl $files
    synth_design -top $top -part xc7z020clg400-1 -mode out_of_context
    create_clock -name clk -period 10.000 [get_ports clk]
    opt_design
    place_design
    route_design
    report_utilization    -file [file join $here ooc_${top}_util.rpt]
    report_timing_summary -file [file join $here ooc_${top}_timing.rpt]
    report_timing -max_paths 1 -file [file join $here ooc_${top}_critpath.rpt]
    close_project
}
