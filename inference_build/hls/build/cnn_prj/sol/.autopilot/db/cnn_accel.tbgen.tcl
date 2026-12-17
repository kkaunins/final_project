set moduleName cnn_accel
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
set cdfgNum 10
set C_modelName {cnn_accel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict x { MEM_WIDTH 32 MEM_SIZE 1536 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict logits { MEM_WIDTH 32 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ x int 32 regular {axi_slave 0}  }
	{ wsel int 32 regular {axi_slave 0}  }
	{ logits int 32 regular {axi_slave 1}  }
	{ cls int 32 regular {axi_slave 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "x", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_memory","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":2048}, "offset_end" : {"in":4095}} , 
 	{ "Name" : "wsel", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "logits", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_memory","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":32}, "offset_end" : {"out":63}} , 
 	{ "Name" : "cls", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":64}, "offset_end" : {"out":71}} ]}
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
	{ "name": "s_axi_ctrl_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "ctrl", "role": "AWADDR" },"address":[{"name":"cnn_accel","role":"start","value":"0","valid_bit":"0"},{"name":"cnn_accel","role":"continue","value":"0","valid_bit":"4"},{"name":"cnn_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"wsel","role":"data","value":"16"},{"name":"x","role":"data","value":"2048"}] },
	{ "name": "s_axi_ctrl_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWVALID" } },
	{ "name": "s_axi_ctrl_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWREADY" } },
	{ "name": "s_axi_ctrl_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WVALID" } },
	{ "name": "s_axi_ctrl_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WREADY" } },
	{ "name": "s_axi_ctrl_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "WDATA" } },
	{ "name": "s_axi_ctrl_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "ctrl", "role": "WSTRB" } },
	{ "name": "s_axi_ctrl_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "ctrl", "role": "ARADDR" },"address":[{"name":"cnn_accel","role":"start","value":"0","valid_bit":"0"},{"name":"cnn_accel","role":"done","value":"0","valid_bit":"1"},{"name":"cnn_accel","role":"idle","value":"0","valid_bit":"2"},{"name":"cnn_accel","role":"ready","value":"0","valid_bit":"3"},{"name":"cnn_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"logits","role":"data","value":"32"},{"name":"cls","role":"data","value":"64"}, {"name":"cls","role":"valid","value":"68","valid_bit":"0"}] },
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
	cnn_accel {
		x {Type I LastRead 2 FirstWrite -1}
		wsel {Type I LastRead 1 FirstWrite -1}
		logits {Type O LastRead -1 FirstWrite 6}
		cls {Type O LastRead -1 FirstWrite 12}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_10 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_11 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_12 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_13 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_14 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_15 {Type IO LastRead -1 FirstWrite -1}
		p_ZL3CW0_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_15 {Type I LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_15 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_16 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_17 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_18 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_19 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_20 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_21 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_22 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_23 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_10 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_11 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_12 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_13 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_14 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_15 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_16 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_17 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_18 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_19 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_20 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_21 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_22 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_23 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_24 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_25 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_26 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_27 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_28 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_29 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_30 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_31 {Type IO LastRead -1 FirstWrite -1}
		p_ZL3CW1_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_31 {Type I LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_24 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_25 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_26 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_27 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_28 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_29 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_30 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_31 {Type IO LastRead -1 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_32 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_10 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_11 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_12 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_13 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_14 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_15 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_16 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_17 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_18 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_19 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_20 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_21 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_22 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_23 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_24 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_25 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_26 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_27 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_28 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_29 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_30 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_31 {Type IO LastRead -1 FirstWrite -1}
		p_ZL3CW2_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_31 {Type I LastRead -1 FirstWrite -1}
		CFB {Type I LastRead -1 FirstWrite -1}
		CFW {Type I LastRead -1 FirstWrite -1}}
	cnn_accel_Pipeline_UNPACK {
		x {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 {Type O LastRead -1 FirstWrite 2}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 {Type O LastRead -1 FirstWrite 2}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 {Type O LastRead -1 FirstWrite 1}}
	conv_6_16_5_2_2_256_128_s {
		set {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_10 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_11 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_12 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_13 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_14 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_15 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 {Type I LastRead 2 FirstWrite -1}
		p_ZL3CW0_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_15 {Type I LastRead -1 FirstWrite -1}}
	conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK {
		zext_ln28 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_8 {Type I LastRead 0 FirstWrite -1}
		sext_ln33_7 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_7 {Type I LastRead 0 FirstWrite -1}
		sext_ln33_5 {Type I LastRead 0 FirstWrite -1}
		sext_ln33_4 {Type I LastRead 0 FirstWrite -1}
		sext_ln33_3 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_6 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_5 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_4 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_3 {Type I LastRead 0 FirstWrite -1}
		sext_ln33_2 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_2 {Type I LastRead 0 FirstWrite -1}
		zext_ln33_1 {Type I LastRead 0 FirstWrite -1}
		sext_ln33 {Type I LastRead 0 FirstWrite -1}
		zext_ln33 {Type I LastRead 0 FirstWrite -1}
		mul_ln42_16 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_10 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_11 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_12 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_13 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_14 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_15 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 {Type I LastRead 2 FirstWrite -1}
		p_ZL3CW0_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW0_15 {Type I LastRead -1 FirstWrite -1}}
	conv_16_32_5_2_2_128_64_s {
		set {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_15 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_16 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_17 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_18 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_19 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_20 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_21 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_22 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_23 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_10 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_11 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_12 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_13 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_14 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_15 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_16 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_17 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_18 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_19 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_20 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_21 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_22 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_23 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_24 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_25 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_26 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_27 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_28 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_29 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_30 {Type O LastRead -1 FirstWrite 7}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_31 {Type O LastRead -1 FirstWrite 7}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_6 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_7 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_8 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_9 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_10 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_11 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_12 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_13 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_14 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_10 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_11 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_12 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_13 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_14 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a1_15 {Type I LastRead 2 FirstWrite -1}
		p_ZL3CW1_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW1_31 {Type I LastRead -1 FirstWrite -1}}
	conv_32_32_3_2_1_64_32_s {
		set {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_24 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_25 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_26 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_27 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_28 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_29 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_30 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_31 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_32 {Type O LastRead -1 FirstWrite 2}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_10 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_11 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_12 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_13 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_14 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_15 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_16 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_17 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_18 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_19 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_20 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_21 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_22 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_23 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_24 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_25 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_26 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_27 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_28 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_29 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_30 {Type O LastRead -1 FirstWrite 8}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_31 {Type O LastRead -1 FirstWrite 8}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_15 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_16 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_17 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_18 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_19 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_20 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_21 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_22 {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_23 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_10 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_11 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_12 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_13 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_14 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_15 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_16 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_17 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_18 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_19 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_20 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_21 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_22 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_23 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_24 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_25 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_26 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_27 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_28 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_29 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_30 {Type I LastRead 2 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a2_31 {Type I LastRead 2 FirstWrite -1}
		p_ZL3CW2_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_23 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_24 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_25 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_26 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_27 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_28 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_29 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_30 {Type I LastRead -1 FirstWrite -1}
		p_ZL3CW2_31 {Type I LastRead -1 FirstWrite -1}}
	cnn_accel_Pipeline_GAP {
		p_out {Type O LastRead -1 FirstWrite 0}
		p_out1 {Type O LastRead -1 FirstWrite 0}
		p_out2 {Type O LastRead -1 FirstWrite 0}
		p_out3 {Type O LastRead -1 FirstWrite 0}
		p_out4 {Type O LastRead -1 FirstWrite 0}
		p_out5 {Type O LastRead -1 FirstWrite 0}
		p_out6 {Type O LastRead -1 FirstWrite 0}
		p_out7 {Type O LastRead -1 FirstWrite 0}
		p_out8 {Type O LastRead -1 FirstWrite 0}
		p_out9 {Type O LastRead -1 FirstWrite 0}
		p_out10 {Type O LastRead -1 FirstWrite 0}
		p_out11 {Type O LastRead -1 FirstWrite 0}
		p_out12 {Type O LastRead -1 FirstWrite 0}
		p_out13 {Type O LastRead -1 FirstWrite 0}
		p_out14 {Type O LastRead -1 FirstWrite 0}
		p_out15 {Type O LastRead -1 FirstWrite 0}
		p_out16 {Type O LastRead -1 FirstWrite 0}
		p_out17 {Type O LastRead -1 FirstWrite 0}
		p_out18 {Type O LastRead -1 FirstWrite 0}
		p_out19 {Type O LastRead -1 FirstWrite 0}
		p_out20 {Type O LastRead -1 FirstWrite 0}
		p_out21 {Type O LastRead -1 FirstWrite 0}
		p_out22 {Type O LastRead -1 FirstWrite 0}
		p_out23 {Type O LastRead -1 FirstWrite 0}
		p_out24 {Type O LastRead -1 FirstWrite 0}
		p_out25 {Type O LastRead -1 FirstWrite 0}
		p_out26 {Type O LastRead -1 FirstWrite 0}
		p_out27 {Type O LastRead -1 FirstWrite 0}
		p_out28 {Type O LastRead -1 FirstWrite 0}
		p_out29 {Type O LastRead -1 FirstWrite 0}
		p_out30 {Type O LastRead -1 FirstWrite 0}
		p_out31 {Type O LastRead -1 FirstWrite 0}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_24 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_25 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_26 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_27 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_28 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_29 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_30 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_31 {Type I LastRead 0 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_32 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_10 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_11 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_12 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_13 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_14 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_15 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_16 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_17 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_18 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_19 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_20 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_21 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_22 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_23 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_24 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_25 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_26 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_27 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_28 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_29 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_30 {Type I LastRead 0 FirstWrite -1}
		p_ZZ9cnn_accelPKjjPiS1_E2a3_31 {Type I LastRead 0 FirstWrite -1}}
	cnn_accel_Pipeline_FC_VITIS_LOOP_114_4 {
		mul_ln113 {Type I LastRead 0 FirstWrite -1}
		zext_ln102 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_2 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_3 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_4 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_5 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_6 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_7 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_8 {Type I LastRead 0 FirstWrite -1}
		p_reload93 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_9 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_10 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_11 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_12 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_13 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_14 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_15 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_16 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_17 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_18 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_19 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_20 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_21 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_22 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_23 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_24 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_25 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_26 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_27 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_28 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_29 {Type I LastRead 0 FirstWrite -1}
		zext_ln102_30 {Type I LastRead 0 FirstWrite -1}
		logits {Type O LastRead -1 FirstWrite 6}
		best_23_out {Type O LastRead -1 FirstWrite 6}
		CFB {Type I LastRead -1 FirstWrite -1}
		CFW {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "12659", "Max" : "12659"}
	, {"Name" : "Interval", "Min" : "12660", "Max" : "12660"}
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
