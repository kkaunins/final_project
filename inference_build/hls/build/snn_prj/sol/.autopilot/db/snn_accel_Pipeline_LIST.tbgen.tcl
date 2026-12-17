set moduleName snn_accel_Pipeline_LIST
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
set C_modelName {snn_accel_Pipeline_LIST}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict cur { MEM_WIDTH 6 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ icmp280 int 1 regular  }
	{ icmp283 int 1 regular  }
	{ icmp286 int 1 regular  }
	{ icmp289 int 1 regular  }
	{ icmp292 int 1 regular  }
	{ icmp295 int 1 regular  }
	{ icmp298 int 1 regular  }
	{ icmp301 int 1 regular  }
	{ icmp304 int 1 regular  }
	{ icmp307 int 1 regular  }
	{ icmp310 int 1 regular  }
	{ icmp313 int 1 regular  }
	{ icmp316 int 1 regular  }
	{ icmp319 int 1 regular  }
	{ icmp322 int 1 regular  }
	{ icmp325 int 1 regular  }
	{ icmp328 int 1 regular  }
	{ icmp331 int 1 regular  }
	{ icmp334 int 1 regular  }
	{ icmp337 int 1 regular  }
	{ icmp340 int 1 regular  }
	{ icmp343 int 1 regular  }
	{ icmp346 int 1 regular  }
	{ icmp349 int 1 regular  }
	{ icmp352 int 1 regular  }
	{ icmp355 int 1 regular  }
	{ icmp358 int 1 regular  }
	{ icmp361 int 1 regular  }
	{ icmp364 int 1 regular  }
	{ icmp367 int 1 regular  }
	{ icmp370 int 1 regular  }
	{ icmp373 int 1 regular  }
	{ icmp376 int 1 regular  }
	{ icmp379 int 1 regular  }
	{ icmp382 int 1 regular  }
	{ icmp385 int 1 regular  }
	{ icmp388 int 1 regular  }
	{ icmp391 int 1 regular  }
	{ icmp394 int 1 regular  }
	{ icmp397 int 1 regular  }
	{ icmp400 int 1 regular  }
	{ icmp403 int 1 regular  }
	{ icmp406 int 1 regular  }
	{ icmp409 int 1 regular  }
	{ icmp412 int 1 regular  }
	{ icmp415 int 1 regular  }
	{ icmp418 int 1 regular  }
	{ icmp421 int 1 regular  }
	{ icmp424 int 1 regular  }
	{ icmp427 int 1 regular  }
	{ icmp430 int 1 regular  }
	{ icmp433 int 1 regular  }
	{ icmp436 int 1 regular  }
	{ icmp439 int 1 regular  }
	{ icmp442 int 1 regular  }
	{ icmp445 int 1 regular  }
	{ icmp448 int 1 regular  }
	{ icmp451 int 1 regular  }
	{ icmp454 int 1 regular  }
	{ icmp457 int 1 regular  }
	{ icmp460 int 1 regular  }
	{ icmp463 int 1 regular  }
	{ icmp466 int 1 regular  }
	{ icmp469 int 1 regular  }
	{ cur int 6 regular {array 64 { 0 3 } 0 1 }  }
	{ ns_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "icmp280", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp283", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp286", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp289", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp292", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp295", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp298", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp301", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp304", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp307", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp310", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp313", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp316", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp319", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp322", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp325", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp328", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp331", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp334", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp337", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp340", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp343", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp346", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp349", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp352", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp355", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp358", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp361", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp364", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp367", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp370", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp373", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp376", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp379", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp382", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp385", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp388", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp391", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp394", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp397", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp400", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp403", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp406", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp409", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp412", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp415", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp418", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp421", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp424", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp427", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp430", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp433", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp436", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp439", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp442", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp445", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp448", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp451", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp454", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp457", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp460", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp463", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp466", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp469", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "cur", "interface" : "memory", "bitwidth" : 6, "direction" : "WRITEONLY"} , 
 	{ "Name" : "ns_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 76
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ icmp280 sc_in sc_lv 1 signal 0 } 
	{ icmp283 sc_in sc_lv 1 signal 1 } 
	{ icmp286 sc_in sc_lv 1 signal 2 } 
	{ icmp289 sc_in sc_lv 1 signal 3 } 
	{ icmp292 sc_in sc_lv 1 signal 4 } 
	{ icmp295 sc_in sc_lv 1 signal 5 } 
	{ icmp298 sc_in sc_lv 1 signal 6 } 
	{ icmp301 sc_in sc_lv 1 signal 7 } 
	{ icmp304 sc_in sc_lv 1 signal 8 } 
	{ icmp307 sc_in sc_lv 1 signal 9 } 
	{ icmp310 sc_in sc_lv 1 signal 10 } 
	{ icmp313 sc_in sc_lv 1 signal 11 } 
	{ icmp316 sc_in sc_lv 1 signal 12 } 
	{ icmp319 sc_in sc_lv 1 signal 13 } 
	{ icmp322 sc_in sc_lv 1 signal 14 } 
	{ icmp325 sc_in sc_lv 1 signal 15 } 
	{ icmp328 sc_in sc_lv 1 signal 16 } 
	{ icmp331 sc_in sc_lv 1 signal 17 } 
	{ icmp334 sc_in sc_lv 1 signal 18 } 
	{ icmp337 sc_in sc_lv 1 signal 19 } 
	{ icmp340 sc_in sc_lv 1 signal 20 } 
	{ icmp343 sc_in sc_lv 1 signal 21 } 
	{ icmp346 sc_in sc_lv 1 signal 22 } 
	{ icmp349 sc_in sc_lv 1 signal 23 } 
	{ icmp352 sc_in sc_lv 1 signal 24 } 
	{ icmp355 sc_in sc_lv 1 signal 25 } 
	{ icmp358 sc_in sc_lv 1 signal 26 } 
	{ icmp361 sc_in sc_lv 1 signal 27 } 
	{ icmp364 sc_in sc_lv 1 signal 28 } 
	{ icmp367 sc_in sc_lv 1 signal 29 } 
	{ icmp370 sc_in sc_lv 1 signal 30 } 
	{ icmp373 sc_in sc_lv 1 signal 31 } 
	{ icmp376 sc_in sc_lv 1 signal 32 } 
	{ icmp379 sc_in sc_lv 1 signal 33 } 
	{ icmp382 sc_in sc_lv 1 signal 34 } 
	{ icmp385 sc_in sc_lv 1 signal 35 } 
	{ icmp388 sc_in sc_lv 1 signal 36 } 
	{ icmp391 sc_in sc_lv 1 signal 37 } 
	{ icmp394 sc_in sc_lv 1 signal 38 } 
	{ icmp397 sc_in sc_lv 1 signal 39 } 
	{ icmp400 sc_in sc_lv 1 signal 40 } 
	{ icmp403 sc_in sc_lv 1 signal 41 } 
	{ icmp406 sc_in sc_lv 1 signal 42 } 
	{ icmp409 sc_in sc_lv 1 signal 43 } 
	{ icmp412 sc_in sc_lv 1 signal 44 } 
	{ icmp415 sc_in sc_lv 1 signal 45 } 
	{ icmp418 sc_in sc_lv 1 signal 46 } 
	{ icmp421 sc_in sc_lv 1 signal 47 } 
	{ icmp424 sc_in sc_lv 1 signal 48 } 
	{ icmp427 sc_in sc_lv 1 signal 49 } 
	{ icmp430 sc_in sc_lv 1 signal 50 } 
	{ icmp433 sc_in sc_lv 1 signal 51 } 
	{ icmp436 sc_in sc_lv 1 signal 52 } 
	{ icmp439 sc_in sc_lv 1 signal 53 } 
	{ icmp442 sc_in sc_lv 1 signal 54 } 
	{ icmp445 sc_in sc_lv 1 signal 55 } 
	{ icmp448 sc_in sc_lv 1 signal 56 } 
	{ icmp451 sc_in sc_lv 1 signal 57 } 
	{ icmp454 sc_in sc_lv 1 signal 58 } 
	{ icmp457 sc_in sc_lv 1 signal 59 } 
	{ icmp460 sc_in sc_lv 1 signal 60 } 
	{ icmp463 sc_in sc_lv 1 signal 61 } 
	{ icmp466 sc_in sc_lv 1 signal 62 } 
	{ icmp469 sc_in sc_lv 1 signal 63 } 
	{ cur_address0 sc_out sc_lv 6 signal 64 } 
	{ cur_ce0 sc_out sc_logic 1 signal 64 } 
	{ cur_we0 sc_out sc_logic 1 signal 64 } 
	{ cur_d0 sc_out sc_lv 6 signal 64 } 
	{ ns_out sc_out sc_lv 32 signal 65 } 
	{ ns_out_ap_vld sc_out sc_logic 1 outvld 65 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "icmp280", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp280", "role": "default" }} , 
 	{ "name": "icmp283", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp283", "role": "default" }} , 
 	{ "name": "icmp286", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp286", "role": "default" }} , 
 	{ "name": "icmp289", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp289", "role": "default" }} , 
 	{ "name": "icmp292", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp292", "role": "default" }} , 
 	{ "name": "icmp295", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp295", "role": "default" }} , 
 	{ "name": "icmp298", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp298", "role": "default" }} , 
 	{ "name": "icmp301", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp301", "role": "default" }} , 
 	{ "name": "icmp304", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp304", "role": "default" }} , 
 	{ "name": "icmp307", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp307", "role": "default" }} , 
 	{ "name": "icmp310", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp310", "role": "default" }} , 
 	{ "name": "icmp313", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp313", "role": "default" }} , 
 	{ "name": "icmp316", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp316", "role": "default" }} , 
 	{ "name": "icmp319", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp319", "role": "default" }} , 
 	{ "name": "icmp322", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp322", "role": "default" }} , 
 	{ "name": "icmp325", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp325", "role": "default" }} , 
 	{ "name": "icmp328", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp328", "role": "default" }} , 
 	{ "name": "icmp331", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp331", "role": "default" }} , 
 	{ "name": "icmp334", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp334", "role": "default" }} , 
 	{ "name": "icmp337", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp337", "role": "default" }} , 
 	{ "name": "icmp340", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp340", "role": "default" }} , 
 	{ "name": "icmp343", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp343", "role": "default" }} , 
 	{ "name": "icmp346", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp346", "role": "default" }} , 
 	{ "name": "icmp349", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp349", "role": "default" }} , 
 	{ "name": "icmp352", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp352", "role": "default" }} , 
 	{ "name": "icmp355", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp355", "role": "default" }} , 
 	{ "name": "icmp358", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp358", "role": "default" }} , 
 	{ "name": "icmp361", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp361", "role": "default" }} , 
 	{ "name": "icmp364", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp364", "role": "default" }} , 
 	{ "name": "icmp367", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp367", "role": "default" }} , 
 	{ "name": "icmp370", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp370", "role": "default" }} , 
 	{ "name": "icmp373", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp373", "role": "default" }} , 
 	{ "name": "icmp376", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp376", "role": "default" }} , 
 	{ "name": "icmp379", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp379", "role": "default" }} , 
 	{ "name": "icmp382", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp382", "role": "default" }} , 
 	{ "name": "icmp385", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp385", "role": "default" }} , 
 	{ "name": "icmp388", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp388", "role": "default" }} , 
 	{ "name": "icmp391", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp391", "role": "default" }} , 
 	{ "name": "icmp394", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp394", "role": "default" }} , 
 	{ "name": "icmp397", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp397", "role": "default" }} , 
 	{ "name": "icmp400", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp400", "role": "default" }} , 
 	{ "name": "icmp403", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp403", "role": "default" }} , 
 	{ "name": "icmp406", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp406", "role": "default" }} , 
 	{ "name": "icmp409", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp409", "role": "default" }} , 
 	{ "name": "icmp412", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp412", "role": "default" }} , 
 	{ "name": "icmp415", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp415", "role": "default" }} , 
 	{ "name": "icmp418", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp418", "role": "default" }} , 
 	{ "name": "icmp421", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp421", "role": "default" }} , 
 	{ "name": "icmp424", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp424", "role": "default" }} , 
 	{ "name": "icmp427", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp427", "role": "default" }} , 
 	{ "name": "icmp430", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp430", "role": "default" }} , 
 	{ "name": "icmp433", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp433", "role": "default" }} , 
 	{ "name": "icmp436", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp436", "role": "default" }} , 
 	{ "name": "icmp439", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp439", "role": "default" }} , 
 	{ "name": "icmp442", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp442", "role": "default" }} , 
 	{ "name": "icmp445", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp445", "role": "default" }} , 
 	{ "name": "icmp448", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp448", "role": "default" }} , 
 	{ "name": "icmp451", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp451", "role": "default" }} , 
 	{ "name": "icmp454", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp454", "role": "default" }} , 
 	{ "name": "icmp457", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp457", "role": "default" }} , 
 	{ "name": "icmp460", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp460", "role": "default" }} , 
 	{ "name": "icmp463", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp463", "role": "default" }} , 
 	{ "name": "icmp466", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp466", "role": "default" }} , 
 	{ "name": "icmp469", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp469", "role": "default" }} , 
 	{ "name": "cur_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "cur", "role": "address0" }} , 
 	{ "name": "cur_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cur", "role": "ce0" }} , 
 	{ "name": "cur_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cur", "role": "we0" }} , 
 	{ "name": "cur_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "cur", "role": "d0" }} , 
 	{ "name": "ns_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ns_out", "role": "default" }} , 
 	{ "name": "ns_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "ns_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		ns_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "66", "Max" : "66"}
	, {"Name" : "Interval", "Min" : "65", "Max" : "65"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	icmp280 { ap_none {  { icmp280 in_data 0 1 } } }
	icmp283 { ap_none {  { icmp283 in_data 0 1 } } }
	icmp286 { ap_none {  { icmp286 in_data 0 1 } } }
	icmp289 { ap_none {  { icmp289 in_data 0 1 } } }
	icmp292 { ap_none {  { icmp292 in_data 0 1 } } }
	icmp295 { ap_none {  { icmp295 in_data 0 1 } } }
	icmp298 { ap_none {  { icmp298 in_data 0 1 } } }
	icmp301 { ap_none {  { icmp301 in_data 0 1 } } }
	icmp304 { ap_none {  { icmp304 in_data 0 1 } } }
	icmp307 { ap_none {  { icmp307 in_data 0 1 } } }
	icmp310 { ap_none {  { icmp310 in_data 0 1 } } }
	icmp313 { ap_none {  { icmp313 in_data 0 1 } } }
	icmp316 { ap_none {  { icmp316 in_data 0 1 } } }
	icmp319 { ap_none {  { icmp319 in_data 0 1 } } }
	icmp322 { ap_none {  { icmp322 in_data 0 1 } } }
	icmp325 { ap_none {  { icmp325 in_data 0 1 } } }
	icmp328 { ap_none {  { icmp328 in_data 0 1 } } }
	icmp331 { ap_none {  { icmp331 in_data 0 1 } } }
	icmp334 { ap_none {  { icmp334 in_data 0 1 } } }
	icmp337 { ap_none {  { icmp337 in_data 0 1 } } }
	icmp340 { ap_none {  { icmp340 in_data 0 1 } } }
	icmp343 { ap_none {  { icmp343 in_data 0 1 } } }
	icmp346 { ap_none {  { icmp346 in_data 0 1 } } }
	icmp349 { ap_none {  { icmp349 in_data 0 1 } } }
	icmp352 { ap_none {  { icmp352 in_data 0 1 } } }
	icmp355 { ap_none {  { icmp355 in_data 0 1 } } }
	icmp358 { ap_none {  { icmp358 in_data 0 1 } } }
	icmp361 { ap_none {  { icmp361 in_data 0 1 } } }
	icmp364 { ap_none {  { icmp364 in_data 0 1 } } }
	icmp367 { ap_none {  { icmp367 in_data 0 1 } } }
	icmp370 { ap_none {  { icmp370 in_data 0 1 } } }
	icmp373 { ap_none {  { icmp373 in_data 0 1 } } }
	icmp376 { ap_none {  { icmp376 in_data 0 1 } } }
	icmp379 { ap_none {  { icmp379 in_data 0 1 } } }
	icmp382 { ap_none {  { icmp382 in_data 0 1 } } }
	icmp385 { ap_none {  { icmp385 in_data 0 1 } } }
	icmp388 { ap_none {  { icmp388 in_data 0 1 } } }
	icmp391 { ap_none {  { icmp391 in_data 0 1 } } }
	icmp394 { ap_none {  { icmp394 in_data 0 1 } } }
	icmp397 { ap_none {  { icmp397 in_data 0 1 } } }
	icmp400 { ap_none {  { icmp400 in_data 0 1 } } }
	icmp403 { ap_none {  { icmp403 in_data 0 1 } } }
	icmp406 { ap_none {  { icmp406 in_data 0 1 } } }
	icmp409 { ap_none {  { icmp409 in_data 0 1 } } }
	icmp412 { ap_none {  { icmp412 in_data 0 1 } } }
	icmp415 { ap_none {  { icmp415 in_data 0 1 } } }
	icmp418 { ap_none {  { icmp418 in_data 0 1 } } }
	icmp421 { ap_none {  { icmp421 in_data 0 1 } } }
	icmp424 { ap_none {  { icmp424 in_data 0 1 } } }
	icmp427 { ap_none {  { icmp427 in_data 0 1 } } }
	icmp430 { ap_none {  { icmp430 in_data 0 1 } } }
	icmp433 { ap_none {  { icmp433 in_data 0 1 } } }
	icmp436 { ap_none {  { icmp436 in_data 0 1 } } }
	icmp439 { ap_none {  { icmp439 in_data 0 1 } } }
	icmp442 { ap_none {  { icmp442 in_data 0 1 } } }
	icmp445 { ap_none {  { icmp445 in_data 0 1 } } }
	icmp448 { ap_none {  { icmp448 in_data 0 1 } } }
	icmp451 { ap_none {  { icmp451 in_data 0 1 } } }
	icmp454 { ap_none {  { icmp454 in_data 0 1 } } }
	icmp457 { ap_none {  { icmp457 in_data 0 1 } } }
	icmp460 { ap_none {  { icmp460 in_data 0 1 } } }
	icmp463 { ap_none {  { icmp463 in_data 0 1 } } }
	icmp466 { ap_none {  { icmp466 in_data 0 1 } } }
	icmp469 { ap_none {  { icmp469 in_data 0 1 } } }
	cur { ap_memory {  { cur_address0 mem_address 1 6 }  { cur_ce0 mem_ce 1 1 }  { cur_we0 mem_we 1 1 }  { cur_d0 mem_din 1 6 } } }
	ns_out { ap_vld {  { ns_out out_data 1 32 }  { ns_out_ap_vld out_vld 1 1 } } }
}
