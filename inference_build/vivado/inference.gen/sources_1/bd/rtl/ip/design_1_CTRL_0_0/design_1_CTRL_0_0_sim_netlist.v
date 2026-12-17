// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:39 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_CTRL_0_0/design_1_CTRL_0_0_sim_netlist.v
// Design      : design_1_CTRL_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_CTRL_0_0,CTRL,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "CTRL,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module design_1_CTRL_0_0
   (clk,
    rst,
    en,
    addr1,
    nbytes,
    data1,
    data_ready,
    frame_done,
    conf_done,
    cs,
    SCLK,
    MOSI,
    MISO);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  input en;
  input [7:0]addr1;
  input [3:0]nbytes;
  output [7:0]data1;
  output data_ready;
  output frame_done;
  output conf_done;
  output cs;
  output SCLK;
  output MOSI;
  input MISO;

  wire MISO;
  wire MOSI;
  wire SCLK;
  wire [7:0]addr1;
  wire clk;
  wire conf_done;
  wire cs;
  wire [7:0]data1;
  wire data_ready;
  wire en;
  wire frame_done;
  wire [3:0]nbytes;
  wire rst;

  design_1_CTRL_0_0_CTRL U0
       (.MISO(MISO),
        .MOSI(MOSI),
        .SCLK(SCLK),
        .addr1(addr1[6:0]),
        .clk(clk),
        .conf_flag_reg_0(conf_done),
        .cs(cs),
        .data1(data1),
        .data_ready(data_ready),
        .en(en),
        .frame_done(frame_done),
        .nbytes(nbytes),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "CTRL" *) 
module design_1_CTRL_0_0_CTRL
   (frame_done,
    conf_flag_reg_0,
    data1,
    MOSI,
    SCLK,
    cs,
    data_ready,
    clk,
    rst,
    nbytes,
    MISO,
    en,
    addr1);
  output frame_done;
  output conf_flag_reg_0;
  output [7:0]data1;
  output MOSI;
  output SCLK;
  output cs;
  output data_ready;
  input clk;
  input rst;
  input [3:0]nbytes;
  input MISO;
  input en;
  input [6:0]addr1;

  wire \FSM_onehot_current_state[0]_i_1_n_0 ;
  wire \FSM_onehot_current_state[1]_i_1_n_0 ;
  wire \FSM_onehot_current_state[1]_i_2_n_0 ;
  wire \FSM_onehot_current_state[2]_i_1_n_0 ;
  wire \FSM_onehot_current_state[2]_i_2_n_0 ;
  wire \FSM_onehot_current_state[2]_i_3_n_0 ;
  wire \FSM_onehot_current_state[2]_i_4_n_0 ;
  wire \FSM_onehot_current_state[3]_i_1_n_0 ;
  wire \FSM_onehot_current_state[4]_i_1_n_0 ;
  wire \FSM_onehot_current_state[5]_i_1_n_0 ;
  wire \FSM_onehot_current_state[6]_i_1_n_0 ;
  wire \FSM_onehot_current_state[7]_i_1_n_0 ;
  wire \FSM_onehot_current_state[8]_i_1_n_0 ;
  wire \FSM_onehot_current_state[9]_i_1_n_0 ;
  wire \FSM_onehot_current_state[9]_i_2_n_0 ;
  wire \FSM_onehot_current_state[9]_i_3_n_0 ;
  wire \FSM_onehot_current_state[9]_i_4_n_0 ;
  wire \FSM_onehot_current_state_reg_n_0_[0] ;
  wire \FSM_onehot_current_state_reg_n_0_[1] ;
  wire \FSM_onehot_current_state_reg_n_0_[2] ;
  wire \FSM_onehot_current_state_reg_n_0_[3] ;
  wire \FSM_onehot_current_state_reg_n_0_[4] ;
  wire \FSM_onehot_current_state_reg_n_0_[6] ;
  wire \FSM_onehot_current_state_reg_n_0_[7] ;
  wire \FSM_onehot_current_state_reg_n_0_[9] ;
  wire MISO;
  wire MOSI;
  wire SCLK;
  wire SCLK_INST_0_i_1_n_0;
  wire [6:0]addr1;
  wire [0:0]addr_reg;
  wire \addr_reg[0]_i_1_n_0 ;
  wire \addr_reg[1]_i_1_n_0 ;
  wire \addr_reg[2]_i_1_n_0 ;
  wire \addr_reg[3]_i_1_n_0 ;
  wire \addr_reg[4]_i_1_n_0 ;
  wire \addr_reg[5]_i_1_n_0 ;
  wire \addr_reg[6]_i_1_n_0 ;
  wire \addr_reg[7]_i_2_n_0 ;
  wire [0:0]addr_reg_conf;
  wire \addr_reg_conf[0]_i_1_n_0 ;
  wire \addr_reg_conf[10]_i_1_n_0 ;
  wire \addr_reg_conf[11]_i_1_n_0 ;
  wire \addr_reg_conf[12]_i_1_n_0 ;
  wire \addr_reg_conf[13]_i_1_n_0 ;
  wire \addr_reg_conf[14]_i_1_n_0 ;
  wire \addr_reg_conf[15]_i_2_n_0 ;
  wire \addr_reg_conf[1]_i_1_n_0 ;
  wire \addr_reg_conf[2]_i_1_n_0 ;
  wire \addr_reg_conf[3]_i_1_n_0 ;
  wire \addr_reg_conf[4]_i_1_n_0 ;
  wire \addr_reg_conf[5]_i_1_n_0 ;
  wire \addr_reg_conf[6]_i_1_n_0 ;
  wire \addr_reg_conf[7]_i_1_n_0 ;
  wire \addr_reg_conf[8]_i_1_n_0 ;
  wire \addr_reg_conf[9]_i_1_n_0 ;
  wire [3:0]byte_cnt;
  wire \byte_cnt[0]_i_1_n_0 ;
  wire \byte_cnt[1]_i_1_n_0 ;
  wire \byte_cnt[2]_i_1_n_0 ;
  wire \byte_cnt[3]_i_2_n_0 ;
  wire [0:0]byte_cnt_2;
  wire byte_flag;
  wire byte_flag_reg_n_0;
  wire clk;
  wire conf_flag_i_1_n_0;
  wire conf_flag_i_2_n_0;
  wire conf_flag_reg_0;
  wire \count[0]_i_1_n_0 ;
  wire \count[1]_i_1_n_0 ;
  wire \count[2]_i_1_n_0 ;
  wire \count[2]_i_2_n_0 ;
  wire [0:0]count_conf;
  wire \count_conf[0]_i_1_n_0 ;
  wire \count_conf[1]_i_1_n_0 ;
  wire \count_conf[2]_i_1_n_0 ;
  wire \count_conf[3]_i_2_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[2] ;
  wire cs;
  wire [7:0]data1;
  wire data_ready;
  wire [0:0]data_reg;
  wire en;
  wire frame_done;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire [11:1]in17;
  wire [15:1]in24;
  wire [7:1]in26;
  wire \init_step[0]_i_1_n_0 ;
  wire \init_step[1]_i_1_n_0 ;
  wire [3:0]n_reg;
  wire [0:0]n_reg_0;
  wire [3:0]nbytes;
  wire [5:0]p_0_in;
  wire p_0_in_1;
  wire p_1_in;
  wire rst;
  wire [11:0]wait_cnt;
  wire wait_cnt0_carry__0_n_0;
  wire wait_cnt0_carry__0_n_1;
  wire wait_cnt0_carry__0_n_2;
  wire wait_cnt0_carry__0_n_3;
  wire wait_cnt0_carry__1_n_2;
  wire wait_cnt0_carry__1_n_3;
  wire wait_cnt0_carry_n_0;
  wire wait_cnt0_carry_n_1;
  wire wait_cnt0_carry_n_2;
  wire wait_cnt0_carry_n_3;
  wire \wait_cnt0_inferred__0/i__carry__0_n_3 ;
  wire \wait_cnt0_inferred__0/i__carry_n_0 ;
  wire \wait_cnt0_inferred__0/i__carry_n_1 ;
  wire \wait_cnt0_inferred__0/i__carry_n_2 ;
  wire \wait_cnt0_inferred__0/i__carry_n_3 ;
  wire \wait_cnt[0]_i_1_n_0 ;
  wire \wait_cnt[10]_i_1_n_0 ;
  wire \wait_cnt[11]_i_2_n_0 ;
  wire \wait_cnt[1]_i_1_n_0 ;
  wire \wait_cnt[2]_i_1_n_0 ;
  wire \wait_cnt[3]_i_1_n_0 ;
  wire \wait_cnt[4]_i_1_n_0 ;
  wire \wait_cnt[5]_i_1_n_0 ;
  wire \wait_cnt[6]_i_1_n_0 ;
  wire \wait_cnt[7]_i_1_n_0 ;
  wire \wait_cnt[8]_i_1_n_0 ;
  wire \wait_cnt[9]_i_1_n_0 ;
  wire [0:0]wait_cnt_3;
  wire [3:2]NLW_wait_cnt0_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_wait_cnt0_carry__1_O_UNCONNECTED;
  wire [3:0]\NLW_wait_cnt0_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:1]\NLW_wait_cnt0_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_wait_cnt0_inferred__0/i__carry__0_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFAEAEAEAEAEAEAE)) 
    \FSM_onehot_current_state[0]_i_1 
       (.I0(frame_done),
        .I1(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I2(en),
        .I3(p_0_in[0]),
        .I4(p_0_in[1]),
        .I5(conf_flag_i_2_n_0),
        .O(\FSM_onehot_current_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF8F888888)) 
    \FSM_onehot_current_state[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_current_state[2]_i_2_n_0 ),
        .I2(conf_flag_reg_0),
        .I3(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I4(en),
        .I5(\FSM_onehot_current_state[1]_i_2_n_0 ),
        .O(\FSM_onehot_current_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    \FSM_onehot_current_state[1]_i_2 
       (.I0(conf_flag_i_2_n_0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .O(\FSM_onehot_current_state[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_current_state[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_current_state[2]_i_2_n_0 ),
        .O(\FSM_onehot_current_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEFF)) 
    \FSM_onehot_current_state[2]_i_2 
       (.I0(\FSM_onehot_current_state[2]_i_3_n_0 ),
        .I1(wait_cnt[5]),
        .I2(wait_cnt[4]),
        .I3(wait_cnt[8]),
        .I4(wait_cnt[9]),
        .I5(\FSM_onehot_current_state[2]_i_4_n_0 ),
        .O(\FSM_onehot_current_state[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \FSM_onehot_current_state[2]_i_3 
       (.I0(wait_cnt[11]),
        .I1(wait_cnt[10]),
        .I2(wait_cnt[7]),
        .I3(wait_cnt[6]),
        .O(\FSM_onehot_current_state[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFFEF)) 
    \FSM_onehot_current_state[2]_i_4 
       (.I0(wait_cnt[1]),
        .I1(wait_cnt[0]),
        .I2(wait_cnt[2]),
        .I3(wait_cnt[3]),
        .O(\FSM_onehot_current_state[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF2AAAAAAA)) 
    \FSM_onehot_current_state[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(p_0_in[5]),
        .I2(p_0_in[3]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(\FSM_onehot_current_state_reg_n_0_[2] ),
        .O(\FSM_onehot_current_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hECCCCCCC0CCCCCCC)) 
    \FSM_onehot_current_state[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I2(p_0_in[5]),
        .I3(p_0_in[3]),
        .I4(p_0_in[4]),
        .I5(p_0_in[2]),
        .O(\FSM_onehot_current_state[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \FSM_onehot_current_state[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(conf_flag_reg_0),
        .I2(en),
        .O(\FSM_onehot_current_state[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF2AAA)) 
    \FSM_onehot_current_state[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(n_reg_0),
        .O(\FSM_onehot_current_state[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAA2AAA)) 
    \FSM_onehot_current_state[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[6] ),
        .O(\FSM_onehot_current_state[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \FSM_onehot_current_state[8]_i_1 
       (.I0(\count_reg_n_0_[1] ),
        .I1(\count_reg_n_0_[0] ),
        .I2(\count_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I4(data_reg),
        .I5(\FSM_onehot_current_state[9]_i_2_n_0 ),
        .O(\FSM_onehot_current_state[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_current_state[9]_i_1 
       (.I0(data_reg),
        .I1(\FSM_onehot_current_state[9]_i_2_n_0 ),
        .O(\FSM_onehot_current_state[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFFEFEEFFFFF)) 
    \FSM_onehot_current_state[9]_i_2 
       (.I0(\FSM_onehot_current_state[9]_i_3_n_0 ),
        .I1(\FSM_onehot_current_state[9]_i_4_n_0 ),
        .I2(n_reg[1]),
        .I3(byte_cnt[1]),
        .I4(byte_cnt[0]),
        .I5(n_reg[0]),
        .O(\FSM_onehot_current_state[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_onehot_current_state[9]_i_3 
       (.I0(\count_reg_n_0_[1] ),
        .I1(\count_reg_n_0_[0] ),
        .I2(\count_reg_n_0_[2] ),
        .O(\FSM_onehot_current_state[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD56ABFFFBFFFD56A)) 
    \FSM_onehot_current_state[9]_i_4 
       (.I0(n_reg[2]),
        .I1(byte_cnt[0]),
        .I2(byte_cnt[1]),
        .I3(byte_cnt[2]),
        .I4(byte_cnt[3]),
        .I5(n_reg[3]),
        .O(\FSM_onehot_current_state[9]_i_4_n_0 ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_current_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_current_state[0]_i_1_n_0 ),
        .PRE(rst),
        .Q(\FSM_onehot_current_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state_reg_n_0_[9] ),
        .Q(frame_done));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[2] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[3]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[3] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[4] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[5]_i_1_n_0 ),
        .Q(n_reg_0));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[6]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[6] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[7]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[7] ));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[8]_i_1_n_0 ),
        .Q(data_reg));
  (* FSM_ENCODED_STATES = "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[9]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    MOSI_INST_0
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(p_0_in_1),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(p_1_in),
        .O(MOSI));
  LUT6 #(
    .INIT(64'hFFFCFFFCFFFFFFFE)) 
    SCLK_INST_0
       (.I0(SCLK_INST_0_i_1_n_0),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(frame_done),
        .I3(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I5(clk),
        .O(SCLK));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'hE)) 
    SCLK_INST_0_i_1
       (.I0(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I1(data_reg),
        .O(SCLK_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \addr_reg[0]_i_1 
       (.I0(n_reg_0),
        .I1(addr1[0]),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[1]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[1]),
        .O(\addr_reg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[2]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[2]),
        .O(\addr_reg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[3]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[3]),
        .O(\addr_reg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[4]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[4]),
        .O(\addr_reg[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[5]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[5]),
        .O(\addr_reg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \addr_reg[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(in26[6]),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(n_reg_0),
        .I4(addr1[6]),
        .O(\addr_reg[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \addr_reg[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I1(n_reg_0),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(addr_reg));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \addr_reg[7]_i_2 
       (.I0(n_reg_0),
        .I1(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I2(in26[7]),
        .O(\addr_reg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \addr_reg_conf[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .O(\addr_reg_conf[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[10]_i_1 
       (.I0(in24[10]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[11]_i_1 
       (.I0(in24[11]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \addr_reg_conf[12]_i_1 
       (.I0(in24[12]),
        .I1(\FSM_onehot_current_state_reg_n_0_[2] ),
        .O(\addr_reg_conf[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[13]_i_1 
       (.I0(in24[13]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[14]_i_1 
       (.I0(in24[14]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[14]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \addr_reg_conf[15]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(addr_reg_conf));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[15]_i_2 
       (.I0(in24[15]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(in24[1]),
        .O(\addr_reg_conf[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \addr_reg_conf[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(p_0_in[0]),
        .I2(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I3(in24[2]),
        .O(\addr_reg_conf[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(in24[3]),
        .O(\addr_reg_conf[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(in24[4]),
        .O(\addr_reg_conf[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(in24[5]),
        .O(\addr_reg_conf[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFA8A8A8)) 
    \addr_reg_conf[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I4(in24[6]),
        .O(\addr_reg_conf[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_reg_conf[7]_i_1 
       (.I0(in24[7]),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\addr_reg_conf[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF808080)) 
    \addr_reg_conf[8]_i_1 
       (.I0(p_0_in[0]),
        .I1(p_0_in[1]),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I4(in24[8]),
        .O(\addr_reg_conf[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hF444)) 
    \addr_reg_conf[9]_i_1 
       (.I0(p_0_in[1]),
        .I1(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I3(in24[9]),
        .O(\addr_reg_conf[9]_i_1_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \addr_reg_conf_reg[0] 
       (.C(clk),
        .CE(addr_reg_conf),
        .D(\addr_reg_conf[0]_i_1_n_0 ),
        .PRE(rst),
        .Q(in24[1]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[10] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[10]_i_1_n_0 ),
        .Q(in24[11]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[11] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[11]_i_1_n_0 ),
        .Q(in24[12]));
  FDPE #(
    .INIT(1'b1)) 
    \addr_reg_conf_reg[12] 
       (.C(clk),
        .CE(addr_reg_conf),
        .D(\addr_reg_conf[12]_i_1_n_0 ),
        .PRE(rst),
        .Q(in24[13]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[13] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[13]_i_1_n_0 ),
        .Q(in24[14]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[14] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[14]_i_1_n_0 ),
        .Q(in24[15]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[15] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[15]_i_2_n_0 ),
        .Q(p_0_in_1));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[1] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[1]_i_1_n_0 ),
        .Q(in24[2]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[2] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[2]_i_1_n_0 ),
        .Q(in24[3]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[3] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[3]_i_1_n_0 ),
        .Q(in24[4]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[4] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[4]_i_1_n_0 ),
        .Q(in24[5]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[5] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[5]_i_1_n_0 ),
        .Q(in24[6]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[6] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[6]_i_1_n_0 ),
        .Q(in24[7]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[7] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[7]_i_1_n_0 ),
        .Q(in24[8]));
  FDCE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[8] 
       (.C(clk),
        .CE(addr_reg_conf),
        .CLR(rst),
        .D(\addr_reg_conf[8]_i_1_n_0 ),
        .Q(in24[9]));
  FDPE #(
    .INIT(1'b1)) 
    \addr_reg_conf_reg[9] 
       (.C(clk),
        .CE(addr_reg_conf),
        .D(\addr_reg_conf[9]_i_1_n_0 ),
        .PRE(rst),
        .Q(in24[10]));
  FDCE \addr_reg_reg[0] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[0]_i_1_n_0 ),
        .Q(in26[1]));
  FDCE \addr_reg_reg[1] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[1]_i_1_n_0 ),
        .Q(in26[2]));
  FDCE \addr_reg_reg[2] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[2]_i_1_n_0 ),
        .Q(in26[3]));
  FDCE \addr_reg_reg[3] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[3]_i_1_n_0 ),
        .Q(in26[4]));
  FDCE \addr_reg_reg[4] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[4]_i_1_n_0 ),
        .Q(in26[5]));
  FDCE \addr_reg_reg[5] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[5]_i_1_n_0 ),
        .Q(in26[6]));
  FDCE \addr_reg_reg[6] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[6]_i_1_n_0 ),
        .Q(in26[7]));
  FDCE \addr_reg_reg[7] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[7]_i_2_n_0 ),
        .Q(p_1_in));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_cnt[0]_i_1 
       (.I0(data_reg),
        .I1(byte_cnt[0]),
        .O(\byte_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \byte_cnt[1]_i_1 
       (.I0(byte_cnt[1]),
        .I1(byte_cnt[0]),
        .I2(data_reg),
        .O(\byte_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h6A00)) 
    \byte_cnt[2]_i_1 
       (.I0(byte_cnt[2]),
        .I1(byte_cnt[0]),
        .I2(byte_cnt[1]),
        .I3(data_reg),
        .O(\byte_cnt[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF8000)) 
    \byte_cnt[3]_i_1 
       (.I0(\count_reg_n_0_[1] ),
        .I1(\count_reg_n_0_[0] ),
        .I2(\count_reg_n_0_[2] ),
        .I3(data_reg),
        .I4(n_reg_0),
        .O(byte_cnt_2));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h6AAA0000)) 
    \byte_cnt[3]_i_2 
       (.I0(byte_cnt[3]),
        .I1(byte_cnt[2]),
        .I2(byte_cnt[1]),
        .I3(byte_cnt[0]),
        .I4(data_reg),
        .O(\byte_cnt[3]_i_2_n_0 ));
  FDCE \byte_cnt_reg[0] 
       (.C(clk),
        .CE(byte_cnt_2),
        .CLR(rst),
        .D(\byte_cnt[0]_i_1_n_0 ),
        .Q(byte_cnt[0]));
  FDCE \byte_cnt_reg[1] 
       (.C(clk),
        .CE(byte_cnt_2),
        .CLR(rst),
        .D(\byte_cnt[1]_i_1_n_0 ),
        .Q(byte_cnt[1]));
  FDCE \byte_cnt_reg[2] 
       (.C(clk),
        .CE(byte_cnt_2),
        .CLR(rst),
        .D(\byte_cnt[2]_i_1_n_0 ),
        .Q(byte_cnt[2]));
  FDCE \byte_cnt_reg[3] 
       (.C(clk),
        .CE(byte_cnt_2),
        .CLR(rst),
        .D(\byte_cnt[3]_i_2_n_0 ),
        .Q(byte_cnt[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    byte_flag_i_1
       (.I0(data_reg),
        .I1(\count_reg_n_0_[2] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[1] ),
        .O(byte_flag));
  FDCE #(
    .INIT(1'b0)) 
    byte_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(byte_flag),
        .Q(byte_flag_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hFF80)) 
    conf_flag_i_1
       (.I0(p_0_in[0]),
        .I1(p_0_in[1]),
        .I2(conf_flag_i_2_n_0),
        .I3(conf_flag_reg_0),
        .O(conf_flag_i_1_n_0));
  LUT5 #(
    .INIT(32'h20000000)) 
    conf_flag_i_2
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(p_0_in[2]),
        .I2(p_0_in[4]),
        .I3(p_0_in[3]),
        .I4(p_0_in[5]),
        .O(conf_flag_i_2_n_0));
  FDCE #(
    .INIT(1'b0)) 
    conf_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(conf_flag_i_1_n_0),
        .Q(conf_flag_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h0001FEFE)) 
    \count[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I2(data_reg),
        .I3(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I4(\count_reg_n_0_[0] ),
        .O(\count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h55545557AAA8AAA8)) 
    \count[1]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(data_reg),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I5(\count_reg_n_0_[1] ),
        .O(\count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h707F8080)) 
    \count[2]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count[2]_i_2_n_0 ),
        .I3(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I4(\count_reg_n_0_[2] ),
        .O(\count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \count[2]_i_2 
       (.I0(data_reg),
        .I1(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[7] ),
        .O(\count[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h0E)) 
    \count_conf[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(p_0_in[2]),
        .O(\count_conf[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0EE0)) 
    \count_conf[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .O(\count_conf[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0EE0E0E0)) 
    \count_conf[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(p_0_in[4]),
        .I3(p_0_in[3]),
        .I4(p_0_in[2]),
        .O(\count_conf[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_conf[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(count_conf));
  LUT6 #(
    .INIT(64'h0EE0E0E0E0E0E0E0)) 
    \count_conf[3]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(p_0_in[5]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[3]),
        .O(\count_conf[3]_i_2_n_0 ));
  FDCE \count_conf_reg[0] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[0]_i_1_n_0 ),
        .Q(p_0_in[2]));
  FDCE \count_conf_reg[1] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[1]_i_1_n_0 ),
        .Q(p_0_in[3]));
  FDCE \count_conf_reg[2] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[2]_i_1_n_0 ),
        .Q(p_0_in[4]));
  FDCE \count_conf_reg[3] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[3]_i_2_n_0 ),
        .Q(p_0_in[5]));
  FDCE \count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[0]_i_1_n_0 ),
        .Q(\count_reg_n_0_[0] ));
  FDCE \count_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[1]_i_1_n_0 ),
        .Q(\count_reg_n_0_[1] ));
  FDCE \count_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[2]_i_1_n_0 ),
        .Q(\count_reg_n_0_[2] ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    cs_INST_0
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(frame_done),
        .I3(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[1] ),
        .O(cs));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    data_ready_INST_0
       (.I0(data_reg),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(byte_flag_reg_n_0),
        .O(data_ready));
  FDCE \data_reg_reg[0] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(MISO),
        .Q(data1[0]));
  FDCE \data_reg_reg[1] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[0]),
        .Q(data1[1]));
  FDCE \data_reg_reg[2] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[1]),
        .Q(data1[2]));
  FDCE \data_reg_reg[3] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[2]),
        .Q(data1[3]));
  FDCE \data_reg_reg[4] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[3]),
        .Q(data1[4]));
  FDCE \data_reg_reg[5] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[4]),
        .Q(data1[5]));
  FDCE \data_reg_reg[6] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[5]),
        .Q(data1[6]));
  FDCE \data_reg_reg[7] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(data1[6]),
        .Q(data1[7]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_1
       (.I0(wait_cnt[11]),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__0
       (.I0(wait_cnt[9]),
        .I1(wait_cnt[8]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_2
       (.I0(wait_cnt[11]),
        .I1(wait_cnt[10]),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__0
       (.I0(wait_cnt[3]),
        .I1(wait_cnt[2]),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_3
       (.I0(wait_cnt[8]),
        .I1(wait_cnt[9]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_4
       (.I0(wait_cnt[7]),
        .I1(wait_cnt[6]),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5
       (.I0(wait_cnt[5]),
        .I1(wait_cnt[4]),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6
       (.I0(wait_cnt[2]),
        .I1(wait_cnt[3]),
        .O(i__carry_i_6_n_0));
  LUT6 #(
    .INIT(64'hCFAA00AACF20CF20)) 
    \init_step[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(conf_flag_reg_0),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I3(p_0_in[0]),
        .I4(p_0_in[1]),
        .I5(conf_flag_i_2_n_0),
        .O(\init_step[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCFAAAA00CFEF2000)) 
    \init_step[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(conf_flag_reg_0),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I3(p_0_in[0]),
        .I4(p_0_in[1]),
        .I5(conf_flag_i_2_n_0),
        .O(\init_step[1]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \init_step_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\init_step[0]_i_1_n_0 ),
        .Q(p_0_in[0]));
  FDCE #(
    .INIT(1'b0)) 
    \init_step_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\init_step[1]_i_1_n_0 ),
        .Q(p_0_in[1]));
  FDCE \n_reg_reg[0] 
       (.C(clk),
        .CE(n_reg_0),
        .CLR(rst),
        .D(nbytes[0]),
        .Q(n_reg[0]));
  FDCE \n_reg_reg[1] 
       (.C(clk),
        .CE(n_reg_0),
        .CLR(rst),
        .D(nbytes[1]),
        .Q(n_reg[1]));
  FDCE \n_reg_reg[2] 
       (.C(clk),
        .CE(n_reg_0),
        .CLR(rst),
        .D(nbytes[2]),
        .Q(n_reg[2]));
  FDCE \n_reg_reg[3] 
       (.C(clk),
        .CE(n_reg_0),
        .CLR(rst),
        .D(nbytes[3]),
        .Q(n_reg[3]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 wait_cnt0_carry
       (.CI(1'b0),
        .CO({wait_cnt0_carry_n_0,wait_cnt0_carry_n_1,wait_cnt0_carry_n_2,wait_cnt0_carry_n_3}),
        .CYINIT(wait_cnt[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in17[4:1]),
        .S(wait_cnt[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 wait_cnt0_carry__0
       (.CI(wait_cnt0_carry_n_0),
        .CO({wait_cnt0_carry__0_n_0,wait_cnt0_carry__0_n_1,wait_cnt0_carry__0_n_2,wait_cnt0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in17[8:5]),
        .S(wait_cnt[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 wait_cnt0_carry__1
       (.CI(wait_cnt0_carry__0_n_0),
        .CO({NLW_wait_cnt0_carry__1_CO_UNCONNECTED[3:2],wait_cnt0_carry__1_n_2,wait_cnt0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_wait_cnt0_carry__1_O_UNCONNECTED[3],in17[11:9]}),
        .S({1'b0,wait_cnt[11:9]}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \wait_cnt0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\wait_cnt0_inferred__0/i__carry_n_0 ,\wait_cnt0_inferred__0/i__carry_n_1 ,\wait_cnt0_inferred__0/i__carry_n_2 ,\wait_cnt0_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,1'b1,1'b0,i__carry_i_2__0_n_0}),
        .O(\NLW_wait_cnt0_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3_n_0,i__carry_i_4_n_0,i__carry_i_5_n_0,i__carry_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \wait_cnt0_inferred__0/i__carry__0 
       (.CI(\wait_cnt0_inferred__0/i__carry_n_0 ),
        .CO({\NLW_wait_cnt0_inferred__0/i__carry__0_CO_UNCONNECTED [3:1],\wait_cnt0_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry_i_1_n_0}),
        .O(\NLW_wait_cnt0_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,i__carry_i_2_n_0}));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wait_cnt[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(wait_cnt[0]),
        .O(\wait_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[10]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[10]),
        .O(\wait_cnt[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFEEE)) 
    \wait_cnt[11]_i_1 
       (.I0(conf_flag_i_2_n_0),
        .I1(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I3(\wait_cnt0_inferred__0/i__carry__0_n_3 ),
        .O(wait_cnt_3));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[11]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[11]),
        .O(\wait_cnt[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[1]),
        .O(\wait_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[2]),
        .O(\wait_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[3]),
        .O(\wait_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[4]),
        .O(\wait_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[5]),
        .O(\wait_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[6]),
        .O(\wait_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[7]),
        .O(\wait_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[8]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[8]),
        .O(\wait_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \wait_cnt[9]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(in17[9]),
        .O(\wait_cnt[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[0] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[0]_i_1_n_0 ),
        .Q(wait_cnt[0]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[10] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[10]_i_1_n_0 ),
        .Q(wait_cnt[10]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[11] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[11]_i_2_n_0 ),
        .Q(wait_cnt[11]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[1] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[1]_i_1_n_0 ),
        .Q(wait_cnt[1]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[2] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[2]_i_1_n_0 ),
        .Q(wait_cnt[2]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[3] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[3]_i_1_n_0 ),
        .Q(wait_cnt[3]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[4] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[4]_i_1_n_0 ),
        .Q(wait_cnt[4]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[5] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[5]_i_1_n_0 ),
        .Q(wait_cnt[5]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[6] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[6]_i_1_n_0 ),
        .Q(wait_cnt[6]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[7] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[7]_i_1_n_0 ),
        .Q(wait_cnt[7]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[8] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[8]_i_1_n_0 ),
        .Q(wait_cnt[8]));
  FDCE #(
    .INIT(1'b0)) 
    \wait_cnt_reg[9] 
       (.C(clk),
        .CE(wait_cnt_3),
        .CLR(rst),
        .D(\wait_cnt[9]_i_1_n_0 ),
        .Q(wait_cnt[9]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
