# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_accel_sparsemux_129_6_1_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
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
    id 464 \
    name cur \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cur \
    op interface \
    ports { cur_address0 { O 6 vector } cur_ce0 { O 1 bit } cur_we0 { O 1 bit } cur_d0 { O 6 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cur'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 400 \
    name icmp280 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp280 \
    op interface \
    ports { icmp280 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 401 \
    name icmp283 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp283 \
    op interface \
    ports { icmp283 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 402 \
    name icmp286 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp286 \
    op interface \
    ports { icmp286 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 403 \
    name icmp289 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp289 \
    op interface \
    ports { icmp289 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 404 \
    name icmp292 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp292 \
    op interface \
    ports { icmp292 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 405 \
    name icmp295 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp295 \
    op interface \
    ports { icmp295 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 406 \
    name icmp298 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp298 \
    op interface \
    ports { icmp298 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 407 \
    name icmp301 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp301 \
    op interface \
    ports { icmp301 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 408 \
    name icmp304 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp304 \
    op interface \
    ports { icmp304 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 409 \
    name icmp307 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp307 \
    op interface \
    ports { icmp307 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 410 \
    name icmp310 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp310 \
    op interface \
    ports { icmp310 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 411 \
    name icmp313 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp313 \
    op interface \
    ports { icmp313 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 412 \
    name icmp316 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp316 \
    op interface \
    ports { icmp316 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 413 \
    name icmp319 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp319 \
    op interface \
    ports { icmp319 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 414 \
    name icmp322 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp322 \
    op interface \
    ports { icmp322 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 415 \
    name icmp325 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp325 \
    op interface \
    ports { icmp325 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 416 \
    name icmp328 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp328 \
    op interface \
    ports { icmp328 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 417 \
    name icmp331 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp331 \
    op interface \
    ports { icmp331 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 418 \
    name icmp334 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp334 \
    op interface \
    ports { icmp334 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 419 \
    name icmp337 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp337 \
    op interface \
    ports { icmp337 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 420 \
    name icmp340 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp340 \
    op interface \
    ports { icmp340 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 421 \
    name icmp343 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp343 \
    op interface \
    ports { icmp343 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 422 \
    name icmp346 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp346 \
    op interface \
    ports { icmp346 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 423 \
    name icmp349 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp349 \
    op interface \
    ports { icmp349 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 424 \
    name icmp352 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp352 \
    op interface \
    ports { icmp352 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 425 \
    name icmp355 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp355 \
    op interface \
    ports { icmp355 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 426 \
    name icmp358 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp358 \
    op interface \
    ports { icmp358 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 427 \
    name icmp361 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp361 \
    op interface \
    ports { icmp361 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 428 \
    name icmp364 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp364 \
    op interface \
    ports { icmp364 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 429 \
    name icmp367 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp367 \
    op interface \
    ports { icmp367 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 430 \
    name icmp370 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp370 \
    op interface \
    ports { icmp370 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 431 \
    name icmp373 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp373 \
    op interface \
    ports { icmp373 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 432 \
    name icmp376 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp376 \
    op interface \
    ports { icmp376 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 433 \
    name icmp379 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp379 \
    op interface \
    ports { icmp379 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 434 \
    name icmp382 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp382 \
    op interface \
    ports { icmp382 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 435 \
    name icmp385 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp385 \
    op interface \
    ports { icmp385 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 436 \
    name icmp388 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp388 \
    op interface \
    ports { icmp388 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 437 \
    name icmp391 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp391 \
    op interface \
    ports { icmp391 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 438 \
    name icmp394 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp394 \
    op interface \
    ports { icmp394 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 439 \
    name icmp397 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp397 \
    op interface \
    ports { icmp397 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 440 \
    name icmp400 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp400 \
    op interface \
    ports { icmp400 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 441 \
    name icmp403 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp403 \
    op interface \
    ports { icmp403 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 442 \
    name icmp406 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp406 \
    op interface \
    ports { icmp406 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 443 \
    name icmp409 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp409 \
    op interface \
    ports { icmp409 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 444 \
    name icmp412 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp412 \
    op interface \
    ports { icmp412 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 445 \
    name icmp415 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp415 \
    op interface \
    ports { icmp415 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 446 \
    name icmp418 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp418 \
    op interface \
    ports { icmp418 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 447 \
    name icmp421 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp421 \
    op interface \
    ports { icmp421 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 448 \
    name icmp424 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp424 \
    op interface \
    ports { icmp424 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 449 \
    name icmp427 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp427 \
    op interface \
    ports { icmp427 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 450 \
    name icmp430 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp430 \
    op interface \
    ports { icmp430 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 451 \
    name icmp433 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp433 \
    op interface \
    ports { icmp433 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 452 \
    name icmp436 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp436 \
    op interface \
    ports { icmp436 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 453 \
    name icmp439 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp439 \
    op interface \
    ports { icmp439 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 454 \
    name icmp442 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp442 \
    op interface \
    ports { icmp442 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 455 \
    name icmp445 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp445 \
    op interface \
    ports { icmp445 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 456 \
    name icmp448 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp448 \
    op interface \
    ports { icmp448 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 457 \
    name icmp451 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp451 \
    op interface \
    ports { icmp451 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 458 \
    name icmp454 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp454 \
    op interface \
    ports { icmp454 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 459 \
    name icmp457 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp457 \
    op interface \
    ports { icmp457 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 460 \
    name icmp460 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp460 \
    op interface \
    ports { icmp460 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 461 \
    name icmp463 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp463 \
    op interface \
    ports { icmp463 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 462 \
    name icmp466 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp466 \
    op interface \
    ports { icmp466 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 463 \
    name icmp469 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_icmp469 \
    op interface \
    ports { icmp469 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 465 \
    name ns_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_ns_out \
    op interface \
    ports { ns_out { O 32 vector } ns_out_ap_vld { O 1 bit } } \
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


