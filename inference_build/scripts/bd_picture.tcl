# Writes the block design as a picture (needs the GUI; opens and closes Vivado by itself).
#   vivado -mode gui -source scripts/bd_picture.tcl          (from inference_build)
set ib [file normalize [file join [file dirname [info script]] ..]]
if {[catch {
    open_project $ib/vivado/inference.xpr
    open_bd_design [get_files design_1.bd]
    start_gui
    write_bd_layout -force -format svg -orientation landscape $ib/results/figures/block_design.svg
    write_bd_layout -force -format pdf -orientation landscape $ib/results/figures/block_design.pdf
} err]} { puts "BD PICTURE ERROR: $err" }
exit
