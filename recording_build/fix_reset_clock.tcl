# Repairs the recording build block design, rebuilds the bitstream and exports a new XSA.
#
# What was wrong (compared with the working project_1):
#   1. The RTL blocks (clk_divider, CTRL, IMU_Sequencer, iir_filter, fir_filter, sample_mux) reset on
#      rst = '1', but were wired to proc_sys_reset/peripheral_aresetn (active LOW).
#   2. To compensate, rst_0 (BTN0, '1' when pressed) was declared ACTIVE_LOW, so proc_sys_reset sees
#      a permanent aux reset: peripheral_aresetn stays 0. The RTL runs (LEDs look fine), but the
#      SmartConnect and the three AXI GPIOs are held in reset, so the PS stalls on the first GPIO access.
#   3. The PL ran from the 125 MHz board clock (clk_0, H16), giving 312.5 kHz instead of the 250 kHz
#      assumed by the RTL generics and by CLK_HZ in the Python scripts.
#
# Run from a shell (Vivado closed on this project):
#   vivado -mode batch -source fix_reset_clock.tcl
# or in the Vivado Tcl console with the project open: source <path>/fix_reset_clock.tcl

set here [file dirname [file normalize [info script]]]
if {[catch {current_project}]} {
    open_project [file join $here record.xpr]
}
open_bd_design [get_files design_1.bd]

set rtl_cells {clk_divider_0 CTRL_0 IMU_Sequencer_0 iir_filter_0 fir_filter_0 sample_mux_0}

# ---- 1+2. resets -------------------------------------------------------------------------------
set_property CONFIG.POLARITY ACTIVE_HIGH [get_bd_ports rst_0]
set_property CONFIG.C_AUX_RESET_HIGH 1 [get_bd_cells proc_sys_reset_0]

foreach c $rtl_cells {
    disconnect_bd_net [get_bd_nets proc_sys_reset_0_peripheral_aresetn] [get_bd_pins $c/rst]
}
set rst_pins {}
foreach c $rtl_cells { lappend rst_pins [get_bd_pins $c/rst] }
connect_bd_net [get_bd_pins proc_sys_reset_0/peripheral_reset] {*}$rst_pins
foreach c $rtl_cells {
    catch { set_property CONFIG.POLARITY ACTIVE_HIGH [get_bd_pins $c/rst] }
}

# ---- 3. one clock: FCLK_CLK0 (100 MHz) for AXI, reset block and clk_divider ---------------------
set fclk [get_bd_pins processing_system7_0/FCLK_CLK0]
disconnect_bd_net [get_bd_nets -of_objects $fclk] [get_bd_pins smartconnect_0/aclk1]
delete_bd_objs [get_bd_nets clk_0_1]
delete_bd_objs [get_bd_ports clk_0]
set_property CONFIG.NUM_CLKS 1 [get_bd_cells smartconnect_0]
connect_bd_net $fclk \
    [get_bd_pins smartconnect_0/aclk] \
    [get_bd_pins axi_gpio_0/s_axi_aclk] \
    [get_bd_pins axi_gpio_1/s_axi_aclk] \
    [get_bd_pins axi_gpio_2/s_axi_aclk] \
    [get_bd_pins proc_sys_reset_0/slowest_sync_clk] \
    [get_bd_pins clk_divider_0/clk]

validate_bd_design
save_bd_design

set bd [get_files design_1.bd]
generate_target all $bd
make_wrapper -files $bd -top -force

# ---- build ---------------------------------------------------------------------------------------
reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1

set st [get_property STATUS [get_runs impl_1]]
puts "impl_1 status: $st"
if {![string match "*write_bitstream Complete*" $st]} {
    error "Bitstream not generated, see record.runs/impl_1/runme.log"
}

open_run impl_1
report_timing_summary -file [file join $here reports timing_summary.rpt]
report_utilization -hierarchical -file [file join $here reports utilization_hier.rpt]

write_hw_platform -fixed -include_bit -force [file join $here record_fixed.xsa]
puts "XSA written: [file join $here record_fixed.xsa]"
