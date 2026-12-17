set moduleName snn_accel_Pipeline_OUT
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
set cdfgNum 9
set C_modelName {snn_accel_Pipeline_OUT}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict cur { MEM_WIDTH 6 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict prev { MEM_WIDTH 6 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ sub_ln135_4 int 32 regular  }
	{ sub_ln135_3 int 32 regular  }
	{ sub_ln135_2 int 32 regular  }
	{ sub_ln135_1 int 32 regular  }
	{ sub_ln135 int 32 regular  }
	{ ns_reload int 32 regular  }
	{ cur int 6 regular {array 64 { 1 3 } 1 1 }  }
	{ set int 2 regular  }
	{ prev int 6 regular {array 64 { 0 3 } 0 1 }  }
	{ p_out int 32 regular {pointer 1}  }
	{ p_out1 int 32 regular {pointer 1}  }
	{ p_out2 int 32 regular {pointer 1}  }
	{ p_out3 int 32 regular {pointer 1}  }
	{ p_out4 int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sub_ln135_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sub_ln135_3", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sub_ln135_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sub_ln135_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sub_ln135", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "ns_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cur", "interface" : "memory", "bitwidth" : 6, "direction" : "READONLY"} , 
 	{ "Name" : "set", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "prev", "interface" : "memory", "bitwidth" : 6, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out1", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out2", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out3", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out4", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 30
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ sub_ln135_4 sc_in sc_lv 32 signal 0 } 
	{ sub_ln135_3 sc_in sc_lv 32 signal 1 } 
	{ sub_ln135_2 sc_in sc_lv 32 signal 2 } 
	{ sub_ln135_1 sc_in sc_lv 32 signal 3 } 
	{ sub_ln135 sc_in sc_lv 32 signal 4 } 
	{ ns_reload sc_in sc_lv 32 signal 5 } 
	{ cur_address0 sc_out sc_lv 6 signal 6 } 
	{ cur_ce0 sc_out sc_logic 1 signal 6 } 
	{ cur_q0 sc_in sc_lv 6 signal 6 } 
	{ set sc_in sc_lv 2 signal 7 } 
	{ prev_address0 sc_out sc_lv 6 signal 8 } 
	{ prev_ce0 sc_out sc_logic 1 signal 8 } 
	{ prev_we0 sc_out sc_logic 1 signal 8 } 
	{ prev_d0 sc_out sc_lv 6 signal 8 } 
	{ p_out sc_out sc_lv 32 signal 9 } 
	{ p_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ p_out1 sc_out sc_lv 32 signal 10 } 
	{ p_out1_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ p_out2 sc_out sc_lv 32 signal 11 } 
	{ p_out2_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ p_out3 sc_out sc_lv 32 signal 12 } 
	{ p_out3_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ p_out4 sc_out sc_lv 32 signal 13 } 
	{ p_out4_ap_vld sc_out sc_logic 1 outvld 13 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "sub_ln135_4", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sub_ln135_4", "role": "default" }} , 
 	{ "name": "sub_ln135_3", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sub_ln135_3", "role": "default" }} , 
 	{ "name": "sub_ln135_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sub_ln135_2", "role": "default" }} , 
 	{ "name": "sub_ln135_1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sub_ln135_1", "role": "default" }} , 
 	{ "name": "sub_ln135", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sub_ln135", "role": "default" }} , 
 	{ "name": "ns_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ns_reload", "role": "default" }} , 
 	{ "name": "cur_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "cur", "role": "address0" }} , 
 	{ "name": "cur_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cur", "role": "ce0" }} , 
 	{ "name": "cur_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "cur", "role": "q0" }} , 
 	{ "name": "set", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "set", "role": "default" }} , 
 	{ "name": "prev_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "prev", "role": "address0" }} , 
 	{ "name": "prev_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "prev", "role": "ce0" }} , 
 	{ "name": "prev_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "prev", "role": "we0" }} , 
 	{ "name": "prev_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "prev", "role": "d0" }} , 
 	{ "name": "p_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out", "role": "default" }} , 
 	{ "name": "p_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out", "role": "ap_vld" }} , 
 	{ "name": "p_out1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out1", "role": "default" }} , 
 	{ "name": "p_out1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out1", "role": "ap_vld" }} , 
 	{ "name": "p_out2", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out2", "role": "default" }} , 
 	{ "name": "p_out2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out2", "role": "ap_vld" }} , 
 	{ "name": "p_out3", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out3", "role": "default" }} , 
 	{ "name": "p_out3_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out3", "role": "ap_vld" }} , 
 	{ "name": "p_out4", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out4", "role": "default" }} , 
 	{ "name": "p_out4_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out4", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "2", "Max" : "68"}
	, {"Name" : "Interval", "Min" : "1", "Max" : "65"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sub_ln135_4 { ap_none {  { sub_ln135_4 in_data 0 32 } } }
	sub_ln135_3 { ap_none {  { sub_ln135_3 in_data 0 32 } } }
	sub_ln135_2 { ap_none {  { sub_ln135_2 in_data 0 32 } } }
	sub_ln135_1 { ap_none {  { sub_ln135_1 in_data 0 32 } } }
	sub_ln135 { ap_none {  { sub_ln135 in_data 0 32 } } }
	ns_reload { ap_none {  { ns_reload in_data 0 32 } } }
	cur { ap_memory {  { cur_address0 mem_address 1 6 }  { cur_ce0 mem_ce 1 1 }  { cur_q0 mem_dout 0 6 } } }
	set { ap_none {  { set in_data 0 2 } } }
	prev { ap_memory {  { prev_address0 mem_address 1 6 }  { prev_ce0 mem_ce 1 1 }  { prev_we0 mem_we 1 1 }  { prev_d0 mem_din 1 6 } } }
	p_out { ap_vld {  { p_out out_data 1 32 }  { p_out_ap_vld out_vld 1 1 } } }
	p_out1 { ap_vld {  { p_out1 out_data 1 32 }  { p_out1_ap_vld out_vld 1 1 } } }
	p_out2 { ap_vld {  { p_out2 out_data 1 32 }  { p_out2_ap_vld out_vld 1 1 } } }
	p_out3 { ap_vld {  { p_out3 out_data 1 32 }  { p_out3_ap_vld out_vld 1 1 } } }
	p_out4 { ap_vld {  { p_out4 out_data 1 32 }  { p_out4_ap_vld out_vld 1 1 } } }
}
