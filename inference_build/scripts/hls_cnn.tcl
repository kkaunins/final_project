# CNN accelerator: C-simulation, synthesis, IP export.
#   vitis-run --mode hls --tcl scripts/hls_cnn.tcl        (run from inference_build/hls/build)
# Set env HLS_STEPS to e.g. "csim" or "csim syn export" (default: all three).
set src [file normalize [file join [file dirname [info script]] .. hls cnn]]
set steps [expr {[info exists ::env(HLS_STEPS)] ? $::env(HLS_STEPS) : "csim syn export"}]
open_project -reset cnn_prj
set_top cnn_accel
add_files $src/cnn.cpp -cflags "-I$src"
add_files -tb $src/tb_cnn.cpp -cflags "-I$src"
open_solution -reset sol -flow_target vivado
set_part xc7z020clg400-1
create_clock -period 10 -name default
if {[lsearch $steps csim] >= 0} { csim_design }
if {[lsearch $steps syn] >= 0} { csynth_design }
if {[lsearch $steps export] >= 0} {
    export_design -format ip_catalog -vendor sdu.dk -library gesture -version 1.0 -ipname cnn_accel
}
exit
