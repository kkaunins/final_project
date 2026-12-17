# Program the PYNQ-Z2 over JTAG and start the inference firmware (no Vitis GUI needed).
#   xsdb scripts/program_board.tcl           (from inference_build, board on USB, jumper on JTAG)
set ib   [file normalize [file join [file dirname [info script]] ..]]
set bit  $ib/inference.bit
set elf  [lindex [glob $ib/vitis_ws/inference_app/build/*.elf] 0]
set init [lindex [glob $ib/vitis_ws/inference_pfm/hw/sdt/ps7_init.tcl $ib/vitis_ws/inference_pfm/hw/ps7_init.tcl $ib/vitis_ws/inference_pfm/export/inference_pfm/hw/sdt/ps7_init.tcl $ib/vitis_ws/inference_pfm/export/inference_pfm/hw/ps7_init.tcl] 0]
puts "bit  $bit\nelf  $elf\ninit $init"

connect
targets -set -nocase -filter {name =~ "*APU*"}
rst -system
after 1500
targets -set -nocase -filter {name =~ "*xc7z020*"}
fpga -file $bit
targets -set -nocase -filter {name =~ "*APU*"}
source $init
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*Cortex-A9*#0"}
rst -processor
dow $elf
con
puts "PROGRAMMED"
disconnect
exit
