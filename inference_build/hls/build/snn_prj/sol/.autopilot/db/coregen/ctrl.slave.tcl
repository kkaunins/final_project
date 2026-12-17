dict set slaves ctrl {ports {wsel {type i_ap_none width 32} scores {type o_ap_memory width 32} cls {type o_ap_vld width 32} n_in {type o_ap_vld width 32} n_hid {type o_ap_vld width 32} x {type i_ap_memory width 32} ap_start {type ap_ctrl width 1} ap_done {type ap_ctrl width 1} ap_ready {type ap_ctrl width 1} ap_idle {type ap_ctrl width 1}} mems {scores {width 32} x {width 32}} has_ctrl 1}
set datawidth 32
set addrwidth 64
set intr_clr_mode TOW
