# Program the PYNQ-Z2 with the RECORDING build over JTAG (no Vitis GUI needed).
# Run from a terminal (board on USB, boot jumper on JTAG; close Vitis first):
#   C:\AMDDesignTools\2026.1\Vitis\bin\xsdb.bat program_recording.tcl
# Needed again after every power cycle or press of the PS reset button (SRST).
set rb   [file normalize [file dirname [info script]]]
set hw   $rb/I_hateVitis/export/I_hateVitis/hw
set bit  $hw/record_fixed.bit
set init $hw/ps7_init.tcl
set elf  $rb/record_plz/build/record_plz.elf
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
