set moduleName cnn_accel_Pipeline_UNPACK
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
set C_modelName {cnn_accel_Pipeline_UNPACK}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict x { MEM_WIDTH 32 MEM_SIZE 1536 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 { MEM_WIDTH 8 MEM_SIZE 256 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ x int 32 regular {array 384 { 1 } 1 1 }  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 int 8 regular {array 256 { 0 3 } 0 1 } {global 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "x", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 33
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ x_address0 sc_out sc_lv 9 signal 0 } 
	{ x_ce0 sc_out sc_logic 1 signal 0 } 
	{ x_q0 sc_in sc_lv 32 signal 0 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_address0 sc_out sc_lv 8 signal 1 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_ce0 sc_out sc_logic 1 signal 1 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_we0 sc_out sc_logic 1 signal 1 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_d0 sc_out sc_lv 8 signal 1 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_address0 sc_out sc_lv 8 signal 2 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_ce0 sc_out sc_logic 1 signal 2 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_we0 sc_out sc_logic 1 signal 2 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_d0 sc_out sc_lv 8 signal 2 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_address0 sc_out sc_lv 8 signal 3 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_ce0 sc_out sc_logic 1 signal 3 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_we0 sc_out sc_logic 1 signal 3 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_d0 sc_out sc_lv 8 signal 3 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_address0 sc_out sc_lv 8 signal 4 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_ce0 sc_out sc_logic 1 signal 4 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_we0 sc_out sc_logic 1 signal 4 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_d0 sc_out sc_lv 8 signal 4 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_address0 sc_out sc_lv 8 signal 5 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_ce0 sc_out sc_logic 1 signal 5 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_we0 sc_out sc_logic 1 signal 5 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_d0 sc_out sc_lv 8 signal 5 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_address0 sc_out sc_lv 8 signal 6 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_ce0 sc_out sc_logic 1 signal 6 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_we0 sc_out sc_logic 1 signal 6 } 
	{ cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_d0 sc_out sc_lv 8 signal 6 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "x_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "x", "role": "address0" }} , 
 	{ "name": "x_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "x", "role": "ce0" }} , 
 	{ "name": "x_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "x", "role": "q0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0", "role": "d0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1", "role": "d0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2", "role": "d0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3", "role": "d0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4", "role": "d0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5", "role": "address0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5", "role": "ce0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5", "role": "we0" }} , 
 	{ "name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5", "role": "d0" }}  ]}

set ArgLastReadFirstWriteLatency {
	cnn_accel_Pipeline_UNPACK {
		x {Type I LastRead 2 FirstWrite -1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 {Type O LastRead -1 FirstWrite 2}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 {Type O LastRead -1 FirstWrite 2}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 {Type O LastRead -1 FirstWrite 1}
		cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "386", "Max" : "386"}
	, {"Name" : "Interval", "Min" : "385", "Max" : "385"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	x { ap_memory {  { x_address0 mem_address 1 9 }  { x_ce0 mem_ce 1 1 }  { x_q0 mem_dout 0 32 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_d0 mem_din 1 8 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_1_d0 mem_din 1 8 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_2_d0 mem_din 1 8 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_3_d0 mem_din 1 8 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_4_d0 mem_din 1 8 } } }
	cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5 { ap_memory {  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_address0 mem_address 1 8 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_ce0 mem_ce 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_we0 mem_we 1 1 }  { cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_5_d0 mem_din 1 8 } } }
}
