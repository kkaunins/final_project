# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_9_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_10_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_10_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_10_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_12_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_11_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_12_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_11_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_11_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler cnn_accel_sparsemux_7_2_12_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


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
    id 109 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 110 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 111 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 112 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 113 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 114 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 115 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 116 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 117 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 118 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14_address0 { O 7 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14_we0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 119 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_10 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_10 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_10_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_10_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_10_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_10_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_10'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 120 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_11 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_11 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_11_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_11_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_11_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_11_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_11'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 121 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_12 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_12 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_12_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_12_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_12_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_12_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_12'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 122 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_13 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_13 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_13_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_13_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_13_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_13_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_13'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 123 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_14 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_14 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_14_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_14_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_14_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_14_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_14'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 124 \
    name p_ZZ9cnn_accelPKjjPiS1_E2a1_15 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename p_ZZ9cnn_accelPKjjPiS1_E2a1_15 \
    op interface \
    ports { p_ZZ9cnn_accelPKjjPiS1_E2a1_15_address0 { O 7 vector } p_ZZ9cnn_accelPKjjPiS1_E2a1_15_ce0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_15_we0 { O 1 bit } p_ZZ9cnn_accelPKjjPiS1_E2a1_15_d0 { O 7 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZZ9cnn_accelPKjjPiS1_E2a1_15'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 125 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 126 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 127 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 128 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 129 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 130 \
    name cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 \
    op interface \
    ports { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_address0 { O 8 vector } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_ce0 { O 1 bit } cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 108 \
    name set \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_set \
    op interface \
    ports { set { I 2 vector } } \
} "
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


