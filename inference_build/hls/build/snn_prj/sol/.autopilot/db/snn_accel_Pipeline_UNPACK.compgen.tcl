# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 1 \
    name x \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename x \
    op interface \
    ports { x_address0 { O 9 vector } x_ce0 { O 1 bit } x_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'x'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 2 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 3 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1 \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 4 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2 \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 5 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3 \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 6 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4 \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 7 \
    name snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5 \
    op interface \
    ports { snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5_address0 { O 7 vector } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5_ce0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5_we0 { O 1 bit } snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5_d0 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName snn_accel_flow_control_loop_pipe_sequential_init_U
set CompName snn_accel_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix snn_accel_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


