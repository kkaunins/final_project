// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:42 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_sim_netlist.v
// Design      : design_1_sample_mux_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_sample_mux_0_0,sample_mux,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "sample_mux,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module design_1_sample_mux_0_0
   (clk,
    rst,
    sel,
    s0_w0,
    s0_w1,
    s0_w2,
    s0_ts,
    s0_info,
    s1_w0,
    s1_w1,
    s1_w2,
    s1_ts,
    s1_info,
    s2_w0,
    s2_w1,
    s2_w2,
    s2_ts,
    s2_info,
    out_w0,
    out_w1,
    out_w2,
    out_ts,
    out_info,
    out_valid);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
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

  wire clk;
  wire [31:0]out_info;
  wire [31:0]out_ts;
  wire out_valid;
  wire [31:0]out_w0;
  wire [31:0]out_w1;
  wire [31:0]out_w2;
  wire rst;
  wire [31:0]s0_info;
  wire [31:0]s0_ts;
  wire [31:0]s0_w0;
  wire [31:0]s0_w1;
  wire [31:0]s0_w2;
  wire [31:0]s1_info;
  wire [31:0]s1_ts;
  wire [31:0]s1_w0;
  wire [31:0]s1_w1;
  wire [31:0]s1_w2;
  wire [31:0]s2_info;
  wire [31:0]s2_ts;
  wire [31:0]s2_w0;
  wire [31:0]s2_w1;
  wire [31:0]s2_w2;
  wire [1:0]sel;

  design_1_sample_mux_0_0_sample_mux U0
       (.clk(clk),
        .out_info(out_info),
        .out_ts(out_ts),
        .out_valid(out_valid),
        .out_w0(out_w0),
        .out_w1(out_w1),
        .out_w2(out_w2),
        .rst(rst),
        .s0_info({s0_info[31:4],s0_info[1:0]}),
        .s0_ts(s0_ts),
        .s0_w0(s0_w0),
        .s0_w1(s0_w1),
        .s0_w2(s0_w2),
        .s1_info({s1_info[31:4],s1_info[1:0]}),
        .s1_ts(s1_ts),
        .s1_w0(s1_w0),
        .s1_w1(s1_w1),
        .s1_w2(s1_w2),
        .s2_info({s2_info[31:4],s2_info[1:0]}),
        .s2_ts(s2_ts),
        .s2_w0(s2_w0),
        .s2_w1(s2_w1),
        .s2_w2(s2_w2),
        .sel(sel));
endmodule

(* ORIG_REF_NAME = "sample_mux" *) 
module design_1_sample_mux_0_0_sample_mux
   (out_w0,
    out_w1,
    out_w2,
    out_ts,
    out_info,
    out_valid,
    s0_info,
    s1_info,
    s2_info,
    clk,
    rst,
    sel,
    s1_ts,
    s2_ts,
    s0_ts,
    s1_w2,
    s2_w2,
    s0_w2,
    s1_w1,
    s2_w1,
    s0_w1,
    s1_w0,
    s2_w0,
    s0_w0);
  output [31:0]out_w0;
  output [31:0]out_w1;
  output [31:0]out_w2;
  output [31:0]out_ts;
  output [31:0]out_info;
  output out_valid;
  input [29:0]s0_info;
  input [29:0]s1_info;
  input [29:0]s2_info;
  input clk;
  input rst;
  input [1:0]sel;
  input [31:0]s1_ts;
  input [31:0]s2_ts;
  input [31:0]s0_ts;
  input [31:0]s1_w2;
  input [31:0]s2_w2;
  input [31:0]s0_w2;
  input [31:0]s1_w1;
  input [31:0]s2_w1;
  input [31:0]s0_w1;
  input [31:0]s1_w0;
  input [31:0]s2_w0;
  input [31:0]s0_w0;

  wire \FSM_sequential_rec_st[0]_i_1_n_0 ;
  wire \FSM_sequential_rec_st[1]_i_1_n_0 ;
  wire \FSM_sequential_rec_st[1]_i_2_n_0 ;
  wire armed;
  wire clk;
  wire [5:1]cnt;
  wire \cnt[0]_i_1_n_0 ;
  wire \cnt[4]_i_2_n_0 ;
  wire \cnt[5]_i_1_n_0 ;
  wire \cnt[5]_i_3_n_0 ;
  wire \cnt[5]_i_4_n_0 ;
  wire \cnt[5]_i_5_n_0 ;
  wire \cnt_reg_n_0_[0] ;
  wire \cnt_reg_n_0_[1] ;
  wire \cnt_reg_n_0_[2] ;
  wire \cnt_reg_n_0_[3] ;
  wire \cnt_reg_n_0_[4] ;
  wire \cnt_reg_n_0_[5] ;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__1_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2__1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4_n_0;
  wire last_flag;
  wire last_flag_i_1_n_0;
  wire last_flag_i_3_n_0;
  wire last_flag_i_4_n_0;
  wire last_flag_i_5_n_0;
  wire last_flag_i_6_n_0;
  wire last_flag_i_7_n_0;
  wire last_flag_i_8_n_0;
  wire [31:0]out_info;
  wire \out_info[0]_i_1_n_0 ;
  wire \out_info[10]_i_1_n_0 ;
  wire \out_info[11]_i_1_n_0 ;
  wire \out_info[12]_i_1_n_0 ;
  wire \out_info[13]_i_1_n_0 ;
  wire \out_info[14]_i_1_n_0 ;
  wire \out_info[15]_i_1_n_0 ;
  wire \out_info[16]_i_1_n_0 ;
  wire \out_info[17]_i_1_n_0 ;
  wire \out_info[18]_i_1_n_0 ;
  wire \out_info[19]_i_1_n_0 ;
  wire \out_info[1]_i_1_n_0 ;
  wire \out_info[20]_i_1_n_0 ;
  wire \out_info[21]_i_1_n_0 ;
  wire \out_info[22]_i_1_n_0 ;
  wire \out_info[23]_i_1_n_0 ;
  wire \out_info[24]_i_1_n_0 ;
  wire \out_info[25]_i_1_n_0 ;
  wire \out_info[26]_i_1_n_0 ;
  wire \out_info[27]_i_1_n_0 ;
  wire \out_info[28]_i_1_n_0 ;
  wire \out_info[29]_i_1_n_0 ;
  wire \out_info[2]_i_1_n_0 ;
  wire \out_info[30]_i_1_n_0 ;
  wire \out_info[31]_i_1_n_0 ;
  wire \out_info[3]_i_1_n_0 ;
  wire \out_info[4]_i_1_n_0 ;
  wire \out_info[5]_i_1_n_0 ;
  wire \out_info[6]_i_1_n_0 ;
  wire \out_info[7]_i_1_n_0 ;
  wire \out_info[8]_i_1_n_0 ;
  wire \out_info[9]_i_1_n_0 ;
  wire [31:0]out_ts;
  wire \out_ts[0]_i_1_n_0 ;
  wire \out_ts[10]_i_1_n_0 ;
  wire \out_ts[11]_i_1_n_0 ;
  wire \out_ts[12]_i_1_n_0 ;
  wire \out_ts[13]_i_1_n_0 ;
  wire \out_ts[14]_i_1_n_0 ;
  wire \out_ts[15]_i_1_n_0 ;
  wire \out_ts[16]_i_1_n_0 ;
  wire \out_ts[17]_i_1_n_0 ;
  wire \out_ts[18]_i_1_n_0 ;
  wire \out_ts[19]_i_1_n_0 ;
  wire \out_ts[1]_i_1_n_0 ;
  wire \out_ts[20]_i_1_n_0 ;
  wire \out_ts[21]_i_1_n_0 ;
  wire \out_ts[22]_i_1_n_0 ;
  wire \out_ts[23]_i_1_n_0 ;
  wire \out_ts[24]_i_1_n_0 ;
  wire \out_ts[25]_i_1_n_0 ;
  wire \out_ts[26]_i_1_n_0 ;
  wire \out_ts[27]_i_1_n_0 ;
  wire \out_ts[28]_i_1_n_0 ;
  wire \out_ts[29]_i_1_n_0 ;
  wire \out_ts[2]_i_1_n_0 ;
  wire \out_ts[30]_i_1_n_0 ;
  wire \out_ts[31]_i_1_n_0 ;
  wire \out_ts[3]_i_1_n_0 ;
  wire \out_ts[4]_i_1_n_0 ;
  wire \out_ts[5]_i_1_n_0 ;
  wire \out_ts[6]_i_1_n_0 ;
  wire \out_ts[7]_i_1_n_0 ;
  wire \out_ts[8]_i_1_n_0 ;
  wire \out_ts[9]_i_1_n_0 ;
  wire out_valid;
  wire out_valid0;
  wire out_valid1__0;
  wire \out_valid1_inferred__0/i__carry__0_n_2 ;
  wire \out_valid1_inferred__0/i__carry__0_n_3 ;
  wire \out_valid1_inferred__0/i__carry_n_0 ;
  wire \out_valid1_inferred__0/i__carry_n_1 ;
  wire \out_valid1_inferred__0/i__carry_n_2 ;
  wire \out_valid1_inferred__0/i__carry_n_3 ;
  wire out_valid2;
  wire \out_valid2_inferred__1/i__carry__0_n_3 ;
  wire \out_valid2_inferred__1/i__carry_n_0 ;
  wire \out_valid2_inferred__1/i__carry_n_1 ;
  wire \out_valid2_inferred__1/i__carry_n_2 ;
  wire \out_valid2_inferred__1/i__carry_n_3 ;
  wire [31:0]out_w0;
  wire \out_w0[0]_i_1_n_0 ;
  wire \out_w0[10]_i_1_n_0 ;
  wire \out_w0[11]_i_1_n_0 ;
  wire \out_w0[12]_i_1_n_0 ;
  wire \out_w0[13]_i_1_n_0 ;
  wire \out_w0[14]_i_1_n_0 ;
  wire \out_w0[15]_i_1_n_0 ;
  wire \out_w0[16]_i_1_n_0 ;
  wire \out_w0[17]_i_1_n_0 ;
  wire \out_w0[18]_i_1_n_0 ;
  wire \out_w0[19]_i_1_n_0 ;
  wire \out_w0[1]_i_1_n_0 ;
  wire \out_w0[20]_i_1_n_0 ;
  wire \out_w0[21]_i_1_n_0 ;
  wire \out_w0[22]_i_1_n_0 ;
  wire \out_w0[23]_i_1_n_0 ;
  wire \out_w0[24]_i_1_n_0 ;
  wire \out_w0[25]_i_1_n_0 ;
  wire \out_w0[26]_i_1_n_0 ;
  wire \out_w0[27]_i_1_n_0 ;
  wire \out_w0[28]_i_1_n_0 ;
  wire \out_w0[29]_i_1_n_0 ;
  wire \out_w0[2]_i_1_n_0 ;
  wire \out_w0[30]_i_1_n_0 ;
  wire \out_w0[31]_i_10_n_0 ;
  wire \out_w0[31]_i_1_n_0 ;
  wire \out_w0[31]_i_2_n_0 ;
  wire \out_w0[31]_i_3_n_0 ;
  wire \out_w0[31]_i_5_n_0 ;
  wire \out_w0[31]_i_7_n_0 ;
  wire \out_w0[31]_i_8_n_0 ;
  wire \out_w0[31]_i_9_n_0 ;
  wire \out_w0[3]_i_1_n_0 ;
  wire \out_w0[4]_i_1_n_0 ;
  wire \out_w0[5]_i_1_n_0 ;
  wire \out_w0[6]_i_1_n_0 ;
  wire \out_w0[7]_i_1_n_0 ;
  wire \out_w0[8]_i_1_n_0 ;
  wire \out_w0[9]_i_1_n_0 ;
  wire [31:0]out_w1;
  wire [31:0]out_w10_in;
  wire [31:0]out_w2;
  wire \out_w2[0]_i_1_n_0 ;
  wire \out_w2[10]_i_1_n_0 ;
  wire \out_w2[11]_i_1_n_0 ;
  wire \out_w2[12]_i_1_n_0 ;
  wire \out_w2[13]_i_1_n_0 ;
  wire \out_w2[14]_i_1_n_0 ;
  wire \out_w2[15]_i_1_n_0 ;
  wire \out_w2[16]_i_1_n_0 ;
  wire \out_w2[17]_i_1_n_0 ;
  wire \out_w2[18]_i_1_n_0 ;
  wire \out_w2[19]_i_1_n_0 ;
  wire \out_w2[1]_i_1_n_0 ;
  wire \out_w2[20]_i_1_n_0 ;
  wire \out_w2[21]_i_1_n_0 ;
  wire \out_w2[22]_i_1_n_0 ;
  wire \out_w2[23]_i_1_n_0 ;
  wire \out_w2[24]_i_1_n_0 ;
  wire \out_w2[25]_i_1_n_0 ;
  wire \out_w2[26]_i_1_n_0 ;
  wire \out_w2[27]_i_1_n_0 ;
  wire \out_w2[28]_i_1_n_0 ;
  wire \out_w2[29]_i_1_n_0 ;
  wire \out_w2[2]_i_1_n_0 ;
  wire \out_w2[30]_i_1_n_0 ;
  wire \out_w2[31]_i_1_n_0 ;
  wire \out_w2[3]_i_1_n_0 ;
  wire \out_w2[4]_i_1_n_0 ;
  wire \out_w2[5]_i_1_n_0 ;
  wire \out_w2[6]_i_1_n_0 ;
  wire \out_w2[7]_i_1_n_0 ;
  wire \out_w2[8]_i_1_n_0 ;
  wire \out_w2[9]_i_1_n_0 ;
  wire p_1_in;
  wire [1:0]rec_st;
  wire rst;
  wire [29:0]s0_info;
  wire [31:0]s0_ts;
  wire [31:0]s0_w0;
  wire [31:0]s0_w1;
  wire [31:0]s0_w2;
  wire [29:0]s1_info;
  wire [31:0]s1_ts;
  wire [31:0]s1_w0;
  wire [31:0]s1_w1;
  wire [31:0]s1_w2;
  wire [29:0]s2_info;
  wire [31:0]s2_ts;
  wire [31:0]s2_w0;
  wire [31:0]s2_w1;
  wire [31:0]s2_w2;
  wire [1:0]sel;
  wire [1:0]sel_act;
  wire \sel_act[0]_i_1_n_0 ;
  wire \sel_act[1]_i_1_n_0 ;
  wire \sel_act[1]_i_2_n_0 ;
  wire [0:0]sel_act_0;
  (* async_reg = "true" *) wire [1:0]sync1;
  (* async_reg = "true" *) wire [1:0]sync2;
  wire [1:0]sync_prev;
  wire toggle;
  wire toggle_i_1_n_0;
  wire [3:0]\NLW_out_valid1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:2]\NLW_out_valid1_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_out_valid1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_out_valid2_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:2]\NLW_out_valid2_inferred__1/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_out_valid2_inferred__1/i__carry__0_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h0000FFFFC44C0000)) 
    \FSM_sequential_rec_st[0]_i_1 
       (.I0(rec_st[1]),
        .I1(\out_w0[31]_i_5_n_0 ),
        .I2(s0_info[0]),
        .I3(last_flag),
        .I4(\FSM_sequential_rec_st[1]_i_2_n_0 ),
        .I5(rec_st[0]),
        .O(\FSM_sequential_rec_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0090FFFF90000000)) 
    \FSM_sequential_rec_st[1]_i_1 
       (.I0(last_flag),
        .I1(s0_info[0]),
        .I2(\out_w0[31]_i_5_n_0 ),
        .I3(rec_st[0]),
        .I4(\FSM_sequential_rec_st[1]_i_2_n_0 ),
        .I5(rec_st[1]),
        .O(\FSM_sequential_rec_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F0F0FFF6F0F0)) 
    \FSM_sequential_rec_st[1]_i_2 
       (.I0(s0_info[0]),
        .I1(last_flag),
        .I2(sel_act_0),
        .I3(\out_w0[31]_i_3_n_0 ),
        .I4(armed),
        .I5(\out_w0[31]_i_7_n_0 ),
        .O(\FSM_sequential_rec_st[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4004000000004004)) 
    \FSM_sequential_rec_st[1]_i_3 
       (.I0(last_flag_i_3_n_0),
        .I1(armed),
        .I2(sync_prev[1]),
        .I3(sync2[1]),
        .I4(sync_prev[0]),
        .I5(sync2[0]),
        .O(sel_act_0));
  (* FSM_ENCODED_STATES = "iSTATE:01,iSTATE0:10,iSTATE1:11,iSTATE2:00" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_rec_st_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_sequential_rec_st[0]_i_1_n_0 ),
        .Q(rec_st[0]));
  (* FSM_ENCODED_STATES = "iSTATE:01,iSTATE0:10,iSTATE1:11,iSTATE2:00" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_rec_st_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_sequential_rec_st[1]_i_1_n_0 ),
        .Q(rec_st[1]));
  FDCE #(
    .INIT(1'b0)) 
    armed_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(1'b1),
        .Q(armed));
  LUT2 #(
    .INIT(4'h2)) 
    \cnt[0]_i_1 
       (.I0(rec_st[1]),
        .I1(\cnt_reg_n_0_[0] ),
        .O(\cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \cnt[1]_i_1 
       (.I0(\cnt[4]_i_2_n_0 ),
        .I1(\cnt_reg_n_0_[1] ),
        .I2(\cnt_reg_n_0_[0] ),
        .O(cnt[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \cnt[2]_i_1 
       (.I0(\cnt[4]_i_2_n_0 ),
        .I1(\cnt_reg_n_0_[2] ),
        .I2(\cnt_reg_n_0_[0] ),
        .I3(\cnt_reg_n_0_[1] ),
        .O(cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \cnt[3]_i_1 
       (.I0(\cnt[4]_i_2_n_0 ),
        .I1(\cnt_reg_n_0_[3] ),
        .I2(\cnt_reg_n_0_[1] ),
        .I3(\cnt_reg_n_0_[0] ),
        .I4(\cnt_reg_n_0_[2] ),
        .O(cnt[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \cnt[4]_i_1 
       (.I0(\cnt[4]_i_2_n_0 ),
        .I1(\cnt_reg_n_0_[4] ),
        .I2(\cnt_reg_n_0_[2] ),
        .I3(\cnt_reg_n_0_[0] ),
        .I4(\cnt_reg_n_0_[1] ),
        .I5(\cnt_reg_n_0_[3] ),
        .O(cnt[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hEF00)) 
    \cnt[4]_i_2 
       (.I0(\cnt[5]_i_5_n_0 ),
        .I1(\cnt_reg_n_0_[4] ),
        .I2(\cnt_reg_n_0_[5] ),
        .I3(rec_st[1]),
        .O(\cnt[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA888888888888888)) 
    \cnt[5]_i_1 
       (.I0(\cnt[5]_i_3_n_0 ),
        .I1(rec_st[1]),
        .I2(\out_valid1_inferred__0/i__carry__0_n_2 ),
        .I3(out_valid2),
        .I4(rec_st[0]),
        .I5(\cnt[5]_i_4_n_0 ),
        .O(\cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8820)) 
    \cnt[5]_i_2 
       (.I0(rec_st[1]),
        .I1(\cnt_reg_n_0_[5] ),
        .I2(\cnt_reg_n_0_[4] ),
        .I3(\cnt[5]_i_5_n_0 ),
        .O(cnt[5]));
  LUT6 #(
    .INIT(64'h9000000000000000)) 
    \cnt[5]_i_3 
       (.I0(last_flag),
        .I1(s0_info[0]),
        .I2(\out_w0[31]_i_5_n_0 ),
        .I3(sel_act[0]),
        .I4(sel_act[1]),
        .I5(armed),
        .O(\cnt[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h81)) 
    \cnt[5]_i_4 
       (.I0(s1_info[0]),
        .I1(last_flag),
        .I2(s2_info[0]),
        .O(\cnt[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \cnt[5]_i_5 
       (.I0(\cnt_reg_n_0_[2] ),
        .I1(\cnt_reg_n_0_[0] ),
        .I2(\cnt_reg_n_0_[1] ),
        .I3(\cnt_reg_n_0_[3] ),
        .O(\cnt[5]_i_5_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(\cnt[0]_i_1_n_0 ),
        .Q(\cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(cnt[1]),
        .Q(\cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(cnt[2]),
        .Q(\cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(cnt[3]),
        .Q(\cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(cnt[4]),
        .Q(\cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(clk),
        .CE(\cnt[5]_i_1_n_0 ),
        .CLR(rst),
        .D(cnt[5]),
        .Q(\cnt_reg_n_0_[5] ));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1
       (.I0(s0_info[29]),
        .I1(s1_info[29]),
        .O(i__carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry__0_i_2
       (.I0(s0_info[28]),
        .I1(s1_info[28]),
        .I2(s0_info[27]),
        .I3(s1_info[27]),
        .I4(s1_info[26]),
        .I5(s0_info[26]),
        .O(i__carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_1
       (.I0(s0_info[25]),
        .I1(s1_info[25]),
        .I2(s0_info[24]),
        .I3(s1_info[24]),
        .I4(s1_info[23]),
        .I5(s0_info[23]),
        .O(i__carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_1__0
       (.I0(s0_info[25]),
        .I1(s2_info[25]),
        .I2(s0_info[24]),
        .I3(s2_info[24]),
        .I4(s2_info[23]),
        .I5(s0_info[23]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1__1
       (.I0(s0_info[29]),
        .I1(s2_info[29]),
        .O(i__carry_i_1__1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_2
       (.I0(s0_info[22]),
        .I1(s1_info[22]),
        .I2(s0_info[21]),
        .I3(s1_info[21]),
        .I4(s1_info[20]),
        .I5(s0_info[20]),
        .O(i__carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_2__0
       (.I0(s0_info[22]),
        .I1(s2_info[22]),
        .I2(s0_info[21]),
        .I3(s2_info[21]),
        .I4(s2_info[20]),
        .I5(s0_info[20]),
        .O(i__carry_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_2__1
       (.I0(s0_info[28]),
        .I1(s2_info[28]),
        .I2(s0_info[27]),
        .I3(s2_info[27]),
        .I4(s2_info[26]),
        .I5(s0_info[26]),
        .O(i__carry_i_2__1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_3
       (.I0(s0_info[19]),
        .I1(s1_info[19]),
        .I2(s0_info[18]),
        .I3(s1_info[18]),
        .I4(s1_info[17]),
        .I5(s0_info[17]),
        .O(i__carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_3__0
       (.I0(s0_info[19]),
        .I1(s2_info[19]),
        .I2(s0_info[18]),
        .I3(s2_info[18]),
        .I4(s2_info[17]),
        .I5(s0_info[17]),
        .O(i__carry_i_3__0_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_4
       (.I0(s0_info[16]),
        .I1(s1_info[16]),
        .I2(s0_info[15]),
        .I3(s1_info[15]),
        .I4(s1_info[14]),
        .I5(s0_info[14]),
        .O(i__carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    i__carry_i_4__0
       (.I0(s0_info[16]),
        .I1(s2_info[16]),
        .I2(s0_info[15]),
        .I3(s2_info[15]),
        .I4(s2_info[14]),
        .I5(s0_info[14]),
        .O(i__carry_i_4__0_n_0));
  LUT5 #(
    .INIT(32'hAAEFAA20)) 
    last_flag_i_1
       (.I0(p_1_in),
        .I1(last_flag_i_3_n_0),
        .I2(\sel_act[1]_i_2_n_0 ),
        .I3(last_flag_i_4_n_0),
        .I4(last_flag),
        .O(last_flag_i_1_n_0));
  LUT6 #(
    .INIT(64'hFAEAEAFAEAEAEAEA)) 
    last_flag_i_2
       (.I0(last_flag_i_5_n_0),
        .I1(last_flag_i_6_n_0),
        .I2(\out_w0[31]_i_5_n_0 ),
        .I3(sel_act[0]),
        .I4(sel_act[1]),
        .I5(s0_info[0]),
        .O(p_1_in));
  LUT4 #(
    .INIT(16'h9009)) 
    last_flag_i_3
       (.I0(sync2[0]),
        .I1(sel_act[0]),
        .I2(sync2[1]),
        .I3(sel_act[1]),
        .O(last_flag_i_3_n_0));
  LUT6 #(
    .INIT(64'hD5D5D5D5D5DFD5D5)) 
    last_flag_i_4
       (.I0(armed),
        .I1(out_valid0),
        .I2(\out_w0[31]_i_7_n_0 ),
        .I3(rec_st[1]),
        .I4(out_valid1__0),
        .I5(rec_st[0]),
        .O(last_flag_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAEEFAEE)) 
    last_flag_i_5
       (.I0(last_flag_i_7_n_0),
        .I1(s0_info[0]),
        .I2(last_flag_i_8_n_0),
        .I3(armed),
        .I4(last_flag_i_3_n_0),
        .O(last_flag_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h38080000)) 
    last_flag_i_6
       (.I0(s2_info[0]),
        .I1(sel_act[1]),
        .I2(sel_act[0]),
        .I3(s1_info[0]),
        .I4(armed),
        .O(last_flag_i_6_n_0));
  LUT6 #(
    .INIT(64'h4000000000000004)) 
    last_flag_i_7
       (.I0(last_flag_i_3_n_0),
        .I1(s0_info[0]),
        .I2(sync_prev[1]),
        .I3(sync2[1]),
        .I4(sync_prev[0]),
        .I5(sync2[0]),
        .O(last_flag_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000220000C00000)) 
    last_flag_i_8
       (.I0(s1_info[0]),
        .I1(sync2[1]),
        .I2(s2_info[0]),
        .I3(sync2[0]),
        .I4(sync_prev[1]),
        .I5(sync_prev[0]),
        .O(last_flag_i_8_n_0));
  FDCE #(
    .INIT(1'b0)) 
    last_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(last_flag_i_1_n_0),
        .Q(last_flag));
  LUT1 #(
    .INIT(2'h1)) 
    \out_info[0]_i_1 
       (.I0(toggle),
        .O(\out_info[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[10]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[8]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[8]),
        .I4(s0_info[8]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[11]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[9]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[9]),
        .I4(s0_info[9]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[12]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[10]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[10]),
        .I4(s0_info[10]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[13]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[11]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[11]),
        .I4(s0_info[11]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[14]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[12]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[12]),
        .I4(s0_info[12]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[15]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[13]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[13]),
        .I4(s0_info[13]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[16]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[14]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[14]),
        .I4(s0_info[14]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[17]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[15]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[15]),
        .I4(s0_info[15]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[18]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[16]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[16]),
        .I4(s0_info[16]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[19]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[17]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[17]),
        .I4(s0_info[17]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[1]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[1]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[1]),
        .I4(s0_info[1]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[20]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[18]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[18]),
        .I4(s0_info[18]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[21]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[19]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[19]),
        .I4(s0_info[19]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[22]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[20]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[20]),
        .I4(s0_info[20]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[23]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[21]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[21]),
        .I4(s0_info[21]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[24]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[22]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[22]),
        .I4(s0_info[22]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[25]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[23]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[23]),
        .I4(s0_info[23]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[26]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[24]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[24]),
        .I4(s0_info[24]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[27]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[25]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[25]),
        .I4(s0_info[25]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[28]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[26]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[26]),
        .I4(s0_info[26]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[29]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[27]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[27]),
        .I4(s0_info[27]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[29]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h70)) 
    \out_info[2]_i_1 
       (.I0(rec_st[0]),
        .I1(sel_act[1]),
        .I2(sel_act[0]),
        .O(\out_info[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[30]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[28]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[28]),
        .I4(s0_info[28]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[31]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[29]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[29]),
        .I4(s0_info[29]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hD500)) 
    \out_info[3]_i_1 
       (.I0(sel_act[0]),
        .I1(rec_st[0]),
        .I2(rec_st[1]),
        .I3(sel_act[1]),
        .O(\out_info[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[4]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[2]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[2]),
        .I4(s0_info[2]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[5]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[3]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[3]),
        .I4(s0_info[3]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[6]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[4]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[4]),
        .I4(s0_info[4]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[7]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[5]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[5]),
        .I4(s0_info[5]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[8]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[6]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[6]),
        .I4(s0_info[6]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_info[9]_i_1 
       (.I0(\out_info[3]_i_1_n_0 ),
        .I1(s2_info[7]),
        .I2(\out_w0[31]_i_8_n_0 ),
        .I3(s1_info[7]),
        .I4(s0_info[7]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_info[9]_i_1_n_0 ));
  FDCE \out_info_reg[0] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[0]_i_1_n_0 ),
        .Q(out_info[0]));
  FDCE \out_info_reg[10] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[10]_i_1_n_0 ),
        .Q(out_info[10]));
  FDCE \out_info_reg[11] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[11]_i_1_n_0 ),
        .Q(out_info[11]));
  FDCE \out_info_reg[12] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[12]_i_1_n_0 ),
        .Q(out_info[12]));
  FDCE \out_info_reg[13] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[13]_i_1_n_0 ),
        .Q(out_info[13]));
  FDCE \out_info_reg[14] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[14]_i_1_n_0 ),
        .Q(out_info[14]));
  FDCE \out_info_reg[15] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[15]_i_1_n_0 ),
        .Q(out_info[15]));
  FDCE \out_info_reg[16] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[16]_i_1_n_0 ),
        .Q(out_info[16]));
  FDCE \out_info_reg[17] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[17]_i_1_n_0 ),
        .Q(out_info[17]));
  FDCE \out_info_reg[18] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[18]_i_1_n_0 ),
        .Q(out_info[18]));
  FDCE \out_info_reg[19] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[19]_i_1_n_0 ),
        .Q(out_info[19]));
  FDCE \out_info_reg[1] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[1]_i_1_n_0 ),
        .Q(out_info[1]));
  FDCE \out_info_reg[20] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[20]_i_1_n_0 ),
        .Q(out_info[20]));
  FDCE \out_info_reg[21] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[21]_i_1_n_0 ),
        .Q(out_info[21]));
  FDCE \out_info_reg[22] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[22]_i_1_n_0 ),
        .Q(out_info[22]));
  FDCE \out_info_reg[23] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[23]_i_1_n_0 ),
        .Q(out_info[23]));
  FDCE \out_info_reg[24] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[24]_i_1_n_0 ),
        .Q(out_info[24]));
  FDCE \out_info_reg[25] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[25]_i_1_n_0 ),
        .Q(out_info[25]));
  FDCE \out_info_reg[26] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[26]_i_1_n_0 ),
        .Q(out_info[26]));
  FDCE \out_info_reg[27] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[27]_i_1_n_0 ),
        .Q(out_info[27]));
  FDCE \out_info_reg[28] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[28]_i_1_n_0 ),
        .Q(out_info[28]));
  FDCE \out_info_reg[29] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[29]_i_1_n_0 ),
        .Q(out_info[29]));
  FDCE \out_info_reg[2] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[2]_i_1_n_0 ),
        .Q(out_info[2]));
  FDCE \out_info_reg[30] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[30]_i_1_n_0 ),
        .Q(out_info[30]));
  FDCE \out_info_reg[31] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[31]_i_1_n_0 ),
        .Q(out_info[31]));
  FDCE \out_info_reg[3] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[3]_i_1_n_0 ),
        .Q(out_info[3]));
  FDCE \out_info_reg[4] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[4]_i_1_n_0 ),
        .Q(out_info[4]));
  FDCE \out_info_reg[5] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[5]_i_1_n_0 ),
        .Q(out_info[5]));
  FDCE \out_info_reg[6] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[6]_i_1_n_0 ),
        .Q(out_info[6]));
  FDCE \out_info_reg[7] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[7]_i_1_n_0 ),
        .Q(out_info[7]));
  FDCE \out_info_reg[8] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[8]_i_1_n_0 ),
        .Q(out_info[8]));
  FDCE \out_info_reg[9] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_info[9]_i_1_n_0 ),
        .Q(out_info[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[0]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[0]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[0]),
        .I4(s0_ts[0]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[10]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[10]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[10]),
        .I4(s0_ts[10]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[11]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[11]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[11]),
        .I4(s0_ts[11]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[12]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[12]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[12]),
        .I4(s0_ts[12]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[13]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[13]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[13]),
        .I4(s0_ts[13]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[14]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[14]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[14]),
        .I4(s0_ts[14]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[15]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[15]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[15]),
        .I4(s0_ts[15]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[16]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[16]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[16]),
        .I4(s0_ts[16]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[17]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[17]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[17]),
        .I4(s0_ts[17]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[18]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[18]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[18]),
        .I4(s0_ts[18]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[19]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[19]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[19]),
        .I4(s0_ts[19]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[1]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[1]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[1]),
        .I4(s0_ts[1]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[20]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[20]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[20]),
        .I4(s0_ts[20]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[21]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[21]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[21]),
        .I4(s0_ts[21]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[22]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[22]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[22]),
        .I4(s0_ts[22]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[23]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[23]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[23]),
        .I4(s0_ts[23]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[24]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[24]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[24]),
        .I4(s0_ts[24]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[25]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[25]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[25]),
        .I4(s0_ts[25]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[26]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[26]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[26]),
        .I4(s0_ts[26]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[27]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[27]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[27]),
        .I4(s0_ts[27]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[28]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[28]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[28]),
        .I4(s0_ts[28]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[29]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[29]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[29]),
        .I4(s0_ts[29]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[2]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[2]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[2]),
        .I4(s0_ts[2]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[30]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[30]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[30]),
        .I4(s0_ts[30]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[31]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[31]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[31]),
        .I4(s0_ts[31]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[3]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[3]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[3]),
        .I4(s0_ts[3]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[4]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[4]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[4]),
        .I4(s0_ts[4]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[5]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[5]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[5]),
        .I4(s0_ts[5]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[6]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[6]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[6]),
        .I4(s0_ts[6]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[7]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[7]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[7]),
        .I4(s0_ts[7]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[8]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[8]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[8]),
        .I4(s0_ts[8]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_ts[9]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_ts[9]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_ts[9]),
        .I4(s0_ts[9]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_ts[9]_i_1_n_0 ));
  FDCE \out_ts_reg[0] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[0]_i_1_n_0 ),
        .Q(out_ts[0]));
  FDCE \out_ts_reg[10] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[10]_i_1_n_0 ),
        .Q(out_ts[10]));
  FDCE \out_ts_reg[11] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[11]_i_1_n_0 ),
        .Q(out_ts[11]));
  FDCE \out_ts_reg[12] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[12]_i_1_n_0 ),
        .Q(out_ts[12]));
  FDCE \out_ts_reg[13] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[13]_i_1_n_0 ),
        .Q(out_ts[13]));
  FDCE \out_ts_reg[14] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[14]_i_1_n_0 ),
        .Q(out_ts[14]));
  FDCE \out_ts_reg[15] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[15]_i_1_n_0 ),
        .Q(out_ts[15]));
  FDCE \out_ts_reg[16] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[16]_i_1_n_0 ),
        .Q(out_ts[16]));
  FDCE \out_ts_reg[17] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[17]_i_1_n_0 ),
        .Q(out_ts[17]));
  FDCE \out_ts_reg[18] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[18]_i_1_n_0 ),
        .Q(out_ts[18]));
  FDCE \out_ts_reg[19] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[19]_i_1_n_0 ),
        .Q(out_ts[19]));
  FDCE \out_ts_reg[1] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[1]_i_1_n_0 ),
        .Q(out_ts[1]));
  FDCE \out_ts_reg[20] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[20]_i_1_n_0 ),
        .Q(out_ts[20]));
  FDCE \out_ts_reg[21] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[21]_i_1_n_0 ),
        .Q(out_ts[21]));
  FDCE \out_ts_reg[22] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[22]_i_1_n_0 ),
        .Q(out_ts[22]));
  FDCE \out_ts_reg[23] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[23]_i_1_n_0 ),
        .Q(out_ts[23]));
  FDCE \out_ts_reg[24] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[24]_i_1_n_0 ),
        .Q(out_ts[24]));
  FDCE \out_ts_reg[25] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[25]_i_1_n_0 ),
        .Q(out_ts[25]));
  FDCE \out_ts_reg[26] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[26]_i_1_n_0 ),
        .Q(out_ts[26]));
  FDCE \out_ts_reg[27] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[27]_i_1_n_0 ),
        .Q(out_ts[27]));
  FDCE \out_ts_reg[28] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[28]_i_1_n_0 ),
        .Q(out_ts[28]));
  FDCE \out_ts_reg[29] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[29]_i_1_n_0 ),
        .Q(out_ts[29]));
  FDCE \out_ts_reg[2] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[2]_i_1_n_0 ),
        .Q(out_ts[2]));
  FDCE \out_ts_reg[30] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[30]_i_1_n_0 ),
        .Q(out_ts[30]));
  FDCE \out_ts_reg[31] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[31]_i_1_n_0 ),
        .Q(out_ts[31]));
  FDCE \out_ts_reg[3] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[3]_i_1_n_0 ),
        .Q(out_ts[3]));
  FDCE \out_ts_reg[4] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[4]_i_1_n_0 ),
        .Q(out_ts[4]));
  FDCE \out_ts_reg[5] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[5]_i_1_n_0 ),
        .Q(out_ts[5]));
  FDCE \out_ts_reg[6] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[6]_i_1_n_0 ),
        .Q(out_ts[6]));
  FDCE \out_ts_reg[7] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[7]_i_1_n_0 ),
        .Q(out_ts[7]));
  FDCE \out_ts_reg[8] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[8]_i_1_n_0 ),
        .Q(out_ts[8]));
  FDCE \out_ts_reg[9] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_ts[9]_i_1_n_0 ),
        .Q(out_ts[9]));
  CARRY4 \out_valid1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\out_valid1_inferred__0/i__carry_n_0 ,\out_valid1_inferred__0/i__carry_n_1 ,\out_valid1_inferred__0/i__carry_n_2 ,\out_valid1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_out_valid1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4__0_n_0}));
  CARRY4 \out_valid1_inferred__0/i__carry__0 
       (.CI(\out_valid1_inferred__0/i__carry_n_0 ),
        .CO({\NLW_out_valid1_inferred__0/i__carry__0_CO_UNCONNECTED [3:2],\out_valid1_inferred__0/i__carry__0_n_2 ,\out_valid1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_out_valid1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,i__carry_i_1__1_n_0,i__carry_i_2__1_n_0}));
  CARRY4 \out_valid2_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\out_valid2_inferred__1/i__carry_n_0 ,\out_valid2_inferred__1/i__carry_n_1 ,\out_valid2_inferred__1/i__carry_n_2 ,\out_valid2_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_out_valid2_inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}));
  CARRY4 \out_valid2_inferred__1/i__carry__0 
       (.CI(\out_valid2_inferred__1/i__carry_n_0 ),
        .CO({\NLW_out_valid2_inferred__1/i__carry__0_CO_UNCONNECTED [3:2],out_valid2,\out_valid2_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_out_valid2_inferred__1/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,i__carry__0_i_1_n_0,i__carry__0_i_2_n_0}));
  FDCE out_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\out_w0[31]_i_1_n_0 ),
        .Q(out_valid));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[0]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[0]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[0]),
        .I4(s0_w0[0]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[10]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[10]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[10]),
        .I4(s0_w0[10]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[11]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[11]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[11]),
        .I4(s0_w0[11]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[12]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[12]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[12]),
        .I4(s0_w0[12]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[13]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[13]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[13]),
        .I4(s0_w0[13]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[14]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[14]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[14]),
        .I4(s0_w0[14]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[15]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[15]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[15]),
        .I4(s0_w0[15]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[16]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[16]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[16]),
        .I4(s0_w0[16]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[17]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[17]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[17]),
        .I4(s0_w0[17]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[18]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[18]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[18]),
        .I4(s0_w0[18]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[19]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[19]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[19]),
        .I4(s0_w0[19]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[1]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[1]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[1]),
        .I4(s0_w0[1]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[20]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[20]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[20]),
        .I4(s0_w0[20]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[21]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[21]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[21]),
        .I4(s0_w0[21]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[22]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[22]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[22]),
        .I4(s0_w0[22]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[23]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[23]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[23]),
        .I4(s0_w0[23]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[24]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[24]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[24]),
        .I4(s0_w0[24]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[25]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[25]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[25]),
        .I4(s0_w0[25]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[26]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[26]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[26]),
        .I4(s0_w0[26]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[27]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[27]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[27]),
        .I4(s0_w0[27]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[28]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[28]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[28]),
        .I4(s0_w0[28]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[29]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[29]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[29]),
        .I4(s0_w0[29]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[2]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[2]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[2]),
        .I4(s0_w0[2]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[30]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[30]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[30]),
        .I4(s0_w0[30]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF000000020002000)) 
    \out_w0[31]_i_1 
       (.I0(\out_w0[31]_i_3_n_0 ),
        .I1(out_valid1__0),
        .I2(\out_w0[31]_i_5_n_0 ),
        .I3(armed),
        .I4(out_valid0),
        .I5(\out_w0[31]_i_7_n_0 ),
        .O(\out_w0[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hDFFFFFFFFFFFFFFF)) 
    \out_w0[31]_i_10 
       (.I0(\cnt_reg_n_0_[5] ),
        .I1(\cnt_reg_n_0_[4] ),
        .I2(\cnt_reg_n_0_[3] ),
        .I3(\cnt_reg_n_0_[1] ),
        .I4(\cnt_reg_n_0_[0] ),
        .I5(\cnt_reg_n_0_[2] ),
        .O(\out_w0[31]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[31]_i_2 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[31]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[31]),
        .I4(s0_w0[31]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    \out_w0[31]_i_3 
       (.I0(\cnt[5]_i_4_n_0 ),
        .I1(\out_valid1_inferred__0/i__carry__0_n_2 ),
        .I2(rec_st[0]),
        .I3(out_valid2),
        .I4(\out_w0[31]_i_10_n_0 ),
        .I5(rec_st[1]),
        .O(\out_w0[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_w0[31]_i_4 
       (.I0(last_flag),
        .I1(s0_info[0]),
        .O(out_valid1__0));
  LUT6 #(
    .INIT(64'hE676FFFFFFFF6E67)) 
    \out_w0[31]_i_5 
       (.I0(sync_prev[1]),
        .I1(sync2[1]),
        .I2(sel_act[0]),
        .I3(sel_act[1]),
        .I4(sync2[0]),
        .I5(sync_prev[0]),
        .O(\out_w0[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h55655A65A56AAA6A)) 
    \out_w0[31]_i_6 
       (.I0(last_flag),
        .I1(s1_info[0]),
        .I2(sel_act[0]),
        .I3(sel_act[1]),
        .I4(s2_info[0]),
        .I5(s0_info[0]),
        .O(out_valid0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \out_w0[31]_i_7 
       (.I0(sel_act[0]),
        .I1(sel_act[1]),
        .O(\out_w0[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h5D00)) 
    \out_w0[31]_i_8 
       (.I0(sel_act[1]),
        .I1(rec_st[1]),
        .I2(rec_st[0]),
        .I3(sel_act[0]),
        .O(\out_w0[31]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h19)) 
    \out_w0[31]_i_9 
       (.I0(sel_act[0]),
        .I1(sel_act[1]),
        .I2(rec_st[1]),
        .O(\out_w0[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[3]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[3]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[3]),
        .I4(s0_w0[3]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[4]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[4]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[4]),
        .I4(s0_w0[4]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[5]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[5]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[5]),
        .I4(s0_w0[5]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[6]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[6]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[6]),
        .I4(s0_w0[6]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[7]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[7]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[7]),
        .I4(s0_w0[7]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[8]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[8]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[8]),
        .I4(s0_w0[8]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w0[9]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w0[9]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w0[9]),
        .I4(s0_w0[9]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w0[9]_i_1_n_0 ));
  FDCE \out_w0_reg[0] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[0]_i_1_n_0 ),
        .Q(out_w0[0]));
  FDCE \out_w0_reg[10] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[10]_i_1_n_0 ),
        .Q(out_w0[10]));
  FDCE \out_w0_reg[11] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[11]_i_1_n_0 ),
        .Q(out_w0[11]));
  FDCE \out_w0_reg[12] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[12]_i_1_n_0 ),
        .Q(out_w0[12]));
  FDCE \out_w0_reg[13] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[13]_i_1_n_0 ),
        .Q(out_w0[13]));
  FDCE \out_w0_reg[14] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[14]_i_1_n_0 ),
        .Q(out_w0[14]));
  FDCE \out_w0_reg[15] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[15]_i_1_n_0 ),
        .Q(out_w0[15]));
  FDCE \out_w0_reg[16] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[16]_i_1_n_0 ),
        .Q(out_w0[16]));
  FDCE \out_w0_reg[17] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[17]_i_1_n_0 ),
        .Q(out_w0[17]));
  FDCE \out_w0_reg[18] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[18]_i_1_n_0 ),
        .Q(out_w0[18]));
  FDCE \out_w0_reg[19] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[19]_i_1_n_0 ),
        .Q(out_w0[19]));
  FDCE \out_w0_reg[1] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[1]_i_1_n_0 ),
        .Q(out_w0[1]));
  FDCE \out_w0_reg[20] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[20]_i_1_n_0 ),
        .Q(out_w0[20]));
  FDCE \out_w0_reg[21] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[21]_i_1_n_0 ),
        .Q(out_w0[21]));
  FDCE \out_w0_reg[22] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[22]_i_1_n_0 ),
        .Q(out_w0[22]));
  FDCE \out_w0_reg[23] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[23]_i_1_n_0 ),
        .Q(out_w0[23]));
  FDCE \out_w0_reg[24] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[24]_i_1_n_0 ),
        .Q(out_w0[24]));
  FDCE \out_w0_reg[25] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[25]_i_1_n_0 ),
        .Q(out_w0[25]));
  FDCE \out_w0_reg[26] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[26]_i_1_n_0 ),
        .Q(out_w0[26]));
  FDCE \out_w0_reg[27] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[27]_i_1_n_0 ),
        .Q(out_w0[27]));
  FDCE \out_w0_reg[28] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[28]_i_1_n_0 ),
        .Q(out_w0[28]));
  FDCE \out_w0_reg[29] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[29]_i_1_n_0 ),
        .Q(out_w0[29]));
  FDCE \out_w0_reg[2] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[2]_i_1_n_0 ),
        .Q(out_w0[2]));
  FDCE \out_w0_reg[30] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[30]_i_1_n_0 ),
        .Q(out_w0[30]));
  FDCE \out_w0_reg[31] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[31]_i_2_n_0 ),
        .Q(out_w0[31]));
  FDCE \out_w0_reg[3] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[3]_i_1_n_0 ),
        .Q(out_w0[3]));
  FDCE \out_w0_reg[4] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[4]_i_1_n_0 ),
        .Q(out_w0[4]));
  FDCE \out_w0_reg[5] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[5]_i_1_n_0 ),
        .Q(out_w0[5]));
  FDCE \out_w0_reg[6] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[6]_i_1_n_0 ),
        .Q(out_w0[6]));
  FDCE \out_w0_reg[7] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[7]_i_1_n_0 ),
        .Q(out_w0[7]));
  FDCE \out_w0_reg[8] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[8]_i_1_n_0 ),
        .Q(out_w0[8]));
  FDCE \out_w0_reg[9] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w0[9]_i_1_n_0 ),
        .Q(out_w0[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[0]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[0]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[0]),
        .I4(s0_w1[0]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[10]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[10]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[10]),
        .I4(s0_w1[10]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[10]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[11]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[11]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[11]),
        .I4(s0_w1[11]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[11]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[12]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[12]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[12]),
        .I4(s0_w1[12]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[12]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[13]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[13]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[13]),
        .I4(s0_w1[13]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[13]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[14]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[14]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[14]),
        .I4(s0_w1[14]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[14]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[15]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[15]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[15]),
        .I4(s0_w1[15]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[15]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[16]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[16]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[16]),
        .I4(s0_w1[16]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[16]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[17]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[17]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[17]),
        .I4(s0_w1[17]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[17]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[18]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[18]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[18]),
        .I4(s0_w1[18]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[18]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[19]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[19]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[19]),
        .I4(s0_w1[19]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[19]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[1]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[1]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[1]),
        .I4(s0_w1[1]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[1]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[20]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[20]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[20]),
        .I4(s0_w1[20]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[20]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[21]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[21]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[21]),
        .I4(s0_w1[21]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[21]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[22]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[22]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[22]),
        .I4(s0_w1[22]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[22]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[23]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[23]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[23]),
        .I4(s0_w1[23]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[23]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[24]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[24]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[24]),
        .I4(s0_w1[24]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[24]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[25]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[25]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[25]),
        .I4(s0_w1[25]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[25]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[26]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[26]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[26]),
        .I4(s0_w1[26]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[26]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[27]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[27]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[27]),
        .I4(s0_w1[27]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[27]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[28]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[28]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[28]),
        .I4(s0_w1[28]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[28]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[29]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[29]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[29]),
        .I4(s0_w1[29]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[29]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[2]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[2]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[2]),
        .I4(s0_w1[2]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[2]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[30]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[30]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[30]),
        .I4(s0_w1[30]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[30]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[31]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[31]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[31]),
        .I4(s0_w1[31]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[31]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[3]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[3]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[3]),
        .I4(s0_w1[3]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[3]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[4]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[4]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[4]),
        .I4(s0_w1[4]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[4]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[5]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[5]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[5]),
        .I4(s0_w1[5]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[5]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[6]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[6]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[6]),
        .I4(s0_w1[6]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[6]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[7]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[7]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[7]),
        .I4(s0_w1[7]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[7]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[8]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[8]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[8]),
        .I4(s0_w1[8]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[8]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w1[9]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w1[9]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w1[9]),
        .I4(s0_w1[9]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(out_w10_in[9]));
  FDCE \out_w1_reg[0] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[0]),
        .Q(out_w1[0]));
  FDCE \out_w1_reg[10] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[10]),
        .Q(out_w1[10]));
  FDCE \out_w1_reg[11] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[11]),
        .Q(out_w1[11]));
  FDCE \out_w1_reg[12] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[12]),
        .Q(out_w1[12]));
  FDCE \out_w1_reg[13] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[13]),
        .Q(out_w1[13]));
  FDCE \out_w1_reg[14] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[14]),
        .Q(out_w1[14]));
  FDCE \out_w1_reg[15] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[15]),
        .Q(out_w1[15]));
  FDCE \out_w1_reg[16] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[16]),
        .Q(out_w1[16]));
  FDCE \out_w1_reg[17] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[17]),
        .Q(out_w1[17]));
  FDCE \out_w1_reg[18] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[18]),
        .Q(out_w1[18]));
  FDCE \out_w1_reg[19] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[19]),
        .Q(out_w1[19]));
  FDCE \out_w1_reg[1] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[1]),
        .Q(out_w1[1]));
  FDCE \out_w1_reg[20] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[20]),
        .Q(out_w1[20]));
  FDCE \out_w1_reg[21] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[21]),
        .Q(out_w1[21]));
  FDCE \out_w1_reg[22] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[22]),
        .Q(out_w1[22]));
  FDCE \out_w1_reg[23] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[23]),
        .Q(out_w1[23]));
  FDCE \out_w1_reg[24] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[24]),
        .Q(out_w1[24]));
  FDCE \out_w1_reg[25] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[25]),
        .Q(out_w1[25]));
  FDCE \out_w1_reg[26] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[26]),
        .Q(out_w1[26]));
  FDCE \out_w1_reg[27] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[27]),
        .Q(out_w1[27]));
  FDCE \out_w1_reg[28] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[28]),
        .Q(out_w1[28]));
  FDCE \out_w1_reg[29] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[29]),
        .Q(out_w1[29]));
  FDCE \out_w1_reg[2] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[2]),
        .Q(out_w1[2]));
  FDCE \out_w1_reg[30] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[30]),
        .Q(out_w1[30]));
  FDCE \out_w1_reg[31] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[31]),
        .Q(out_w1[31]));
  FDCE \out_w1_reg[3] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[3]),
        .Q(out_w1[3]));
  FDCE \out_w1_reg[4] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[4]),
        .Q(out_w1[4]));
  FDCE \out_w1_reg[5] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[5]),
        .Q(out_w1[5]));
  FDCE \out_w1_reg[6] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[6]),
        .Q(out_w1[6]));
  FDCE \out_w1_reg[7] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[7]),
        .Q(out_w1[7]));
  FDCE \out_w1_reg[8] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[8]),
        .Q(out_w1[8]));
  FDCE \out_w1_reg[9] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(out_w10_in[9]),
        .Q(out_w1[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[0]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[0]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[0]),
        .I4(s0_w2[0]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[10]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[10]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[10]),
        .I4(s0_w2[10]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[11]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[11]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[11]),
        .I4(s0_w2[11]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[12]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[12]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[12]),
        .I4(s0_w2[12]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[13]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[13]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[13]),
        .I4(s0_w2[13]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[14]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[14]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[14]),
        .I4(s0_w2[14]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[15]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[15]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[15]),
        .I4(s0_w2[15]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[16]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[16]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[16]),
        .I4(s0_w2[16]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[17]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[17]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[17]),
        .I4(s0_w2[17]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[18]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[18]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[18]),
        .I4(s0_w2[18]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[19]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[19]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[19]),
        .I4(s0_w2[19]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[1]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[1]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[1]),
        .I4(s0_w2[1]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[20]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[20]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[20]),
        .I4(s0_w2[20]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[21]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[21]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[21]),
        .I4(s0_w2[21]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[22]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[22]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[22]),
        .I4(s0_w2[22]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[23]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[23]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[23]),
        .I4(s0_w2[23]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[24]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[24]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[24]),
        .I4(s0_w2[24]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[25]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[25]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[25]),
        .I4(s0_w2[25]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[26]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[26]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[26]),
        .I4(s0_w2[26]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[27]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[27]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[27]),
        .I4(s0_w2[27]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[28]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[28]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[28]),
        .I4(s0_w2[28]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[29]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[29]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[29]),
        .I4(s0_w2[29]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[2]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[2]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[2]),
        .I4(s0_w2[2]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[30]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[30]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[30]),
        .I4(s0_w2[30]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[31]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[31]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[31]),
        .I4(s0_w2[31]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[3]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[3]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[3]),
        .I4(s0_w2[3]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[4]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[4]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[4]),
        .I4(s0_w2[4]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[5]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[5]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[5]),
        .I4(s0_w2[5]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[6]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[6]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[6]),
        .I4(s0_w2[6]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[7]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[7]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[7]),
        .I4(s0_w2[7]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[8]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[8]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[8]),
        .I4(s0_w2[8]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \out_w2[9]_i_1 
       (.I0(\out_w0[31]_i_8_n_0 ),
        .I1(s1_w2[9]),
        .I2(\out_info[3]_i_1_n_0 ),
        .I3(s2_w2[9]),
        .I4(s0_w2[9]),
        .I5(\out_w0[31]_i_9_n_0 ),
        .O(\out_w2[9]_i_1_n_0 ));
  FDCE \out_w2_reg[0] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[0]_i_1_n_0 ),
        .Q(out_w2[0]));
  FDCE \out_w2_reg[10] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[10]_i_1_n_0 ),
        .Q(out_w2[10]));
  FDCE \out_w2_reg[11] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[11]_i_1_n_0 ),
        .Q(out_w2[11]));
  FDCE \out_w2_reg[12] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[12]_i_1_n_0 ),
        .Q(out_w2[12]));
  FDCE \out_w2_reg[13] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[13]_i_1_n_0 ),
        .Q(out_w2[13]));
  FDCE \out_w2_reg[14] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[14]_i_1_n_0 ),
        .Q(out_w2[14]));
  FDCE \out_w2_reg[15] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[15]_i_1_n_0 ),
        .Q(out_w2[15]));
  FDCE \out_w2_reg[16] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[16]_i_1_n_0 ),
        .Q(out_w2[16]));
  FDCE \out_w2_reg[17] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[17]_i_1_n_0 ),
        .Q(out_w2[17]));
  FDCE \out_w2_reg[18] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[18]_i_1_n_0 ),
        .Q(out_w2[18]));
  FDCE \out_w2_reg[19] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[19]_i_1_n_0 ),
        .Q(out_w2[19]));
  FDCE \out_w2_reg[1] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[1]_i_1_n_0 ),
        .Q(out_w2[1]));
  FDCE \out_w2_reg[20] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[20]_i_1_n_0 ),
        .Q(out_w2[20]));
  FDCE \out_w2_reg[21] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[21]_i_1_n_0 ),
        .Q(out_w2[21]));
  FDCE \out_w2_reg[22] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[22]_i_1_n_0 ),
        .Q(out_w2[22]));
  FDCE \out_w2_reg[23] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[23]_i_1_n_0 ),
        .Q(out_w2[23]));
  FDCE \out_w2_reg[24] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[24]_i_1_n_0 ),
        .Q(out_w2[24]));
  FDCE \out_w2_reg[25] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[25]_i_1_n_0 ),
        .Q(out_w2[25]));
  FDCE \out_w2_reg[26] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[26]_i_1_n_0 ),
        .Q(out_w2[26]));
  FDCE \out_w2_reg[27] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[27]_i_1_n_0 ),
        .Q(out_w2[27]));
  FDCE \out_w2_reg[28] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[28]_i_1_n_0 ),
        .Q(out_w2[28]));
  FDCE \out_w2_reg[29] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[29]_i_1_n_0 ),
        .Q(out_w2[29]));
  FDCE \out_w2_reg[2] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[2]_i_1_n_0 ),
        .Q(out_w2[2]));
  FDCE \out_w2_reg[30] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[30]_i_1_n_0 ),
        .Q(out_w2[30]));
  FDCE \out_w2_reg[31] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[31]_i_1_n_0 ),
        .Q(out_w2[31]));
  FDCE \out_w2_reg[3] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[3]_i_1_n_0 ),
        .Q(out_w2[3]));
  FDCE \out_w2_reg[4] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[4]_i_1_n_0 ),
        .Q(out_w2[4]));
  FDCE \out_w2_reg[5] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[5]_i_1_n_0 ),
        .Q(out_w2[5]));
  FDCE \out_w2_reg[6] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[6]_i_1_n_0 ),
        .Q(out_w2[6]));
  FDCE \out_w2_reg[7] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[7]_i_1_n_0 ),
        .Q(out_w2[7]));
  FDCE \out_w2_reg[8] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[8]_i_1_n_0 ),
        .Q(out_w2[8]));
  FDCE \out_w2_reg[9] 
       (.C(clk),
        .CE(\out_w0[31]_i_1_n_0 ),
        .CLR(rst),
        .D(\out_w2[9]_i_1_n_0 ),
        .Q(out_w2[9]));
  LUT4 #(
    .INIT(16'hACCC)) 
    \sel_act[0]_i_1 
       (.I0(sync2[0]),
        .I1(sel_act[0]),
        .I2(armed),
        .I3(\sel_act[1]_i_2_n_0 ),
        .O(\sel_act[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hACCC)) 
    \sel_act[1]_i_1 
       (.I0(sync2[1]),
        .I1(sel_act[1]),
        .I2(armed),
        .I3(\sel_act[1]_i_2_n_0 ),
        .O(\sel_act[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \sel_act[1]_i_2 
       (.I0(sync2[0]),
        .I1(sync_prev[0]),
        .I2(sync2[1]),
        .I3(sync_prev[1]),
        .O(\sel_act[1]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \sel_act_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sel_act[0]_i_1_n_0 ),
        .Q(sel_act[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sel_act_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sel_act[1]_i_1_n_0 ),
        .Q(sel_act[1]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sync1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sel[0]),
        .Q(sync1[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sync1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sel[1]),
        .Q(sync1[1]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sync2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sync1[0]),
        .Q(sync2[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sync2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sync1[1]),
        .Q(sync2[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sync_prev_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sync2[0]),
        .Q(sync_prev[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sync_prev_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(sync2[1]),
        .Q(sync_prev[1]));
  LUT2 #(
    .INIT(4'h6)) 
    toggle_i_1
       (.I0(\out_w0[31]_i_1_n_0 ),
        .I1(toggle),
        .O(toggle_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    toggle_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(toggle_i_1_n_0),
        .Q(toggle));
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
