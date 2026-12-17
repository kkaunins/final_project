// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:56 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_fir_filter_0_0/design_1_fir_filter_0_0_stub.v
// Design      : design_1_fir_filter_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_fir_filter_0_0,fir_filter,{}" *) (* core_generation_info = "design_1_fir_filter_0_0,fir_filter,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=fir_filter,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,CLK_HZ=250000}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "fir_filter,Vivado 2026.1" *) 
module design_1_fir_filter_0_0(clk, rst, sample_w0, sample_w1, sample_w2, ts_in, 
  info_in, filt_w0, filt_w1, filt_w2, ts_out, info_out, dbg_led)
/* synthesis syn_black_box black_box_pad_pin="rst,sample_w0[31:0],sample_w1[31:0],sample_w2[31:0],ts_in[31:0],info_in[31:0],filt_w0[31:0],filt_w1[31:0],filt_w2[31:0],ts_out[31:0],info_out[31:0],dbg_led[5:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  input [31:0]sample_w0;
  input [31:0]sample_w1;
  input [31:0]sample_w2;
  input [31:0]ts_in;
  input [31:0]info_in;
  output [31:0]filt_w0;
  output [31:0]filt_w1;
  output [31:0]filt_w2;
  output [31:0]ts_out;
  output [31:0]info_out;
  output [5:0]dbg_led;
endmodule
