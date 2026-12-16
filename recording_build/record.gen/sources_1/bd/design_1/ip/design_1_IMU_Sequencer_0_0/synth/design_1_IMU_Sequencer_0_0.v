// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:IMU_Sequencer:1.0
// IP Revision: 1

(* X_CORE_INFO = "IMU_Sequencer,Vivado 2026.1" *)
(* CHECK_LICENSE_TYPE = "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{}" *)
(* CORE_GENERATION_INFO = "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=IMU_Sequencer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=VHDL}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_IMU_Sequencer_0_0 (
  clk,
  rst,
  data_ready,
  data1,
  frame_done,
  conf_done,
  en_out,
  addr_out,
  nbytes_out,
  sample_w0,
  sample_w1,
  sample_w2,
  timestamp,
  info,
  cpu_flag,
  led
);

(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *)
input wire clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
input wire rst;
input wire data_ready;
input wire [7 : 0] data1;
input wire frame_done;
input wire conf_done;
output wire en_out;
output wire [7 : 0] addr_out;
output wire [3 : 0] nbytes_out;
output wire [31 : 0] sample_w0;
output wire [31 : 0] sample_w1;
output wire [31 : 0] sample_w2;
output wire [31 : 0] timestamp;
output wire [31 : 0] info;
output wire cpu_flag;
output wire [3 : 0] led;

  IMU_Sequencer inst (
    .clk(clk),
    .rst(rst),
    .data_ready(data_ready),
    .data1(data1),
    .frame_done(frame_done),
    .conf_done(conf_done),
    .en_out(en_out),
    .addr_out(addr_out),
    .nbytes_out(nbytes_out),
    .sample_w0(sample_w0),
    .sample_w1(sample_w1),
    .sample_w2(sample_w2),
    .timestamp(timestamp),
    .info(info),
    .cpu_flag(cpu_flag),
    .led(led)
  );
endmodule
