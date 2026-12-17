# Inference build: Vivado project, block design, bitstream, XSA, reports.
#   vivado -mode batch -source scripts/build_vivado.tcl          (from inference_build)
# Needs the HLS IPs first (scripts/hls_cnn.tcl, scripts/hls_snn.tcl -> hls/build/*_prj/sol/impl/ip).
#
# Block design = the fixed recording build (rtl/design_1.bd: IMU SPI, IIR, FIR, sample_mux, 3 AXI GPIO)
# plus cnn_accel_0 and snn_accel_0 on two more SmartConnect master ports, all on FCLK_CLK0 (100 MHz).
set ib   [file normalize [file join [file dirname [info script]] ..]]
set proj $ib/vivado
set out  $ib/results/vivado_reports
file mkdir $out

create_project inference $proj -part xc7z020clg400-1 -force
set_property board_part_repo_paths [list "$::env(APPDATA)/Xilinx/Vivado/2026.1/xhub/board_store/xilinx_board_store"] [current_project]
if {[catch {set_property board_part tul.com.tw:pynq-z2:part0:1.0 [current_project]} e]} { puts "WARNING board part: $e" }
set_property target_language VHDL [current_project]

add_files [glob $ib/rtl/*.vhd]
add_files -fileset constrs_1 $ib/rtl/pynq_z2.xdc
add_files -fileset constrs_1 $ib/rtl/timing_extra.xdc
set_property USED_IN_SYNTHESIS false [get_files timing_extra.xdc]

set_property ip_repo_paths [list $ib/hls/build/cnn_prj/sol/impl/ip $ib/hls/build/snn_prj/sol/impl/ip] [current_project]
update_ip_catalog

# ---- block design: start from the recording design
import_files -norecurse $ib/rtl/design_1.bd           ;# copied to vivado/inference.srcs/sources_1/bd/design_1
open_bd_design [get_files design_1.bd]
catch {upgrade_ip [get_ips]}

set_property CONFIG.NUM_MI 5 [get_bd_cells smartconnect_0]
create_bd_cell -type ip -vlnv sdu.dk:gesture:cnn_accel:1.0 cnn_accel_0
create_bd_cell -type ip -vlnv sdu.dk:gesture:snn_accel:1.0 snn_accel_0
connect_bd_intf_net [get_bd_intf_pins smartconnect_0/M03_AXI] [get_bd_intf_pins cnn_accel_0/s_axi_ctrl]
connect_bd_intf_net [get_bd_intf_pins smartconnect_0/M04_AXI] [get_bd_intf_pins snn_accel_0/s_axi_ctrl]
connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins cnn_accel_0/ap_clk] [get_bd_pins snn_accel_0/ap_clk]
connect_bd_net [get_bd_pins proc_sys_reset_0/peripheral_aresetn] [get_bd_pins cnn_accel_0/ap_rst_n] [get_bd_pins snn_accel_0/ap_rst_n]
assign_bd_address
validate_bd_design
save_bd_design
write_bd_tcl -force $ib/results/vivado_reports/design_1_as_tcl.tcl
catch {write_bd_layout -force -format png -scope all $ib/results/vivado_reports/block_design.png}
catch {write_bd_layout -force -format svg -scope all $ib/results/vivado_reports/block_design.svg}

generate_target all [get_files design_1.bd]
set wrapper [make_wrapper -files [get_files design_1.bd] -top]
add_files -norecurse $wrapper
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1

# ---- implementation
launch_runs impl_1 -to_step write_bitstream -jobs 6
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "impl_1 failed: [get_property STATUS [get_runs impl_1]]" }

open_run impl_1
report_timing_summary -file $out/timing_summary.rpt
report_utilization -file $out/utilization.rpt
report_utilization -hierarchical -hierarchical_depth 3 -file $out/utilization_hier.rpt
report_power -file $out/power.rpt
report_power -hier all -file $out/power_hier.rpt
write_hw_platform -fixed -include_bit -force $ib/inference.xsa
file copy -force [glob $proj/inference.runs/impl_1/*.bit] $ib/inference.bit
puts "BUILD OK"
