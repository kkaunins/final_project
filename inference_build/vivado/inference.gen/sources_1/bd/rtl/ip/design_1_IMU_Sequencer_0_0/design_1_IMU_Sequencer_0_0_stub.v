// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:38 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_stub.v
// Design      : design_1_IMU_Sequencer_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{}" *) (* core_generation_info = "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=IMU_Sequencer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "IMU_Sequencer,Vivado 2026.1" *) 
module design_1_IMU_Sequencer_0_0(clk, rst, data_ready, data1, frame_done, conf_done, 
  en_out, addr_out, nbytes_out, sample_w0, sample_w1, sample_w2, timestamp, info, cpu_flag, led)
/* synthesis syn_black_box black_box_pad_pin="rst,data_ready,data1[7:0],frame_done,conf_done,en_out,addr_out[7:0],nbytes_out[3:0],sample_w0[31:0],sample_w1[31:0],sample_w2[31:0],timestamp[31:0],info[31:0],cpu_flag,led[3:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  input data_ready;
  input [7:0]data1;
  input frame_done;
  input conf_done;
  output en_out;
  output [7:0]addr_out;
  output [3:0]nbytes_out;
  output [31:0]sample_w0;
  output [31:0]sample_w1;
  output [31:0]sample_w2;
  output [31:0]timestamp;
  output [31:0]info;
  output cpu_flag;
  output [3:0]led;
endmodule
