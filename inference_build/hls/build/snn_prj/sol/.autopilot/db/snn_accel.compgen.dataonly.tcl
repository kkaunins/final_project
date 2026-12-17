# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_ctrl {
wsel { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 16
	offset_end 23
	direct_io 0
}
scores { 
	dir O
	width 32
	depth 5
	mode ap_memory
	offset 32
	offset_end 63
	direct_io 0
	core_op ram_1p
	core_impl auto
	core_latency 1
	byte_write 0
}
cls { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 64
	offset_end 71
	direct_io 0
}
n_in { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 80
	offset_end 87
	direct_io 0
}
n_hid { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 96
	offset_end 103
	direct_io 0
}
x { 
	dir I
	width 32
	depth 384
	mode ap_memory
	offset 2048
	offset_end 4095
	direct_io 0
	core_op ram_1p
	core_impl auto
	core_latency 1
	byte_write 0
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
interrupt {
}
}
dict set axilite_register_dict ctrl $port_ctrl


