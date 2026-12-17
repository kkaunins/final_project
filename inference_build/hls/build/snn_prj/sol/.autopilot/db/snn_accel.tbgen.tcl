set moduleName snn_accel
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 9
set C_modelName {snn_accel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict x { MEM_WIDTH 32 MEM_SIZE 1536 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict scores { MEM_WIDTH 32 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ x int 32 regular {axi_slave 0}  }
	{ wsel int 32 regular {axi_slave 0}  }
	{ scores int 32 regular {axi_slave 1}  }
	{ cls int 32 regular {axi_slave 1}  }
	{ n_in int 32 regular {axi_slave 1}  }
	{ n_hid int 32 regular {axi_slave 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "x", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_memory","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":2048}, "offset_end" : {"in":4095}} , 
 	{ "Name" : "wsel", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "scores", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_memory","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":32}, "offset_end" : {"out":63}} , 
 	{ "Name" : "cls", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":64}, "offset_end" : {"out":71}} , 
 	{ "Name" : "n_in", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":80}, "offset_end" : {"out":87}} , 
 	{ "Name" : "n_hid", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":96}, "offset_end" : {"out":103}} ]}
# RTL Port declarations: 
set portNum 20
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ s_axi_ctrl_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWADDR sc_in sc_lv 12 signal -1 } 
	{ s_axi_ctrl_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_ctrl_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_ctrl_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARADDR sc_in sc_lv 12 signal -1 } 
	{ s_axi_ctrl_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_ctrl_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_ctrl_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_ctrl_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "ctrl", "role": "AWADDR" },"address":[{"name":"snn_accel","role":"start","value":"0","valid_bit":"0"},{"name":"snn_accel","role":"continue","value":"0","valid_bit":"4"},{"name":"snn_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"wsel","role":"data","value":"16"},{"name":"x","role":"data","value":"2048"}] },
	{ "name": "s_axi_ctrl_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWVALID" } },
	{ "name": "s_axi_ctrl_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWREADY" } },
	{ "name": "s_axi_ctrl_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WVALID" } },
	{ "name": "s_axi_ctrl_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WREADY" } },
	{ "name": "s_axi_ctrl_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "WDATA" } },
	{ "name": "s_axi_ctrl_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "ctrl", "role": "WSTRB" } },
	{ "name": "s_axi_ctrl_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "ctrl", "role": "ARADDR" },"address":[{"name":"snn_accel","role":"start","value":"0","valid_bit":"0"},{"name":"snn_accel","role":"done","value":"0","valid_bit":"1"},{"name":"snn_accel","role":"idle","value":"0","valid_bit":"2"},{"name":"snn_accel","role":"ready","value":"0","valid_bit":"3"},{"name":"snn_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"scores","role":"data","value":"32"},{"name":"cls","role":"data","value":"64"}, {"name":"cls","role":"valid","value":"68","valid_bit":"0"},{"name":"n_in","role":"data","value":"80"}, {"name":"n_in","role":"valid","value":"84","valid_bit":"0"},{"name":"n_hid","role":"data","value":"96"}, {"name":"n_hid","role":"valid","value":"100","valid_bit":"0"}] },
	{ "name": "s_axi_ctrl_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARVALID" } },
	{ "name": "s_axi_ctrl_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARREADY" } },
	{ "name": "s_axi_ctrl_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RVALID" } },
	{ "name": "s_axi_ctrl_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RREADY" } },
	{ "name": "s_axi_ctrl_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "RDATA" } },
	{ "name": "s_axi_ctrl_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "RRESP" } },
	{ "name": "s_axi_ctrl_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BVALID" } },
	{ "name": "s_axi_ctrl_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BREADY" } },
	{ "name": "s_axi_ctrl_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	snn_accel {
		x {Type I LastRead 1 FirstWrite -1}
		wsel {Type I LastRead 2 FirstWrite -1}
		scores {Type O LastRead -1 FirstWrite 0}
		cls {Type O LastRead -1 FirstWrite 6}
		n_in {Type O LastRead -1 FirstWrite 6}
		n_hid {Type O LastRead -1 FirstWrite 6}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd {Type IO LastRead -1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1 {Type IO LastRead -1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2 {Type IO LastRead -1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3 {Type IO LastRead -1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4 {Type IO LastRead -1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5 {Type IO LastRead -1 FirstWrite -1}
		p_ZL3SB2_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SB2_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SB2_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SB2_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SB2_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_31 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_32 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_33 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_34 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_35 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_36 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_37 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_38 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_39 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_40 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_41 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_42 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_43 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_44 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_45 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_46 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_47 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_48 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_49 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_50 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_51 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_52 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_53 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_54 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_55 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_56 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_57 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_58 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_59 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_60 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_61 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_62 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_63 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_31 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_32 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_33 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_34 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_35 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_36 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_37 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_38 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_39 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_40 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_41 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_42 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_43 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_44 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_45 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_46 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_47 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_48 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_49 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_50 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_51 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_52 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_53 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_54 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_55 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_56 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_57 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_58 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_59 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_60 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_61 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_62 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_63 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_4 {Type I LastRead -1 FirstWrite -1}}
	snn_accel_Pipeline_UNPACK {
		x {Type I LastRead 1 FirstWrite -1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd {Type O LastRead -1 FirstWrite 2}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_1 {Type O LastRead -1 FirstWrite 2}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_2 {Type O LastRead -1 FirstWrite 2}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_3 {Type O LastRead -1 FirstWrite 2}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_4 {Type O LastRead -1 FirstWrite 1}
		snn_accel_unsigned_int_const_unsigned_int_int_int_int_int_xd_5 {Type O LastRead -1 FirstWrite 1}}
	snn_accel_Pipeline_VITIS_LOOP_155_13 {
		empty_18 {Type I LastRead 0 FirstWrite -1}
		empty_19 {Type I LastRead 0 FirstWrite -1}
		empty_20 {Type I LastRead 0 FirstWrite -1}
		empty_21 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		scores {Type O LastRead -1 FirstWrite 0}
		best_out {Type O LastRead -1 FirstWrite 0}}
	snn_accel_Pipeline_IN {
		sub_ln97_63 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_62 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_61 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_60 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_59 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_58 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_57 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_56 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_55 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_54 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_53 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_52 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_51 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_50 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_49 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_48 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_47 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_46 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_45 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_44 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_43 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_42 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_41 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_40 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_39 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_38 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_37 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_36 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_35 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_34 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_33 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_32 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_31 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_30 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_29 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_28 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_27 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_26 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_25 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_24 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_23 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_22 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_21 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_20 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_19 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_18 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_17 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_16 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_15 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_14 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_13 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_12 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_11 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_10 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_9 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_8 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_7 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_6 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_5 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_4 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_3 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_2 {Type I LastRead 0 FirstWrite -1}
		sub_ln97_1 {Type I LastRead 0 FirstWrite -1}
		sub_ln97 {Type I LastRead 0 FirstWrite -1}
		na_15 {Type I LastRead 0 FirstWrite -1}
		act {Type I LastRead 0 FirstWrite -1}
		mul_ln106 {Type I LastRead 0 FirstWrite -1}
		p_out {Type O LastRead -1 FirstWrite 1}
		p_out1 {Type O LastRead -1 FirstWrite 1}
		p_out2 {Type O LastRead -1 FirstWrite 1}
		p_out3 {Type O LastRead -1 FirstWrite 1}
		p_out4 {Type O LastRead -1 FirstWrite 1}
		p_out5 {Type O LastRead -1 FirstWrite 1}
		p_out6 {Type O LastRead -1 FirstWrite 1}
		p_out7 {Type O LastRead -1 FirstWrite 1}
		p_out8 {Type O LastRead -1 FirstWrite 1}
		p_out9 {Type O LastRead -1 FirstWrite 1}
		p_out10 {Type O LastRead -1 FirstWrite 1}
		p_out11 {Type O LastRead -1 FirstWrite 1}
		p_out12 {Type O LastRead -1 FirstWrite 1}
		p_out13 {Type O LastRead -1 FirstWrite 1}
		p_out14 {Type O LastRead -1 FirstWrite 1}
		p_out15 {Type O LastRead -1 FirstWrite 1}
		p_out16 {Type O LastRead -1 FirstWrite 1}
		p_out17 {Type O LastRead -1 FirstWrite 1}
		p_out18 {Type O LastRead -1 FirstWrite 1}
		p_out19 {Type O LastRead -1 FirstWrite 1}
		p_out20 {Type O LastRead -1 FirstWrite 1}
		p_out21 {Type O LastRead -1 FirstWrite 1}
		p_out22 {Type O LastRead -1 FirstWrite 1}
		p_out23 {Type O LastRead -1 FirstWrite 1}
		p_out24 {Type O LastRead -1 FirstWrite 1}
		p_out25 {Type O LastRead -1 FirstWrite 1}
		p_out26 {Type O LastRead -1 FirstWrite 1}
		p_out27 {Type O LastRead -1 FirstWrite 1}
		p_out28 {Type O LastRead -1 FirstWrite 1}
		p_out29 {Type O LastRead -1 FirstWrite 1}
		p_out30 {Type O LastRead -1 FirstWrite 1}
		p_out31 {Type O LastRead -1 FirstWrite 1}
		p_out32 {Type O LastRead -1 FirstWrite 1}
		p_out33 {Type O LastRead -1 FirstWrite 1}
		p_out34 {Type O LastRead -1 FirstWrite 1}
		p_out35 {Type O LastRead -1 FirstWrite 1}
		p_out36 {Type O LastRead -1 FirstWrite 1}
		p_out37 {Type O LastRead -1 FirstWrite 1}
		p_out38 {Type O LastRead -1 FirstWrite 1}
		p_out39 {Type O LastRead -1 FirstWrite 1}
		p_out40 {Type O LastRead -1 FirstWrite 1}
		p_out41 {Type O LastRead -1 FirstWrite 1}
		p_out42 {Type O LastRead -1 FirstWrite 1}
		p_out43 {Type O LastRead -1 FirstWrite 1}
		p_out44 {Type O LastRead -1 FirstWrite 1}
		p_out45 {Type O LastRead -1 FirstWrite 1}
		p_out46 {Type O LastRead -1 FirstWrite 1}
		p_out47 {Type O LastRead -1 FirstWrite 1}
		p_out48 {Type O LastRead -1 FirstWrite 1}
		p_out49 {Type O LastRead -1 FirstWrite 1}
		p_out50 {Type O LastRead -1 FirstWrite 1}
		p_out51 {Type O LastRead -1 FirstWrite 1}
		p_out52 {Type O LastRead -1 FirstWrite 1}
		p_out53 {Type O LastRead -1 FirstWrite 1}
		p_out54 {Type O LastRead -1 FirstWrite 1}
		p_out55 {Type O LastRead -1 FirstWrite 1}
		p_out56 {Type O LastRead -1 FirstWrite 1}
		p_out57 {Type O LastRead -1 FirstWrite 1}
		p_out58 {Type O LastRead -1 FirstWrite 1}
		p_out59 {Type O LastRead -1 FirstWrite 1}
		p_out60 {Type O LastRead -1 FirstWrite 1}
		p_out61 {Type O LastRead -1 FirstWrite 1}
		p_out62 {Type O LastRead -1 FirstWrite 1}
		p_out63 {Type O LastRead -1 FirstWrite 1}
		p_ZL3SW1_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_31 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_32 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_33 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_34 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_35 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_36 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_37 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_38 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_39 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_40 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_41 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_42 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_43 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_44 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_45 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_46 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_47 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_48 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_49 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_50 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_51 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_52 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_53 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_54 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_55 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_56 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_57 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_58 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_59 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_60 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_61 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_62 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW1_63 {Type I LastRead -1 FirstWrite -1}}
	snn_accel_Pipeline_REC {
		p_reload {Type I LastRead 0 FirstWrite -1}
		p_reload546 {Type I LastRead 0 FirstWrite -1}
		p_reload547 {Type I LastRead 0 FirstWrite -1}
		p_reload548 {Type I LastRead 0 FirstWrite -1}
		p_reload549 {Type I LastRead 0 FirstWrite -1}
		p_reload550 {Type I LastRead 0 FirstWrite -1}
		p_reload551 {Type I LastRead 0 FirstWrite -1}
		p_reload552 {Type I LastRead 0 FirstWrite -1}
		p_reload553 {Type I LastRead 0 FirstWrite -1}
		p_reload554 {Type I LastRead 0 FirstWrite -1}
		p_reload555 {Type I LastRead 0 FirstWrite -1}
		p_reload556 {Type I LastRead 0 FirstWrite -1}
		p_reload557 {Type I LastRead 0 FirstWrite -1}
		p_reload558 {Type I LastRead 0 FirstWrite -1}
		p_reload559 {Type I LastRead 0 FirstWrite -1}
		p_reload560 {Type I LastRead 0 FirstWrite -1}
		p_reload561 {Type I LastRead 0 FirstWrite -1}
		p_reload562 {Type I LastRead 0 FirstWrite -1}
		p_reload563 {Type I LastRead 0 FirstWrite -1}
		p_reload564 {Type I LastRead 0 FirstWrite -1}
		p_reload565 {Type I LastRead 0 FirstWrite -1}
		p_reload566 {Type I LastRead 0 FirstWrite -1}
		p_reload567 {Type I LastRead 0 FirstWrite -1}
		p_reload568 {Type I LastRead 0 FirstWrite -1}
		p_reload569 {Type I LastRead 0 FirstWrite -1}
		p_reload570 {Type I LastRead 0 FirstWrite -1}
		p_reload571 {Type I LastRead 0 FirstWrite -1}
		p_reload572 {Type I LastRead 0 FirstWrite -1}
		p_reload573 {Type I LastRead 0 FirstWrite -1}
		p_reload574 {Type I LastRead 0 FirstWrite -1}
		p_reload575 {Type I LastRead 0 FirstWrite -1}
		p_reload576 {Type I LastRead 0 FirstWrite -1}
		p_reload577 {Type I LastRead 0 FirstWrite -1}
		p_reload578 {Type I LastRead 0 FirstWrite -1}
		p_reload579 {Type I LastRead 0 FirstWrite -1}
		p_reload580 {Type I LastRead 0 FirstWrite -1}
		p_reload581 {Type I LastRead 0 FirstWrite -1}
		p_reload582 {Type I LastRead 0 FirstWrite -1}
		p_reload583 {Type I LastRead 0 FirstWrite -1}
		p_reload584 {Type I LastRead 0 FirstWrite -1}
		p_reload585 {Type I LastRead 0 FirstWrite -1}
		p_reload586 {Type I LastRead 0 FirstWrite -1}
		p_reload587 {Type I LastRead 0 FirstWrite -1}
		p_reload588 {Type I LastRead 0 FirstWrite -1}
		p_reload589 {Type I LastRead 0 FirstWrite -1}
		p_reload590 {Type I LastRead 0 FirstWrite -1}
		p_reload591 {Type I LastRead 0 FirstWrite -1}
		p_reload592 {Type I LastRead 0 FirstWrite -1}
		p_reload593 {Type I LastRead 0 FirstWrite -1}
		p_reload594 {Type I LastRead 0 FirstWrite -1}
		p_reload595 {Type I LastRead 0 FirstWrite -1}
		p_reload596 {Type I LastRead 0 FirstWrite -1}
		p_reload597 {Type I LastRead 0 FirstWrite -1}
		p_reload598 {Type I LastRead 0 FirstWrite -1}
		p_reload599 {Type I LastRead 0 FirstWrite -1}
		p_reload600 {Type I LastRead 0 FirstWrite -1}
		p_reload601 {Type I LastRead 0 FirstWrite -1}
		p_reload602 {Type I LastRead 0 FirstWrite -1}
		p_reload603 {Type I LastRead 0 FirstWrite -1}
		p_reload604 {Type I LastRead 0 FirstWrite -1}
		p_reload605 {Type I LastRead 0 FirstWrite -1}
		p_reload606 {Type I LastRead 0 FirstWrite -1}
		p_reload607 {Type I LastRead 0 FirstWrite -1}
		p_reload608 {Type I LastRead 0 FirstWrite -1}
		nprev {Type I LastRead 0 FirstWrite -1}
		prev {Type I LastRead 0 FirstWrite -1}
		set {Type I LastRead 0 FirstWrite -1}
		p_out {Type O LastRead -1 FirstWrite 2}
		p_out1 {Type O LastRead -1 FirstWrite 2}
		p_out2 {Type O LastRead -1 FirstWrite 2}
		p_out3 {Type O LastRead -1 FirstWrite 2}
		p_out4 {Type O LastRead -1 FirstWrite 2}
		p_out5 {Type O LastRead -1 FirstWrite 2}
		p_out6 {Type O LastRead -1 FirstWrite 2}
		p_out7 {Type O LastRead -1 FirstWrite 2}
		p_out8 {Type O LastRead -1 FirstWrite 2}
		p_out9 {Type O LastRead -1 FirstWrite 2}
		p_out10 {Type O LastRead -1 FirstWrite 2}
		p_out11 {Type O LastRead -1 FirstWrite 2}
		p_out12 {Type O LastRead -1 FirstWrite 2}
		p_out13 {Type O LastRead -1 FirstWrite 2}
		p_out14 {Type O LastRead -1 FirstWrite 2}
		p_out15 {Type O LastRead -1 FirstWrite 2}
		p_out16 {Type O LastRead -1 FirstWrite 2}
		p_out17 {Type O LastRead -1 FirstWrite 2}
		p_out18 {Type O LastRead -1 FirstWrite 2}
		p_out19 {Type O LastRead -1 FirstWrite 2}
		p_out20 {Type O LastRead -1 FirstWrite 2}
		p_out21 {Type O LastRead -1 FirstWrite 2}
		p_out22 {Type O LastRead -1 FirstWrite 2}
		p_out23 {Type O LastRead -1 FirstWrite 2}
		p_out24 {Type O LastRead -1 FirstWrite 2}
		p_out25 {Type O LastRead -1 FirstWrite 2}
		p_out26 {Type O LastRead -1 FirstWrite 2}
		p_out27 {Type O LastRead -1 FirstWrite 2}
		p_out28 {Type O LastRead -1 FirstWrite 2}
		p_out29 {Type O LastRead -1 FirstWrite 2}
		p_out30 {Type O LastRead -1 FirstWrite 2}
		p_out31 {Type O LastRead -1 FirstWrite 2}
		p_out32 {Type O LastRead -1 FirstWrite 2}
		p_out33 {Type O LastRead -1 FirstWrite 2}
		p_out34 {Type O LastRead -1 FirstWrite 2}
		p_out35 {Type O LastRead -1 FirstWrite 2}
		p_out36 {Type O LastRead -1 FirstWrite 2}
		p_out37 {Type O LastRead -1 FirstWrite 2}
		p_out38 {Type O LastRead -1 FirstWrite 2}
		p_out39 {Type O LastRead -1 FirstWrite 2}
		p_out40 {Type O LastRead -1 FirstWrite 2}
		p_out41 {Type O LastRead -1 FirstWrite 2}
		p_out42 {Type O LastRead -1 FirstWrite 2}
		p_out43 {Type O LastRead -1 FirstWrite 2}
		p_out44 {Type O LastRead -1 FirstWrite 2}
		p_out45 {Type O LastRead -1 FirstWrite 2}
		p_out46 {Type O LastRead -1 FirstWrite 2}
		p_out47 {Type O LastRead -1 FirstWrite 2}
		p_out48 {Type O LastRead -1 FirstWrite 2}
		p_out49 {Type O LastRead -1 FirstWrite 2}
		p_out50 {Type O LastRead -1 FirstWrite 2}
		p_out51 {Type O LastRead -1 FirstWrite 2}
		p_out52 {Type O LastRead -1 FirstWrite 2}
		p_out53 {Type O LastRead -1 FirstWrite 2}
		p_out54 {Type O LastRead -1 FirstWrite 2}
		p_out55 {Type O LastRead -1 FirstWrite 2}
		p_out56 {Type O LastRead -1 FirstWrite 2}
		p_out57 {Type O LastRead -1 FirstWrite 2}
		p_out58 {Type O LastRead -1 FirstWrite 2}
		p_out59 {Type O LastRead -1 FirstWrite 2}
		p_out60 {Type O LastRead -1 FirstWrite 2}
		p_out61 {Type O LastRead -1 FirstWrite 2}
		p_out62 {Type O LastRead -1 FirstWrite 2}
		p_out63 {Type O LastRead -1 FirstWrite 2}
		p_ZL3SWR_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_31 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_32 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_33 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_34 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_35 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_36 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_37 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_38 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_39 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_40 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_41 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_42 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_43 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_44 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_45 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_46 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_47 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_48 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_49 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_50 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_51 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_52 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_53 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_54 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_55 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_56 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_57 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_58 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_59 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_60 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_61 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_62 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SWR_63 {Type I LastRead -1 FirstWrite -1}}
	snn_accel_Pipeline_LIST {
		icmp280 {Type I LastRead 0 FirstWrite -1}
		icmp283 {Type I LastRead 0 FirstWrite -1}
		icmp286 {Type I LastRead 0 FirstWrite -1}
		icmp289 {Type I LastRead 0 FirstWrite -1}
		icmp292 {Type I LastRead 0 FirstWrite -1}
		icmp295 {Type I LastRead 0 FirstWrite -1}
		icmp298 {Type I LastRead 0 FirstWrite -1}
		icmp301 {Type I LastRead 0 FirstWrite -1}
		icmp304 {Type I LastRead 0 FirstWrite -1}
		icmp307 {Type I LastRead 0 FirstWrite -1}
		icmp310 {Type I LastRead 0 FirstWrite -1}
		icmp313 {Type I LastRead 0 FirstWrite -1}
		icmp316 {Type I LastRead 0 FirstWrite -1}
		icmp319 {Type I LastRead 0 FirstWrite -1}
		icmp322 {Type I LastRead 0 FirstWrite -1}
		icmp325 {Type I LastRead 0 FirstWrite -1}
		icmp328 {Type I LastRead 0 FirstWrite -1}
		icmp331 {Type I LastRead 0 FirstWrite -1}
		icmp334 {Type I LastRead 0 FirstWrite -1}
		icmp337 {Type I LastRead 0 FirstWrite -1}
		icmp340 {Type I LastRead 0 FirstWrite -1}
		icmp343 {Type I LastRead 0 FirstWrite -1}
		icmp346 {Type I LastRead 0 FirstWrite -1}
		icmp349 {Type I LastRead 0 FirstWrite -1}
		icmp352 {Type I LastRead 0 FirstWrite -1}
		icmp355 {Type I LastRead 0 FirstWrite -1}
		icmp358 {Type I LastRead 0 FirstWrite -1}
		icmp361 {Type I LastRead 0 FirstWrite -1}
		icmp364 {Type I LastRead 0 FirstWrite -1}
		icmp367 {Type I LastRead 0 FirstWrite -1}
		icmp370 {Type I LastRead 0 FirstWrite -1}
		icmp373 {Type I LastRead 0 FirstWrite -1}
		icmp376 {Type I LastRead 0 FirstWrite -1}
		icmp379 {Type I LastRead 0 FirstWrite -1}
		icmp382 {Type I LastRead 0 FirstWrite -1}
		icmp385 {Type I LastRead 0 FirstWrite -1}
		icmp388 {Type I LastRead 0 FirstWrite -1}
		icmp391 {Type I LastRead 0 FirstWrite -1}
		icmp394 {Type I LastRead 0 FirstWrite -1}
		icmp397 {Type I LastRead 0 FirstWrite -1}
		icmp400 {Type I LastRead 0 FirstWrite -1}
		icmp403 {Type I LastRead 0 FirstWrite -1}
		icmp406 {Type I LastRead 0 FirstWrite -1}
		icmp409 {Type I LastRead 0 FirstWrite -1}
		icmp412 {Type I LastRead 0 FirstWrite -1}
		icmp415 {Type I LastRead 0 FirstWrite -1}
		icmp418 {Type I LastRead 0 FirstWrite -1}
		icmp421 {Type I LastRead 0 FirstWrite -1}
		icmp424 {Type I LastRead 0 FirstWrite -1}
		icmp427 {Type I LastRead 0 FirstWrite -1}
		icmp430 {Type I LastRead 0 FirstWrite -1}
		icmp433 {Type I LastRead 0 FirstWrite -1}
		icmp436 {Type I LastRead 0 FirstWrite -1}
		icmp439 {Type I LastRead 0 FirstWrite -1}
		icmp442 {Type I LastRead 0 FirstWrite -1}
		icmp445 {Type I LastRead 0 FirstWrite -1}
		icmp448 {Type I LastRead 0 FirstWrite -1}
		icmp451 {Type I LastRead 0 FirstWrite -1}
		icmp454 {Type I LastRead 0 FirstWrite -1}
		icmp457 {Type I LastRead 0 FirstWrite -1}
		icmp460 {Type I LastRead 0 FirstWrite -1}
		icmp463 {Type I LastRead 0 FirstWrite -1}
		icmp466 {Type I LastRead 0 FirstWrite -1}
		icmp469 {Type I LastRead 0 FirstWrite -1}
		cur {Type O LastRead -1 FirstWrite 1}
		ns_out {Type O LastRead -1 FirstWrite 1}}
	snn_accel_Pipeline_OUT {
		sub_ln135_4 {Type I LastRead 0 FirstWrite -1}
		sub_ln135_3 {Type I LastRead 0 FirstWrite -1}
		sub_ln135_2 {Type I LastRead 0 FirstWrite -1}
		sub_ln135_1 {Type I LastRead 0 FirstWrite -1}
		sub_ln135 {Type I LastRead 0 FirstWrite -1}
		ns_reload {Type I LastRead 0 FirstWrite -1}
		cur {Type I LastRead 0 FirstWrite -1}
		set {Type I LastRead 0 FirstWrite -1}
		prev {Type O LastRead -1 FirstWrite 1}
		p_out {Type O LastRead -1 FirstWrite 2}
		p_out1 {Type O LastRead -1 FirstWrite 2}
		p_out2 {Type O LastRead -1 FirstWrite 2}
		p_out3 {Type O LastRead -1 FirstWrite 2}
		p_out4 {Type O LastRead -1 FirstWrite 2}
		p_ZL3SW2_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3SW2_4 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "12303", "Max" : "30095"}
	, {"Name" : "Interval", "Min" : "12304", "Max" : "30096"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
