# SNN accelerator: C-simulation, synthesis, IP export.
#   vitis-run --mode hls --tcl scripts/hls_snn.tcl        (run from inference_build/hls/build)
# Set env HLS_STEPS to e.g. "csim" or "csim syn export" (default: all three).
set src [file normalize [file join [file dirname [info script]] .. hls snn]]
set steps [expr {[info exists ::env(HLS_STEPS)] ? $::env(HLS_STEPS) : "csim syn export"}]
open_project -reset snn_prj
set_top snn_accel
add_files $src/snn.cpp -cflags "-I$src"
add_files -tb $src/tb_snn.cpp -cflags "-I$src"
open_solution -reset sol -flow_target vivado
set_part xc7z020clg400-1
create_clock -period 10 -name default
if {[lsearch $steps csim] >= 0} { csim_design }
if {[lsearch $steps syn] >= 0} { csynth_design }
if {[lsearch $steps export] >= 0} {
    export_design -format ip_catalog -vendor sdu.dk -library gesture -version 1.0 -ipname snn_accel
}
exit
