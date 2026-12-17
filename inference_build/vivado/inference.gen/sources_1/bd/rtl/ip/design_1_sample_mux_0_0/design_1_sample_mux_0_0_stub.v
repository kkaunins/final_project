// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:42 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_stub.v
// Design      : design_1_sample_mux_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_sample_mux_0_0,sample_mux,{}" *) (* core_generation_info = "design_1_sample_mux_0_0,sample_mux,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=sample_mux,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,HOLD_CLKS=48}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "sample_mux,Vivado 2026.1" *) 
module design_1_sample_mux_0_0(clk, rst, sel, s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 
  s1_w0, s1_w1, s1_w2, s1_ts, s1_info, s2_w0, s2_w1, s2_w2, s2_ts, s2_info, out_w0, out_w1, out_w2, out_ts, 
  out_info, out_valid)
/* synthesis syn_black_box black_box_pad_pin="rst,sel[1:0],s0_w0[31:0],s0_w1[31:0],s0_w2[31:0],s0_ts[31:0],s0_info[31:0],s1_w0[31:0],s1_w1[31:0],s1_w2[31:0],s1_ts[31:0],s1_info[31:0],s2_w0[31:0],s2_w1[31:0],s2_w2[31:0],s2_ts[31:0],s2_info[31:0],out_w0[31:0],out_w1[31:0],out_w2[31:0],out_ts[31:0],out_info[31:0],out_valid" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  input [1:0]sel;
  input [31:0]s0_w0;
  input [31:0]s0_w1;
  input [31:0]s0_w2;
  input [31:0]s0_ts;
  input [31:0]s0_info;
  input [31:0]s1_w0;
  input [31:0]s1_w1;
  input [31:0]s1_w2;
  input [31:0]s1_ts;
  input [31:0]s1_info;
  input [31:0]s2_w0;
  input [31:0]s2_w1;
  input [31:0]s2_w2;
  input [31:0]s2_ts;
  input [31:0]s2_info;
  output [31:0]out_w0;
  output [31:0]out_w1;
  output [31:0]out_w2;
  output [31:0]out_ts;
  output [31:0]out_info;
  output out_valid;
endmodule
