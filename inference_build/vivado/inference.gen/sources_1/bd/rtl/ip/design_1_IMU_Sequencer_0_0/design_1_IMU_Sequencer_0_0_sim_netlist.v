// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:38 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_sim_netlist.v
// Design      : design_1_IMU_Sequencer_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "IMU_Sequencer,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module design_1_IMU_Sequencer_0_0
   (clk,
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
    led);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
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

  wire \<const0> ;
  wire \<const1> ;
  wire [4:0]\^addr_out ;
  wire clk;
  wire conf_done;
  wire cpu_flag;
  wire [7:0]data1;
  wire data_ready;
  wire en_out;
  wire frame_done;
  wire [31:16]\^info ;
  wire [3:0]\^led ;
  wire [3:3]\^nbytes_out ;
  wire rst;
  wire [31:0]sample_w0;
  wire [31:0]sample_w1;
  wire [31:0]sample_w2;
  wire [31:0]timestamp;

  assign addr_out[7] = \<const0> ;
  assign addr_out[6] = \<const0> ;
  assign addr_out[5] = \^nbytes_out [3];
  assign addr_out[4:3] = \^addr_out [4:3];
  assign addr_out[2] = \^addr_out [3];
  assign addr_out[1] = \<const1> ;
  assign addr_out[0] = \^addr_out [0];
  assign info[31:16] = \^info [31:16];
  assign info[15] = \<const0> ;
  assign info[14] = \<const0> ;
  assign info[13] = \<const0> ;
  assign info[12] = \<const0> ;
  assign info[11] = \<const0> ;
  assign info[10] = \<const0> ;
  assign info[9] = \<const0> ;
  assign info[8] = \<const0> ;
  assign info[7] = \<const0> ;
  assign info[6] = \<const0> ;
  assign info[5] = \<const0> ;
  assign info[4] = \<const0> ;
  assign info[3] = \<const0> ;
  assign info[2] = \<const0> ;
  assign info[1] = \^led [2];
  assign info[0] = cpu_flag;
  assign led[3:2] = \^led [3:2];
  assign led[1] = conf_done;
  assign led[0] = \^led [0];
  assign nbytes_out[3] = \^nbytes_out [3];
  assign nbytes_out[2] = \^nbytes_out [3];
  assign nbytes_out[1] = \<const0> ;
  assign nbytes_out[0] = \^addr_out [3];
  GND GND
       (.G(\<const0> ));
  design_1_IMU_Sequencer_0_0_IMU_Sequencer U0
       (.Q({sample_w2,sample_w1,sample_w0}),
        .addr_out({\^nbytes_out ,\^addr_out [4:3],\^addr_out [0]}),
        .clk(clk),
        .conf_done(conf_done),
        .data1(data1),
        .data_ready(data_ready),
        .en_out(en_out),
        .frame_done(frame_done),
        .info({\^info ,\^led [2],cpu_flag}),
        .led({\^led [3],\^led [0]}),
        .rst(rst),
        .timestamp(timestamp));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* ORIG_REF_NAME = "IMU_Sequencer" *) 
module design_1_IMU_Sequencer_0_0_IMU_Sequencer
   (info,
    en_out,
    addr_out,
    Q,
    led,
    timestamp,
    data_ready,
    frame_done,
    conf_done,
    clk,
    rst,
    data1);
  output [17:0]info;
  output en_out;
  output [3:0]addr_out;
  output [95:0]Q;
  output [1:0]led;
  output [31:0]timestamp;
  input data_ready;
  input frame_done;
  input conf_done;
  input clk;
  input rst;
  input [7:0]data1;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire [95:0]Q;
  wire [3:0]addr_out;
  wire \addr_out[5]_i_1_n_0 ;
  wire \addr_out[5]_i_2_n_0 ;
  wire blink_i_1_n_0;
  wire blink_i_2_n_0;
  wire [95:0]\buf ;
  wire \buf[95]_i_1_n_0 ;
  wire clk;
  wire conf_done;
  wire [7:0]data1;
  wire data_ready;
  wire en_out;
  wire flag_reg_i_1_n_0;
  wire frame_done;
  wire [17:0]info;
  wire [1:0]led;
  wire new_flag2_out;
  wire new_flag_i_1_n_0;
  wire new_flag_reg_n_0;
  wire rst;
  wire [0:0]sample_reg;
  wire \seq_i[3]_i_2_n_0 ;
  wire \seq_i_reg[11]_i_1_n_0 ;
  wire \seq_i_reg[11]_i_1_n_1 ;
  wire \seq_i_reg[11]_i_1_n_2 ;
  wire \seq_i_reg[11]_i_1_n_3 ;
  wire \seq_i_reg[11]_i_1_n_4 ;
  wire \seq_i_reg[11]_i_1_n_5 ;
  wire \seq_i_reg[11]_i_1_n_6 ;
  wire \seq_i_reg[11]_i_1_n_7 ;
  wire \seq_i_reg[15]_i_1_n_1 ;
  wire \seq_i_reg[15]_i_1_n_2 ;
  wire \seq_i_reg[15]_i_1_n_3 ;
  wire \seq_i_reg[15]_i_1_n_4 ;
  wire \seq_i_reg[15]_i_1_n_5 ;
  wire \seq_i_reg[15]_i_1_n_6 ;
  wire \seq_i_reg[15]_i_1_n_7 ;
  wire \seq_i_reg[3]_i_1_n_0 ;
  wire \seq_i_reg[3]_i_1_n_1 ;
  wire \seq_i_reg[3]_i_1_n_2 ;
  wire \seq_i_reg[3]_i_1_n_3 ;
  wire \seq_i_reg[3]_i_1_n_4 ;
  wire \seq_i_reg[3]_i_1_n_5 ;
  wire \seq_i_reg[3]_i_1_n_6 ;
  wire \seq_i_reg[3]_i_1_n_7 ;
  wire \seq_i_reg[7]_i_1_n_0 ;
  wire \seq_i_reg[7]_i_1_n_1 ;
  wire \seq_i_reg[7]_i_1_n_2 ;
  wire \seq_i_reg[7]_i_1_n_3 ;
  wire \seq_i_reg[7]_i_1_n_4 ;
  wire \seq_i_reg[7]_i_1_n_5 ;
  wire \seq_i_reg[7]_i_1_n_6 ;
  wire \seq_i_reg[7]_i_1_n_7 ;
  wire [5:0]smp_cnt;
  wire \smp_cnt[0]_i_1_n_0 ;
  wire [5:1]smp_cnt_1;
  wire [1:0]state;
  wire \timer[0]_i_2_n_0 ;
  wire [31:0]timer_reg;
  wire \timer_reg[0]_i_1_n_0 ;
  wire \timer_reg[0]_i_1_n_1 ;
  wire \timer_reg[0]_i_1_n_2 ;
  wire \timer_reg[0]_i_1_n_3 ;
  wire \timer_reg[0]_i_1_n_4 ;
  wire \timer_reg[0]_i_1_n_5 ;
  wire \timer_reg[0]_i_1_n_6 ;
  wire \timer_reg[0]_i_1_n_7 ;
  wire \timer_reg[12]_i_1_n_0 ;
  wire \timer_reg[12]_i_1_n_1 ;
  wire \timer_reg[12]_i_1_n_2 ;
  wire \timer_reg[12]_i_1_n_3 ;
  wire \timer_reg[12]_i_1_n_4 ;
  wire \timer_reg[12]_i_1_n_5 ;
  wire \timer_reg[12]_i_1_n_6 ;
  wire \timer_reg[12]_i_1_n_7 ;
  wire \timer_reg[17]_i_1_n_0 ;
  wire \timer_reg[17]_i_1_n_1 ;
  wire \timer_reg[17]_i_1_n_2 ;
  wire \timer_reg[17]_i_1_n_3 ;
  wire \timer_reg[17]_i_1_n_4 ;
  wire \timer_reg[17]_i_1_n_5 ;
  wire \timer_reg[17]_i_1_n_6 ;
  wire \timer_reg[17]_i_1_n_7 ;
  wire \timer_reg[20]_i_1_n_0 ;
  wire \timer_reg[20]_i_1_n_1 ;
  wire \timer_reg[20]_i_1_n_2 ;
  wire \timer_reg[20]_i_1_n_3 ;
  wire \timer_reg[20]_i_1_n_4 ;
  wire \timer_reg[20]_i_1_n_5 ;
  wire \timer_reg[20]_i_1_n_6 ;
  wire \timer_reg[20]_i_1_n_7 ;
  wire \timer_reg[24]_i_1_n_0 ;
  wire \timer_reg[24]_i_1_n_1 ;
  wire \timer_reg[24]_i_1_n_2 ;
  wire \timer_reg[24]_i_1_n_3 ;
  wire \timer_reg[24]_i_1_n_4 ;
  wire \timer_reg[24]_i_1_n_5 ;
  wire \timer_reg[24]_i_1_n_6 ;
  wire \timer_reg[24]_i_1_n_7 ;
  wire \timer_reg[28]_i_1_n_1 ;
  wire \timer_reg[28]_i_1_n_2 ;
  wire \timer_reg[28]_i_1_n_3 ;
  wire \timer_reg[28]_i_1_n_4 ;
  wire \timer_reg[28]_i_1_n_5 ;
  wire \timer_reg[28]_i_1_n_6 ;
  wire \timer_reg[28]_i_1_n_7 ;
  wire \timer_reg[4]_i_1_n_0 ;
  wire \timer_reg[4]_i_1_n_1 ;
  wire \timer_reg[4]_i_1_n_2 ;
  wire \timer_reg[4]_i_1_n_3 ;
  wire \timer_reg[4]_i_1_n_4 ;
  wire \timer_reg[4]_i_1_n_5 ;
  wire \timer_reg[4]_i_1_n_6 ;
  wire \timer_reg[4]_i_1_n_7 ;
  wire \timer_reg[8]_i_1_n_0 ;
  wire \timer_reg[8]_i_1_n_1 ;
  wire \timer_reg[8]_i_1_n_2 ;
  wire \timer_reg[8]_i_1_n_3 ;
  wire \timer_reg[8]_i_1_n_4 ;
  wire \timer_reg[8]_i_1_n_5 ;
  wire \timer_reg[8]_i_1_n_6 ;
  wire \timer_reg[8]_i_1_n_7 ;
  wire [31:0]timestamp;
  wire [31:0]ts_hold;
  wire [0:0]ts_hold_0;
  wire who_ok_i_1_n_0;
  wire who_ok_i_2_n_0;
  wire who_ok_i_3_n_0;
  wire [3:3]\NLW_seq_i_reg[15]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_timer_reg[28]_i_1_CO_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0F0FB380)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(new_flag_reg_n_0),
        .I1(state[1]),
        .I2(frame_done),
        .I3(conf_done),
        .I4(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hEC)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(frame_done),
        .I1(state[1]),
        .I2(state[0]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "s_config:00,s_who:01,s_status:10,s_data:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "s_config:00,s_who:01,s_status:10,s_data:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]));
  LUT4 #(
    .INIT(16'hEA00)) 
    \addr_out[5]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(new_flag_reg_n_0),
        .I3(frame_done),
        .O(\addr_out[5]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \addr_out[5]_i_2 
       (.I0(state[0]),
        .O(\addr_out[5]_i_2_n_0 ));
  FDPE \addr_out_reg[0] 
       (.C(clk),
        .CE(\addr_out[5]_i_1_n_0 ),
        .D(1'b0),
        .PRE(rst),
        .Q(addr_out[0]));
  FDPE \addr_out_reg[2] 
       (.C(clk),
        .CE(\addr_out[5]_i_1_n_0 ),
        .D(state[0]),
        .PRE(rst),
        .Q(addr_out[1]));
  FDCE \addr_out_reg[4] 
       (.C(clk),
        .CE(\addr_out[5]_i_1_n_0 ),
        .CLR(rst),
        .D(state[0]),
        .Q(addr_out[2]));
  FDCE \addr_out_reg[5] 
       (.C(clk),
        .CE(\addr_out[5]_i_1_n_0 ),
        .CLR(rst),
        .D(\addr_out[5]_i_2_n_0 ),
        .Q(addr_out[3]));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    blink_i_1
       (.I0(blink_i_2_n_0),
        .I1(frame_done),
        .I2(state[0]),
        .I3(state[1]),
        .I4(led[1]),
        .O(blink_i_1_n_0));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    blink_i_2
       (.I0(smp_cnt[3]),
        .I1(smp_cnt[4]),
        .I2(smp_cnt[2]),
        .I3(smp_cnt[5]),
        .I4(smp_cnt[0]),
        .I5(smp_cnt[1]),
        .O(blink_i_2_n_0));
  FDCE #(
    .INIT(1'b0)) 
    blink_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(blink_i_1_n_0),
        .Q(led[1]));
  LUT3 #(
    .INIT(8'h80)) 
    \buf[95]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(data_ready),
        .O(\buf[95]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[0] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [8]),
        .Q(\buf [0]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[10] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [18]),
        .Q(\buf [10]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[11] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [19]),
        .Q(\buf [11]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[12] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [20]),
        .Q(\buf [12]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[13] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [21]),
        .Q(\buf [13]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[14] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [22]),
        .Q(\buf [14]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[15] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [23]),
        .Q(\buf [15]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[16] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [24]),
        .Q(\buf [16]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[17] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [25]),
        .Q(\buf [17]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[18] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [26]),
        .Q(\buf [18]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[19] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [27]),
        .Q(\buf [19]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[1] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [9]),
        .Q(\buf [1]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[20] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [28]),
        .Q(\buf [20]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[21] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [29]),
        .Q(\buf [21]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[22] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [30]),
        .Q(\buf [22]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[23] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [31]),
        .Q(\buf [23]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[24] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [32]),
        .Q(\buf [24]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[25] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [33]),
        .Q(\buf [25]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[26] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [34]),
        .Q(\buf [26]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[27] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [35]),
        .Q(\buf [27]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[28] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [36]),
        .Q(\buf [28]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[29] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [37]),
        .Q(\buf [29]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[2] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [10]),
        .Q(\buf [2]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[30] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [38]),
        .Q(\buf [30]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[31] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [39]),
        .Q(\buf [31]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[32] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [40]),
        .Q(\buf [32]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[33] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [41]),
        .Q(\buf [33]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[34] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [42]),
        .Q(\buf [34]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[35] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [43]),
        .Q(\buf [35]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[36] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [44]),
        .Q(\buf [36]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[37] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [45]),
        .Q(\buf [37]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[38] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [46]),
        .Q(\buf [38]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[39] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [47]),
        .Q(\buf [39]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[3] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [11]),
        .Q(\buf [3]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[40] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [48]),
        .Q(\buf [40]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[41] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [49]),
        .Q(\buf [41]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[42] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [50]),
        .Q(\buf [42]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[43] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [51]),
        .Q(\buf [43]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[44] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [52]),
        .Q(\buf [44]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[45] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [53]),
        .Q(\buf [45]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[46] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [54]),
        .Q(\buf [46]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[47] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [55]),
        .Q(\buf [47]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[48] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [56]),
        .Q(\buf [48]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[49] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [57]),
        .Q(\buf [49]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[4] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [12]),
        .Q(\buf [4]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[50] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [58]),
        .Q(\buf [50]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[51] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [59]),
        .Q(\buf [51]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[52] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [60]),
        .Q(\buf [52]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[53] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [61]),
        .Q(\buf [53]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[54] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [62]),
        .Q(\buf [54]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[55] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [63]),
        .Q(\buf [55]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[56] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [64]),
        .Q(\buf [56]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[57] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [65]),
        .Q(\buf [57]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[58] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [66]),
        .Q(\buf [58]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[59] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [67]),
        .Q(\buf [59]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[5] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [13]),
        .Q(\buf [5]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[60] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [68]),
        .Q(\buf [60]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[61] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [69]),
        .Q(\buf [61]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[62] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [70]),
        .Q(\buf [62]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[63] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [71]),
        .Q(\buf [63]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[64] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [72]),
        .Q(\buf [64]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[65] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [73]),
        .Q(\buf [65]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[66] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [74]),
        .Q(\buf [66]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[67] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [75]),
        .Q(\buf [67]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[68] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [76]),
        .Q(\buf [68]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[69] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [77]),
        .Q(\buf [69]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[6] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [14]),
        .Q(\buf [6]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[70] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [78]),
        .Q(\buf [70]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[71] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [79]),
        .Q(\buf [71]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[72] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [80]),
        .Q(\buf [72]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[73] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [81]),
        .Q(\buf [73]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[74] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [82]),
        .Q(\buf [74]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[75] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [83]),
        .Q(\buf [75]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[76] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [84]),
        .Q(\buf [76]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[77] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [85]),
        .Q(\buf [77]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[78] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [86]),
        .Q(\buf [78]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[79] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [87]),
        .Q(\buf [79]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[7] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [15]),
        .Q(\buf [7]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[80] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [88]),
        .Q(\buf [80]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[81] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [89]),
        .Q(\buf [81]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[82] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [90]),
        .Q(\buf [82]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[83] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [91]),
        .Q(\buf [83]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[84] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [92]),
        .Q(\buf [84]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[85] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [93]),
        .Q(\buf [85]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[86] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [94]),
        .Q(\buf [86]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[87] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [95]),
        .Q(\buf [87]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[88] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[0]),
        .Q(\buf [88]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[89] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[1]),
        .Q(\buf [89]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[8] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [16]),
        .Q(\buf [8]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[90] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[2]),
        .Q(\buf [90]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[91] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[3]),
        .Q(\buf [91]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[92] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[4]),
        .Q(\buf [92]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[93] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[5]),
        .Q(\buf [93]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[94] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[6]),
        .Q(\buf [94]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[95] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(data1[7]),
        .Q(\buf [95]));
  FDCE #(
    .INIT(1'b0)) 
    \buf_reg[9] 
       (.C(clk),
        .CE(\buf[95]_i_1_n_0 ),
        .CLR(rst),
        .D(\buf [17]),
        .Q(\buf [9]));
  FDCE en_out_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(1'b1),
        .Q(en_out));
  LUT4 #(
    .INIT(16'h7F80)) 
    flag_reg_i_1
       (.I0(state[1]),
        .I1(state[0]),
        .I2(frame_done),
        .I3(info[0]),
        .O(flag_reg_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    flag_reg_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(flag_reg_i_1_n_0),
        .Q(info[0]));
  LUT6 #(
    .INIT(64'hC2E2C0F0F0F0F0F0)) 
    new_flag_i_1
       (.I0(data_ready),
        .I1(state[0]),
        .I2(new_flag_reg_n_0),
        .I3(frame_done),
        .I4(new_flag2_out),
        .I5(state[1]),
        .O(new_flag_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h80)) 
    new_flag_i_2
       (.I0(data_ready),
        .I1(data1[1]),
        .I2(data1[0]),
        .O(new_flag2_out));
  FDCE #(
    .INIT(1'b0)) 
    new_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(new_flag_i_1_n_0),
        .Q(new_flag_reg_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    \sample_reg[31]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(frame_done),
        .O(sample_reg));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[0] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [0]),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[10] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [10]),
        .Q(Q[10]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[11] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [11]),
        .Q(Q[11]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[12] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [12]),
        .Q(Q[12]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[13] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [13]),
        .Q(Q[13]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[14] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [14]),
        .Q(Q[14]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[15] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [15]),
        .Q(Q[15]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[16] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [16]),
        .Q(Q[16]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[17] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [17]),
        .Q(Q[17]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[18] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [18]),
        .Q(Q[18]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[19] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [19]),
        .Q(Q[19]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[1] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [1]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[20] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [20]),
        .Q(Q[20]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[21] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [21]),
        .Q(Q[21]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[22] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [22]),
        .Q(Q[22]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[23] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [23]),
        .Q(Q[23]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[24] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [24]),
        .Q(Q[24]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[25] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [25]),
        .Q(Q[25]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[26] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [26]),
        .Q(Q[26]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[27] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [27]),
        .Q(Q[27]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[28] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [28]),
        .Q(Q[28]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[29] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [29]),
        .Q(Q[29]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[2] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [2]),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[30] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [30]),
        .Q(Q[30]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[31] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [31]),
        .Q(Q[31]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[32] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [32]),
        .Q(Q[32]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[33] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [33]),
        .Q(Q[33]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[34] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [34]),
        .Q(Q[34]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[35] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [35]),
        .Q(Q[35]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[36] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [36]),
        .Q(Q[36]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[37] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [37]),
        .Q(Q[37]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[38] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [38]),
        .Q(Q[38]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[39] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [39]),
        .Q(Q[39]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[3] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [3]),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[40] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [40]),
        .Q(Q[40]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[41] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [41]),
        .Q(Q[41]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[42] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [42]),
        .Q(Q[42]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[43] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [43]),
        .Q(Q[43]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[44] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [44]),
        .Q(Q[44]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[45] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [45]),
        .Q(Q[45]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[46] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [46]),
        .Q(Q[46]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[47] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [47]),
        .Q(Q[47]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[48] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [48]),
        .Q(Q[48]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[49] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [49]),
        .Q(Q[49]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[4] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [4]),
        .Q(Q[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[50] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [50]),
        .Q(Q[50]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[51] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [51]),
        .Q(Q[51]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[52] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [52]),
        .Q(Q[52]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[53] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [53]),
        .Q(Q[53]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[54] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [54]),
        .Q(Q[54]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[55] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [55]),
        .Q(Q[55]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[56] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [56]),
        .Q(Q[56]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[57] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [57]),
        .Q(Q[57]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[58] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [58]),
        .Q(Q[58]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[59] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [59]),
        .Q(Q[59]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[5] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [5]),
        .Q(Q[5]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[60] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [60]),
        .Q(Q[60]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[61] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [61]),
        .Q(Q[61]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[62] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [62]),
        .Q(Q[62]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[63] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [63]),
        .Q(Q[63]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[64] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [64]),
        .Q(Q[64]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[65] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [65]),
        .Q(Q[65]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[66] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [66]),
        .Q(Q[66]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[67] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [67]),
        .Q(Q[67]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[68] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [68]),
        .Q(Q[68]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[69] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [69]),
        .Q(Q[69]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[6] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [6]),
        .Q(Q[6]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[70] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [70]),
        .Q(Q[70]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[71] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [71]),
        .Q(Q[71]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[72] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [72]),
        .Q(Q[72]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[73] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [73]),
        .Q(Q[73]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[74] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [74]),
        .Q(Q[74]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[75] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [75]),
        .Q(Q[75]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[76] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [76]),
        .Q(Q[76]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[77] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [77]),
        .Q(Q[77]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[78] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [78]),
        .Q(Q[78]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[79] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [79]),
        .Q(Q[79]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[7] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [7]),
        .Q(Q[7]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[80] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [80]),
        .Q(Q[80]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[81] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [81]),
        .Q(Q[81]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[82] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [82]),
        .Q(Q[82]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[83] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [83]),
        .Q(Q[83]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[84] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [84]),
        .Q(Q[84]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[85] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [85]),
        .Q(Q[85]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[86] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [86]),
        .Q(Q[86]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[87] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [87]),
        .Q(Q[87]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[88] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [88]),
        .Q(Q[88]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[89] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [89]),
        .Q(Q[89]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[8] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [8]),
        .Q(Q[8]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[90] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [90]),
        .Q(Q[90]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[91] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [91]),
        .Q(Q[91]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[92] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [92]),
        .Q(Q[92]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[93] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [93]),
        .Q(Q[93]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[94] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [94]),
        .Q(Q[94]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[95] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [95]),
        .Q(Q[95]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_reg_reg[9] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\buf [9]),
        .Q(Q[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \seq_i[3]_i_2 
       (.I0(info[2]),
        .O(\seq_i[3]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[0] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[3]_i_1_n_7 ),
        .Q(info[2]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[10] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[11]_i_1_n_5 ),
        .Q(info[12]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[11] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[11]_i_1_n_4 ),
        .Q(info[13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \seq_i_reg[11]_i_1 
       (.CI(\seq_i_reg[7]_i_1_n_0 ),
        .CO({\seq_i_reg[11]_i_1_n_0 ,\seq_i_reg[11]_i_1_n_1 ,\seq_i_reg[11]_i_1_n_2 ,\seq_i_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\seq_i_reg[11]_i_1_n_4 ,\seq_i_reg[11]_i_1_n_5 ,\seq_i_reg[11]_i_1_n_6 ,\seq_i_reg[11]_i_1_n_7 }),
        .S(info[13:10]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[12] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[15]_i_1_n_7 ),
        .Q(info[14]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[13] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[15]_i_1_n_6 ),
        .Q(info[15]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[14] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[15]_i_1_n_5 ),
        .Q(info[16]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[15] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[15]_i_1_n_4 ),
        .Q(info[17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \seq_i_reg[15]_i_1 
       (.CI(\seq_i_reg[11]_i_1_n_0 ),
        .CO({\NLW_seq_i_reg[15]_i_1_CO_UNCONNECTED [3],\seq_i_reg[15]_i_1_n_1 ,\seq_i_reg[15]_i_1_n_2 ,\seq_i_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\seq_i_reg[15]_i_1_n_4 ,\seq_i_reg[15]_i_1_n_5 ,\seq_i_reg[15]_i_1_n_6 ,\seq_i_reg[15]_i_1_n_7 }),
        .S(info[17:14]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[1] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[3]_i_1_n_6 ),
        .Q(info[3]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[2] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[3]_i_1_n_5 ),
        .Q(info[4]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[3] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[3]_i_1_n_4 ),
        .Q(info[5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \seq_i_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\seq_i_reg[3]_i_1_n_0 ,\seq_i_reg[3]_i_1_n_1 ,\seq_i_reg[3]_i_1_n_2 ,\seq_i_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\seq_i_reg[3]_i_1_n_4 ,\seq_i_reg[3]_i_1_n_5 ,\seq_i_reg[3]_i_1_n_6 ,\seq_i_reg[3]_i_1_n_7 }),
        .S({info[5:3],\seq_i[3]_i_2_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[4] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[7]_i_1_n_7 ),
        .Q(info[6]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[5] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[7]_i_1_n_6 ),
        .Q(info[7]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[6] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[7]_i_1_n_5 ),
        .Q(info[8]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[7] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[7]_i_1_n_4 ),
        .Q(info[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \seq_i_reg[7]_i_1 
       (.CI(\seq_i_reg[3]_i_1_n_0 ),
        .CO({\seq_i_reg[7]_i_1_n_0 ,\seq_i_reg[7]_i_1_n_1 ,\seq_i_reg[7]_i_1_n_2 ,\seq_i_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\seq_i_reg[7]_i_1_n_4 ,\seq_i_reg[7]_i_1_n_5 ,\seq_i_reg[7]_i_1_n_6 ,\seq_i_reg[7]_i_1_n_7 }),
        .S(info[9:6]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[8] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[11]_i_1_n_7 ),
        .Q(info[10]));
  FDCE #(
    .INIT(1'b0)) 
    \seq_i_reg[9] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\seq_i_reg[11]_i_1_n_6 ),
        .Q(info[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \smp_cnt[0]_i_1 
       (.I0(smp_cnt[0]),
        .O(\smp_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \smp_cnt[1]_i_1 
       (.I0(smp_cnt[0]),
        .I1(smp_cnt[1]),
        .O(smp_cnt_1[1]));
  LUT6 #(
    .INIT(64'h7870787878787878)) 
    \smp_cnt[2]_i_1 
       (.I0(smp_cnt[0]),
        .I1(smp_cnt[1]),
        .I2(smp_cnt[2]),
        .I3(smp_cnt[3]),
        .I4(smp_cnt[4]),
        .I5(smp_cnt[5]),
        .O(smp_cnt_1[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \smp_cnt[3]_i_1 
       (.I0(smp_cnt[0]),
        .I1(smp_cnt[1]),
        .I2(smp_cnt[2]),
        .I3(smp_cnt[3]),
        .O(smp_cnt_1[3]));
  LUT6 #(
    .INIT(64'h7FF780007FFF8000)) 
    \smp_cnt[4]_i_1 
       (.I0(smp_cnt[0]),
        .I1(smp_cnt[1]),
        .I2(smp_cnt[2]),
        .I3(smp_cnt[3]),
        .I4(smp_cnt[4]),
        .I5(smp_cnt[5]),
        .O(smp_cnt_1[4]));
  LUT6 #(
    .INIT(64'h7FF7FFFF80000000)) 
    \smp_cnt[5]_i_1 
       (.I0(smp_cnt[0]),
        .I1(smp_cnt[1]),
        .I2(smp_cnt[2]),
        .I3(smp_cnt[3]),
        .I4(smp_cnt[4]),
        .I5(smp_cnt[5]),
        .O(smp_cnt_1[5]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[0] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(\smp_cnt[0]_i_1_n_0 ),
        .Q(smp_cnt[0]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[1] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(smp_cnt_1[1]),
        .Q(smp_cnt[1]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[2] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(smp_cnt_1[2]),
        .Q(smp_cnt[2]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[3] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(smp_cnt_1[3]),
        .Q(smp_cnt[3]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[4] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(smp_cnt_1[4]),
        .Q(smp_cnt[4]));
  FDCE #(
    .INIT(1'b0)) 
    \smp_cnt_reg[5] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(smp_cnt_1[5]),
        .Q(smp_cnt[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \timer[0]_i_2 
       (.I0(timer_reg[0]),
        .O(\timer[0]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[0]_i_1_n_7 ),
        .Q(timer_reg[0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\timer_reg[0]_i_1_n_0 ,\timer_reg[0]_i_1_n_1 ,\timer_reg[0]_i_1_n_2 ,\timer_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\timer_reg[0]_i_1_n_4 ,\timer_reg[0]_i_1_n_5 ,\timer_reg[0]_i_1_n_6 ,\timer_reg[0]_i_1_n_7 }),
        .S({timer_reg[3:1],\timer[0]_i_2_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[8]_i_1_n_5 ),
        .Q(timer_reg[10]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[8]_i_1_n_4 ),
        .Q(timer_reg[11]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[12]_i_1_n_7 ),
        .Q(timer_reg[12]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[12]_i_1 
       (.CI(\timer_reg[8]_i_1_n_0 ),
        .CO({\timer_reg[12]_i_1_n_0 ,\timer_reg[12]_i_1_n_1 ,\timer_reg[12]_i_1_n_2 ,\timer_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[12]_i_1_n_4 ,\timer_reg[12]_i_1_n_5 ,\timer_reg[12]_i_1_n_6 ,\timer_reg[12]_i_1_n_7 }),
        .S(timer_reg[15:12]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[12]_i_1_n_6 ),
        .Q(timer_reg[13]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[12]_i_1_n_5 ),
        .Q(timer_reg[14]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[12]_i_1_n_4 ),
        .Q(timer_reg[15]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[17]_i_1_n_7 ),
        .Q(timer_reg[16]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[17]_i_1_n_6 ),
        .Q(led[0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[17]_i_1 
       (.CI(\timer_reg[12]_i_1_n_0 ),
        .CO({\timer_reg[17]_i_1_n_0 ,\timer_reg[17]_i_1_n_1 ,\timer_reg[17]_i_1_n_2 ,\timer_reg[17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[17]_i_1_n_4 ,\timer_reg[17]_i_1_n_5 ,\timer_reg[17]_i_1_n_6 ,\timer_reg[17]_i_1_n_7 }),
        .S({timer_reg[19:18],led[0],timer_reg[16]}));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[17]_i_1_n_5 ),
        .Q(timer_reg[18]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[17]_i_1_n_4 ),
        .Q(timer_reg[19]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[0]_i_1_n_6 ),
        .Q(timer_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[20]_i_1_n_7 ),
        .Q(timer_reg[20]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[20]_i_1 
       (.CI(\timer_reg[17]_i_1_n_0 ),
        .CO({\timer_reg[20]_i_1_n_0 ,\timer_reg[20]_i_1_n_1 ,\timer_reg[20]_i_1_n_2 ,\timer_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[20]_i_1_n_4 ,\timer_reg[20]_i_1_n_5 ,\timer_reg[20]_i_1_n_6 ,\timer_reg[20]_i_1_n_7 }),
        .S(timer_reg[23:20]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[20]_i_1_n_6 ),
        .Q(timer_reg[21]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[20]_i_1_n_5 ),
        .Q(timer_reg[22]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[20]_i_1_n_4 ),
        .Q(timer_reg[23]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[24]_i_1_n_7 ),
        .Q(timer_reg[24]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[24]_i_1 
       (.CI(\timer_reg[20]_i_1_n_0 ),
        .CO({\timer_reg[24]_i_1_n_0 ,\timer_reg[24]_i_1_n_1 ,\timer_reg[24]_i_1_n_2 ,\timer_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[24]_i_1_n_4 ,\timer_reg[24]_i_1_n_5 ,\timer_reg[24]_i_1_n_6 ,\timer_reg[24]_i_1_n_7 }),
        .S(timer_reg[27:24]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[24]_i_1_n_6 ),
        .Q(timer_reg[25]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[24]_i_1_n_5 ),
        .Q(timer_reg[26]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[24]_i_1_n_4 ),
        .Q(timer_reg[27]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[28]_i_1_n_7 ),
        .Q(timer_reg[28]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[28]_i_1 
       (.CI(\timer_reg[24]_i_1_n_0 ),
        .CO({\NLW_timer_reg[28]_i_1_CO_UNCONNECTED [3],\timer_reg[28]_i_1_n_1 ,\timer_reg[28]_i_1_n_2 ,\timer_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[28]_i_1_n_4 ,\timer_reg[28]_i_1_n_5 ,\timer_reg[28]_i_1_n_6 ,\timer_reg[28]_i_1_n_7 }),
        .S(timer_reg[31:28]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[28]_i_1_n_6 ),
        .Q(timer_reg[29]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[0]_i_1_n_5 ),
        .Q(timer_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[28]_i_1_n_5 ),
        .Q(timer_reg[30]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[28]_i_1_n_4 ),
        .Q(timer_reg[31]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[0]_i_1_n_4 ),
        .Q(timer_reg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[4]_i_1_n_7 ),
        .Q(timer_reg[4]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[4]_i_1 
       (.CI(\timer_reg[0]_i_1_n_0 ),
        .CO({\timer_reg[4]_i_1_n_0 ,\timer_reg[4]_i_1_n_1 ,\timer_reg[4]_i_1_n_2 ,\timer_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[4]_i_1_n_4 ,\timer_reg[4]_i_1_n_5 ,\timer_reg[4]_i_1_n_6 ,\timer_reg[4]_i_1_n_7 }),
        .S(timer_reg[7:4]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[4]_i_1_n_6 ),
        .Q(timer_reg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[4]_i_1_n_5 ),
        .Q(timer_reg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[4]_i_1_n_4 ),
        .Q(timer_reg[7]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[8]_i_1_n_7 ),
        .Q(timer_reg[8]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \timer_reg[8]_i_1 
       (.CI(\timer_reg[4]_i_1_n_0 ),
        .CO({\timer_reg[8]_i_1_n_0 ,\timer_reg[8]_i_1_n_1 ,\timer_reg[8]_i_1_n_2 ,\timer_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timer_reg[8]_i_1_n_4 ,\timer_reg[8]_i_1_n_5 ,\timer_reg[8]_i_1_n_6 ,\timer_reg[8]_i_1_n_7 }),
        .S(timer_reg[11:8]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\timer_reg[8]_i_1_n_6 ),
        .Q(timer_reg[9]));
  FDCE \timestamp_reg[0] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[0]),
        .Q(timestamp[0]));
  FDCE \timestamp_reg[10] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[10]),
        .Q(timestamp[10]));
  FDCE \timestamp_reg[11] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[11]),
        .Q(timestamp[11]));
  FDCE \timestamp_reg[12] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[12]),
        .Q(timestamp[12]));
  FDCE \timestamp_reg[13] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[13]),
        .Q(timestamp[13]));
  FDCE \timestamp_reg[14] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[14]),
        .Q(timestamp[14]));
  FDCE \timestamp_reg[15] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[15]),
        .Q(timestamp[15]));
  FDCE \timestamp_reg[16] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[16]),
        .Q(timestamp[16]));
  FDCE \timestamp_reg[17] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[17]),
        .Q(timestamp[17]));
  FDCE \timestamp_reg[18] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[18]),
        .Q(timestamp[18]));
  FDCE \timestamp_reg[19] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[19]),
        .Q(timestamp[19]));
  FDCE \timestamp_reg[1] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[1]),
        .Q(timestamp[1]));
  FDCE \timestamp_reg[20] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[20]),
        .Q(timestamp[20]));
  FDCE \timestamp_reg[21] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[21]),
        .Q(timestamp[21]));
  FDCE \timestamp_reg[22] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[22]),
        .Q(timestamp[22]));
  FDCE \timestamp_reg[23] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[23]),
        .Q(timestamp[23]));
  FDCE \timestamp_reg[24] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[24]),
        .Q(timestamp[24]));
  FDCE \timestamp_reg[25] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[25]),
        .Q(timestamp[25]));
  FDCE \timestamp_reg[26] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[26]),
        .Q(timestamp[26]));
  FDCE \timestamp_reg[27] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[27]),
        .Q(timestamp[27]));
  FDCE \timestamp_reg[28] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[28]),
        .Q(timestamp[28]));
  FDCE \timestamp_reg[29] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[29]),
        .Q(timestamp[29]));
  FDCE \timestamp_reg[2] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[2]),
        .Q(timestamp[2]));
  FDCE \timestamp_reg[30] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[30]),
        .Q(timestamp[30]));
  FDCE \timestamp_reg[31] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[31]),
        .Q(timestamp[31]));
  FDCE \timestamp_reg[3] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[3]),
        .Q(timestamp[3]));
  FDCE \timestamp_reg[4] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[4]),
        .Q(timestamp[4]));
  FDCE \timestamp_reg[5] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[5]),
        .Q(timestamp[5]));
  FDCE \timestamp_reg[6] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[6]),
        .Q(timestamp[6]));
  FDCE \timestamp_reg[7] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[7]),
        .Q(timestamp[7]));
  FDCE \timestamp_reg[8] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[8]),
        .Q(timestamp[8]));
  FDCE \timestamp_reg[9] 
       (.C(clk),
        .CE(sample_reg),
        .CLR(rst),
        .D(ts_hold[9]),
        .Q(timestamp[9]));
  LUT5 #(
    .INIT(32'h40000000)) 
    \ts_hold[31]_i_1 
       (.I0(state[0]),
        .I1(data_ready),
        .I2(data1[1]),
        .I3(data1[0]),
        .I4(state[1]),
        .O(ts_hold_0));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[0] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[0]),
        .Q(ts_hold[0]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[10] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[10]),
        .Q(ts_hold[10]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[11] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[11]),
        .Q(ts_hold[11]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[12] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[12]),
        .Q(ts_hold[12]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[13] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[13]),
        .Q(ts_hold[13]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[14] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[14]),
        .Q(ts_hold[14]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[15] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[15]),
        .Q(ts_hold[15]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[16] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[16]),
        .Q(ts_hold[16]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[17] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(led[0]),
        .Q(ts_hold[17]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[18] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[18]),
        .Q(ts_hold[18]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[19] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[19]),
        .Q(ts_hold[19]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[1] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[1]),
        .Q(ts_hold[1]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[20] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[20]),
        .Q(ts_hold[20]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[21] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[21]),
        .Q(ts_hold[21]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[22] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[22]),
        .Q(ts_hold[22]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[23] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[23]),
        .Q(ts_hold[23]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[24] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[24]),
        .Q(ts_hold[24]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[25] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[25]),
        .Q(ts_hold[25]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[26] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[26]),
        .Q(ts_hold[26]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[27] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[27]),
        .Q(ts_hold[27]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[28] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[28]),
        .Q(ts_hold[28]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[29] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[29]),
        .Q(ts_hold[29]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[2] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[2]),
        .Q(ts_hold[2]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[30] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[30]),
        .Q(ts_hold[30]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[31] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[31]),
        .Q(ts_hold[31]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[3] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[3]),
        .Q(ts_hold[3]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[4] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[4]),
        .Q(ts_hold[4]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[5] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[5]),
        .Q(ts_hold[5]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[6] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[6]),
        .Q(ts_hold[6]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[7] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[7]),
        .Q(ts_hold[7]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[8] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[8]),
        .Q(ts_hold[8]));
  FDCE #(
    .INIT(1'b0)) 
    \ts_hold_reg[9] 
       (.C(clk),
        .CE(ts_hold_0),
        .CLR(rst),
        .D(timer_reg[9]),
        .Q(ts_hold[9]));
  LUT6 #(
    .INIT(64'hF1FFFFFF01000000)) 
    who_ok_i_1
       (.I0(who_ok_i_2_n_0),
        .I1(who_ok_i_3_n_0),
        .I2(state[1]),
        .I3(state[0]),
        .I4(data_ready),
        .I5(info[1]),
        .O(who_ok_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    who_ok_i_2
       (.I0(data1[7]),
        .I1(data1[1]),
        .I2(data1[4]),
        .I3(data1[0]),
        .O(who_ok_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    who_ok_i_3
       (.I0(data1[2]),
        .I1(data1[6]),
        .I2(data1[5]),
        .I3(data1[3]),
        .O(who_ok_i_3_n_0));
  FDCE #(
    .INIT(1'b0)) 
    who_ok_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(who_ok_i_1_n_0),
        .Q(info[1]));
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
