set moduleName cnn_accel_Pipeline_FC_VITIS_LOOP_114_4
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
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
set C_modelName {cnn_accel_Pipeline_FC_VITIS_LOOP_114_4}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict logits { MEM_WIDTH 32 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ mul_ln113 int 4 regular  }
	{ zext_ln102 int 12 regular  }
	{ zext_ln102_1 int 12 regular  }
	{ zext_ln102_2 int 12 regular  }
	{ zext_ln102_3 int 12 regular  }
	{ zext_ln102_4 int 12 regular  }
	{ zext_ln102_5 int 12 regular  }
	{ zext_ln102_6 int 12 regular  }
	{ zext_ln102_7 int 12 regular  }
	{ zext_ln102_8 int 12 regular  }
	{ p_reload93 int 6 regular  }
	{ zext_ln102_9 int 12 regular  }
	{ zext_ln102_10 int 12 regular  }
	{ zext_ln102_11 int 12 regular  }
	{ zext_ln102_12 int 12 regular  }
	{ zext_ln102_13 int 12 regular  }
	{ zext_ln102_14 int 12 regular  }
	{ zext_ln102_15 int 12 regular  }
	{ zext_ln102_16 int 12 regular  }
	{ zext_ln102_17 int 12 regular  }
	{ zext_ln102_18 int 12 regular  }
	{ zext_ln102_19 int 12 regular  }
	{ zext_ln102_20 int 12 regular  }
	{ zext_ln102_21 int 12 regular  }
	{ zext_ln102_22 int 12 regular  }
	{ zext_ln102_23 int 12 regular  }
	{ zext_ln102_24 int 12 regular  }
	{ zext_ln102_25 int 12 regular  }
	{ zext_ln102_26 int 12 regular  }
	{ zext_ln102_27 int 12 regular  }
	{ zext_ln102_28 int 12 regular  }
	{ zext_ln102_29 int 12 regular  }
	{ zext_ln102_30 int 12 regular  }
	{ logits int 32 regular {array 5 { 0 } 1 1 }  }
	{ best_23_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mul_ln113", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_1", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_2", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_3", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_4", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_5", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_6", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_7", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_8", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "p_reload93", "interface" : "wire", "bitwidth" : 6, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_9", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_10", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_11", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_12", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_13", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_14", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_15", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_16", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_17", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_18", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_19", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_20", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_21", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_22", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_23", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_24", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_25", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_26", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_27", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_28", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_29", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln102_30", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "logits", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "best_23_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 45
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mul_ln113 sc_in sc_lv 4 signal 0 } 
	{ zext_ln102 sc_in sc_lv 12 signal 1 } 
	{ zext_ln102_1 sc_in sc_lv 12 signal 2 } 
	{ zext_ln102_2 sc_in sc_lv 12 signal 3 } 
	{ zext_ln102_3 sc_in sc_lv 12 signal 4 } 
	{ zext_ln102_4 sc_in sc_lv 12 signal 5 } 
	{ zext_ln102_5 sc_in sc_lv 12 signal 6 } 
	{ zext_ln102_6 sc_in sc_lv 12 signal 7 } 
	{ zext_ln102_7 sc_in sc_lv 12 signal 8 } 
	{ zext_ln102_8 sc_in sc_lv 12 signal 9 } 
	{ p_reload93 sc_in sc_lv 6 signal 10 } 
	{ zext_ln102_9 sc_in sc_lv 12 signal 11 } 
	{ zext_ln102_10 sc_in sc_lv 12 signal 12 } 
	{ zext_ln102_11 sc_in sc_lv 12 signal 13 } 
	{ zext_ln102_12 sc_in sc_lv 12 signal 14 } 
	{ zext_ln102_13 sc_in sc_lv 12 signal 15 } 
	{ zext_ln102_14 sc_in sc_lv 12 signal 16 } 
	{ zext_ln102_15 sc_in sc_lv 12 signal 17 } 
	{ zext_ln102_16 sc_in sc_lv 12 signal 18 } 
	{ zext_ln102_17 sc_in sc_lv 12 signal 19 } 
	{ zext_ln102_18 sc_in sc_lv 12 signal 20 } 
	{ zext_ln102_19 sc_in sc_lv 12 signal 21 } 
	{ zext_ln102_20 sc_in sc_lv 12 signal 22 } 
	{ zext_ln102_21 sc_in sc_lv 12 signal 23 } 
	{ zext_ln102_22 sc_in sc_lv 12 signal 24 } 
	{ zext_ln102_23 sc_in sc_lv 12 signal 25 } 
	{ zext_ln102_24 sc_in sc_lv 12 signal 26 } 
	{ zext_ln102_25 sc_in sc_lv 12 signal 27 } 
	{ zext_ln102_26 sc_in sc_lv 12 signal 28 } 
	{ zext_ln102_27 sc_in sc_lv 12 signal 29 } 
	{ zext_ln102_28 sc_in sc_lv 12 signal 30 } 
	{ zext_ln102_29 sc_in sc_lv 12 signal 31 } 
	{ zext_ln102_30 sc_in sc_lv 12 signal 32 } 
	{ logits_address0 sc_out sc_lv 3 signal 33 } 
	{ logits_ce0 sc_out sc_logic 1 signal 33 } 
	{ logits_we0 sc_out sc_logic 1 signal 33 } 
	{ logits_d0 sc_out sc_lv 32 signal 33 } 
	{ best_23_out sc_out sc_lv 32 signal 34 } 
	{ best_23_out_ap_vld sc_out sc_logic 1 outvld 34 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mul_ln113", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "mul_ln113", "role": "default" }} , 
 	{ "name": "zext_ln102", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102", "role": "default" }} , 
 	{ "name": "zext_ln102_1", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_1", "role": "default" }} , 
 	{ "name": "zext_ln102_2", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_2", "role": "default" }} , 
 	{ "name": "zext_ln102_3", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_3", "role": "default" }} , 
 	{ "name": "zext_ln102_4", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_4", "role": "default" }} , 
 	{ "name": "zext_ln102_5", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_5", "role": "default" }} , 
 	{ "name": "zext_ln102_6", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_6", "role": "default" }} , 
 	{ "name": "zext_ln102_7", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_7", "role": "default" }} , 
 	{ "name": "zext_ln102_8", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_8", "role": "default" }} , 
 	{ "name": "p_reload93", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "p_reload93", "role": "default" }} , 
 	{ "name": "zext_ln102_9", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_9", "role": "default" }} , 
 	{ "name": "zext_ln102_10", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_10", "role": "default" }} , 
 	{ "name": "zext_ln102_11", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_11", "role": "default" }} , 
 	{ "name": "zext_ln102_12", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_12", "role": "default" }} , 
 	{ "name": "zext_ln102_13", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_13", "role": "default" }} , 
 	{ "name": "zext_ln102_14", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_14", "role": "default" }} , 
 	{ "name": "zext_ln102_15", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_15", "role": "default" }} , 
 	{ "name": "zext_ln102_16", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_16", "role": "default" }} , 
 	{ "name": "zext_ln102_17", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_17", "role": "default" }} , 
 	{ "name": "zext_ln102_18", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_18", "role": "default" }} , 
 	{ "name": "zext_ln102_19", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_19", "role": "default" }} , 
 	{ "name": "zext_ln102_20", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_20", "role": "default" }} , 
 	{ "name": "zext_ln102_21", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_21", "role": "default" }} , 
 	{ "name": "zext_ln102_22", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_22", "role": "default" }} , 
 	{ "name": "zext_ln102_23", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_23", "role": "default" }} , 
 	{ "name": "zext_ln102_24", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_24", "role": "default" }} , 
 	{ "name": "zext_ln102_25", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_25", "role": "default" }} , 
 	{ "name": "zext_ln102_26", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_26", "role": "default" }} , 
 	{ "name": "zext_ln102_27", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_27", "role": "default" }} , 
 	{ "name": "zext_ln102_28", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_28", "role": "default" }} , 
 	{ "name": "zext_ln102_29", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_29", "role": "default" }} , 
 	{ "name": "zext_ln102_30", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln102_30", "role": "default" }} , 
 	{ "name": "logits_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "logits", "role": "address0" }} , 
 	{ "name": "logits_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "logits", "role": "ce0" }} , 
 	{ "name": "logits_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "logits", "role": "we0" }} , 
 	{ "name": "logits_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "logits", "role": "d0" }} , 
 	{ "name": "best_23_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "best_23_out", "role": "default" }} , 
 	{ "name": "best_23_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "best_23_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "168", "Max" : "168"}
	, {"Name" : "Interval", "Min" : "161", "Max" : "161"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mul_ln113 { ap_none {  { mul_ln113 in_data 0 4 } } }
	zext_ln102 { ap_none {  { zext_ln102 in_data 0 12 } } }
	zext_ln102_1 { ap_none {  { zext_ln102_1 in_data 0 12 } } }
	zext_ln102_2 { ap_none {  { zext_ln102_2 in_data 0 12 } } }
	zext_ln102_3 { ap_none {  { zext_ln102_3 in_data 0 12 } } }
	zext_ln102_4 { ap_none {  { zext_ln102_4 in_data 0 12 } } }
	zext_ln102_5 { ap_none {  { zext_ln102_5 in_data 0 12 } } }
	zext_ln102_6 { ap_none {  { zext_ln102_6 in_data 0 12 } } }
	zext_ln102_7 { ap_none {  { zext_ln102_7 in_data 0 12 } } }
	zext_ln102_8 { ap_none {  { zext_ln102_8 in_data 0 12 } } }
	p_reload93 { ap_none {  { p_reload93 in_data 0 6 } } }
	zext_ln102_9 { ap_none {  { zext_ln102_9 in_data 0 12 } } }
	zext_ln102_10 { ap_none {  { zext_ln102_10 in_data 0 12 } } }
	zext_ln102_11 { ap_none {  { zext_ln102_11 in_data 0 12 } } }
	zext_ln102_12 { ap_none {  { zext_ln102_12 in_data 0 12 } } }
	zext_ln102_13 { ap_none {  { zext_ln102_13 in_data 0 12 } } }
	zext_ln102_14 { ap_none {  { zext_ln102_14 in_data 0 12 } } }
	zext_ln102_15 { ap_none {  { zext_ln102_15 in_data 0 12 } } }
	zext_ln102_16 { ap_none {  { zext_ln102_16 in_data 0 12 } } }
	zext_ln102_17 { ap_none {  { zext_ln102_17 in_data 0 12 } } }
	zext_ln102_18 { ap_none {  { zext_ln102_18 in_data 0 12 } } }
	zext_ln102_19 { ap_none {  { zext_ln102_19 in_data 0 12 } } }
	zext_ln102_20 { ap_none {  { zext_ln102_20 in_data 0 12 } } }
	zext_ln102_21 { ap_none {  { zext_ln102_21 in_data 0 12 } } }
	zext_ln102_22 { ap_none {  { zext_ln102_22 in_data 0 12 } } }
	zext_ln102_23 { ap_none {  { zext_ln102_23 in_data 0 12 } } }
	zext_ln102_24 { ap_none {  { zext_ln102_24 in_data 0 12 } } }
	zext_ln102_25 { ap_none {  { zext_ln102_25 in_data 0 12 } } }
	zext_ln102_26 { ap_none {  { zext_ln102_26 in_data 0 12 } } }
	zext_ln102_27 { ap_none {  { zext_ln102_27 in_data 0 12 } } }
	zext_ln102_28 { ap_none {  { zext_ln102_28 in_data 0 12 } } }
	zext_ln102_29 { ap_none {  { zext_ln102_29 in_data 0 12 } } }
	zext_ln102_30 { ap_none {  { zext_ln102_30 in_data 0 12 } } }
	logits { ap_memory {  { logits_address0 mem_address 1 3 }  { logits_ce0 mem_ce 1 1 }  { logits_we0 mem_we 1 1 }  { logits_d0 mem_din 1 32 } } }
	best_23_out { ap_vld {  { best_23_out out_data 1 32 }  { best_23_out_ap_vld out_vld 1 1 } } }
}
