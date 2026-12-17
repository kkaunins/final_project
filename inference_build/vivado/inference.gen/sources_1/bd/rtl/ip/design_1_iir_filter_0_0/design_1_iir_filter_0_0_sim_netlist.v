// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Thu Dec 17 13:16:48 2026
// Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_iir_filter_0_0/design_1_iir_filter_0_0_sim_netlist.v
// Design      : design_1_iir_filter_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_iir_filter_0_0,iir_filter,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "iir_filter,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module design_1_iir_filter_0_0
   (clk,
    rst,
    sample_w0,
    sample_w1,
    sample_w2,
    ts_in,
    info_in,
    filt_w0,
    filt_w1,
    filt_w2,
    ts_out,
    info_out,
    dbg_led);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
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

  wire clk;
  wire [4:0]\^dbg_led ;
  wire [31:0]filt_w0;
  wire [31:0]filt_w1;
  wire [31:0]filt_w2;
  wire [31:0]info_in;
  wire [31:0]info_out;
  wire rst;
  wire [31:0]sample_w0;
  wire [31:0]sample_w1;
  wire [31:0]sample_w2;
  wire [31:0]ts_in;
  wire [31:0]ts_out;

  assign dbg_led[5] = rst;
  assign dbg_led[4:0] = \^dbg_led [4:0];
  design_1_iir_filter_0_0_iir_filter U0
       (.D({sample_w2,sample_w1,sample_w0}),
        .clk(clk),
        .dbg_led(\^dbg_led ),
        .filt_w0(filt_w0),
        .filt_w1(filt_w1),
        .filt_w2(filt_w2),
        .info_in(info_in),
        .info_out(info_out),
        .rst(rst),
        .ts_in(ts_in),
        .ts_out(ts_out));
endmodule

(* ORIG_REF_NAME = "iir_filter" *) 
module design_1_iir_filter_0_0_iir_filter
   (filt_w0,
    filt_w1,
    filt_w2,
    ts_out,
    info_out,
    dbg_led,
    info_in,
    rst,
    clk,
    D,
    ts_in);
  output [31:0]filt_w0;
  output [31:0]filt_w1;
  output [31:0]filt_w2;
  output [31:0]ts_out;
  output [31:0]info_out;
  output [4:0]dbg_led;
  input [31:0]info_in;
  input rst;
  input clk;
  input [95:0]D;
  input [31:0]ts_in;

  wire ARG_carry__0_n_0;
  wire ARG_carry__0_n_1;
  wire ARG_carry__0_n_2;
  wire ARG_carry__0_n_3;
  wire ARG_carry__0_n_4;
  wire ARG_carry__0_n_5;
  wire ARG_carry__0_n_6;
  wire ARG_carry__0_n_7;
  wire ARG_carry__1_n_0;
  wire ARG_carry__1_n_1;
  wire ARG_carry__1_n_2;
  wire ARG_carry__1_n_3;
  wire ARG_carry__1_n_4;
  wire ARG_carry__1_n_5;
  wire ARG_carry__1_n_6;
  wire ARG_carry__1_n_7;
  wire ARG_carry__2_n_0;
  wire ARG_carry__2_n_1;
  wire ARG_carry__2_n_2;
  wire ARG_carry__2_n_3;
  wire ARG_carry__2_n_4;
  wire ARG_carry__2_n_5;
  wire ARG_carry__2_n_6;
  wire ARG_carry__2_n_7;
  wire ARG_carry__3_n_0;
  wire ARG_carry__3_n_1;
  wire ARG_carry__3_n_2;
  wire ARG_carry__3_n_3;
  wire ARG_carry__3_n_4;
  wire ARG_carry__3_n_5;
  wire ARG_carry__3_n_6;
  wire ARG_carry__3_n_7;
  wire ARG_carry__4_n_0;
  wire ARG_carry__4_n_1;
  wire ARG_carry__4_n_2;
  wire ARG_carry__4_n_3;
  wire ARG_carry__4_n_4;
  wire ARG_carry__4_n_5;
  wire ARG_carry__4_n_6;
  wire ARG_carry__4_n_7;
  wire ARG_carry__5_n_0;
  wire ARG_carry__5_n_1;
  wire ARG_carry__5_n_2;
  wire ARG_carry__5_n_3;
  wire ARG_carry__5_n_4;
  wire ARG_carry__5_n_5;
  wire ARG_carry__5_n_6;
  wire ARG_carry__5_n_7;
  wire ARG_carry__6_n_0;
  wire ARG_carry__6_n_1;
  wire ARG_carry__6_n_2;
  wire ARG_carry__6_n_3;
  wire ARG_carry__6_n_4;
  wire ARG_carry__6_n_5;
  wire ARG_carry__6_n_6;
  wire ARG_carry__6_n_7;
  wire ARG_carry__7_n_3;
  wire ARG_carry__7_n_7;
  wire ARG_carry_i_1_n_0;
  wire ARG_carry_n_0;
  wire ARG_carry_n_1;
  wire ARG_carry_n_2;
  wire ARG_carry_n_3;
  wire ARG_carry_n_4;
  wire ARG_carry_n_5;
  wire [16:0]\COEFS[0][0]_48 ;
  wire [95:0]D;
  wire [24:6]RESIZE;
  wire [5:0]RESIZE__0;
  wire SHIFT_RIGHT0;
  wire [47:0]acc;
  wire acc0_i_101_n_0;
  wire acc0_i_102_n_0;
  wire acc0_i_103_n_0;
  wire acc0_i_105_n_0;
  wire acc0_i_106_n_0;
  wire acc0_i_107_n_0;
  wire acc0_i_109_n_0;
  wire acc0_i_110_n_0;
  wire acc0_i_111_n_0;
  wire acc0_i_113_n_0;
  wire acc0_i_114_n_0;
  wire acc0_i_115_n_0;
  wire acc0_i_117_n_0;
  wire acc0_i_118_n_0;
  wire acc0_i_119_n_0;
  wire acc0_i_121_n_0;
  wire acc0_i_122_n_0;
  wire acc0_i_123_n_0;
  wire acc0_i_125_n_0;
  wire acc0_i_126_n_0;
  wire acc0_i_127_n_0;
  wire acc0_i_129_n_0;
  wire acc0_i_130_n_0;
  wire acc0_i_131_n_0;
  wire acc0_i_133_n_0;
  wire acc0_i_134_n_0;
  wire acc0_i_135_n_0;
  wire acc0_i_137_n_0;
  wire acc0_i_138_n_0;
  wire acc0_i_139_n_0;
  wire acc0_i_141_n_0;
  wire acc0_i_142_n_0;
  wire acc0_i_143_n_0;
  wire acc0_i_145_n_0;
  wire acc0_i_146_n_0;
  wire acc0_i_147_n_0;
  wire acc0_i_149_n_0;
  wire acc0_i_150_n_0;
  wire acc0_i_151_n_0;
  wire acc0_i_153_n_0;
  wire acc0_i_154_n_0;
  wire acc0_i_155_n_0;
  wire acc0_i_157_n_0;
  wire acc0_i_158_n_0;
  wire acc0_i_159_n_0;
  wire acc0_i_161_n_0;
  wire acc0_i_162_n_0;
  wire acc0_i_163_n_0;
  wire acc0_i_165_n_0;
  wire acc0_i_166_n_0;
  wire acc0_i_167_n_0;
  wire acc0_i_169_n_0;
  wire acc0_i_170_n_0;
  wire acc0_i_171_n_0;
  wire acc0_i_173_n_0;
  wire acc0_i_174_n_0;
  wire acc0_i_175_n_0;
  wire acc0_i_177_n_0;
  wire acc0_i_178_n_0;
  wire acc0_i_179_n_0;
  wire acc0_i_181_n_0;
  wire acc0_i_182_n_0;
  wire acc0_i_183_n_0;
  wire acc0_i_185_n_0;
  wire acc0_i_186_n_0;
  wire acc0_i_187_n_0;
  wire acc0_i_189_n_0;
  wire acc0_i_190_n_0;
  wire acc0_i_191_n_0;
  wire acc0_i_192_n_0;
  wire acc0_i_193_n_0;
  wire acc0_i_194_n_0;
  wire acc0_i_195_n_0;
  wire acc0_i_196_n_0;
  wire acc0_i_197_n_0;
  wire acc0_i_198_n_0;
  wire acc0_i_199_n_0;
  wire acc0_i_200_n_0;
  wire acc0_i_201_n_0;
  wire acc0_i_202_n_0;
  wire acc0_i_203_n_0;
  wire acc0_i_204_n_0;
  wire acc0_i_205_n_0;
  wire acc0_i_206_n_0;
  wire acc0_i_207_n_0;
  wire acc0_i_208_n_0;
  wire acc0_i_209_n_0;
  wire acc0_i_210_n_0;
  wire acc0_i_211_n_0;
  wire acc0_i_212_n_0;
  wire acc0_i_213_n_0;
  wire acc0_i_214_n_0;
  wire acc0_i_215_n_0;
  wire acc0_i_216_n_0;
  wire acc0_i_217_n_0;
  wire acc0_i_218_n_0;
  wire acc0_i_219_n_0;
  wire acc0_i_220_n_0;
  wire acc0_i_221_n_0;
  wire acc0_i_222_n_0;
  wire acc0_i_223_n_0;
  wire acc0_i_224_n_0;
  wire acc0_i_225_n_0;
  wire acc0_i_226_n_0;
  wire acc0_i_227_n_0;
  wire acc0_i_228_n_0;
  wire acc0_i_229_n_0;
  wire acc0_i_230_n_0;
  wire acc0_i_231_n_0;
  wire acc0_i_232_n_0;
  wire acc0_i_233_n_0;
  wire acc0_i_234_n_0;
  wire acc0_i_235_n_0;
  wire acc0_i_236_n_0;
  wire acc0_i_237_n_0;
  wire acc0_i_238_n_0;
  wire acc0_i_239_n_0;
  wire acc0_i_240_n_0;
  wire acc0_i_241_n_0;
  wire acc0_i_242_n_0;
  wire acc0_i_243_n_0;
  wire acc0_i_244_n_0;
  wire acc0_i_245_n_0;
  wire acc0_i_246_n_0;
  wire acc0_i_247_n_0;
  wire acc0_i_248_n_0;
  wire acc0_i_249_n_0;
  wire acc0_i_250_n_0;
  wire acc0_i_251_n_0;
  wire acc0_i_252_n_0;
  wire acc0_i_253_n_0;
  wire acc0_i_254_n_0;
  wire acc0_i_255_n_0;
  wire acc0_i_256_n_0;
  wire acc0_i_257_n_0;
  wire acc0_i_258_n_0;
  wire acc0_i_259_n_0;
  wire acc0_i_260_n_0;
  wire acc0_i_261_n_0;
  wire acc0_i_262_n_0;
  wire acc0_i_263_n_0;
  wire acc0_i_264_n_0;
  wire acc0_i_265_n_0;
  wire acc0_i_266_n_0;
  wire acc0_i_42_n_0;
  wire acc0_i_44_n_0;
  wire acc0_i_46_n_0;
  wire acc0_i_48_n_0;
  wire acc0_i_50_n_0;
  wire acc0_i_52_n_0;
  wire acc0_i_54_n_0;
  wire acc0_i_56_n_0;
  wire acc0_i_58_n_0;
  wire acc0_i_5_n_0;
  wire acc0_i_60_n_0;
  wire acc0_i_62_n_0;
  wire acc0_i_64_n_0;
  wire acc0_i_66_n_0;
  wire acc0_i_68_n_0;
  wire acc0_i_70_n_0;
  wire acc0_i_72_n_0;
  wire acc0_i_74_n_0;
  wire acc0_i_76_n_0;
  wire acc0_i_78_n_0;
  wire acc0_i_7_n_0;
  wire acc0_i_80_n_0;
  wire acc0_i_82_n_0;
  wire acc0_i_84_n_0;
  wire acc0_i_86_n_0;
  wire acc0_i_88_n_0;
  wire acc0_i_90_n_0;
  wire acc0_i_93_n_0;
  wire acc0_i_94_n_0;
  wire acc0_i_95_n_0;
  wire acc0_i_97_n_0;
  wire acc0_i_98_n_0;
  wire acc0_i_99_n_0;
  wire acc0_n_100;
  wire acc0_n_101;
  wire acc0_n_102;
  wire acc0_n_103;
  wire acc0_n_104;
  wire acc0_n_105;
  wire acc0_n_58;
  wire acc0_n_59;
  wire acc0_n_60;
  wire acc0_n_61;
  wire acc0_n_62;
  wire acc0_n_63;
  wire acc0_n_64;
  wire acc0_n_65;
  wire acc0_n_66;
  wire acc0_n_67;
  wire acc0_n_68;
  wire acc0_n_69;
  wire acc0_n_70;
  wire acc0_n_71;
  wire acc0_n_72;
  wire acc0_n_73;
  wire acc0_n_74;
  wire acc0_n_75;
  wire acc0_n_76;
  wire acc0_n_77;
  wire acc0_n_78;
  wire acc0_n_79;
  wire acc0_n_80;
  wire acc0_n_81;
  wire acc0_n_82;
  wire acc0_n_83;
  wire acc0_n_84;
  wire acc0_n_85;
  wire acc0_n_86;
  wire acc0_n_87;
  wire acc0_n_88;
  wire acc0_n_89;
  wire acc0_n_90;
  wire acc0_n_91;
  wire acc0_n_92;
  wire acc0_n_93;
  wire acc0_n_94;
  wire acc0_n_95;
  wire acc0_n_96;
  wire acc0_n_97;
  wire acc0_n_98;
  wire acc0_n_99;
  wire \acc[47]_i_1_n_0 ;
  wire alive_i_1_n_0;
  wire alive_i_2_n_0;
  wire [5:1]blink_cnt;
  wire \blink_cnt[0]_i_1_n_0 ;
  wire \blink_cnt_reg_n_0_[0] ;
  wire \blink_cnt_reg_n_0_[1] ;
  wire \blink_cnt_reg_n_0_[2] ;
  wire \blink_cnt_reg_n_0_[3] ;
  wire \blink_cnt_reg_n_0_[4] ;
  wire \blink_cnt_reg_n_0_[5] ;
  wire \ch[0]_i_1_n_0 ;
  wire \ch[0]_rep_i_1__0_n_0 ;
  wire \ch[0]_rep_i_1_n_0 ;
  wire \ch[1]_i_1_n_0 ;
  wire \ch[2]_i_1_n_0 ;
  wire \ch_reg[0]_rep__0_n_0 ;
  wire \ch_reg[0]_rep_n_0 ;
  wire \ch_reg_n_0_[0] ;
  wire \ch_reg_n_0_[1] ;
  wire \ch_reg_n_0_[2] ;
  wire channel0;
  wire clip;
  wire clip1_carry__0_i_1_n_0;
  wire clip1_carry__0_i_2_n_0;
  wire clip1_carry__0_n_2;
  wire clip1_carry__0_n_3;
  wire clip1_carry_i_1_n_0;
  wire clip1_carry_i_2_n_0;
  wire clip1_carry_i_3_n_0;
  wire clip1_carry_i_4_n_0;
  wire clip1_carry_i_5_n_0;
  wire clip1_carry_i_6_n_0;
  wire clip1_carry_n_0;
  wire clip1_carry_n_1;
  wire clip1_carry_n_2;
  wire clip1_carry_n_3;
  wire \clip1_inferred__0/i__carry__0_n_2 ;
  wire \clip1_inferred__0/i__carry__0_n_3 ;
  wire \clip1_inferred__0/i__carry_n_0 ;
  wire \clip1_inferred__0/i__carry_n_1 ;
  wire \clip1_inferred__0/i__carry_n_2 ;
  wire \clip1_inferred__0/i__carry_n_3 ;
  wire clip_i_1_n_0;
  wire clk;
  wire \cur[0]_i_1_n_0 ;
  wire \cur[10]_i_1_n_0 ;
  wire \cur[10]_i_2_n_0 ;
  wire \cur[10]_i_4_n_0 ;
  wire \cur[11]_i_1_n_0 ;
  wire \cur[11]_i_2_n_0 ;
  wire \cur[11]_i_4_n_0 ;
  wire \cur[12]_i_1_n_0 ;
  wire \cur[12]_i_2_n_0 ;
  wire \cur[12]_i_4_n_0 ;
  wire \cur[13]_i_1_n_0 ;
  wire \cur[13]_i_2_n_0 ;
  wire \cur[13]_i_4_n_0 ;
  wire \cur[14]_i_1_n_0 ;
  wire \cur[14]_i_2_n_0 ;
  wire \cur[14]_i_4_n_0 ;
  wire \cur[15]_i_1_n_0 ;
  wire \cur[15]_i_2_n_0 ;
  wire \cur[15]_i_4_n_0 ;
  wire \cur[16]_i_1_n_0 ;
  wire \cur[16]_i_2_n_0 ;
  wire \cur[16]_i_4_n_0 ;
  wire \cur[17]_i_1_n_0 ;
  wire \cur[17]_i_2_n_0 ;
  wire \cur[17]_i_4_n_0 ;
  wire \cur[18]_i_1_n_0 ;
  wire \cur[18]_i_2_n_0 ;
  wire \cur[18]_i_4_n_0 ;
  wire \cur[19]_i_1_n_0 ;
  wire \cur[19]_i_2_n_0 ;
  wire \cur[19]_i_4_n_0 ;
  wire \cur[1]_i_1_n_0 ;
  wire \cur[20]_i_1_n_0 ;
  wire \cur[20]_i_2_n_0 ;
  wire \cur[20]_i_4_n_0 ;
  wire \cur[21]_i_1_n_0 ;
  wire \cur[21]_i_2_n_0 ;
  wire \cur[21]_i_4_n_0 ;
  wire \cur[22]_i_1_n_0 ;
  wire \cur[22]_i_2_n_0 ;
  wire \cur[22]_i_4_n_0 ;
  wire \cur[23]_i_1_n_0 ;
  wire \cur[24]_i_1_n_0 ;
  wire \cur[24]_i_2_n_0 ;
  wire \cur[24]_i_4_n_0 ;
  wire \cur[24]_i_6_n_0 ;
  wire \cur[2]_i_1_n_0 ;
  wire \cur[3]_i_1_n_0 ;
  wire \cur[4]_i_1_n_0 ;
  wire \cur[5]_i_1_n_0 ;
  wire \cur[6]_i_1_n_0 ;
  wire \cur[7]_i_1_n_0 ;
  wire \cur[7]_i_2_n_0 ;
  wire \cur[8]_i_1_n_0 ;
  wire \cur[8]_i_2_n_0 ;
  wire \cur[8]_i_4_n_0 ;
  wire \cur[9]_i_1_n_0 ;
  wire \cur[9]_i_2_n_0 ;
  wire \cur[9]_i_4_n_0 ;
  wire [0:0]cur__2;
  wire \cur_reg_n_0_[0] ;
  wire \cur_reg_n_0_[10] ;
  wire \cur_reg_n_0_[11] ;
  wire \cur_reg_n_0_[12] ;
  wire \cur_reg_n_0_[13] ;
  wire \cur_reg_n_0_[14] ;
  wire \cur_reg_n_0_[15] ;
  wire \cur_reg_n_0_[16] ;
  wire \cur_reg_n_0_[17] ;
  wire \cur_reg_n_0_[18] ;
  wire \cur_reg_n_0_[19] ;
  wire \cur_reg_n_0_[1] ;
  wire \cur_reg_n_0_[20] ;
  wire \cur_reg_n_0_[21] ;
  wire \cur_reg_n_0_[22] ;
  wire \cur_reg_n_0_[23] ;
  wire \cur_reg_n_0_[24] ;
  wire \cur_reg_n_0_[2] ;
  wire \cur_reg_n_0_[3] ;
  wire \cur_reg_n_0_[4] ;
  wire \cur_reg_n_0_[5] ;
  wire \cur_reg_n_0_[6] ;
  wire \cur_reg_n_0_[7] ;
  wire \cur_reg_n_0_[8] ;
  wire \cur_reg_n_0_[9] ;
  wire data30;
  wire [4:0]dbg_led;
  wire [31:0]filt_w0;
  wire [31:0]filt_w1;
  wire [31:0]filt_w2;
  wire first;
  wire first_i_1_n_0;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5__0_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire \in_reg[95]_i_1_n_0 ;
  wire \in_reg_reg_n_0_[0] ;
  wire \in_reg_reg_n_0_[10] ;
  wire \in_reg_reg_n_0_[11] ;
  wire \in_reg_reg_n_0_[12] ;
  wire \in_reg_reg_n_0_[13] ;
  wire \in_reg_reg_n_0_[14] ;
  wire \in_reg_reg_n_0_[16] ;
  wire \in_reg_reg_n_0_[17] ;
  wire \in_reg_reg_n_0_[18] ;
  wire \in_reg_reg_n_0_[19] ;
  wire \in_reg_reg_n_0_[1] ;
  wire \in_reg_reg_n_0_[20] ;
  wire \in_reg_reg_n_0_[21] ;
  wire \in_reg_reg_n_0_[22] ;
  wire \in_reg_reg_n_0_[23] ;
  wire \in_reg_reg_n_0_[24] ;
  wire \in_reg_reg_n_0_[25] ;
  wire \in_reg_reg_n_0_[26] ;
  wire \in_reg_reg_n_0_[27] ;
  wire \in_reg_reg_n_0_[28] ;
  wire \in_reg_reg_n_0_[29] ;
  wire \in_reg_reg_n_0_[2] ;
  wire \in_reg_reg_n_0_[30] ;
  wire \in_reg_reg_n_0_[31] ;
  wire \in_reg_reg_n_0_[32] ;
  wire \in_reg_reg_n_0_[33] ;
  wire \in_reg_reg_n_0_[34] ;
  wire \in_reg_reg_n_0_[35] ;
  wire \in_reg_reg_n_0_[36] ;
  wire \in_reg_reg_n_0_[37] ;
  wire \in_reg_reg_n_0_[38] ;
  wire \in_reg_reg_n_0_[39] ;
  wire \in_reg_reg_n_0_[3] ;
  wire \in_reg_reg_n_0_[40] ;
  wire \in_reg_reg_n_0_[41] ;
  wire \in_reg_reg_n_0_[42] ;
  wire \in_reg_reg_n_0_[43] ;
  wire \in_reg_reg_n_0_[44] ;
  wire \in_reg_reg_n_0_[45] ;
  wire \in_reg_reg_n_0_[46] ;
  wire \in_reg_reg_n_0_[47] ;
  wire \in_reg_reg_n_0_[48] ;
  wire \in_reg_reg_n_0_[49] ;
  wire \in_reg_reg_n_0_[4] ;
  wire \in_reg_reg_n_0_[50] ;
  wire \in_reg_reg_n_0_[51] ;
  wire \in_reg_reg_n_0_[52] ;
  wire \in_reg_reg_n_0_[53] ;
  wire \in_reg_reg_n_0_[54] ;
  wire \in_reg_reg_n_0_[55] ;
  wire \in_reg_reg_n_0_[56] ;
  wire \in_reg_reg_n_0_[57] ;
  wire \in_reg_reg_n_0_[58] ;
  wire \in_reg_reg_n_0_[59] ;
  wire \in_reg_reg_n_0_[5] ;
  wire \in_reg_reg_n_0_[60] ;
  wire \in_reg_reg_n_0_[61] ;
  wire \in_reg_reg_n_0_[62] ;
  wire \in_reg_reg_n_0_[63] ;
  wire \in_reg_reg_n_0_[64] ;
  wire \in_reg_reg_n_0_[65] ;
  wire \in_reg_reg_n_0_[66] ;
  wire \in_reg_reg_n_0_[67] ;
  wire \in_reg_reg_n_0_[68] ;
  wire \in_reg_reg_n_0_[69] ;
  wire \in_reg_reg_n_0_[6] ;
  wire \in_reg_reg_n_0_[70] ;
  wire \in_reg_reg_n_0_[71] ;
  wire \in_reg_reg_n_0_[72] ;
  wire \in_reg_reg_n_0_[73] ;
  wire \in_reg_reg_n_0_[74] ;
  wire \in_reg_reg_n_0_[75] ;
  wire \in_reg_reg_n_0_[76] ;
  wire \in_reg_reg_n_0_[77] ;
  wire \in_reg_reg_n_0_[78] ;
  wire \in_reg_reg_n_0_[79] ;
  wire \in_reg_reg_n_0_[7] ;
  wire \in_reg_reg_n_0_[80] ;
  wire \in_reg_reg_n_0_[81] ;
  wire \in_reg_reg_n_0_[82] ;
  wire \in_reg_reg_n_0_[83] ;
  wire \in_reg_reg_n_0_[84] ;
  wire \in_reg_reg_n_0_[85] ;
  wire \in_reg_reg_n_0_[86] ;
  wire \in_reg_reg_n_0_[87] ;
  wire \in_reg_reg_n_0_[88] ;
  wire \in_reg_reg_n_0_[89] ;
  wire \in_reg_reg_n_0_[8] ;
  wire \in_reg_reg_n_0_[90] ;
  wire \in_reg_reg_n_0_[91] ;
  wire \in_reg_reg_n_0_[92] ;
  wire \in_reg_reg_n_0_[93] ;
  wire \in_reg_reg_n_0_[94] ;
  wire \in_reg_reg_n_0_[95] ;
  wire \in_reg_reg_n_0_[9] ;
  wire [31:0]info_in;
  wire [31:0]info_out;
  wire [31:0]info_reg__0;
  wire last_flag;
  wire last_flag_i_1_n_0;
  wire [24:0]operand;
  wire \out_reg[80]_i_1_n_0 ;
  wire \out_reg[81]_i_1_n_0 ;
  wire \out_reg[82]_i_1_n_0 ;
  wire \out_reg[83]_i_1_n_0 ;
  wire \out_reg[84]_i_1_n_0 ;
  wire \out_reg[85]_i_1_n_0 ;
  wire \out_reg[86]_i_1_n_0 ;
  wire \out_reg[87]_i_1_n_0 ;
  wire \out_reg[88]_i_1_n_0 ;
  wire \out_reg[89]_i_1_n_0 ;
  wire \out_reg[90]_i_1_n_0 ;
  wire \out_reg[91]_i_1_n_0 ;
  wire \out_reg[92]_i_1_n_0 ;
  wire \out_reg[93]_i_1_n_0 ;
  wire \out_reg[94]_i_1_n_0 ;
  wire \out_reg[94]_i_2_n_0 ;
  wire \out_reg[95]_i_1_n_0 ;
  wire \out_reg_reg_n_0_[0] ;
  wire \out_reg_reg_n_0_[10] ;
  wire \out_reg_reg_n_0_[11] ;
  wire \out_reg_reg_n_0_[12] ;
  wire \out_reg_reg_n_0_[13] ;
  wire \out_reg_reg_n_0_[14] ;
  wire \out_reg_reg_n_0_[15] ;
  wire \out_reg_reg_n_0_[16] ;
  wire \out_reg_reg_n_0_[17] ;
  wire \out_reg_reg_n_0_[18] ;
  wire \out_reg_reg_n_0_[19] ;
  wire \out_reg_reg_n_0_[1] ;
  wire \out_reg_reg_n_0_[20] ;
  wire \out_reg_reg_n_0_[21] ;
  wire \out_reg_reg_n_0_[22] ;
  wire \out_reg_reg_n_0_[23] ;
  wire \out_reg_reg_n_0_[24] ;
  wire \out_reg_reg_n_0_[25] ;
  wire \out_reg_reg_n_0_[26] ;
  wire \out_reg_reg_n_0_[27] ;
  wire \out_reg_reg_n_0_[28] ;
  wire \out_reg_reg_n_0_[29] ;
  wire \out_reg_reg_n_0_[2] ;
  wire \out_reg_reg_n_0_[30] ;
  wire \out_reg_reg_n_0_[31] ;
  wire \out_reg_reg_n_0_[32] ;
  wire \out_reg_reg_n_0_[33] ;
  wire \out_reg_reg_n_0_[34] ;
  wire \out_reg_reg_n_0_[35] ;
  wire \out_reg_reg_n_0_[36] ;
  wire \out_reg_reg_n_0_[37] ;
  wire \out_reg_reg_n_0_[38] ;
  wire \out_reg_reg_n_0_[39] ;
  wire \out_reg_reg_n_0_[3] ;
  wire \out_reg_reg_n_0_[40] ;
  wire \out_reg_reg_n_0_[41] ;
  wire \out_reg_reg_n_0_[42] ;
  wire \out_reg_reg_n_0_[43] ;
  wire \out_reg_reg_n_0_[44] ;
  wire \out_reg_reg_n_0_[45] ;
  wire \out_reg_reg_n_0_[46] ;
  wire \out_reg_reg_n_0_[47] ;
  wire \out_reg_reg_n_0_[48] ;
  wire \out_reg_reg_n_0_[49] ;
  wire \out_reg_reg_n_0_[4] ;
  wire \out_reg_reg_n_0_[50] ;
  wire \out_reg_reg_n_0_[51] ;
  wire \out_reg_reg_n_0_[52] ;
  wire \out_reg_reg_n_0_[53] ;
  wire \out_reg_reg_n_0_[54] ;
  wire \out_reg_reg_n_0_[55] ;
  wire \out_reg_reg_n_0_[56] ;
  wire \out_reg_reg_n_0_[57] ;
  wire \out_reg_reg_n_0_[58] ;
  wire \out_reg_reg_n_0_[59] ;
  wire \out_reg_reg_n_0_[5] ;
  wire \out_reg_reg_n_0_[60] ;
  wire \out_reg_reg_n_0_[61] ;
  wire \out_reg_reg_n_0_[62] ;
  wire \out_reg_reg_n_0_[63] ;
  wire \out_reg_reg_n_0_[64] ;
  wire \out_reg_reg_n_0_[65] ;
  wire \out_reg_reg_n_0_[66] ;
  wire \out_reg_reg_n_0_[67] ;
  wire \out_reg_reg_n_0_[68] ;
  wire \out_reg_reg_n_0_[69] ;
  wire \out_reg_reg_n_0_[6] ;
  wire \out_reg_reg_n_0_[70] ;
  wire \out_reg_reg_n_0_[71] ;
  wire \out_reg_reg_n_0_[72] ;
  wire \out_reg_reg_n_0_[73] ;
  wire \out_reg_reg_n_0_[74] ;
  wire \out_reg_reg_n_0_[75] ;
  wire \out_reg_reg_n_0_[76] ;
  wire \out_reg_reg_n_0_[77] ;
  wire \out_reg_reg_n_0_[78] ;
  wire \out_reg_reg_n_0_[79] ;
  wire \out_reg_reg_n_0_[7] ;
  wire \out_reg_reg_n_0_[80] ;
  wire \out_reg_reg_n_0_[81] ;
  wire \out_reg_reg_n_0_[82] ;
  wire \out_reg_reg_n_0_[83] ;
  wire \out_reg_reg_n_0_[84] ;
  wire \out_reg_reg_n_0_[85] ;
  wire \out_reg_reg_n_0_[86] ;
  wire \out_reg_reg_n_0_[87] ;
  wire \out_reg_reg_n_0_[88] ;
  wire \out_reg_reg_n_0_[89] ;
  wire \out_reg_reg_n_0_[8] ;
  wire \out_reg_reg_n_0_[90] ;
  wire \out_reg_reg_n_0_[91] ;
  wire \out_reg_reg_n_0_[92] ;
  wire \out_reg_reg_n_0_[93] ;
  wire \out_reg_reg_n_0_[94] ;
  wire \out_reg_reg_n_0_[95] ;
  wire \out_reg_reg_n_0_[9] ;
  wire overrun_i_1_n_0;
  wire p_0_out0;
  wire [47:0]p_1_in;
  wire [95:95]p_3_out;
  wire plusOp_carry__0_i_1_n_0;
  wire plusOp_carry__0_i_2_n_0;
  wire plusOp_carry__0_i_3_n_0;
  wire plusOp_carry__0_i_4_n_0;
  wire plusOp_carry__0_n_0;
  wire plusOp_carry__0_n_1;
  wire plusOp_carry__0_n_2;
  wire plusOp_carry__0_n_3;
  wire plusOp_carry__0_n_4;
  wire plusOp_carry__0_n_5;
  wire plusOp_carry__0_n_6;
  wire plusOp_carry__0_n_7;
  wire plusOp_carry__1_i_1_n_0;
  wire plusOp_carry__1_i_2_n_0;
  wire plusOp_carry__1_i_3_n_0;
  wire plusOp_carry__1_i_4_n_0;
  wire plusOp_carry__1_n_0;
  wire plusOp_carry__1_n_1;
  wire plusOp_carry__1_n_2;
  wire plusOp_carry__1_n_3;
  wire plusOp_carry__1_n_4;
  wire plusOp_carry__1_n_5;
  wire plusOp_carry__1_n_6;
  wire plusOp_carry__1_n_7;
  wire plusOp_carry__2_i_1_n_0;
  wire plusOp_carry__2_i_2_n_0;
  wire plusOp_carry__2_i_3_n_0;
  wire plusOp_carry__2_i_4_n_0;
  wire plusOp_carry__2_n_0;
  wire plusOp_carry__2_n_1;
  wire plusOp_carry__2_n_2;
  wire plusOp_carry__2_n_3;
  wire plusOp_carry__2_n_4;
  wire plusOp_carry__2_n_5;
  wire plusOp_carry__2_n_6;
  wire plusOp_carry__2_n_7;
  wire plusOp_carry__3_i_1_n_0;
  wire plusOp_carry__3_i_2_n_0;
  wire plusOp_carry__3_i_3_n_0;
  wire plusOp_carry__3_n_0;
  wire plusOp_carry__3_n_2;
  wire plusOp_carry__3_n_3;
  wire plusOp_carry__3_n_5;
  wire plusOp_carry__3_n_6;
  wire plusOp_carry__3_n_7;
  wire plusOp_carry_i_1_n_0;
  wire plusOp_carry_i_2_n_0;
  wire plusOp_carry_i_3_n_0;
  wire plusOp_carry_i_4_n_0;
  wire plusOp_carry_n_0;
  wire plusOp_carry_n_1;
  wire plusOp_carry_n_2;
  wire plusOp_carry_n_3;
  wire plusOp_carry_n_4;
  wire plusOp_carry_n_5;
  wire rst;
  wire \sec[0]_i_1_n_0 ;
  wire \sec[0]_rep_i_1__0_n_0 ;
  wire \sec[0]_rep_i_1__1_n_0 ;
  wire \sec[0]_rep_i_1_n_0 ;
  wire \sec_reg[0]_rep__0_n_0 ;
  wire \sec_reg[0]_rep__1_n_0 ;
  wire \sec_reg[0]_rep_n_0 ;
  wire \stale_cnt[0]_i_1_n_0 ;
  wire \stale_cnt[0]_i_3_n_0 ;
  wire \stale_cnt[0]_i_4_n_0 ;
  wire \stale_cnt[0]_i_5_n_0 ;
  wire \stale_cnt[0]_i_6_n_0 ;
  wire \stale_cnt[0]_i_7_n_0 ;
  wire \stale_cnt[12]_i_2_n_0 ;
  wire \stale_cnt[12]_i_3_n_0 ;
  wire \stale_cnt[12]_i_4_n_0 ;
  wire \stale_cnt[12]_i_5_n_0 ;
  wire \stale_cnt[4]_i_2_n_0 ;
  wire \stale_cnt[4]_i_3_n_0 ;
  wire \stale_cnt[4]_i_4_n_0 ;
  wire \stale_cnt[4]_i_5_n_0 ;
  wire \stale_cnt[8]_i_2_n_0 ;
  wire \stale_cnt[8]_i_3_n_0 ;
  wire \stale_cnt[8]_i_4_n_0 ;
  wire \stale_cnt[8]_i_5_n_0 ;
  wire [15:4]stale_cnt_reg;
  wire \stale_cnt_reg[0]_i_2_n_0 ;
  wire \stale_cnt_reg[0]_i_2_n_1 ;
  wire \stale_cnt_reg[0]_i_2_n_2 ;
  wire \stale_cnt_reg[0]_i_2_n_3 ;
  wire \stale_cnt_reg[0]_i_2_n_4 ;
  wire \stale_cnt_reg[0]_i_2_n_5 ;
  wire \stale_cnt_reg[0]_i_2_n_6 ;
  wire \stale_cnt_reg[0]_i_2_n_7 ;
  wire \stale_cnt_reg[12]_i_1_n_1 ;
  wire \stale_cnt_reg[12]_i_1_n_2 ;
  wire \stale_cnt_reg[12]_i_1_n_3 ;
  wire \stale_cnt_reg[12]_i_1_n_4 ;
  wire \stale_cnt_reg[12]_i_1_n_5 ;
  wire \stale_cnt_reg[12]_i_1_n_6 ;
  wire \stale_cnt_reg[12]_i_1_n_7 ;
  wire \stale_cnt_reg[4]_i_1_n_0 ;
  wire \stale_cnt_reg[4]_i_1_n_1 ;
  wire \stale_cnt_reg[4]_i_1_n_2 ;
  wire \stale_cnt_reg[4]_i_1_n_3 ;
  wire \stale_cnt_reg[4]_i_1_n_4 ;
  wire \stale_cnt_reg[4]_i_1_n_5 ;
  wire \stale_cnt_reg[4]_i_1_n_6 ;
  wire \stale_cnt_reg[4]_i_1_n_7 ;
  wire \stale_cnt_reg[8]_i_1_n_0 ;
  wire \stale_cnt_reg[8]_i_1_n_1 ;
  wire \stale_cnt_reg[8]_i_1_n_2 ;
  wire \stale_cnt_reg[8]_i_1_n_3 ;
  wire \stale_cnt_reg[8]_i_1_n_4 ;
  wire \stale_cnt_reg[8]_i_1_n_5 ;
  wire \stale_cnt_reg[8]_i_1_n_6 ;
  wire \stale_cnt_reg[8]_i_1_n_7 ;
  wire \stale_cnt_reg_n_0_[0] ;
  wire \stale_cnt_reg_n_0_[1] ;
  wire \stale_cnt_reg_n_0_[2] ;
  wire \stale_cnt_reg_n_0_[3] ;
  wire stale_i_1_n_0;
  wire stale_i_2_n_0;
  wire stale_i_3_n_0;
  wire stale_i_4_n_0;
  wire stale_i_5_n_0;
  wire [2:0]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[0]_i_2_n_0 ;
  wire \state[0]_rep_i_1__0_n_0 ;
  wire \state[0]_rep_i_1__1_n_0 ;
  wire \state[0]_rep_i_1_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire \state[1]_i_2_n_0 ;
  wire \state[1]_rep_i_1__0_n_0 ;
  wire \state[1]_rep_i_1__1_n_0 ;
  wire \state[1]_rep_i_1_n_0 ;
  wire \state[2]_i_1_n_0 ;
  wire \state[2]_i_2_n_0 ;
  wire \state[2]_i_3_n_0 ;
  wire \state_reg[0]_rep__0_n_0 ;
  wire \state_reg[0]_rep__1_n_0 ;
  wire \state_reg[0]_rep_n_0 ;
  wire \state_reg[1]_rep__0_n_0 ;
  wire \state_reg[1]_rep__1_n_0 ;
  wire \state_reg[1]_rep_n_0 ;
  wire [2:0]term;
  wire \term[0]_i_1_n_0 ;
  wire \term[1]_i_1_n_0 ;
  wire \term[2]_i_1_n_0 ;
  wire [31:0]ts_in;
  wire [31:0]ts_out;
  wire [31:0]ts_reg;
  wire \x1[0][10]_i_1_n_0 ;
  wire \x1[0][10]_i_2_n_0 ;
  wire \x1[0][11]_i_1_n_0 ;
  wire \x1[0][11]_i_2_n_0 ;
  wire \x1[0][12]_i_1_n_0 ;
  wire \x1[0][12]_i_2_n_0 ;
  wire \x1[0][13]_i_1_n_0 ;
  wire \x1[0][13]_i_2_n_0 ;
  wire \x1[0][14]_i_1_n_0 ;
  wire \x1[0][14]_i_2_n_0 ;
  wire \x1[0][15]_i_1_n_0 ;
  wire \x1[0][15]_i_2_n_0 ;
  wire \x1[0][16]_i_1_n_0 ;
  wire \x1[0][16]_i_2_n_0 ;
  wire \x1[0][17]_i_1_n_0 ;
  wire \x1[0][17]_i_2_n_0 ;
  wire \x1[0][18]_i_1_n_0 ;
  wire \x1[0][18]_i_2_n_0 ;
  wire \x1[0][19]_i_1_n_0 ;
  wire \x1[0][19]_i_2_n_0 ;
  wire \x1[0][20]_i_1_n_0 ;
  wire \x1[0][20]_i_2_n_0 ;
  wire \x1[0][21]_i_1_n_0 ;
  wire \x1[0][21]_i_2_n_0 ;
  wire \x1[0][22]_i_1_n_0 ;
  wire \x1[0][22]_i_2_n_0 ;
  wire \x1[0][23]_i_1_n_0 ;
  wire \x1[0][24]_i_1_n_0 ;
  wire \x1[0][24]_i_2_n_0 ;
  wire \x1[0][7]_i_1_n_0 ;
  wire \x1[0][7]_i_2_n_0 ;
  wire \x1[0][7]_i_3_n_0 ;
  wire \x1[0][8]_i_1_n_0 ;
  wire \x1[0][8]_i_2_n_0 ;
  wire \x1[0][9]_i_1_n_0 ;
  wire \x1[0][9]_i_2_n_0 ;
  wire [24:0]\x1[0]__3 ;
  wire \x1[10][10]_i_1_n_0 ;
  wire \x1[10][11]_i_1_n_0 ;
  wire \x1[10][12]_i_1_n_0 ;
  wire \x1[10][13]_i_1_n_0 ;
  wire \x1[10][14]_i_1_n_0 ;
  wire \x1[10][15]_i_1_n_0 ;
  wire \x1[10][16]_i_1_n_0 ;
  wire \x1[10][17]_i_1_n_0 ;
  wire \x1[10][18]_i_1_n_0 ;
  wire \x1[10][19]_i_1_n_0 ;
  wire \x1[10][20]_i_1_n_0 ;
  wire \x1[10][21]_i_1_n_0 ;
  wire \x1[10][22]_i_1_n_0 ;
  wire \x1[10][24]_i_1_n_0 ;
  wire \x1[10][7]_i_1_n_0 ;
  wire \x1[10][7]_i_2_n_0 ;
  wire \x1[10][7]_i_3_n_0 ;
  wire \x1[10][8]_i_1_n_0 ;
  wire \x1[10][9]_i_1_n_0 ;
  wire \x1[11][10]_i_1_n_0 ;
  wire \x1[11][11]_i_1_n_0 ;
  wire \x1[11][12]_i_1_n_0 ;
  wire \x1[11][13]_i_1_n_0 ;
  wire \x1[11][14]_i_1_n_0 ;
  wire \x1[11][15]_i_1_n_0 ;
  wire \x1[11][16]_i_1_n_0 ;
  wire \x1[11][17]_i_1_n_0 ;
  wire \x1[11][18]_i_1_n_0 ;
  wire \x1[11][19]_i_1_n_0 ;
  wire \x1[11][20]_i_1_n_0 ;
  wire \x1[11][21]_i_1_n_0 ;
  wire \x1[11][22]_i_1_n_0 ;
  wire \x1[11][24]_i_1_n_0 ;
  wire \x1[11][7]_i_1_n_0 ;
  wire \x1[11][7]_i_2_n_0 ;
  wire \x1[11][7]_i_3_n_0 ;
  wire \x1[11][8]_i_1_n_0 ;
  wire \x1[11][9]_i_1_n_0 ;
  wire \x1[1][10]_i_1_n_0 ;
  wire \x1[1][11]_i_1_n_0 ;
  wire \x1[1][12]_i_1_n_0 ;
  wire \x1[1][13]_i_1_n_0 ;
  wire \x1[1][14]_i_1_n_0 ;
  wire \x1[1][15]_i_1_n_0 ;
  wire \x1[1][16]_i_1_n_0 ;
  wire \x1[1][17]_i_1_n_0 ;
  wire \x1[1][18]_i_1_n_0 ;
  wire \x1[1][19]_i_1_n_0 ;
  wire \x1[1][20]_i_1_n_0 ;
  wire \x1[1][21]_i_1_n_0 ;
  wire \x1[1][22]_i_1_n_0 ;
  wire \x1[1][24]_i_1_n_0 ;
  wire \x1[1][7]_i_1_n_0 ;
  wire \x1[1][7]_i_2_n_0 ;
  wire \x1[1][7]_i_3_n_0 ;
  wire \x1[1][8]_i_1_n_0 ;
  wire \x1[1][9]_i_1_n_0 ;
  wire \x1[2][10]_i_1_n_0 ;
  wire \x1[2][11]_i_1_n_0 ;
  wire \x1[2][12]_i_1_n_0 ;
  wire \x1[2][13]_i_1_n_0 ;
  wire \x1[2][14]_i_1_n_0 ;
  wire \x1[2][15]_i_1_n_0 ;
  wire \x1[2][16]_i_1_n_0 ;
  wire \x1[2][17]_i_1_n_0 ;
  wire \x1[2][18]_i_1_n_0 ;
  wire \x1[2][19]_i_1_n_0 ;
  wire \x1[2][20]_i_1_n_0 ;
  wire \x1[2][21]_i_1_n_0 ;
  wire \x1[2][22]_i_1_n_0 ;
  wire \x1[2][24]_i_1_n_0 ;
  wire \x1[2][7]_i_1_n_0 ;
  wire \x1[2][7]_i_2_n_0 ;
  wire \x1[2][7]_i_3_n_0 ;
  wire \x1[2][8]_i_1_n_0 ;
  wire \x1[2][9]_i_1_n_0 ;
  wire \x1[3][10]_i_1_n_0 ;
  wire \x1[3][11]_i_1_n_0 ;
  wire \x1[3][12]_i_1_n_0 ;
  wire \x1[3][13]_i_1_n_0 ;
  wire \x1[3][14]_i_1_n_0 ;
  wire \x1[3][15]_i_1_n_0 ;
  wire \x1[3][16]_i_1_n_0 ;
  wire \x1[3][17]_i_1_n_0 ;
  wire \x1[3][18]_i_1_n_0 ;
  wire \x1[3][19]_i_1_n_0 ;
  wire \x1[3][20]_i_1_n_0 ;
  wire \x1[3][21]_i_1_n_0 ;
  wire \x1[3][22]_i_1_n_0 ;
  wire \x1[3][24]_i_1_n_0 ;
  wire \x1[3][7]_i_1_n_0 ;
  wire \x1[3][7]_i_2_n_0 ;
  wire \x1[3][7]_i_3_n_0 ;
  wire \x1[3][7]_i_4_n_0 ;
  wire \x1[3][8]_i_1_n_0 ;
  wire \x1[3][9]_i_1_n_0 ;
  wire \x1[4][10]_i_1_n_0 ;
  wire \x1[4][11]_i_1_n_0 ;
  wire \x1[4][12]_i_1_n_0 ;
  wire \x1[4][13]_i_1_n_0 ;
  wire \x1[4][14]_i_1_n_0 ;
  wire \x1[4][15]_i_1_n_0 ;
  wire \x1[4][16]_i_1_n_0 ;
  wire \x1[4][17]_i_1_n_0 ;
  wire \x1[4][18]_i_1_n_0 ;
  wire \x1[4][19]_i_1_n_0 ;
  wire \x1[4][20]_i_1_n_0 ;
  wire \x1[4][21]_i_1_n_0 ;
  wire \x1[4][22]_i_1_n_0 ;
  wire \x1[4][24]_i_1_n_0 ;
  wire \x1[4][7]_i_1_n_0 ;
  wire \x1[4][7]_i_2_n_0 ;
  wire \x1[4][7]_i_3_n_0 ;
  wire \x1[4][8]_i_1_n_0 ;
  wire \x1[4][9]_i_1_n_0 ;
  wire \x1[5][10]_i_1_n_0 ;
  wire \x1[5][11]_i_1_n_0 ;
  wire \x1[5][12]_i_1_n_0 ;
  wire \x1[5][13]_i_1_n_0 ;
  wire \x1[5][14]_i_1_n_0 ;
  wire \x1[5][15]_i_1_n_0 ;
  wire \x1[5][16]_i_1_n_0 ;
  wire \x1[5][17]_i_1_n_0 ;
  wire \x1[5][18]_i_1_n_0 ;
  wire \x1[5][19]_i_1_n_0 ;
  wire \x1[5][20]_i_1_n_0 ;
  wire \x1[5][21]_i_1_n_0 ;
  wire \x1[5][22]_i_1_n_0 ;
  wire \x1[5][24]_i_1_n_0 ;
  wire \x1[5][7]_i_1_n_0 ;
  wire \x1[5][7]_i_2_n_0 ;
  wire \x1[5][7]_i_3_n_0 ;
  wire \x1[5][8]_i_1_n_0 ;
  wire \x1[5][9]_i_1_n_0 ;
  wire \x1[6][10]_i_1_n_0 ;
  wire \x1[6][11]_i_1_n_0 ;
  wire \x1[6][12]_i_1_n_0 ;
  wire \x1[6][13]_i_1_n_0 ;
  wire \x1[6][14]_i_1_n_0 ;
  wire \x1[6][15]_i_1_n_0 ;
  wire \x1[6][16]_i_1_n_0 ;
  wire \x1[6][17]_i_1_n_0 ;
  wire \x1[6][18]_i_1_n_0 ;
  wire \x1[6][19]_i_1_n_0 ;
  wire \x1[6][20]_i_1_n_0 ;
  wire \x1[6][21]_i_1_n_0 ;
  wire \x1[6][22]_i_1_n_0 ;
  wire \x1[6][24]_i_1_n_0 ;
  wire \x1[6][7]_i_1_n_0 ;
  wire \x1[6][7]_i_2_n_0 ;
  wire \x1[6][7]_i_3_n_0 ;
  wire \x1[6][8]_i_1_n_0 ;
  wire \x1[6][9]_i_1_n_0 ;
  wire \x1[7][10]_i_1_n_0 ;
  wire \x1[7][11]_i_1_n_0 ;
  wire \x1[7][12]_i_1_n_0 ;
  wire \x1[7][13]_i_1_n_0 ;
  wire \x1[7][14]_i_1_n_0 ;
  wire \x1[7][15]_i_1_n_0 ;
  wire \x1[7][16]_i_1_n_0 ;
  wire \x1[7][17]_i_1_n_0 ;
  wire \x1[7][18]_i_1_n_0 ;
  wire \x1[7][19]_i_1_n_0 ;
  wire \x1[7][20]_i_1_n_0 ;
  wire \x1[7][21]_i_1_n_0 ;
  wire \x1[7][22]_i_1_n_0 ;
  wire \x1[7][24]_i_1_n_0 ;
  wire \x1[7][7]_i_1_n_0 ;
  wire \x1[7][7]_i_2_n_0 ;
  wire \x1[7][7]_i_3_n_0 ;
  wire \x1[7][8]_i_1_n_0 ;
  wire \x1[7][9]_i_1_n_0 ;
  wire \x1[8][10]_i_1_n_0 ;
  wire \x1[8][11]_i_1_n_0 ;
  wire \x1[8][12]_i_1_n_0 ;
  wire \x1[8][13]_i_1_n_0 ;
  wire \x1[8][14]_i_1_n_0 ;
  wire \x1[8][15]_i_1_n_0 ;
  wire \x1[8][16]_i_1_n_0 ;
  wire \x1[8][17]_i_1_n_0 ;
  wire \x1[8][18]_i_1_n_0 ;
  wire \x1[8][19]_i_1_n_0 ;
  wire \x1[8][20]_i_1_n_0 ;
  wire \x1[8][21]_i_1_n_0 ;
  wire \x1[8][22]_i_1_n_0 ;
  wire \x1[8][24]_i_1_n_0 ;
  wire \x1[8][7]_i_1_n_0 ;
  wire \x1[8][7]_i_2_n_0 ;
  wire \x1[8][7]_i_3_n_0 ;
  wire \x1[8][8]_i_1_n_0 ;
  wire \x1[8][9]_i_1_n_0 ;
  wire \x1[9][10]_i_1_n_0 ;
  wire \x1[9][11]_i_1_n_0 ;
  wire \x1[9][12]_i_1_n_0 ;
  wire \x1[9][13]_i_1_n_0 ;
  wire \x1[9][14]_i_1_n_0 ;
  wire \x1[9][15]_i_1_n_0 ;
  wire \x1[9][16]_i_1_n_0 ;
  wire \x1[9][17]_i_1_n_0 ;
  wire \x1[9][18]_i_1_n_0 ;
  wire \x1[9][19]_i_1_n_0 ;
  wire \x1[9][20]_i_1_n_0 ;
  wire \x1[9][21]_i_1_n_0 ;
  wire \x1[9][22]_i_1_n_0 ;
  wire \x1[9][24]_i_1_n_0 ;
  wire \x1[9][7]_i_1_n_0 ;
  wire \x1[9][7]_i_2_n_0 ;
  wire \x1[9][7]_i_3_n_0 ;
  wire \x1[9][8]_i_1_n_0 ;
  wire \x1[9][9]_i_1_n_0 ;
  wire [24:0]\x1_reg[0]_0 ;
  wire [24:0]\x1_reg[10]_10 ;
  wire [24:0]\x1_reg[11]_11 ;
  wire [24:0]\x1_reg[1]_1 ;
  wire [24:0]\x1_reg[2]_2 ;
  wire [24:0]\x1_reg[3]_3 ;
  wire [24:0]\x1_reg[4]_4 ;
  wire [24:0]\x1_reg[5]_5 ;
  wire [24:0]\x1_reg[6]_6 ;
  wire [24:0]\x1_reg[7]_7 ;
  wire [24:0]\x1_reg[8]_8 ;
  wire [24:0]\x1_reg[9]_9 ;
  wire \x2[0][0]_i_2_n_0 ;
  wire \x2[0][0]_i_3_n_0 ;
  wire \x2[0][0]_i_4_n_0 ;
  wire \x2[0][10]_i_1_n_0 ;
  wire \x2[0][10]_i_3_n_0 ;
  wire \x2[0][10]_i_4_n_0 ;
  wire \x2[0][10]_i_5_n_0 ;
  wire \x2[0][11]_i_1_n_0 ;
  wire \x2[0][11]_i_3_n_0 ;
  wire \x2[0][11]_i_4_n_0 ;
  wire \x2[0][11]_i_5_n_0 ;
  wire \x2[0][12]_i_1_n_0 ;
  wire \x2[0][12]_i_3_n_0 ;
  wire \x2[0][12]_i_4_n_0 ;
  wire \x2[0][12]_i_5_n_0 ;
  wire \x2[0][13]_i_1_n_0 ;
  wire \x2[0][13]_i_3_n_0 ;
  wire \x2[0][13]_i_4_n_0 ;
  wire \x2[0][13]_i_5_n_0 ;
  wire \x2[0][14]_i_1_n_0 ;
  wire \x2[0][14]_i_3_n_0 ;
  wire \x2[0][14]_i_4_n_0 ;
  wire \x2[0][14]_i_5_n_0 ;
  wire \x2[0][15]_i_1_n_0 ;
  wire \x2[0][15]_i_3_n_0 ;
  wire \x2[0][15]_i_4_n_0 ;
  wire \x2[0][15]_i_5_n_0 ;
  wire \x2[0][16]_i_1_n_0 ;
  wire \x2[0][16]_i_3_n_0 ;
  wire \x2[0][16]_i_4_n_0 ;
  wire \x2[0][16]_i_5_n_0 ;
  wire \x2[0][17]_i_1_n_0 ;
  wire \x2[0][17]_i_3_n_0 ;
  wire \x2[0][17]_i_4_n_0 ;
  wire \x2[0][17]_i_5_n_0 ;
  wire \x2[0][18]_i_1_n_0 ;
  wire \x2[0][18]_i_3_n_0 ;
  wire \x2[0][18]_i_4_n_0 ;
  wire \x2[0][18]_i_5_n_0 ;
  wire \x2[0][19]_i_1_n_0 ;
  wire \x2[0][19]_i_3_n_0 ;
  wire \x2[0][19]_i_4_n_0 ;
  wire \x2[0][19]_i_5_n_0 ;
  wire \x2[0][1]_i_2_n_0 ;
  wire \x2[0][1]_i_3_n_0 ;
  wire \x2[0][1]_i_4_n_0 ;
  wire \x2[0][20]_i_1_n_0 ;
  wire \x2[0][20]_i_3_n_0 ;
  wire \x2[0][20]_i_4_n_0 ;
  wire \x2[0][20]_i_5_n_0 ;
  wire \x2[0][21]_i_1_n_0 ;
  wire \x2[0][21]_i_3_n_0 ;
  wire \x2[0][21]_i_4_n_0 ;
  wire \x2[0][21]_i_5_n_0 ;
  wire \x2[0][22]_i_1_n_0 ;
  wire \x2[0][22]_i_3_n_0 ;
  wire \x2[0][22]_i_4_n_0 ;
  wire \x2[0][22]_i_5_n_0 ;
  wire \x2[0][23]_i_1_n_0 ;
  wire \x2[0][23]_i_3_n_0 ;
  wire \x2[0][23]_i_4_n_0 ;
  wire \x2[0][23]_i_5_n_0 ;
  wire \x2[0][24]_i_1_n_0 ;
  wire \x2[0][24]_i_3_n_0 ;
  wire \x2[0][24]_i_4_n_0 ;
  wire \x2[0][24]_i_5_n_0 ;
  wire \x2[0][2]_i_2_n_0 ;
  wire \x2[0][2]_i_3_n_0 ;
  wire \x2[0][2]_i_4_n_0 ;
  wire \x2[0][3]_i_2_n_0 ;
  wire \x2[0][3]_i_3_n_0 ;
  wire \x2[0][3]_i_4_n_0 ;
  wire \x2[0][4]_i_2_n_0 ;
  wire \x2[0][4]_i_3_n_0 ;
  wire \x2[0][4]_i_4_n_0 ;
  wire \x2[0][5]_i_2_n_0 ;
  wire \x2[0][5]_i_3_n_0 ;
  wire \x2[0][5]_i_4_n_0 ;
  wire \x2[0][6]_i_2_n_0 ;
  wire \x2[0][6]_i_3_n_0 ;
  wire \x2[0][6]_i_4_n_0 ;
  wire \x2[0][7]_i_2_n_0 ;
  wire \x2[0][7]_i_3_n_0 ;
  wire \x2[0][7]_i_4_n_0 ;
  wire \x2[0][8]_i_1_n_0 ;
  wire \x2[0][8]_i_3_n_0 ;
  wire \x2[0][8]_i_4_n_0 ;
  wire \x2[0][8]_i_5_n_0 ;
  wire \x2[0][9]_i_1_n_0 ;
  wire \x2[0][9]_i_3_n_0 ;
  wire \x2[0][9]_i_4_n_0 ;
  wire \x2[0][9]_i_5_n_0 ;
  wire [24:0]\x2[0]__16 ;
  wire [24:0]\x2_reg[0]_12 ;
  wire [24:0]\x2_reg[10]_22 ;
  wire [24:0]\x2_reg[11]_23 ;
  wire [24:0]\x2_reg[1]_13 ;
  wire [24:0]\x2_reg[2]_14 ;
  wire [24:0]\x2_reg[3]_15 ;
  wire [24:0]\x2_reg[4]_16 ;
  wire [24:0]\x2_reg[5]_17 ;
  wire [24:0]\x2_reg[6]_18 ;
  wire [24:0]\x2_reg[7]_19 ;
  wire [24:0]\x2_reg[8]_20 ;
  wire [24:0]\x2_reg[9]_21 ;
  wire \y1[0][10]_i_1_n_0 ;
  wire \y1[0][11]_i_1_n_0 ;
  wire \y1[0][12]_i_1_n_0 ;
  wire \y1[0][13]_i_1_n_0 ;
  wire \y1[0][14]_i_1_n_0 ;
  wire \y1[0][15]_i_1_n_0 ;
  wire \y1[0][16]_i_1_n_0 ;
  wire \y1[0][17]_i_1_n_0 ;
  wire \y1[0][18]_i_1_n_0 ;
  wire \y1[0][19]_i_1_n_0 ;
  wire \y1[0][20]_i_1_n_0 ;
  wire \y1[0][21]_i_1_n_0 ;
  wire \y1[0][22]_i_1_n_0 ;
  wire \y1[0][23]_i_1_n_0 ;
  wire \y1[0][24]_i_1_n_0 ;
  wire \y1[0][8]_i_1_n_0 ;
  wire \y1[0][9]_i_1_n_0 ;
  wire [24:0]\y1[0]__16 ;
  wire y1_carry__0_i_1_n_0;
  wire y1_carry__0_i_2_n_0;
  wire y1_carry__0_i_3_n_0;
  wire y1_carry__0_i_4_n_0;
  wire y1_carry__0_n_0;
  wire y1_carry__0_n_1;
  wire y1_carry__0_n_2;
  wire y1_carry__0_n_3;
  wire y1_carry__1_i_1_n_0;
  wire y1_carry__1_i_2_n_0;
  wire y1_carry__1_i_3_n_0;
  wire y1_carry__1_i_4_n_0;
  wire y1_carry__1_n_0;
  wire y1_carry__1_n_1;
  wire y1_carry__1_n_2;
  wire y1_carry__1_n_3;
  wire y1_carry_i_1_n_0;
  wire y1_carry_i_2_n_0;
  wire y1_carry_i_3_n_0;
  wire y1_carry_i_4_n_0;
  wire y1_carry_i_5_n_0;
  wire y1_carry_i_6_n_0;
  wire y1_carry_i_7_n_0;
  wire y1_carry_i_8_n_0;
  wire y1_carry_n_0;
  wire y1_carry_n_1;
  wire y1_carry_n_2;
  wire y1_carry_n_3;
  wire \y1_inferred__0/i__carry__0_n_0 ;
  wire \y1_inferred__0/i__carry__0_n_1 ;
  wire \y1_inferred__0/i__carry__0_n_2 ;
  wire \y1_inferred__0/i__carry__0_n_3 ;
  wire \y1_inferred__0/i__carry__1_n_0 ;
  wire \y1_inferred__0/i__carry__1_n_1 ;
  wire \y1_inferred__0/i__carry__1_n_2 ;
  wire \y1_inferred__0/i__carry__1_n_3 ;
  wire \y1_inferred__0/i__carry_n_0 ;
  wire \y1_inferred__0/i__carry_n_1 ;
  wire \y1_inferred__0/i__carry_n_2 ;
  wire \y1_inferred__0/i__carry_n_3 ;
  wire [24:0]\y1_reg[0]_24 ;
  wire [24:0]\y1_reg[10]_34 ;
  wire [24:0]\y1_reg[11]_35 ;
  wire [24:0]\y1_reg[1]_25 ;
  wire [24:0]\y1_reg[2]_26 ;
  wire [24:0]\y1_reg[3]_27 ;
  wire [24:0]\y1_reg[4]_28 ;
  wire [24:0]\y1_reg[5]_29 ;
  wire [24:0]\y1_reg[6]_30 ;
  wire [24:0]\y1_reg[7]_31 ;
  wire [24:0]\y1_reg[8]_32 ;
  wire [24:0]\y1_reg[9]_33 ;
  wire \y2[0][0]_i_2_n_0 ;
  wire \y2[0][0]_i_3_n_0 ;
  wire \y2[0][0]_i_4_n_0 ;
  wire \y2[0][10]_i_1_n_0 ;
  wire \y2[0][10]_i_3_n_0 ;
  wire \y2[0][10]_i_4_n_0 ;
  wire \y2[0][10]_i_5_n_0 ;
  wire \y2[0][11]_i_1_n_0 ;
  wire \y2[0][11]_i_3_n_0 ;
  wire \y2[0][11]_i_4_n_0 ;
  wire \y2[0][11]_i_5_n_0 ;
  wire \y2[0][12]_i_1_n_0 ;
  wire \y2[0][12]_i_3_n_0 ;
  wire \y2[0][12]_i_4_n_0 ;
  wire \y2[0][12]_i_5_n_0 ;
  wire \y2[0][13]_i_1_n_0 ;
  wire \y2[0][13]_i_3_n_0 ;
  wire \y2[0][13]_i_4_n_0 ;
  wire \y2[0][13]_i_5_n_0 ;
  wire \y2[0][14]_i_1_n_0 ;
  wire \y2[0][14]_i_3_n_0 ;
  wire \y2[0][14]_i_4_n_0 ;
  wire \y2[0][14]_i_5_n_0 ;
  wire \y2[0][15]_i_1_n_0 ;
  wire \y2[0][15]_i_3_n_0 ;
  wire \y2[0][15]_i_4_n_0 ;
  wire \y2[0][15]_i_5_n_0 ;
  wire \y2[0][16]_i_1_n_0 ;
  wire \y2[0][16]_i_3_n_0 ;
  wire \y2[0][16]_i_4_n_0 ;
  wire \y2[0][16]_i_5_n_0 ;
  wire \y2[0][17]_i_1_n_0 ;
  wire \y2[0][17]_i_3_n_0 ;
  wire \y2[0][17]_i_4_n_0 ;
  wire \y2[0][17]_i_5_n_0 ;
  wire \y2[0][18]_i_1_n_0 ;
  wire \y2[0][18]_i_3_n_0 ;
  wire \y2[0][18]_i_4_n_0 ;
  wire \y2[0][18]_i_5_n_0 ;
  wire \y2[0][19]_i_1_n_0 ;
  wire \y2[0][19]_i_3_n_0 ;
  wire \y2[0][19]_i_4_n_0 ;
  wire \y2[0][19]_i_5_n_0 ;
  wire \y2[0][1]_i_2_n_0 ;
  wire \y2[0][1]_i_3_n_0 ;
  wire \y2[0][1]_i_4_n_0 ;
  wire \y2[0][20]_i_1_n_0 ;
  wire \y2[0][20]_i_3_n_0 ;
  wire \y2[0][20]_i_4_n_0 ;
  wire \y2[0][20]_i_5_n_0 ;
  wire \y2[0][21]_i_1_n_0 ;
  wire \y2[0][21]_i_3_n_0 ;
  wire \y2[0][21]_i_4_n_0 ;
  wire \y2[0][21]_i_5_n_0 ;
  wire \y2[0][22]_i_1_n_0 ;
  wire \y2[0][22]_i_3_n_0 ;
  wire \y2[0][22]_i_4_n_0 ;
  wire \y2[0][22]_i_5_n_0 ;
  wire \y2[0][23]_i_1_n_0 ;
  wire \y2[0][23]_i_3_n_0 ;
  wire \y2[0][23]_i_4_n_0 ;
  wire \y2[0][23]_i_5_n_0 ;
  wire \y2[0][24]_i_1_n_0 ;
  wire \y2[0][24]_i_3_n_0 ;
  wire \y2[0][24]_i_4_n_0 ;
  wire \y2[0][24]_i_5_n_0 ;
  wire \y2[0][2]_i_2_n_0 ;
  wire \y2[0][2]_i_3_n_0 ;
  wire \y2[0][2]_i_4_n_0 ;
  wire \y2[0][3]_i_2_n_0 ;
  wire \y2[0][3]_i_3_n_0 ;
  wire \y2[0][3]_i_4_n_0 ;
  wire \y2[0][4]_i_2_n_0 ;
  wire \y2[0][4]_i_3_n_0 ;
  wire \y2[0][4]_i_4_n_0 ;
  wire \y2[0][5]_i_2_n_0 ;
  wire \y2[0][5]_i_3_n_0 ;
  wire \y2[0][5]_i_4_n_0 ;
  wire \y2[0][6]_i_2_n_0 ;
  wire \y2[0][6]_i_3_n_0 ;
  wire \y2[0][6]_i_4_n_0 ;
  wire \y2[0][7]_i_2_n_0 ;
  wire \y2[0][7]_i_3_n_0 ;
  wire \y2[0][7]_i_4_n_0 ;
  wire \y2[0][8]_i_1_n_0 ;
  wire \y2[0][8]_i_3_n_0 ;
  wire \y2[0][8]_i_4_n_0 ;
  wire \y2[0][8]_i_5_n_0 ;
  wire \y2[0][9]_i_1_n_0 ;
  wire \y2[0][9]_i_3_n_0 ;
  wire \y2[0][9]_i_4_n_0 ;
  wire \y2[0][9]_i_5_n_0 ;
  wire [24:0]\y2[0]__16 ;
  wire [24:0]\y2_reg[0]_36 ;
  wire [24:0]\y2_reg[10]_46 ;
  wire [24:0]\y2_reg[11]_47 ;
  wire [24:0]\y2_reg[1]_37 ;
  wire [24:0]\y2_reg[2]_38 ;
  wire [24:0]\y2_reg[3]_39 ;
  wire [24:0]\y2_reg[4]_40 ;
  wire [24:0]\y2_reg[5]_41 ;
  wire [24:0]\y2_reg[6]_42 ;
  wire [24:0]\y2_reg[7]_43 ;
  wire [24:0]\y2_reg[8]_44 ;
  wire [24:0]\y2_reg[9]_45 ;
  wire [1:0]NLW_ARG_carry_O_UNCONNECTED;
  wire [3:1]NLW_ARG_carry__7_CO_UNCONNECTED;
  wire [3:2]NLW_ARG_carry__7_O_UNCONNECTED;
  wire NLW_acc0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_acc0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_acc0_OVERFLOW_UNCONNECTED;
  wire NLW_acc0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_acc0_PATTERNDETECT_UNCONNECTED;
  wire NLW_acc0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_acc0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_acc0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_acc0_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_acc0_PCOUT_UNCONNECTED;
  wire [3:0]NLW_clip1_carry_O_UNCONNECTED;
  wire [3:2]NLW_clip1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_clip1_carry__0_O_UNCONNECTED;
  wire [3:0]\NLW_clip1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:2]\NLW_clip1_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_clip1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [1:0]NLW_plusOp_carry_O_UNCONNECTED;
  wire [2:2]NLW_plusOp_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_plusOp_carry__3_O_UNCONNECTED;
  wire [3:3]\NLW_stale_cnt_reg[12]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_y1_carry_O_UNCONNECTED;
  wire [3:0]NLW_y1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_y1_carry__1_O_UNCONNECTED;
  wire [3:0]\NLW_y1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_y1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_y1_inferred__0/i__carry__1_O_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry
       (.CI(1'b0),
        .CO({ARG_carry_n_0,ARG_carry_n_1,ARG_carry_n_2,ARG_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,acc[15],1'b0}),
        .O({ARG_carry_n_4,ARG_carry_n_5,NLW_ARG_carry_O_UNCONNECTED[1:0]}),
        .S({acc[17:16],ARG_carry_i_1_n_0,acc[14]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__0
       (.CI(ARG_carry_n_0),
        .CO({ARG_carry__0_n_0,ARG_carry__0_n_1,ARG_carry__0_n_2,ARG_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__0_n_4,ARG_carry__0_n_5,ARG_carry__0_n_6,ARG_carry__0_n_7}),
        .S(acc[21:18]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__1
       (.CI(ARG_carry__0_n_0),
        .CO({ARG_carry__1_n_0,ARG_carry__1_n_1,ARG_carry__1_n_2,ARG_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__1_n_4,ARG_carry__1_n_5,ARG_carry__1_n_6,ARG_carry__1_n_7}),
        .S(acc[25:22]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__2
       (.CI(ARG_carry__1_n_0),
        .CO({ARG_carry__2_n_0,ARG_carry__2_n_1,ARG_carry__2_n_2,ARG_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__2_n_4,ARG_carry__2_n_5,ARG_carry__2_n_6,ARG_carry__2_n_7}),
        .S(acc[29:26]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__3
       (.CI(ARG_carry__2_n_0),
        .CO({ARG_carry__3_n_0,ARG_carry__3_n_1,ARG_carry__3_n_2,ARG_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__3_n_4,ARG_carry__3_n_5,ARG_carry__3_n_6,ARG_carry__3_n_7}),
        .S(acc[33:30]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__4
       (.CI(ARG_carry__3_n_0),
        .CO({ARG_carry__4_n_0,ARG_carry__4_n_1,ARG_carry__4_n_2,ARG_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__4_n_4,ARG_carry__4_n_5,ARG_carry__4_n_6,ARG_carry__4_n_7}),
        .S(acc[37:34]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__5
       (.CI(ARG_carry__4_n_0),
        .CO({ARG_carry__5_n_0,ARG_carry__5_n_1,ARG_carry__5_n_2,ARG_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__5_n_4,ARG_carry__5_n_5,ARG_carry__5_n_6,ARG_carry__5_n_7}),
        .S(acc[41:38]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__6
       (.CI(ARG_carry__5_n_0),
        .CO({ARG_carry__6_n_0,ARG_carry__6_n_1,ARG_carry__6_n_2,ARG_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({ARG_carry__6_n_4,ARG_carry__6_n_5,ARG_carry__6_n_6,ARG_carry__6_n_7}),
        .S(acc[45:42]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ARG_carry__7
       (.CI(ARG_carry__6_n_0),
        .CO({NLW_ARG_carry__7_CO_UNCONNECTED[3:1],ARG_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_ARG_carry__7_O_UNCONNECTED[3:2],p_0_out0,ARG_carry__7_n_7}),
        .S({1'b0,1'b0,acc[47:46]}));
  LUT1 #(
    .INIT(2'h1)) 
    ARG_carry_i_1
       (.I0(acc[15]),
        .O(ARG_carry_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    acc0
       (.A({operand[24],operand[24],operand[24],operand[24],operand[24],operand}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_acc0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({term[2],\COEFS[0][0]_48 [16:13],acc0_i_5_n_0,\COEFS[0][0]_48 [11],acc0_i_7_n_0,\COEFS[0][0]_48 [9:4],\COEFS[0][0]_48 [9],\COEFS[0][0]_48 [2:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_acc0_BCOUT_UNCONNECTED[17:0]),
        .C(acc),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_acc0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_acc0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_acc0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_acc0_OVERFLOW_UNCONNECTED),
        .P({acc0_n_58,acc0_n_59,acc0_n_60,acc0_n_61,acc0_n_62,acc0_n_63,acc0_n_64,acc0_n_65,acc0_n_66,acc0_n_67,acc0_n_68,acc0_n_69,acc0_n_70,acc0_n_71,acc0_n_72,acc0_n_73,acc0_n_74,acc0_n_75,acc0_n_76,acc0_n_77,acc0_n_78,acc0_n_79,acc0_n_80,acc0_n_81,acc0_n_82,acc0_n_83,acc0_n_84,acc0_n_85,acc0_n_86,acc0_n_87,acc0_n_88,acc0_n_89,acc0_n_90,acc0_n_91,acc0_n_92,acc0_n_93,acc0_n_94,acc0_n_95,acc0_n_96,acc0_n_97,acc0_n_98,acc0_n_99,acc0_n_100,acc0_n_101,acc0_n_102,acc0_n_103,acc0_n_104,acc0_n_105}),
        .PATTERNBDETECT(NLW_acc0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_acc0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_acc0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_acc0_UNDERFLOW_UNCONNECTED));
  LUT4 #(
    .INIT(16'hEAAA)) 
    acc0_i_1
       (.I0(term[2]),
        .I1(term[0]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[1]),
        .O(\COEFS[0][0]_48 [16]));
  LUT4 #(
    .INIT(16'hEEAE)) 
    acc0_i_10
       (.I0(term[2]),
        .I1(term[0]),
        .I2(term[1]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_100
       (.I0(acc0_i_198_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_199_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_200_n_0),
        .O(\x2[0]__16 [22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_101
       (.I0(\y2_reg[11]_47 [22]),
        .I1(\y2_reg[10]_46 [22]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [22]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [22]),
        .O(acc0_i_101_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_102
       (.I0(\y2_reg[7]_43 [22]),
        .I1(\y2_reg[6]_42 [22]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [22]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [22]),
        .O(acc0_i_102_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_103
       (.I0(\y2_reg[3]_39 [22]),
        .I1(\y2_reg[2]_38 [22]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [22]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [22]),
        .O(acc0_i_103_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_104
       (.I0(acc0_i_201_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_202_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_203_n_0),
        .O(\x2[0]__16 [21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_105
       (.I0(\y2_reg[11]_47 [21]),
        .I1(\y2_reg[10]_46 [21]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [21]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [21]),
        .O(acc0_i_105_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_106
       (.I0(\y2_reg[7]_43 [21]),
        .I1(\y2_reg[6]_42 [21]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [21]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [21]),
        .O(acc0_i_106_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_107
       (.I0(\y2_reg[3]_39 [21]),
        .I1(\y2_reg[2]_38 [21]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [21]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [21]),
        .O(acc0_i_107_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_108
       (.I0(acc0_i_204_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_205_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_206_n_0),
        .O(\x2[0]__16 [20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_109
       (.I0(\y2_reg[11]_47 [20]),
        .I1(\y2_reg[10]_46 [20]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [20]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [20]),
        .O(acc0_i_109_n_0));
  LUT4 #(
    .INIT(16'h4B5F)) 
    acc0_i_11
       (.I0(term[2]),
        .I1(term[1]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[0]),
        .O(\COEFS[0][0]_48 [6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_110
       (.I0(\y2_reg[7]_43 [20]),
        .I1(\y2_reg[6]_42 [20]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [20]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [20]),
        .O(acc0_i_110_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_111
       (.I0(\y2_reg[3]_39 [20]),
        .I1(\y2_reg[2]_38 [20]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [20]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [20]),
        .O(acc0_i_111_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_112
       (.I0(acc0_i_207_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_208_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_209_n_0),
        .O(\x2[0]__16 [19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_113
       (.I0(\y2_reg[11]_47 [19]),
        .I1(\y2_reg[10]_46 [19]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [19]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [19]),
        .O(acc0_i_113_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_114
       (.I0(\y2_reg[7]_43 [19]),
        .I1(\y2_reg[6]_42 [19]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [19]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [19]),
        .O(acc0_i_114_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_115
       (.I0(\y2_reg[3]_39 [19]),
        .I1(\y2_reg[2]_38 [19]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [19]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [19]),
        .O(acc0_i_115_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_116
       (.I0(acc0_i_210_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_211_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_212_n_0),
        .O(\x2[0]__16 [18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_117
       (.I0(\y2_reg[11]_47 [18]),
        .I1(\y2_reg[10]_46 [18]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [18]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [18]),
        .O(acc0_i_117_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_118
       (.I0(\y2_reg[7]_43 [18]),
        .I1(\y2_reg[6]_42 [18]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [18]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [18]),
        .O(acc0_i_118_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_119
       (.I0(\y2_reg[3]_39 [18]),
        .I1(\y2_reg[2]_38 [18]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [18]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [18]),
        .O(acc0_i_119_n_0));
  LUT3 #(
    .INIT(8'hFB)) 
    acc0_i_12
       (.I0(term[2]),
        .I1(\sec_reg[0]_rep_n_0 ),
        .I2(term[0]),
        .O(\COEFS[0][0]_48 [5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_120
       (.I0(acc0_i_213_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_214_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_215_n_0),
        .O(\x2[0]__16 [17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_121
       (.I0(\y2_reg[11]_47 [17]),
        .I1(\y2_reg[10]_46 [17]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [17]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [17]),
        .O(acc0_i_121_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_122
       (.I0(\y2_reg[7]_43 [17]),
        .I1(\y2_reg[6]_42 [17]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [17]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [17]),
        .O(acc0_i_122_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_123
       (.I0(\y2_reg[3]_39 [17]),
        .I1(\y2_reg[2]_38 [17]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [17]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [17]),
        .O(acc0_i_123_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_124
       (.I0(acc0_i_216_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_217_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_218_n_0),
        .O(\x2[0]__16 [16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_125
       (.I0(\y2_reg[11]_47 [16]),
        .I1(\y2_reg[10]_46 [16]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [16]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [16]),
        .O(acc0_i_125_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_126
       (.I0(\y2_reg[7]_43 [16]),
        .I1(\y2_reg[6]_42 [16]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [16]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [16]),
        .O(acc0_i_126_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_127
       (.I0(\y2_reg[3]_39 [16]),
        .I1(\y2_reg[2]_38 [16]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [16]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [16]),
        .O(acc0_i_127_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_128
       (.I0(acc0_i_219_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_220_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_221_n_0),
        .O(\x2[0]__16 [15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_129
       (.I0(\y2_reg[11]_47 [15]),
        .I1(\y2_reg[10]_46 [15]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [15]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [15]),
        .O(acc0_i_129_n_0));
  LUT4 #(
    .INIT(16'h55EF)) 
    acc0_i_13
       (.I0(term[2]),
        .I1(term[1]),
        .I2(term[0]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_130
       (.I0(\y2_reg[7]_43 [15]),
        .I1(\y2_reg[6]_42 [15]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [15]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [15]),
        .O(acc0_i_130_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_131
       (.I0(\y2_reg[3]_39 [15]),
        .I1(\y2_reg[2]_38 [15]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [15]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [15]),
        .O(acc0_i_131_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_132
       (.I0(acc0_i_222_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_223_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_224_n_0),
        .O(\x2[0]__16 [14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_133
       (.I0(\y2_reg[11]_47 [14]),
        .I1(\y2_reg[10]_46 [14]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [14]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [14]),
        .O(acc0_i_133_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_134
       (.I0(\y2_reg[7]_43 [14]),
        .I1(\y2_reg[6]_42 [14]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [14]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [14]),
        .O(acc0_i_134_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_135
       (.I0(\y2_reg[3]_39 [14]),
        .I1(\y2_reg[2]_38 [14]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [14]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [14]),
        .O(acc0_i_135_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_136
       (.I0(acc0_i_225_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_226_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_227_n_0),
        .O(\x2[0]__16 [13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_137
       (.I0(\y2_reg[11]_47 [13]),
        .I1(\y2_reg[10]_46 [13]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [13]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [13]),
        .O(acc0_i_137_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_138
       (.I0(\y2_reg[7]_43 [13]),
        .I1(\y2_reg[6]_42 [13]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [13]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [13]),
        .O(acc0_i_138_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_139
       (.I0(\y2_reg[3]_39 [13]),
        .I1(\y2_reg[2]_38 [13]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [13]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [13]),
        .O(acc0_i_139_n_0));
  LUT4 #(
    .INIT(16'hBA40)) 
    acc0_i_14
       (.I0(term[2]),
        .I1(term[1]),
        .I2(term[0]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_140
       (.I0(acc0_i_228_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_229_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_230_n_0),
        .O(\x2[0]__16 [12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_141
       (.I0(\y2_reg[11]_47 [12]),
        .I1(\y2_reg[10]_46 [12]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [12]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [12]),
        .O(acc0_i_141_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_142
       (.I0(\y2_reg[7]_43 [12]),
        .I1(\y2_reg[6]_42 [12]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [12]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [12]),
        .O(acc0_i_142_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_143
       (.I0(\y2_reg[3]_39 [12]),
        .I1(\y2_reg[2]_38 [12]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [12]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [12]),
        .O(acc0_i_143_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_144
       (.I0(acc0_i_231_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_232_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_233_n_0),
        .O(\x2[0]__16 [11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_145
       (.I0(\y2_reg[11]_47 [11]),
        .I1(\y2_reg[10]_46 [11]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [11]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [11]),
        .O(acc0_i_145_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_146
       (.I0(\y2_reg[7]_43 [11]),
        .I1(\y2_reg[6]_42 [11]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [11]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [11]),
        .O(acc0_i_146_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_147
       (.I0(\y2_reg[3]_39 [11]),
        .I1(\y2_reg[2]_38 [11]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [11]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [11]),
        .O(acc0_i_147_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_148
       (.I0(acc0_i_234_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_235_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_236_n_0),
        .O(\x2[0]__16 [10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_149
       (.I0(\y2_reg[11]_47 [10]),
        .I1(\y2_reg[10]_46 [10]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [10]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [10]),
        .O(acc0_i_149_n_0));
  LUT4 #(
    .INIT(16'h45FF)) 
    acc0_i_15
       (.I0(term[2]),
        .I1(term[1]),
        .I2(term[0]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_150
       (.I0(\y2_reg[7]_43 [10]),
        .I1(\y2_reg[6]_42 [10]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [10]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [10]),
        .O(acc0_i_150_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_151
       (.I0(\y2_reg[3]_39 [10]),
        .I1(\y2_reg[2]_38 [10]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [10]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [10]),
        .O(acc0_i_151_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_152
       (.I0(acc0_i_237_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_238_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_239_n_0),
        .O(\x2[0]__16 [9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_153
       (.I0(\y2_reg[11]_47 [9]),
        .I1(\y2_reg[10]_46 [9]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [9]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [9]),
        .O(acc0_i_153_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_154
       (.I0(\y2_reg[7]_43 [9]),
        .I1(\y2_reg[6]_42 [9]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [9]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [9]),
        .O(acc0_i_154_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_155
       (.I0(\y2_reg[3]_39 [9]),
        .I1(\y2_reg[2]_38 [9]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [9]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [9]),
        .O(acc0_i_155_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_156
       (.I0(acc0_i_240_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_241_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_242_n_0),
        .O(\x2[0]__16 [8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_157
       (.I0(\y2_reg[11]_47 [8]),
        .I1(\y2_reg[10]_46 [8]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [8]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [8]),
        .O(acc0_i_157_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_158
       (.I0(\y2_reg[7]_43 [8]),
        .I1(\y2_reg[6]_42 [8]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [8]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [8]),
        .O(acc0_i_158_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_159
       (.I0(\y2_reg[3]_39 [8]),
        .I1(\y2_reg[2]_38 [8]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [8]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [8]),
        .O(acc0_i_159_n_0));
  LUT4 #(
    .INIT(16'h50EA)) 
    acc0_i_16
       (.I0(term[2]),
        .I1(term[1]),
        .I2(term[0]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_160
       (.I0(acc0_i_243_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_244_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_245_n_0),
        .O(\x2[0]__16 [7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_161
       (.I0(\y2_reg[11]_47 [7]),
        .I1(\y2_reg[10]_46 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [7]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [7]),
        .O(acc0_i_161_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_162
       (.I0(\y2_reg[7]_43 [7]),
        .I1(\y2_reg[6]_42 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [7]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [7]),
        .O(acc0_i_162_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_163
       (.I0(\y2_reg[3]_39 [7]),
        .I1(\y2_reg[2]_38 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [7]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [7]),
        .O(acc0_i_163_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_164
       (.I0(acc0_i_246_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_247_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_248_n_0),
        .O(\x2[0]__16 [6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_165
       (.I0(\y2_reg[11]_47 [6]),
        .I1(\y2_reg[10]_46 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [6]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [6]),
        .O(acc0_i_165_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_166
       (.I0(\y2_reg[7]_43 [6]),
        .I1(\y2_reg[6]_42 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [6]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [6]),
        .O(acc0_i_166_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_167
       (.I0(\y2_reg[3]_39 [6]),
        .I1(\y2_reg[2]_38 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [6]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [6]),
        .O(acc0_i_167_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_168
       (.I0(acc0_i_249_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_250_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_251_n_0),
        .O(\x2[0]__16 [5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_169
       (.I0(\y2_reg[11]_47 [5]),
        .I1(\y2_reg[10]_46 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [5]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [5]),
        .O(acc0_i_169_n_0));
  MUXF7 acc0_i_17
       (.I0(acc0_i_42_n_0),
        .I1(\y2[0]__16 [24]),
        .O(operand[24]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_170
       (.I0(\y2_reg[7]_43 [5]),
        .I1(\y2_reg[6]_42 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [5]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [5]),
        .O(acc0_i_170_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_171
       (.I0(\y2_reg[3]_39 [5]),
        .I1(\y2_reg[2]_38 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [5]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [5]),
        .O(acc0_i_171_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_172
       (.I0(acc0_i_252_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_253_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_254_n_0),
        .O(\x2[0]__16 [4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_173
       (.I0(\y2_reg[11]_47 [4]),
        .I1(\y2_reg[10]_46 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [4]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [4]),
        .O(acc0_i_173_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_174
       (.I0(\y2_reg[7]_43 [4]),
        .I1(\y2_reg[6]_42 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [4]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [4]),
        .O(acc0_i_174_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_175
       (.I0(\y2_reg[3]_39 [4]),
        .I1(\y2_reg[2]_38 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [4]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [4]),
        .O(acc0_i_175_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_176
       (.I0(acc0_i_255_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_256_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_257_n_0),
        .O(\x2[0]__16 [3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_177
       (.I0(\y2_reg[11]_47 [3]),
        .I1(\y2_reg[10]_46 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [3]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [3]),
        .O(acc0_i_177_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_178
       (.I0(\y2_reg[7]_43 [3]),
        .I1(\y2_reg[6]_42 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [3]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [3]),
        .O(acc0_i_178_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_179
       (.I0(\y2_reg[3]_39 [3]),
        .I1(\y2_reg[2]_38 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [3]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [3]),
        .O(acc0_i_179_n_0));
  MUXF7 acc0_i_18
       (.I0(acc0_i_44_n_0),
        .I1(\y2[0]__16 [23]),
        .O(operand[23]),
        .S(term[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_180
       (.I0(acc0_i_258_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_259_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_260_n_0),
        .O(\x2[0]__16 [2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_181
       (.I0(\y2_reg[11]_47 [2]),
        .I1(\y2_reg[10]_46 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [2]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [2]),
        .O(acc0_i_181_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_182
       (.I0(\y2_reg[7]_43 [2]),
        .I1(\y2_reg[6]_42 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [2]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [2]),
        .O(acc0_i_182_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_183
       (.I0(\y2_reg[3]_39 [2]),
        .I1(\y2_reg[2]_38 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [2]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [2]),
        .O(acc0_i_183_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_184
       (.I0(acc0_i_261_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_262_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_263_n_0),
        .O(\x2[0]__16 [1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_185
       (.I0(\y2_reg[11]_47 [1]),
        .I1(\y2_reg[10]_46 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [1]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [1]),
        .O(acc0_i_185_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_186
       (.I0(\y2_reg[7]_43 [1]),
        .I1(\y2_reg[6]_42 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [1]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [1]),
        .O(acc0_i_186_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_187
       (.I0(\y2_reg[3]_39 [1]),
        .I1(\y2_reg[2]_38 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [1]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [1]),
        .O(acc0_i_187_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_188
       (.I0(acc0_i_264_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_265_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_266_n_0),
        .O(\x2[0]__16 [0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_189
       (.I0(\y2_reg[11]_47 [0]),
        .I1(\y2_reg[10]_46 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [0]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [0]),
        .O(acc0_i_189_n_0));
  MUXF7 acc0_i_19
       (.I0(acc0_i_46_n_0),
        .I1(\y2[0]__16 [22]),
        .O(operand[22]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_190
       (.I0(\y2_reg[7]_43 [0]),
        .I1(\y2_reg[6]_42 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [0]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [0]),
        .O(acc0_i_190_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_191
       (.I0(\y2_reg[3]_39 [0]),
        .I1(\y2_reg[2]_38 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [0]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [0]),
        .O(acc0_i_191_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_192
       (.I0(\x2_reg[11]_23 [24]),
        .I1(\x2_reg[10]_22 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [24]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [24]),
        .O(acc0_i_192_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_193
       (.I0(\x2_reg[7]_19 [24]),
        .I1(\x2_reg[6]_18 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [24]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [24]),
        .O(acc0_i_193_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_194
       (.I0(\x2_reg[3]_15 [24]),
        .I1(\x2_reg[2]_14 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [24]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [24]),
        .O(acc0_i_194_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_195
       (.I0(\x2_reg[11]_23 [23]),
        .I1(\x2_reg[10]_22 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [23]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [23]),
        .O(acc0_i_195_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_196
       (.I0(\x2_reg[7]_19 [23]),
        .I1(\x2_reg[6]_18 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [23]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [23]),
        .O(acc0_i_196_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_197
       (.I0(\x2_reg[3]_15 [23]),
        .I1(\x2_reg[2]_14 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [23]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [23]),
        .O(acc0_i_197_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_198
       (.I0(\x2_reg[11]_23 [22]),
        .I1(\x2_reg[10]_22 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [22]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [22]),
        .O(acc0_i_198_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_199
       (.I0(\x2_reg[7]_19 [22]),
        .I1(\x2_reg[6]_18 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [22]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [22]),
        .O(acc0_i_199_n_0));
  LUT4 #(
    .INIT(16'h0E0A)) 
    acc0_i_2
       (.I0(term[2]),
        .I1(term[1]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[0]),
        .O(\COEFS[0][0]_48 [15]));
  MUXF7 acc0_i_20
       (.I0(acc0_i_48_n_0),
        .I1(\y2[0]__16 [21]),
        .O(operand[21]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_200
       (.I0(\x2_reg[3]_15 [22]),
        .I1(\x2_reg[2]_14 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [22]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [22]),
        .O(acc0_i_200_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_201
       (.I0(\x2_reg[11]_23 [21]),
        .I1(\x2_reg[10]_22 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [21]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [21]),
        .O(acc0_i_201_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_202
       (.I0(\x2_reg[7]_19 [21]),
        .I1(\x2_reg[6]_18 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [21]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [21]),
        .O(acc0_i_202_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_203
       (.I0(\x2_reg[3]_15 [21]),
        .I1(\x2_reg[2]_14 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [21]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [21]),
        .O(acc0_i_203_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_204
       (.I0(\x2_reg[11]_23 [20]),
        .I1(\x2_reg[10]_22 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [20]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [20]),
        .O(acc0_i_204_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_205
       (.I0(\x2_reg[7]_19 [20]),
        .I1(\x2_reg[6]_18 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [20]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [20]),
        .O(acc0_i_205_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_206
       (.I0(\x2_reg[3]_15 [20]),
        .I1(\x2_reg[2]_14 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [20]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [20]),
        .O(acc0_i_206_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_207
       (.I0(\x2_reg[11]_23 [19]),
        .I1(\x2_reg[10]_22 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [19]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [19]),
        .O(acc0_i_207_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_208
       (.I0(\x2_reg[7]_19 [19]),
        .I1(\x2_reg[6]_18 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [19]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [19]),
        .O(acc0_i_208_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_209
       (.I0(\x2_reg[3]_15 [19]),
        .I1(\x2_reg[2]_14 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [19]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [19]),
        .O(acc0_i_209_n_0));
  MUXF7 acc0_i_21
       (.I0(acc0_i_50_n_0),
        .I1(\y2[0]__16 [20]),
        .O(operand[20]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_210
       (.I0(\x2_reg[11]_23 [18]),
        .I1(\x2_reg[10]_22 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [18]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [18]),
        .O(acc0_i_210_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_211
       (.I0(\x2_reg[7]_19 [18]),
        .I1(\x2_reg[6]_18 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [18]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [18]),
        .O(acc0_i_211_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_212
       (.I0(\x2_reg[3]_15 [18]),
        .I1(\x2_reg[2]_14 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [18]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [18]),
        .O(acc0_i_212_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_213
       (.I0(\x2_reg[11]_23 [17]),
        .I1(\x2_reg[10]_22 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [17]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [17]),
        .O(acc0_i_213_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_214
       (.I0(\x2_reg[7]_19 [17]),
        .I1(\x2_reg[6]_18 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [17]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [17]),
        .O(acc0_i_214_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_215
       (.I0(\x2_reg[3]_15 [17]),
        .I1(\x2_reg[2]_14 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [17]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [17]),
        .O(acc0_i_215_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_216
       (.I0(\x2_reg[11]_23 [16]),
        .I1(\x2_reg[10]_22 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [16]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [16]),
        .O(acc0_i_216_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_217
       (.I0(\x2_reg[7]_19 [16]),
        .I1(\x2_reg[6]_18 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [16]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [16]),
        .O(acc0_i_217_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_218
       (.I0(\x2_reg[3]_15 [16]),
        .I1(\x2_reg[2]_14 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [16]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [16]),
        .O(acc0_i_218_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_219
       (.I0(\x2_reg[11]_23 [15]),
        .I1(\x2_reg[10]_22 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [15]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [15]),
        .O(acc0_i_219_n_0));
  MUXF7 acc0_i_22
       (.I0(acc0_i_52_n_0),
        .I1(\y2[0]__16 [19]),
        .O(operand[19]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_220
       (.I0(\x2_reg[7]_19 [15]),
        .I1(\x2_reg[6]_18 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [15]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [15]),
        .O(acc0_i_220_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_221
       (.I0(\x2_reg[3]_15 [15]),
        .I1(\x2_reg[2]_14 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[1]_13 [15]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [15]),
        .O(acc0_i_221_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_222
       (.I0(\x2_reg[11]_23 [14]),
        .I1(\x2_reg[10]_22 [14]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[9]_21 [14]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [14]),
        .O(acc0_i_222_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_223
       (.I0(\x2_reg[7]_19 [14]),
        .I1(\x2_reg[6]_18 [14]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\x2_reg[5]_17 [14]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [14]),
        .O(acc0_i_223_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_224
       (.I0(\x2_reg[3]_15 [14]),
        .I1(\x2_reg[2]_14 [14]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [14]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [14]),
        .O(acc0_i_224_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_225
       (.I0(\x2_reg[11]_23 [13]),
        .I1(\x2_reg[10]_22 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [13]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [13]),
        .O(acc0_i_225_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_226
       (.I0(\x2_reg[7]_19 [13]),
        .I1(\x2_reg[6]_18 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [13]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [13]),
        .O(acc0_i_226_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_227
       (.I0(\x2_reg[3]_15 [13]),
        .I1(\x2_reg[2]_14 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [13]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [13]),
        .O(acc0_i_227_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_228
       (.I0(\x2_reg[11]_23 [12]),
        .I1(\x2_reg[10]_22 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [12]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [12]),
        .O(acc0_i_228_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_229
       (.I0(\x2_reg[7]_19 [12]),
        .I1(\x2_reg[6]_18 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [12]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [12]),
        .O(acc0_i_229_n_0));
  MUXF7 acc0_i_23
       (.I0(acc0_i_54_n_0),
        .I1(\y2[0]__16 [18]),
        .O(operand[18]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_230
       (.I0(\x2_reg[3]_15 [12]),
        .I1(\x2_reg[2]_14 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [12]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [12]),
        .O(acc0_i_230_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_231
       (.I0(\x2_reg[11]_23 [11]),
        .I1(\x2_reg[10]_22 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [11]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [11]),
        .O(acc0_i_231_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_232
       (.I0(\x2_reg[7]_19 [11]),
        .I1(\x2_reg[6]_18 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [11]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [11]),
        .O(acc0_i_232_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_233
       (.I0(\x2_reg[3]_15 [11]),
        .I1(\x2_reg[2]_14 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [11]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [11]),
        .O(acc0_i_233_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_234
       (.I0(\x2_reg[11]_23 [10]),
        .I1(\x2_reg[10]_22 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [10]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [10]),
        .O(acc0_i_234_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_235
       (.I0(\x2_reg[7]_19 [10]),
        .I1(\x2_reg[6]_18 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [10]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [10]),
        .O(acc0_i_235_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_236
       (.I0(\x2_reg[3]_15 [10]),
        .I1(\x2_reg[2]_14 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [10]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [10]),
        .O(acc0_i_236_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_237
       (.I0(\x2_reg[11]_23 [9]),
        .I1(\x2_reg[10]_22 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [9]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [9]),
        .O(acc0_i_237_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_238
       (.I0(\x2_reg[7]_19 [9]),
        .I1(\x2_reg[6]_18 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [9]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [9]),
        .O(acc0_i_238_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_239
       (.I0(\x2_reg[3]_15 [9]),
        .I1(\x2_reg[2]_14 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [9]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [9]),
        .O(acc0_i_239_n_0));
  MUXF7 acc0_i_24
       (.I0(acc0_i_56_n_0),
        .I1(\y2[0]__16 [17]),
        .O(operand[17]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_240
       (.I0(\x2_reg[11]_23 [8]),
        .I1(\x2_reg[10]_22 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[9]_21 [8]),
        .I4(data30),
        .I5(\x2_reg[8]_20 [8]),
        .O(acc0_i_240_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_241
       (.I0(\x2_reg[7]_19 [8]),
        .I1(\x2_reg[6]_18 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[5]_17 [8]),
        .I4(data30),
        .I5(\x2_reg[4]_16 [8]),
        .O(acc0_i_241_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_242
       (.I0(\x2_reg[3]_15 [8]),
        .I1(\x2_reg[2]_14 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x2_reg[1]_13 [8]),
        .I4(data30),
        .I5(\x2_reg[0]_12 [8]),
        .O(acc0_i_242_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_243
       (.I0(\x2_reg[11]_23 [7]),
        .I1(\x2_reg[10]_22 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [7]),
        .O(acc0_i_243_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_244
       (.I0(\x2_reg[7]_19 [7]),
        .I1(\x2_reg[6]_18 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [7]),
        .O(acc0_i_244_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_245
       (.I0(\x2_reg[3]_15 [7]),
        .I1(\x2_reg[2]_14 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [7]),
        .O(acc0_i_245_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_246
       (.I0(\x2_reg[11]_23 [6]),
        .I1(\x2_reg[10]_22 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [6]),
        .O(acc0_i_246_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_247
       (.I0(\x2_reg[7]_19 [6]),
        .I1(\x2_reg[6]_18 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [6]),
        .O(acc0_i_247_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_248
       (.I0(\x2_reg[3]_15 [6]),
        .I1(\x2_reg[2]_14 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [6]),
        .O(acc0_i_248_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_249
       (.I0(\x2_reg[11]_23 [5]),
        .I1(\x2_reg[10]_22 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [5]),
        .O(acc0_i_249_n_0));
  MUXF7 acc0_i_25
       (.I0(acc0_i_58_n_0),
        .I1(\y2[0]__16 [16]),
        .O(operand[16]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_250
       (.I0(\x2_reg[7]_19 [5]),
        .I1(\x2_reg[6]_18 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [5]),
        .O(acc0_i_250_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_251
       (.I0(\x2_reg[3]_15 [5]),
        .I1(\x2_reg[2]_14 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [5]),
        .O(acc0_i_251_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_252
       (.I0(\x2_reg[11]_23 [4]),
        .I1(\x2_reg[10]_22 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [4]),
        .O(acc0_i_252_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_253
       (.I0(\x2_reg[7]_19 [4]),
        .I1(\x2_reg[6]_18 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [4]),
        .O(acc0_i_253_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_254
       (.I0(\x2_reg[3]_15 [4]),
        .I1(\x2_reg[2]_14 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [4]),
        .O(acc0_i_254_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_255
       (.I0(\x2_reg[11]_23 [3]),
        .I1(\x2_reg[10]_22 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [3]),
        .O(acc0_i_255_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_256
       (.I0(\x2_reg[7]_19 [3]),
        .I1(\x2_reg[6]_18 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [3]),
        .O(acc0_i_256_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_257
       (.I0(\x2_reg[3]_15 [3]),
        .I1(\x2_reg[2]_14 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [3]),
        .O(acc0_i_257_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_258
       (.I0(\x2_reg[11]_23 [2]),
        .I1(\x2_reg[10]_22 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [2]),
        .O(acc0_i_258_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_259
       (.I0(\x2_reg[7]_19 [2]),
        .I1(\x2_reg[6]_18 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [2]),
        .O(acc0_i_259_n_0));
  MUXF7 acc0_i_26
       (.I0(acc0_i_60_n_0),
        .I1(\y2[0]__16 [15]),
        .O(operand[15]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_260
       (.I0(\x2_reg[3]_15 [2]),
        .I1(\x2_reg[2]_14 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [2]),
        .O(acc0_i_260_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_261
       (.I0(\x2_reg[11]_23 [1]),
        .I1(\x2_reg[10]_22 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [1]),
        .O(acc0_i_261_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_262
       (.I0(\x2_reg[7]_19 [1]),
        .I1(\x2_reg[6]_18 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [1]),
        .O(acc0_i_262_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_263
       (.I0(\x2_reg[3]_15 [1]),
        .I1(\x2_reg[2]_14 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [1]),
        .O(acc0_i_263_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_264
       (.I0(\x2_reg[11]_23 [0]),
        .I1(\x2_reg[10]_22 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[9]_21 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[8]_20 [0]),
        .O(acc0_i_264_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_265
       (.I0(\x2_reg[7]_19 [0]),
        .I1(\x2_reg[6]_18 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[5]_17 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[4]_16 [0]),
        .O(acc0_i_265_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_266
       (.I0(\x2_reg[3]_15 [0]),
        .I1(\x2_reg[2]_14 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x2_reg[1]_13 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x2_reg[0]_12 [0]),
        .O(acc0_i_266_n_0));
  MUXF7 acc0_i_27
       (.I0(acc0_i_62_n_0),
        .I1(\y2[0]__16 [14]),
        .O(operand[14]),
        .S(term[2]));
  MUXF7 acc0_i_28
       (.I0(acc0_i_64_n_0),
        .I1(\y2[0]__16 [13]),
        .O(operand[13]),
        .S(term[2]));
  MUXF7 acc0_i_29
       (.I0(acc0_i_66_n_0),
        .I1(\y2[0]__16 [12]),
        .O(operand[12]),
        .S(term[2]));
  LUT4 #(
    .INIT(16'hAEAA)) 
    acc0_i_3
       (.I0(term[2]),
        .I1(term[0]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[1]),
        .O(\COEFS[0][0]_48 [14]));
  MUXF7 acc0_i_30
       (.I0(acc0_i_68_n_0),
        .I1(\y2[0]__16 [11]),
        .O(operand[11]),
        .S(term[2]));
  MUXF7 acc0_i_31
       (.I0(acc0_i_70_n_0),
        .I1(\y2[0]__16 [10]),
        .O(operand[10]),
        .S(term[2]));
  MUXF7 acc0_i_32
       (.I0(acc0_i_72_n_0),
        .I1(\y2[0]__16 [9]),
        .O(operand[9]),
        .S(term[2]));
  MUXF7 acc0_i_33
       (.I0(acc0_i_74_n_0),
        .I1(\y2[0]__16 [8]),
        .O(operand[8]),
        .S(term[2]));
  MUXF7 acc0_i_34
       (.I0(acc0_i_76_n_0),
        .I1(\y2[0]__16 [7]),
        .O(operand[7]),
        .S(term[2]));
  MUXF7 acc0_i_35
       (.I0(acc0_i_78_n_0),
        .I1(\y2[0]__16 [6]),
        .O(operand[6]),
        .S(term[2]));
  MUXF7 acc0_i_36
       (.I0(acc0_i_80_n_0),
        .I1(\y2[0]__16 [5]),
        .O(operand[5]),
        .S(term[2]));
  MUXF7 acc0_i_37
       (.I0(acc0_i_82_n_0),
        .I1(\y2[0]__16 [4]),
        .O(operand[4]),
        .S(term[2]));
  MUXF7 acc0_i_38
       (.I0(acc0_i_84_n_0),
        .I1(\y2[0]__16 [3]),
        .O(operand[3]),
        .S(term[2]));
  MUXF7 acc0_i_39
       (.I0(acc0_i_86_n_0),
        .I1(\y2[0]__16 [2]),
        .O(operand[2]),
        .S(term[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_4
       (.I0(\sec_reg[0]_rep_n_0 ),
        .I1(term[2]),
        .I2(term[0]),
        .O(\COEFS[0][0]_48 [13]));
  MUXF7 acc0_i_40
       (.I0(acc0_i_88_n_0),
        .I1(\y2[0]__16 [1]),
        .O(operand[1]),
        .S(term[2]));
  MUXF7 acc0_i_41
       (.I0(acc0_i_90_n_0),
        .I1(\y2[0]__16 [0]),
        .O(operand[0]),
        .S(term[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_42
       (.I0(\y1[0]__16 [24]),
        .I1(\x2[0]__16 [24]),
        .I2(term[1]),
        .I3(\x1[0]__3 [24]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[24] ),
        .O(acc0_i_42_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_43
       (.I0(acc0_i_93_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_94_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_95_n_0),
        .O(\y2[0]__16 [24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_44
       (.I0(\y1[0]__16 [23]),
        .I1(\x2[0]__16 [23]),
        .I2(term[1]),
        .I3(\x1[0]__3 [23]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[23] ),
        .O(acc0_i_44_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_45
       (.I0(acc0_i_97_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_98_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_99_n_0),
        .O(\y2[0]__16 [23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_46
       (.I0(\y1[0]__16 [22]),
        .I1(\x2[0]__16 [22]),
        .I2(term[1]),
        .I3(\x1[0]__3 [22]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[22] ),
        .O(acc0_i_46_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_47
       (.I0(acc0_i_101_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_102_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_103_n_0),
        .O(\y2[0]__16 [22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_48
       (.I0(\y1[0]__16 [21]),
        .I1(\x2[0]__16 [21]),
        .I2(term[1]),
        .I3(\x1[0]__3 [21]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[21] ),
        .O(acc0_i_48_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_49
       (.I0(acc0_i_105_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_106_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_107_n_0),
        .O(\y2[0]__16 [21]));
  LUT4 #(
    .INIT(16'h005D)) 
    acc0_i_5
       (.I0(term[0]),
        .I1(\sec_reg[0]_rep_n_0 ),
        .I2(term[1]),
        .I3(term[2]),
        .O(acc0_i_5_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_50
       (.I0(\y1[0]__16 [20]),
        .I1(\x2[0]__16 [20]),
        .I2(term[1]),
        .I3(\x1[0]__3 [20]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[20] ),
        .O(acc0_i_50_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_51
       (.I0(acc0_i_109_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_110_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_111_n_0),
        .O(\y2[0]__16 [20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_52
       (.I0(\y1[0]__16 [19]),
        .I1(\x2[0]__16 [19]),
        .I2(term[1]),
        .I3(\x1[0]__3 [19]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[19] ),
        .O(acc0_i_52_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_53
       (.I0(acc0_i_113_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_114_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_115_n_0),
        .O(\y2[0]__16 [19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_54
       (.I0(\y1[0]__16 [18]),
        .I1(\x2[0]__16 [18]),
        .I2(term[1]),
        .I3(\x1[0]__3 [18]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[18] ),
        .O(acc0_i_54_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_55
       (.I0(acc0_i_117_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_118_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_119_n_0),
        .O(\y2[0]__16 [18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_56
       (.I0(\y1[0]__16 [17]),
        .I1(\x2[0]__16 [17]),
        .I2(term[1]),
        .I3(\x1[0]__3 [17]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[17] ),
        .O(acc0_i_56_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_57
       (.I0(acc0_i_121_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_122_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_123_n_0),
        .O(\y2[0]__16 [17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_58
       (.I0(\y1[0]__16 [16]),
        .I1(\x2[0]__16 [16]),
        .I2(term[1]),
        .I3(\x1[0]__3 [16]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[16] ),
        .O(acc0_i_58_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_59
       (.I0(acc0_i_125_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_126_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_127_n_0),
        .O(\y2[0]__16 [16]));
  LUT4 #(
    .INIT(16'hEF50)) 
    acc0_i_6
       (.I0(term[2]),
        .I1(term[1]),
        .I2(term[0]),
        .I3(\sec_reg[0]_rep_n_0 ),
        .O(\COEFS[0][0]_48 [11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_60
       (.I0(\y1[0]__16 [15]),
        .I1(\x2[0]__16 [15]),
        .I2(term[1]),
        .I3(\x1[0]__3 [15]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[15] ),
        .O(acc0_i_60_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_61
       (.I0(acc0_i_129_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_130_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_131_n_0),
        .O(\y2[0]__16 [15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_62
       (.I0(\y1[0]__16 [14]),
        .I1(\x2[0]__16 [14]),
        .I2(term[1]),
        .I3(\x1[0]__3 [14]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[14] ),
        .O(acc0_i_62_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_63
       (.I0(acc0_i_133_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_134_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_135_n_0),
        .O(\y2[0]__16 [14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_64
       (.I0(\y1[0]__16 [13]),
        .I1(\x2[0]__16 [13]),
        .I2(term[1]),
        .I3(\x1[0]__3 [13]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[13] ),
        .O(acc0_i_64_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_65
       (.I0(acc0_i_137_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_138_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_139_n_0),
        .O(\y2[0]__16 [13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_66
       (.I0(\y1[0]__16 [12]),
        .I1(\x2[0]__16 [12]),
        .I2(term[1]),
        .I3(\x1[0]__3 [12]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[12] ),
        .O(acc0_i_66_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_67
       (.I0(acc0_i_141_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_142_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_143_n_0),
        .O(\y2[0]__16 [12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_68
       (.I0(\y1[0]__16 [11]),
        .I1(\x2[0]__16 [11]),
        .I2(term[1]),
        .I3(\x1[0]__3 [11]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[11] ),
        .O(acc0_i_68_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_69
       (.I0(acc0_i_145_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_146_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_147_n_0),
        .O(\y2[0]__16 [11]));
  LUT3 #(
    .INIT(8'h09)) 
    acc0_i_7
       (.I0(term[0]),
        .I1(\sec_reg[0]_rep_n_0 ),
        .I2(term[2]),
        .O(acc0_i_7_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_70
       (.I0(\y1[0]__16 [10]),
        .I1(\x2[0]__16 [10]),
        .I2(term[1]),
        .I3(\x1[0]__3 [10]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[10] ),
        .O(acc0_i_70_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_71
       (.I0(acc0_i_149_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_150_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_151_n_0),
        .O(\y2[0]__16 [10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_72
       (.I0(\y1[0]__16 [9]),
        .I1(\x2[0]__16 [9]),
        .I2(term[1]),
        .I3(\x1[0]__3 [9]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[9] ),
        .O(acc0_i_72_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_73
       (.I0(acc0_i_153_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_154_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_155_n_0),
        .O(\y2[0]__16 [9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_74
       (.I0(\y1[0]__16 [8]),
        .I1(\x2[0]__16 [8]),
        .I2(term[1]),
        .I3(\x1[0]__3 [8]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[8] ),
        .O(acc0_i_74_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_75
       (.I0(acc0_i_157_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_158_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_159_n_0),
        .O(\y2[0]__16 [8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_76
       (.I0(\y1[0]__16 [7]),
        .I1(\x2[0]__16 [7]),
        .I2(term[1]),
        .I3(\x1[0]__3 [7]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[7] ),
        .O(acc0_i_76_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_77
       (.I0(acc0_i_161_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_162_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_163_n_0),
        .O(\y2[0]__16 [7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_78
       (.I0(\y1[0]__16 [6]),
        .I1(\x2[0]__16 [6]),
        .I2(term[1]),
        .I3(\x1[0]__3 [6]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[6] ),
        .O(acc0_i_78_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_79
       (.I0(acc0_i_165_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_166_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_167_n_0),
        .O(\y2[0]__16 [6]));
  LUT4 #(
    .INIT(16'h0E5A)) 
    acc0_i_8
       (.I0(term[2]),
        .I1(term[1]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[0]),
        .O(\COEFS[0][0]_48 [9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_80
       (.I0(\y1[0]__16 [5]),
        .I1(\x2[0]__16 [5]),
        .I2(term[1]),
        .I3(\x1[0]__3 [5]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[5] ),
        .O(acc0_i_80_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_81
       (.I0(acc0_i_169_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_170_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_171_n_0),
        .O(\y2[0]__16 [5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_82
       (.I0(\y1[0]__16 [4]),
        .I1(\x2[0]__16 [4]),
        .I2(term[1]),
        .I3(\x1[0]__3 [4]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[4] ),
        .O(acc0_i_82_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_83
       (.I0(acc0_i_173_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_174_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_175_n_0),
        .O(\y2[0]__16 [4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_84
       (.I0(\y1[0]__16 [3]),
        .I1(\x2[0]__16 [3]),
        .I2(term[1]),
        .I3(\x1[0]__3 [3]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[3] ),
        .O(acc0_i_84_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_85
       (.I0(acc0_i_177_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_178_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_179_n_0),
        .O(\y2[0]__16 [3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_86
       (.I0(\y1[0]__16 [2]),
        .I1(\x2[0]__16 [2]),
        .I2(term[1]),
        .I3(\x1[0]__3 [2]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[2] ),
        .O(acc0_i_86_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_87
       (.I0(acc0_i_181_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_182_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_183_n_0),
        .O(\y2[0]__16 [2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_88
       (.I0(\y1[0]__16 [1]),
        .I1(\x2[0]__16 [1]),
        .I2(term[1]),
        .I3(\x1[0]__3 [1]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[1] ),
        .O(acc0_i_88_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_89
       (.I0(acc0_i_185_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_186_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_187_n_0),
        .O(\y2[0]__16 [1]));
  LUT4 #(
    .INIT(16'h4A0A)) 
    acc0_i_9
       (.I0(term[2]),
        .I1(term[1]),
        .I2(\sec_reg[0]_rep_n_0 ),
        .I3(term[0]),
        .O(\COEFS[0][0]_48 [8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_90
       (.I0(\y1[0]__16 [0]),
        .I1(\x2[0]__16 [0]),
        .I2(term[1]),
        .I3(\x1[0]__3 [0]),
        .I4(term[0]),
        .I5(\cur_reg_n_0_[0] ),
        .O(acc0_i_90_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_91
       (.I0(acc0_i_189_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_190_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_191_n_0),
        .O(\y2[0]__16 [0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_92
       (.I0(acc0_i_192_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_193_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_194_n_0),
        .O(\x2[0]__16 [24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_93
       (.I0(\y2_reg[11]_47 [24]),
        .I1(\y2_reg[10]_46 [24]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [24]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [24]),
        .O(acc0_i_93_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_94
       (.I0(\y2_reg[7]_43 [24]),
        .I1(\y2_reg[6]_42 [24]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [24]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [24]),
        .O(acc0_i_94_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_95
       (.I0(\y2_reg[3]_39 [24]),
        .I1(\y2_reg[2]_38 [24]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [24]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [24]),
        .O(acc0_i_95_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc0_i_96
       (.I0(acc0_i_195_n_0),
        .I1(\ch_reg_n_0_[2] ),
        .I2(acc0_i_196_n_0),
        .I3(\ch_reg_n_0_[1] ),
        .I4(acc0_i_197_n_0),
        .O(\x2[0]__16 [23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_97
       (.I0(\y2_reg[11]_47 [23]),
        .I1(\y2_reg[10]_46 [23]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[9]_45 [23]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[8]_44 [23]),
        .O(acc0_i_97_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_98
       (.I0(\y2_reg[7]_43 [23]),
        .I1(\y2_reg[6]_42 [23]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[5]_41 [23]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[4]_40 [23]),
        .O(acc0_i_98_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc0_i_99
       (.I0(\y2_reg[3]_39 [23]),
        .I1(\y2_reg[2]_38 [23]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y2_reg[1]_37 [23]),
        .I4(\sec_reg[0]_rep_n_0 ),
        .I5(\y2_reg[0]_36 [23]),
        .O(acc0_i_99_n_0));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[0]_i_1 
       (.I0(acc0_n_105),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[10]_i_1 
       (.I0(acc0_n_95),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[11]_i_1 
       (.I0(acc0_n_94),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[12]_i_1 
       (.I0(acc0_n_93),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[13]_i_1 
       (.I0(acc0_n_92),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[14]_i_1 
       (.I0(acc0_n_91),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[15]_i_1 
       (.I0(acc0_n_90),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[16]_i_1 
       (.I0(acc0_n_89),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[17]_i_1 
       (.I0(acc0_n_88),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[18]_i_1 
       (.I0(acc0_n_87),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[19]_i_1 
       (.I0(acc0_n_86),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[1]_i_1 
       (.I0(acc0_n_104),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[20]_i_1 
       (.I0(acc0_n_85),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[21]_i_1 
       (.I0(acc0_n_84),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[22]_i_1 
       (.I0(acc0_n_83),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[23]_i_1 
       (.I0(acc0_n_82),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[24]_i_1 
       (.I0(acc0_n_81),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[25]_i_1 
       (.I0(acc0_n_80),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[26]_i_1 
       (.I0(acc0_n_79),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[27]_i_1 
       (.I0(acc0_n_78),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[28]_i_1 
       (.I0(acc0_n_77),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[29]_i_1 
       (.I0(acc0_n_76),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[2]_i_1 
       (.I0(acc0_n_103),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[30]_i_1 
       (.I0(acc0_n_75),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[31]_i_1 
       (.I0(acc0_n_74),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[32]_i_1 
       (.I0(acc0_n_73),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[32]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[33]_i_1 
       (.I0(acc0_n_72),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[33]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[34]_i_1 
       (.I0(acc0_n_71),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[34]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[35]_i_1 
       (.I0(acc0_n_70),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[35]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[36]_i_1 
       (.I0(acc0_n_69),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[36]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[37]_i_1 
       (.I0(acc0_n_68),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[37]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[38]_i_1 
       (.I0(acc0_n_67),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[38]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[39]_i_1 
       (.I0(acc0_n_66),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[39]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[3]_i_1 
       (.I0(acc0_n_102),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[40]_i_1 
       (.I0(acc0_n_65),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[40]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[41]_i_1 
       (.I0(acc0_n_64),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[41]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[42]_i_1 
       (.I0(acc0_n_63),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[42]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[43]_i_1 
       (.I0(acc0_n_62),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[43]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[44]_i_1 
       (.I0(acc0_n_61),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[44]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[45]_i_1 
       (.I0(acc0_n_60),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[45]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[46]_i_1 
       (.I0(acc0_n_59),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[46]));
  LUT2 #(
    .INIT(4'hE)) 
    \acc[47]_i_1 
       (.I0(\state_reg[0]_rep__1_n_0 ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\acc[47]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[47]_i_2 
       (.I0(acc0_n_58),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[47]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[4]_i_1 
       (.I0(acc0_n_101),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[5]_i_1 
       (.I0(acc0_n_100),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[6]_i_1 
       (.I0(acc0_n_99),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[7]_i_1 
       (.I0(acc0_n_98),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[8]_i_1 
       (.I0(acc0_n_97),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \acc[9]_i_1 
       (.I0(acc0_n_96),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .O(p_1_in[9]));
  FDCE \acc_reg[0] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[0]),
        .Q(acc[0]));
  FDCE \acc_reg[10] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[10]),
        .Q(acc[10]));
  FDCE \acc_reg[11] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[11]),
        .Q(acc[11]));
  FDCE \acc_reg[12] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[12]),
        .Q(acc[12]));
  FDCE \acc_reg[13] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[13]),
        .Q(acc[13]));
  FDCE \acc_reg[14] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[14]),
        .Q(acc[14]));
  FDCE \acc_reg[15] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[15]),
        .Q(acc[15]));
  FDCE \acc_reg[16] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[16]),
        .Q(acc[16]));
  FDCE \acc_reg[17] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[17]),
        .Q(acc[17]));
  FDCE \acc_reg[18] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[18]),
        .Q(acc[18]));
  FDCE \acc_reg[19] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[19]),
        .Q(acc[19]));
  FDCE \acc_reg[1] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[1]),
        .Q(acc[1]));
  FDCE \acc_reg[20] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[20]),
        .Q(acc[20]));
  FDCE \acc_reg[21] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[21]),
        .Q(acc[21]));
  FDCE \acc_reg[22] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[22]),
        .Q(acc[22]));
  FDCE \acc_reg[23] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[23]),
        .Q(acc[23]));
  FDCE \acc_reg[24] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[24]),
        .Q(acc[24]));
  FDCE \acc_reg[25] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[25]),
        .Q(acc[25]));
  FDCE \acc_reg[26] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[26]),
        .Q(acc[26]));
  FDCE \acc_reg[27] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[27]),
        .Q(acc[27]));
  FDCE \acc_reg[28] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[28]),
        .Q(acc[28]));
  FDCE \acc_reg[29] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[29]),
        .Q(acc[29]));
  FDCE \acc_reg[2] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[2]),
        .Q(acc[2]));
  FDCE \acc_reg[30] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[30]),
        .Q(acc[30]));
  FDCE \acc_reg[31] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[31]),
        .Q(acc[31]));
  FDCE \acc_reg[32] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[32]),
        .Q(acc[32]));
  FDCE \acc_reg[33] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[33]),
        .Q(acc[33]));
  FDCE \acc_reg[34] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[34]),
        .Q(acc[34]));
  FDCE \acc_reg[35] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[35]),
        .Q(acc[35]));
  FDCE \acc_reg[36] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[36]),
        .Q(acc[36]));
  FDCE \acc_reg[37] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[37]),
        .Q(acc[37]));
  FDCE \acc_reg[38] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[38]),
        .Q(acc[38]));
  FDCE \acc_reg[39] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[39]),
        .Q(acc[39]));
  FDCE \acc_reg[3] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[3]),
        .Q(acc[3]));
  FDCE \acc_reg[40] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[40]),
        .Q(acc[40]));
  FDCE \acc_reg[41] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[41]),
        .Q(acc[41]));
  FDCE \acc_reg[42] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[42]),
        .Q(acc[42]));
  FDCE \acc_reg[43] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[43]),
        .Q(acc[43]));
  FDCE \acc_reg[44] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[44]),
        .Q(acc[44]));
  FDCE \acc_reg[45] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[45]),
        .Q(acc[45]));
  FDCE \acc_reg[46] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[46]),
        .Q(acc[46]));
  FDCE \acc_reg[47] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[47]),
        .Q(acc[47]));
  FDCE \acc_reg[4] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[4]),
        .Q(acc[4]));
  FDCE \acc_reg[5] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[5]),
        .Q(acc[5]));
  FDCE \acc_reg[6] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[6]),
        .Q(acc[6]));
  FDCE \acc_reg[7] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[7]),
        .Q(acc[7]));
  FDCE \acc_reg[8] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[8]),
        .Q(acc[8]));
  FDCE \acc_reg[9] 
       (.C(clk),
        .CE(\acc[47]_i_1_n_0 ),
        .CLR(rst),
        .D(p_1_in[9]),
        .Q(acc[9]));
  LUT5 #(
    .INIT(32'hFFEF0010)) 
    alive_i_1
       (.I0(alive_i_2_n_0),
        .I1(\blink_cnt_reg_n_0_[3] ),
        .I2(\blink_cnt_reg_n_0_[5] ),
        .I3(\blink_cnt_reg_n_0_[2] ),
        .I4(dbg_led[1]),
        .O(alive_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    alive_i_2
       (.I0(state[2]),
        .I1(\blink_cnt_reg_n_0_[4] ),
        .I2(\blink_cnt_reg_n_0_[0] ),
        .I3(\blink_cnt_reg_n_0_[1] ),
        .O(alive_i_2_n_0));
  FDCE alive_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(alive_i_1_n_0),
        .Q(dbg_led[1]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \blink_cnt[0]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .O(\blink_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \blink_cnt[1]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .I1(\blink_cnt_reg_n_0_[1] ),
        .O(blink_cnt[1]));
  LUT6 #(
    .INIT(64'h7870787878787878)) 
    \blink_cnt[2]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .I1(\blink_cnt_reg_n_0_[1] ),
        .I2(\blink_cnt_reg_n_0_[2] ),
        .I3(\blink_cnt_reg_n_0_[3] ),
        .I4(\blink_cnt_reg_n_0_[4] ),
        .I5(\blink_cnt_reg_n_0_[5] ),
        .O(blink_cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \blink_cnt[3]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .I1(\blink_cnt_reg_n_0_[1] ),
        .I2(\blink_cnt_reg_n_0_[2] ),
        .I3(\blink_cnt_reg_n_0_[3] ),
        .O(blink_cnt[3]));
  LUT6 #(
    .INIT(64'h7FF780007FFF8000)) 
    \blink_cnt[4]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .I1(\blink_cnt_reg_n_0_[1] ),
        .I2(\blink_cnt_reg_n_0_[2] ),
        .I3(\blink_cnt_reg_n_0_[3] ),
        .I4(\blink_cnt_reg_n_0_[4] ),
        .I5(\blink_cnt_reg_n_0_[5] ),
        .O(blink_cnt[4]));
  LUT6 #(
    .INIT(64'h7FF7FFFF80000000)) 
    \blink_cnt[5]_i_1 
       (.I0(\blink_cnt_reg_n_0_[0] ),
        .I1(\blink_cnt_reg_n_0_[1] ),
        .I2(\blink_cnt_reg_n_0_[2] ),
        .I3(\blink_cnt_reg_n_0_[3] ),
        .I4(\blink_cnt_reg_n_0_[4] ),
        .I5(\blink_cnt_reg_n_0_[5] ),
        .O(blink_cnt[5]));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\blink_cnt[0]_i_1_n_0 ),
        .Q(\blink_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(blink_cnt[1]),
        .Q(\blink_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(blink_cnt[2]),
        .Q(\blink_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(blink_cnt[3]),
        .Q(\blink_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(blink_cnt[4]),
        .Q(\blink_cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \blink_cnt_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(blink_cnt[5]),
        .Q(\blink_cnt_reg_n_0_[5] ));
  LUT6 #(
    .INIT(64'h5DDD80805D5D8080)) 
    \ch[0]_i_1 
       (.I0(\state_reg[0]_rep_n_0 ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\ch[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5DDD80805D5D8080)) 
    \ch[0]_rep_i_1 
       (.I0(\state_reg[0]_rep_n_0 ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\ch[0]_rep_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5DDD80805D5D8080)) 
    \ch[0]_rep_i_1__0 
       (.I0(\state_reg[0]_rep_n_0 ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\ch[0]_rep_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h5D00DD005D80DD00)) 
    \ch[1]_i_1 
       (.I0(\state_reg[0]_rep_n_0 ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\ch_reg[0]_rep__0_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\ch[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5DDDDDDD80000000)) 
    \ch[2]_i_1 
       (.I0(\state_reg[0]_rep_n_0 ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\ch_reg[0]_rep__0_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\ch[2]_i_1_n_0 ));
  (* ORIG_CELL_NAME = "ch_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \ch_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\ch[0]_i_1_n_0 ),
        .Q(\ch_reg_n_0_[0] ));
  (* ORIG_CELL_NAME = "ch_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \ch_reg[0]_rep 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\ch[0]_rep_i_1_n_0 ),
        .Q(\ch_reg[0]_rep_n_0 ));
  (* ORIG_CELL_NAME = "ch_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \ch_reg[0]_rep__0 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\ch[0]_rep_i_1__0_n_0 ),
        .Q(\ch_reg[0]_rep__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \ch_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\ch[1]_i_1_n_0 ),
        .Q(\ch_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \ch_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\ch[2]_i_1_n_0 ),
        .Q(\ch_reg_n_0_[2] ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 clip1_carry
       (.CI(1'b0),
        .CO({clip1_carry_n_0,clip1_carry_n_1,clip1_carry_n_2,clip1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({plusOp_carry__3_n_0,plusOp_carry__3_n_0,clip1_carry_i_1_n_0,clip1_carry_i_2_n_0}),
        .O(NLW_clip1_carry_O_UNCONNECTED[3:0]),
        .S({clip1_carry_i_3_n_0,clip1_carry_i_4_n_0,clip1_carry_i_5_n_0,clip1_carry_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 clip1_carry__0
       (.CI(clip1_carry_n_0),
        .CO({NLW_clip1_carry__0_CO_UNCONNECTED[3:2],clip1_carry__0_n_2,clip1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,plusOp_carry__3_n_0}),
        .O(NLW_clip1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,clip1_carry__0_i_1_n_0,clip1_carry__0_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    clip1_carry__0_i_1
       (.I0(plusOp_carry__3_n_0),
        .O(clip1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    clip1_carry__0_i_2
       (.I0(plusOp_carry__3_n_0),
        .O(clip1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    clip1_carry_i_1
       (.I0(plusOp_carry__3_n_5),
        .I1(plusOp_carry__3_n_0),
        .O(clip1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    clip1_carry_i_2
       (.I0(plusOp_carry__3_n_6),
        .O(clip1_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    clip1_carry_i_3
       (.I0(plusOp_carry__3_n_0),
        .O(clip1_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    clip1_carry_i_4
       (.I0(plusOp_carry__3_n_0),
        .O(clip1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    clip1_carry_i_5
       (.I0(plusOp_carry__3_n_5),
        .I1(plusOp_carry__3_n_0),
        .O(clip1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    clip1_carry_i_6
       (.I0(plusOp_carry__3_n_6),
        .I1(plusOp_carry__3_n_7),
        .O(clip1_carry_i_6_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \clip1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\clip1_inferred__0/i__carry_n_0 ,\clip1_inferred__0/i__carry_n_1 ,\clip1_inferred__0/i__carry_n_2 ,\clip1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,plusOp_carry__3_n_6}),
        .O(\NLW_clip1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({plusOp_carry__3_n_0,plusOp_carry__3_n_0,i__carry_i_4__0_n_0,i__carry_i_5__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \clip1_inferred__0/i__carry__0 
       (.CI(\clip1_inferred__0/i__carry_n_0 ),
        .CO({\NLW_clip1_inferred__0/i__carry__0_CO_UNCONNECTED [3:2],\clip1_inferred__0/i__carry__0_n_2 ,\clip1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,SHIFT_RIGHT0}),
        .O(\NLW_clip1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,plusOp_carry__3_n_0,plusOp_carry__3_n_0}));
  LUT4 #(
    .INIT(16'hFF80)) 
    clip_i_1
       (.I0(state[1]),
        .I1(state[0]),
        .I2(clip),
        .I3(dbg_led[3]),
        .O(clip_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFE0)) 
    clip_i_2
       (.I0(\clip1_inferred__0/i__carry__0_n_2 ),
        .I1(clip1_carry__0_n_2),
        .I2(\sec_reg[0]_rep__0_n_0 ),
        .I3(y1_carry__1_n_0),
        .I4(\y1_inferred__0/i__carry__1_n_0 ),
        .O(clip));
  FDCE clip_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(clip_i_1_n_0),
        .Q(dbg_led[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[0]_i_1 
       (.I0(ARG_carry_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[10]_i_1 
       (.I0(\cur[10]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[10]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[2] ),
        .O(\cur[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[10]_i_2 
       (.I0(\in_reg_reg_n_0_[2] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[82] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[10]_i_4_n_0 ),
        .O(\cur[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[10]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_7),
        .O(RESIZE[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[10]_i_4 
       (.I0(\in_reg_reg_n_0_[66] ),
        .I1(\in_reg_reg_n_0_[50] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[34] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[18] ),
        .O(\cur[10]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[11]_i_1 
       (.I0(\cur[11]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[11]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[3] ),
        .O(\cur[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[11]_i_2 
       (.I0(\in_reg_reg_n_0_[3] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[83] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[11]_i_4_n_0 ),
        .O(\cur[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[11]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_6),
        .O(RESIZE[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[11]_i_4 
       (.I0(\in_reg_reg_n_0_[67] ),
        .I1(\in_reg_reg_n_0_[51] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[35] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[19] ),
        .O(\cur[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[12]_i_1 
       (.I0(\cur[12]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[12]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[4] ),
        .O(\cur[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[12]_i_2 
       (.I0(\in_reg_reg_n_0_[4] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[84] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[12]_i_4_n_0 ),
        .O(\cur[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[12]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_5),
        .O(RESIZE[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[12]_i_4 
       (.I0(\in_reg_reg_n_0_[68] ),
        .I1(\in_reg_reg_n_0_[52] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[36] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[20] ),
        .O(\cur[12]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[13]_i_1 
       (.I0(\cur[13]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[13]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[5] ),
        .O(\cur[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[13]_i_2 
       (.I0(\in_reg_reg_n_0_[5] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[85] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[13]_i_4_n_0 ),
        .O(\cur[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[13]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_4),
        .O(RESIZE[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[13]_i_4 
       (.I0(\in_reg_reg_n_0_[69] ),
        .I1(\in_reg_reg_n_0_[53] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[37] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[21] ),
        .O(\cur[13]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[14]_i_1 
       (.I0(\cur[14]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[14]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[6] ),
        .O(\cur[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[14]_i_2 
       (.I0(\in_reg_reg_n_0_[6] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[86] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[14]_i_4_n_0 ),
        .O(\cur[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[14]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_7),
        .O(RESIZE[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[14]_i_4 
       (.I0(\in_reg_reg_n_0_[70] ),
        .I1(\in_reg_reg_n_0_[54] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[38] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[22] ),
        .O(\cur[14]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[15]_i_1 
       (.I0(\cur[15]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[15]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[7] ),
        .O(\cur[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[15]_i_2 
       (.I0(\in_reg_reg_n_0_[7] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[87] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[15]_i_4_n_0 ),
        .O(\cur[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[15]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_6),
        .O(RESIZE[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[15]_i_4 
       (.I0(\in_reg_reg_n_0_[71] ),
        .I1(\in_reg_reg_n_0_[55] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[39] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[23] ),
        .O(\cur[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[16]_i_1 
       (.I0(\cur[16]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[16]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[8] ),
        .O(\cur[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[16]_i_2 
       (.I0(\in_reg_reg_n_0_[8] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[88] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[16]_i_4_n_0 ),
        .O(\cur[16]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[16]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_5),
        .O(RESIZE[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[16]_i_4 
       (.I0(\in_reg_reg_n_0_[72] ),
        .I1(\in_reg_reg_n_0_[56] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[40] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[24] ),
        .O(\cur[16]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[17]_i_1 
       (.I0(\cur[17]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[17]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[9] ),
        .O(\cur[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[17]_i_2 
       (.I0(\in_reg_reg_n_0_[9] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[89] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[17]_i_4_n_0 ),
        .O(\cur[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[17]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_4),
        .O(RESIZE[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[17]_i_4 
       (.I0(\in_reg_reg_n_0_[73] ),
        .I1(\in_reg_reg_n_0_[57] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[41] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[25] ),
        .O(\cur[17]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[18]_i_1 
       (.I0(\cur[18]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[18]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[10] ),
        .O(\cur[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[18]_i_2 
       (.I0(\in_reg_reg_n_0_[10] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[90] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[18]_i_4_n_0 ),
        .O(\cur[18]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[18]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_7),
        .O(RESIZE[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[18]_i_4 
       (.I0(\in_reg_reg_n_0_[74] ),
        .I1(\in_reg_reg_n_0_[58] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[42] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[26] ),
        .O(\cur[18]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[19]_i_1 
       (.I0(\cur[19]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[19]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[11] ),
        .O(\cur[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[19]_i_2 
       (.I0(\in_reg_reg_n_0_[11] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[91] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[19]_i_4_n_0 ),
        .O(\cur[19]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[19]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_6),
        .O(RESIZE[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[19]_i_4 
       (.I0(\in_reg_reg_n_0_[75] ),
        .I1(\in_reg_reg_n_0_[59] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[43] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[27] ),
        .O(\cur[19]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[1]_i_1 
       (.I0(ARG_carry_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[20]_i_1 
       (.I0(\cur[20]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[20]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[12] ),
        .O(\cur[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[20]_i_2 
       (.I0(\in_reg_reg_n_0_[12] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[92] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[20]_i_4_n_0 ),
        .O(\cur[20]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[20]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_5),
        .O(RESIZE[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[20]_i_4 
       (.I0(\in_reg_reg_n_0_[76] ),
        .I1(\in_reg_reg_n_0_[60] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[44] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[28] ),
        .O(\cur[20]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[21]_i_1 
       (.I0(\cur[21]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[21]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[13] ),
        .O(\cur[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[21]_i_2 
       (.I0(\in_reg_reg_n_0_[13] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[93] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[21]_i_4_n_0 ),
        .O(\cur[21]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[21]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_4),
        .O(RESIZE[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[21]_i_4 
       (.I0(\in_reg_reg_n_0_[77] ),
        .I1(\in_reg_reg_n_0_[61] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[45] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[29] ),
        .O(\cur[21]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[22]_i_1 
       (.I0(\cur[22]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[22]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[14] ),
        .O(\cur[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[22]_i_2 
       (.I0(\in_reg_reg_n_0_[14] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[94] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[22]_i_4_n_0 ),
        .O(\cur[22]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[22]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__5_n_7),
        .O(RESIZE[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[22]_i_4 
       (.I0(\in_reg_reg_n_0_[78] ),
        .I1(\in_reg_reg_n_0_[62] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[46] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[30] ),
        .O(\cur[22]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[23]_i_1 
       (.I0(\cur[24]_i_4_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[23]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(channel0),
        .O(\cur[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[23]_i_2 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__5_n_6),
        .O(RESIZE[23]));
  LUT5 #(
    .INIT(32'h0000DF00)) 
    \cur[24]_i_1 
       (.I0(\sec_reg[0]_rep__1_n_0 ),
        .I1(cur__2),
        .I2(\state_reg[1]_rep_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(rst),
        .O(\cur[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[24]_i_2 
       (.I0(\cur[24]_i_4_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[24]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(channel0),
        .O(\cur[24]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hF7)) 
    \cur[24]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep__0_n_0 ),
        .I2(\ch_reg_n_0_[1] ),
        .O(cur__2));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[24]_i_4 
       (.I0(channel0),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[95] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[24]_i_6_n_0 ),
        .O(\cur[24]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \cur[24]_i_5 
       (.I0(p_0_out0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .O(RESIZE[24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[24]_i_6 
       (.I0(\in_reg_reg_n_0_[79] ),
        .I1(\in_reg_reg_n_0_[63] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[47] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[31] ),
        .O(\cur[24]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[2]_i_1 
       (.I0(ARG_carry__0_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[3]_i_1 
       (.I0(ARG_carry__0_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[4]_i_1 
       (.I0(ARG_carry__0_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[5]_i_1 
       (.I0(ARG_carry__0_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[6]_i_1 
       (.I0(ARG_carry__1_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \cur[7]_i_1 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\cur[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur[7]_i_2 
       (.I0(ARG_carry__1_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\sec_reg[0]_rep__1_n_0 ),
        .O(\cur[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[8]_i_1 
       (.I0(\cur[8]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[8]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[0] ),
        .O(\cur[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[8]_i_2 
       (.I0(\in_reg_reg_n_0_[0] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[80] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[8]_i_4_n_0 ),
        .O(\cur[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[8]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_5),
        .O(RESIZE[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[8]_i_4 
       (.I0(\in_reg_reg_n_0_[64] ),
        .I1(\in_reg_reg_n_0_[48] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[32] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[16] ),
        .O(\cur[8]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \cur[9]_i_1 
       (.I0(\cur[9]_i_2_n_0 ),
        .I1(\sec_reg[0]_rep__1_n_0 ),
        .I2(RESIZE[9]),
        .I3(\state_reg[1]_rep_n_0 ),
        .I4(\in_reg_reg_n_0_[1] ),
        .O(\cur[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8830FFFF88300000)) 
    \cur[9]_i_2 
       (.I0(\in_reg_reg_n_0_[1] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\in_reg_reg_n_0_[81] ),
        .I3(\ch_reg[0]_rep_n_0 ),
        .I4(\ch_reg_n_0_[2] ),
        .I5(\cur[9]_i_4_n_0 ),
        .O(\cur[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \cur[9]_i_3 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_4),
        .O(RESIZE[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \cur[9]_i_4 
       (.I0(\in_reg_reg_n_0_[65] ),
        .I1(\in_reg_reg_n_0_[49] ),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\in_reg_reg_n_0_[33] ),
        .I4(\ch_reg[0]_rep_n_0 ),
        .I5(\in_reg_reg_n_0_[17] ),
        .O(\cur[9]_i_4_n_0 ));
  FDRE \cur_reg[0] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[0]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[0] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[10] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[10]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \cur_reg[11] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[11]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \cur_reg[12] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[12]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \cur_reg[13] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[13]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \cur_reg[14] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[14]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \cur_reg[15] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[15]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \cur_reg[16] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[16]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \cur_reg[17] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[17]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \cur_reg[18] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[18]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \cur_reg[19] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[19]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \cur_reg[1] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[1]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[1] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[20] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[20]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \cur_reg[21] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[21]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \cur_reg[22] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[22]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[22] ),
        .R(1'b0));
  FDRE \cur_reg[23] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[23]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[23] ),
        .R(1'b0));
  FDRE \cur_reg[24] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[24]_i_2_n_0 ),
        .Q(\cur_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \cur_reg[2] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[2]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[2] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[3] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[3]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[3] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[4] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[4]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[4] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[5] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[5]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[5] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[6] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[6]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[6] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[7] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[7]_i_2_n_0 ),
        .Q(\cur_reg_n_0_[7] ),
        .R(\cur[7]_i_1_n_0 ));
  FDRE \cur_reg[8] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[8]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \cur_reg[9] 
       (.C(clk),
        .CE(\cur[24]_i_1_n_0 ),
        .D(\cur[9]_i_1_n_0 ),
        .Q(\cur_reg_n_0_[9] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \dbg_led[2]_INST_0 
       (.I0(first),
        .O(dbg_led[2]));
  FDCE \filt_w0_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[0] ),
        .Q(filt_w0[0]));
  FDCE \filt_w0_reg[10] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[10] ),
        .Q(filt_w0[10]));
  FDCE \filt_w0_reg[11] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[11] ),
        .Q(filt_w0[11]));
  FDCE \filt_w0_reg[12] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[12] ),
        .Q(filt_w0[12]));
  FDCE \filt_w0_reg[13] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[13] ),
        .Q(filt_w0[13]));
  FDCE \filt_w0_reg[14] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[14] ),
        .Q(filt_w0[14]));
  FDCE \filt_w0_reg[15] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[15] ),
        .Q(filt_w0[15]));
  FDCE \filt_w0_reg[16] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[16] ),
        .Q(filt_w0[16]));
  FDCE \filt_w0_reg[17] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[17] ),
        .Q(filt_w0[17]));
  FDCE \filt_w0_reg[18] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[18] ),
        .Q(filt_w0[18]));
  FDCE \filt_w0_reg[19] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[19] ),
        .Q(filt_w0[19]));
  FDCE \filt_w0_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[1] ),
        .Q(filt_w0[1]));
  FDCE \filt_w0_reg[20] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[20] ),
        .Q(filt_w0[20]));
  FDCE \filt_w0_reg[21] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[21] ),
        .Q(filt_w0[21]));
  FDCE \filt_w0_reg[22] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[22] ),
        .Q(filt_w0[22]));
  FDCE \filt_w0_reg[23] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[23] ),
        .Q(filt_w0[23]));
  FDCE \filt_w0_reg[24] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[24] ),
        .Q(filt_w0[24]));
  FDCE \filt_w0_reg[25] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[25] ),
        .Q(filt_w0[25]));
  FDCE \filt_w0_reg[26] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[26] ),
        .Q(filt_w0[26]));
  FDCE \filt_w0_reg[27] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[27] ),
        .Q(filt_w0[27]));
  FDCE \filt_w0_reg[28] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[28] ),
        .Q(filt_w0[28]));
  FDCE \filt_w0_reg[29] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[29] ),
        .Q(filt_w0[29]));
  FDCE \filt_w0_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[2] ),
        .Q(filt_w0[2]));
  FDCE \filt_w0_reg[30] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[30] ),
        .Q(filt_w0[30]));
  FDCE \filt_w0_reg[31] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[31] ),
        .Q(filt_w0[31]));
  FDCE \filt_w0_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[3] ),
        .Q(filt_w0[3]));
  FDCE \filt_w0_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[4] ),
        .Q(filt_w0[4]));
  FDCE \filt_w0_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[5] ),
        .Q(filt_w0[5]));
  FDCE \filt_w0_reg[6] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[6] ),
        .Q(filt_w0[6]));
  FDCE \filt_w0_reg[7] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[7] ),
        .Q(filt_w0[7]));
  FDCE \filt_w0_reg[8] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[8] ),
        .Q(filt_w0[8]));
  FDCE \filt_w0_reg[9] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[9] ),
        .Q(filt_w0[9]));
  FDCE \filt_w1_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[32] ),
        .Q(filt_w1[0]));
  FDCE \filt_w1_reg[10] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[42] ),
        .Q(filt_w1[10]));
  FDCE \filt_w1_reg[11] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[43] ),
        .Q(filt_w1[11]));
  FDCE \filt_w1_reg[12] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[44] ),
        .Q(filt_w1[12]));
  FDCE \filt_w1_reg[13] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[45] ),
        .Q(filt_w1[13]));
  FDCE \filt_w1_reg[14] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[46] ),
        .Q(filt_w1[14]));
  FDCE \filt_w1_reg[15] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[47] ),
        .Q(filt_w1[15]));
  FDCE \filt_w1_reg[16] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[48] ),
        .Q(filt_w1[16]));
  FDCE \filt_w1_reg[17] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[49] ),
        .Q(filt_w1[17]));
  FDCE \filt_w1_reg[18] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[50] ),
        .Q(filt_w1[18]));
  FDCE \filt_w1_reg[19] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[51] ),
        .Q(filt_w1[19]));
  FDCE \filt_w1_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[33] ),
        .Q(filt_w1[1]));
  FDCE \filt_w1_reg[20] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[52] ),
        .Q(filt_w1[20]));
  FDCE \filt_w1_reg[21] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[53] ),
        .Q(filt_w1[21]));
  FDCE \filt_w1_reg[22] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[54] ),
        .Q(filt_w1[22]));
  FDCE \filt_w1_reg[23] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[55] ),
        .Q(filt_w1[23]));
  FDCE \filt_w1_reg[24] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[56] ),
        .Q(filt_w1[24]));
  FDCE \filt_w1_reg[25] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[57] ),
        .Q(filt_w1[25]));
  FDCE \filt_w1_reg[26] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[58] ),
        .Q(filt_w1[26]));
  FDCE \filt_w1_reg[27] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[59] ),
        .Q(filt_w1[27]));
  FDCE \filt_w1_reg[28] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[60] ),
        .Q(filt_w1[28]));
  FDCE \filt_w1_reg[29] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[61] ),
        .Q(filt_w1[29]));
  FDCE \filt_w1_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[34] ),
        .Q(filt_w1[2]));
  FDCE \filt_w1_reg[30] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[62] ),
        .Q(filt_w1[30]));
  FDCE \filt_w1_reg[31] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[63] ),
        .Q(filt_w1[31]));
  FDCE \filt_w1_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[35] ),
        .Q(filt_w1[3]));
  FDCE \filt_w1_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[36] ),
        .Q(filt_w1[4]));
  FDCE \filt_w1_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[37] ),
        .Q(filt_w1[5]));
  FDCE \filt_w1_reg[6] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[38] ),
        .Q(filt_w1[6]));
  FDCE \filt_w1_reg[7] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[39] ),
        .Q(filt_w1[7]));
  FDCE \filt_w1_reg[8] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[40] ),
        .Q(filt_w1[8]));
  FDCE \filt_w1_reg[9] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[41] ),
        .Q(filt_w1[9]));
  FDCE \filt_w2_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[64] ),
        .Q(filt_w2[0]));
  FDCE \filt_w2_reg[10] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[74] ),
        .Q(filt_w2[10]));
  FDCE \filt_w2_reg[11] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[75] ),
        .Q(filt_w2[11]));
  FDCE \filt_w2_reg[12] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[76] ),
        .Q(filt_w2[12]));
  FDCE \filt_w2_reg[13] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[77] ),
        .Q(filt_w2[13]));
  FDCE \filt_w2_reg[14] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[78] ),
        .Q(filt_w2[14]));
  FDCE \filt_w2_reg[15] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[79] ),
        .Q(filt_w2[15]));
  FDCE \filt_w2_reg[16] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[80] ),
        .Q(filt_w2[16]));
  FDCE \filt_w2_reg[17] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[81] ),
        .Q(filt_w2[17]));
  FDCE \filt_w2_reg[18] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[82] ),
        .Q(filt_w2[18]));
  FDCE \filt_w2_reg[19] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[83] ),
        .Q(filt_w2[19]));
  FDCE \filt_w2_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[65] ),
        .Q(filt_w2[1]));
  FDCE \filt_w2_reg[20] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[84] ),
        .Q(filt_w2[20]));
  FDCE \filt_w2_reg[21] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[85] ),
        .Q(filt_w2[21]));
  FDCE \filt_w2_reg[22] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[86] ),
        .Q(filt_w2[22]));
  FDCE \filt_w2_reg[23] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[87] ),
        .Q(filt_w2[23]));
  FDCE \filt_w2_reg[24] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[88] ),
        .Q(filt_w2[24]));
  FDCE \filt_w2_reg[25] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[89] ),
        .Q(filt_w2[25]));
  FDCE \filt_w2_reg[26] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[90] ),
        .Q(filt_w2[26]));
  FDCE \filt_w2_reg[27] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[91] ),
        .Q(filt_w2[27]));
  FDCE \filt_w2_reg[28] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[92] ),
        .Q(filt_w2[28]));
  FDCE \filt_w2_reg[29] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[93] ),
        .Q(filt_w2[29]));
  FDCE \filt_w2_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[66] ),
        .Q(filt_w2[2]));
  FDCE \filt_w2_reg[30] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[94] ),
        .Q(filt_w2[30]));
  FDCE \filt_w2_reg[31] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[95] ),
        .Q(filt_w2[31]));
  FDCE \filt_w2_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[67] ),
        .Q(filt_w2[3]));
  FDCE \filt_w2_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[68] ),
        .Q(filt_w2[4]));
  FDCE \filt_w2_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[69] ),
        .Q(filt_w2[5]));
  FDCE \filt_w2_reg[6] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[70] ),
        .Q(filt_w2[6]));
  FDCE \filt_w2_reg[7] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[71] ),
        .Q(filt_w2[7]));
  FDCE \filt_w2_reg[8] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[72] ),
        .Q(filt_w2[8]));
  FDCE \filt_w2_reg[9] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(\out_reg_reg_n_0_[73] ),
        .Q(filt_w2[9]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hA2)) 
    first_i_1
       (.I0(first),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(first_i_1_n_0));
  FDPE first_reg
       (.C(clk),
        .CE(1'b1),
        .D(first_i_1_n_0),
        .PRE(rst),
        .Q(first));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_1
       (.I0(plusOp_carry__3_n_0),
        .O(SHIFT_RIGHT0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_1__0
       (.I0(p_0_out0),
        .O(i__carry__0_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_2
       (.I0(p_0_out0),
        .O(i__carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_3
       (.I0(p_0_out0),
        .O(i__carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_4
       (.I0(p_0_out0),
        .O(i__carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_1
       (.I0(p_0_out0),
        .O(i__carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_2
       (.I0(p_0_out0),
        .O(i__carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_3
       (.I0(p_0_out0),
        .O(i__carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_1
       (.I0(plusOp_carry__3_n_0),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1__0
       (.I0(ARG_carry__7_n_7),
        .I1(p_0_out0),
        .O(i__carry_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2
       (.I0(plusOp_carry__3_n_0),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_2__0
       (.I0(ARG_carry__6_n_5),
        .I1(ARG_carry__6_n_4),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i__carry_i_3
       (.I0(plusOp_carry__3_n_5),
        .I1(plusOp_carry__3_n_0),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_3__0
       (.I0(ARG_carry__6_n_7),
        .I1(ARG_carry__6_n_6),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_4
       (.I0(ARG_carry__5_n_5),
        .I1(ARG_carry__5_n_4),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_4__0
       (.I0(plusOp_carry__3_n_0),
        .I1(plusOp_carry__3_n_5),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_5
       (.I0(ARG_carry__7_n_7),
        .I1(p_0_out0),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5__0
       (.I0(plusOp_carry__3_n_7),
        .I1(plusOp_carry__3_n_6),
        .O(i__carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_6
       (.I0(ARG_carry__6_n_5),
        .I1(ARG_carry__6_n_4),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_7
       (.I0(ARG_carry__6_n_7),
        .I1(ARG_carry__6_n_6),
        .O(i__carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_8
       (.I0(ARG_carry__5_n_5),
        .I1(ARG_carry__5_n_4),
        .O(i__carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000000000000014)) 
    \in_reg[95]_i_1 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(info_in[0]),
        .I2(last_flag),
        .I3(state[2]),
        .I4(\state_reg[0]_rep__1_n_0 ),
        .I5(rst),
        .O(\in_reg[95]_i_1_n_0 ));
  FDRE \in_reg_reg[0] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[0]),
        .Q(\in_reg_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \in_reg_reg[10] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[10]),
        .Q(\in_reg_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \in_reg_reg[11] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[11]),
        .Q(\in_reg_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \in_reg_reg[12] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[12]),
        .Q(\in_reg_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \in_reg_reg[13] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[13]),
        .Q(\in_reg_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \in_reg_reg[14] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[14]),
        .Q(\in_reg_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \in_reg_reg[15] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[15]),
        .Q(channel0),
        .R(1'b0));
  FDRE \in_reg_reg[16] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[16]),
        .Q(\in_reg_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \in_reg_reg[17] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[17]),
        .Q(\in_reg_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \in_reg_reg[18] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[18]),
        .Q(\in_reg_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \in_reg_reg[19] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[19]),
        .Q(\in_reg_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \in_reg_reg[1] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[1]),
        .Q(\in_reg_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \in_reg_reg[20] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[20]),
        .Q(\in_reg_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \in_reg_reg[21] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[21]),
        .Q(\in_reg_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \in_reg_reg[22] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[22]),
        .Q(\in_reg_reg_n_0_[22] ),
        .R(1'b0));
  FDRE \in_reg_reg[23] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[23]),
        .Q(\in_reg_reg_n_0_[23] ),
        .R(1'b0));
  FDRE \in_reg_reg[24] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[24]),
        .Q(\in_reg_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \in_reg_reg[25] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[25]),
        .Q(\in_reg_reg_n_0_[25] ),
        .R(1'b0));
  FDRE \in_reg_reg[26] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[26]),
        .Q(\in_reg_reg_n_0_[26] ),
        .R(1'b0));
  FDRE \in_reg_reg[27] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[27]),
        .Q(\in_reg_reg_n_0_[27] ),
        .R(1'b0));
  FDRE \in_reg_reg[28] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[28]),
        .Q(\in_reg_reg_n_0_[28] ),
        .R(1'b0));
  FDRE \in_reg_reg[29] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[29]),
        .Q(\in_reg_reg_n_0_[29] ),
        .R(1'b0));
  FDRE \in_reg_reg[2] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[2]),
        .Q(\in_reg_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \in_reg_reg[30] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[30]),
        .Q(\in_reg_reg_n_0_[30] ),
        .R(1'b0));
  FDRE \in_reg_reg[31] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[31]),
        .Q(\in_reg_reg_n_0_[31] ),
        .R(1'b0));
  FDRE \in_reg_reg[32] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[32]),
        .Q(\in_reg_reg_n_0_[32] ),
        .R(1'b0));
  FDRE \in_reg_reg[33] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[33]),
        .Q(\in_reg_reg_n_0_[33] ),
        .R(1'b0));
  FDRE \in_reg_reg[34] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[34]),
        .Q(\in_reg_reg_n_0_[34] ),
        .R(1'b0));
  FDRE \in_reg_reg[35] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[35]),
        .Q(\in_reg_reg_n_0_[35] ),
        .R(1'b0));
  FDRE \in_reg_reg[36] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[36]),
        .Q(\in_reg_reg_n_0_[36] ),
        .R(1'b0));
  FDRE \in_reg_reg[37] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[37]),
        .Q(\in_reg_reg_n_0_[37] ),
        .R(1'b0));
  FDRE \in_reg_reg[38] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[38]),
        .Q(\in_reg_reg_n_0_[38] ),
        .R(1'b0));
  FDRE \in_reg_reg[39] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[39]),
        .Q(\in_reg_reg_n_0_[39] ),
        .R(1'b0));
  FDRE \in_reg_reg[3] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[3]),
        .Q(\in_reg_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \in_reg_reg[40] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[40]),
        .Q(\in_reg_reg_n_0_[40] ),
        .R(1'b0));
  FDRE \in_reg_reg[41] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[41]),
        .Q(\in_reg_reg_n_0_[41] ),
        .R(1'b0));
  FDRE \in_reg_reg[42] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[42]),
        .Q(\in_reg_reg_n_0_[42] ),
        .R(1'b0));
  FDRE \in_reg_reg[43] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[43]),
        .Q(\in_reg_reg_n_0_[43] ),
        .R(1'b0));
  FDRE \in_reg_reg[44] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[44]),
        .Q(\in_reg_reg_n_0_[44] ),
        .R(1'b0));
  FDRE \in_reg_reg[45] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[45]),
        .Q(\in_reg_reg_n_0_[45] ),
        .R(1'b0));
  FDRE \in_reg_reg[46] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[46]),
        .Q(\in_reg_reg_n_0_[46] ),
        .R(1'b0));
  FDRE \in_reg_reg[47] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[47]),
        .Q(\in_reg_reg_n_0_[47] ),
        .R(1'b0));
  FDRE \in_reg_reg[48] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[48]),
        .Q(\in_reg_reg_n_0_[48] ),
        .R(1'b0));
  FDRE \in_reg_reg[49] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[49]),
        .Q(\in_reg_reg_n_0_[49] ),
        .R(1'b0));
  FDRE \in_reg_reg[4] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[4]),
        .Q(\in_reg_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \in_reg_reg[50] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[50]),
        .Q(\in_reg_reg_n_0_[50] ),
        .R(1'b0));
  FDRE \in_reg_reg[51] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[51]),
        .Q(\in_reg_reg_n_0_[51] ),
        .R(1'b0));
  FDRE \in_reg_reg[52] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[52]),
        .Q(\in_reg_reg_n_0_[52] ),
        .R(1'b0));
  FDRE \in_reg_reg[53] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[53]),
        .Q(\in_reg_reg_n_0_[53] ),
        .R(1'b0));
  FDRE \in_reg_reg[54] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[54]),
        .Q(\in_reg_reg_n_0_[54] ),
        .R(1'b0));
  FDRE \in_reg_reg[55] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[55]),
        .Q(\in_reg_reg_n_0_[55] ),
        .R(1'b0));
  FDRE \in_reg_reg[56] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[56]),
        .Q(\in_reg_reg_n_0_[56] ),
        .R(1'b0));
  FDRE \in_reg_reg[57] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[57]),
        .Q(\in_reg_reg_n_0_[57] ),
        .R(1'b0));
  FDRE \in_reg_reg[58] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[58]),
        .Q(\in_reg_reg_n_0_[58] ),
        .R(1'b0));
  FDRE \in_reg_reg[59] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[59]),
        .Q(\in_reg_reg_n_0_[59] ),
        .R(1'b0));
  FDRE \in_reg_reg[5] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[5]),
        .Q(\in_reg_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \in_reg_reg[60] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[60]),
        .Q(\in_reg_reg_n_0_[60] ),
        .R(1'b0));
  FDRE \in_reg_reg[61] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[61]),
        .Q(\in_reg_reg_n_0_[61] ),
        .R(1'b0));
  FDRE \in_reg_reg[62] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[62]),
        .Q(\in_reg_reg_n_0_[62] ),
        .R(1'b0));
  FDRE \in_reg_reg[63] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[63]),
        .Q(\in_reg_reg_n_0_[63] ),
        .R(1'b0));
  FDRE \in_reg_reg[64] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[64]),
        .Q(\in_reg_reg_n_0_[64] ),
        .R(1'b0));
  FDRE \in_reg_reg[65] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[65]),
        .Q(\in_reg_reg_n_0_[65] ),
        .R(1'b0));
  FDRE \in_reg_reg[66] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[66]),
        .Q(\in_reg_reg_n_0_[66] ),
        .R(1'b0));
  FDRE \in_reg_reg[67] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[67]),
        .Q(\in_reg_reg_n_0_[67] ),
        .R(1'b0));
  FDRE \in_reg_reg[68] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[68]),
        .Q(\in_reg_reg_n_0_[68] ),
        .R(1'b0));
  FDRE \in_reg_reg[69] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[69]),
        .Q(\in_reg_reg_n_0_[69] ),
        .R(1'b0));
  FDRE \in_reg_reg[6] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[6]),
        .Q(\in_reg_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \in_reg_reg[70] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[70]),
        .Q(\in_reg_reg_n_0_[70] ),
        .R(1'b0));
  FDRE \in_reg_reg[71] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[71]),
        .Q(\in_reg_reg_n_0_[71] ),
        .R(1'b0));
  FDRE \in_reg_reg[72] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[72]),
        .Q(\in_reg_reg_n_0_[72] ),
        .R(1'b0));
  FDRE \in_reg_reg[73] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[73]),
        .Q(\in_reg_reg_n_0_[73] ),
        .R(1'b0));
  FDRE \in_reg_reg[74] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[74]),
        .Q(\in_reg_reg_n_0_[74] ),
        .R(1'b0));
  FDRE \in_reg_reg[75] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[75]),
        .Q(\in_reg_reg_n_0_[75] ),
        .R(1'b0));
  FDRE \in_reg_reg[76] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[76]),
        .Q(\in_reg_reg_n_0_[76] ),
        .R(1'b0));
  FDRE \in_reg_reg[77] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[77]),
        .Q(\in_reg_reg_n_0_[77] ),
        .R(1'b0));
  FDRE \in_reg_reg[78] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[78]),
        .Q(\in_reg_reg_n_0_[78] ),
        .R(1'b0));
  FDRE \in_reg_reg[79] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[79]),
        .Q(\in_reg_reg_n_0_[79] ),
        .R(1'b0));
  FDRE \in_reg_reg[7] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[7]),
        .Q(\in_reg_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \in_reg_reg[80] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[80]),
        .Q(\in_reg_reg_n_0_[80] ),
        .R(1'b0));
  FDRE \in_reg_reg[81] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[81]),
        .Q(\in_reg_reg_n_0_[81] ),
        .R(1'b0));
  FDRE \in_reg_reg[82] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[82]),
        .Q(\in_reg_reg_n_0_[82] ),
        .R(1'b0));
  FDRE \in_reg_reg[83] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[83]),
        .Q(\in_reg_reg_n_0_[83] ),
        .R(1'b0));
  FDRE \in_reg_reg[84] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[84]),
        .Q(\in_reg_reg_n_0_[84] ),
        .R(1'b0));
  FDRE \in_reg_reg[85] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[85]),
        .Q(\in_reg_reg_n_0_[85] ),
        .R(1'b0));
  FDRE \in_reg_reg[86] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[86]),
        .Q(\in_reg_reg_n_0_[86] ),
        .R(1'b0));
  FDRE \in_reg_reg[87] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[87]),
        .Q(\in_reg_reg_n_0_[87] ),
        .R(1'b0));
  FDRE \in_reg_reg[88] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[88]),
        .Q(\in_reg_reg_n_0_[88] ),
        .R(1'b0));
  FDRE \in_reg_reg[89] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[89]),
        .Q(\in_reg_reg_n_0_[89] ),
        .R(1'b0));
  FDRE \in_reg_reg[8] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[8]),
        .Q(\in_reg_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \in_reg_reg[90] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[90]),
        .Q(\in_reg_reg_n_0_[90] ),
        .R(1'b0));
  FDRE \in_reg_reg[91] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[91]),
        .Q(\in_reg_reg_n_0_[91] ),
        .R(1'b0));
  FDRE \in_reg_reg[92] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[92]),
        .Q(\in_reg_reg_n_0_[92] ),
        .R(1'b0));
  FDRE \in_reg_reg[93] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[93]),
        .Q(\in_reg_reg_n_0_[93] ),
        .R(1'b0));
  FDRE \in_reg_reg[94] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[94]),
        .Q(\in_reg_reg_n_0_[94] ),
        .R(1'b0));
  FDRE \in_reg_reg[95] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[95]),
        .Q(\in_reg_reg_n_0_[95] ),
        .R(1'b0));
  FDRE \in_reg_reg[9] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(D[9]),
        .Q(\in_reg_reg_n_0_[9] ),
        .R(1'b0));
  FDCE \info_out_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[0]),
        .Q(info_out[0]));
  FDCE \info_out_reg[10] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[10]),
        .Q(info_out[10]));
  FDCE \info_out_reg[11] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[11]),
        .Q(info_out[11]));
  FDCE \info_out_reg[12] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[12]),
        .Q(info_out[12]));
  FDCE \info_out_reg[13] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[13]),
        .Q(info_out[13]));
  FDCE \info_out_reg[14] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[14]),
        .Q(info_out[14]));
  FDCE \info_out_reg[15] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[15]),
        .Q(info_out[15]));
  FDCE \info_out_reg[16] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[16]),
        .Q(info_out[16]));
  FDCE \info_out_reg[17] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[17]),
        .Q(info_out[17]));
  FDCE \info_out_reg[18] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[18]),
        .Q(info_out[18]));
  FDCE \info_out_reg[19] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[19]),
        .Q(info_out[19]));
  FDCE \info_out_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[1]),
        .Q(info_out[1]));
  FDCE \info_out_reg[20] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[20]),
        .Q(info_out[20]));
  FDCE \info_out_reg[21] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[21]),
        .Q(info_out[21]));
  FDCE \info_out_reg[22] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[22]),
        .Q(info_out[22]));
  FDCE \info_out_reg[23] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[23]),
        .Q(info_out[23]));
  FDCE \info_out_reg[24] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[24]),
        .Q(info_out[24]));
  FDCE \info_out_reg[25] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[25]),
        .Q(info_out[25]));
  FDCE \info_out_reg[26] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[26]),
        .Q(info_out[26]));
  FDCE \info_out_reg[27] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[27]),
        .Q(info_out[27]));
  FDCE \info_out_reg[28] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[28]),
        .Q(info_out[28]));
  FDCE \info_out_reg[29] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[29]),
        .Q(info_out[29]));
  FDCE \info_out_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[2]),
        .Q(info_out[2]));
  FDCE \info_out_reg[30] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[30]),
        .Q(info_out[30]));
  FDCE \info_out_reg[31] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[31]),
        .Q(info_out[31]));
  FDCE \info_out_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[3]),
        .Q(info_out[3]));
  FDCE \info_out_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[4]),
        .Q(info_out[4]));
  FDCE \info_out_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[5]),
        .Q(info_out[5]));
  FDCE \info_out_reg[6] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[6]),
        .Q(info_out[6]));
  FDCE \info_out_reg[7] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[7]),
        .Q(info_out[7]));
  FDCE \info_out_reg[8] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[8]),
        .Q(info_out[8]));
  FDCE \info_out_reg[9] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(info_reg__0[9]),
        .Q(info_out[9]));
  FDRE \info_reg_reg[0] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[0]),
        .Q(info_reg__0[0]),
        .R(1'b0));
  FDRE \info_reg_reg[10] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[10]),
        .Q(info_reg__0[10]),
        .R(1'b0));
  FDRE \info_reg_reg[11] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[11]),
        .Q(info_reg__0[11]),
        .R(1'b0));
  FDRE \info_reg_reg[12] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[12]),
        .Q(info_reg__0[12]),
        .R(1'b0));
  FDRE \info_reg_reg[13] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[13]),
        .Q(info_reg__0[13]),
        .R(1'b0));
  FDRE \info_reg_reg[14] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[14]),
        .Q(info_reg__0[14]),
        .R(1'b0));
  FDRE \info_reg_reg[15] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[15]),
        .Q(info_reg__0[15]),
        .R(1'b0));
  FDRE \info_reg_reg[16] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[16]),
        .Q(info_reg__0[16]),
        .R(1'b0));
  FDRE \info_reg_reg[17] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[17]),
        .Q(info_reg__0[17]),
        .R(1'b0));
  FDRE \info_reg_reg[18] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[18]),
        .Q(info_reg__0[18]),
        .R(1'b0));
  FDRE \info_reg_reg[19] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[19]),
        .Q(info_reg__0[19]),
        .R(1'b0));
  FDRE \info_reg_reg[1] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[1]),
        .Q(info_reg__0[1]),
        .R(1'b0));
  FDRE \info_reg_reg[20] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[20]),
        .Q(info_reg__0[20]),
        .R(1'b0));
  FDRE \info_reg_reg[21] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[21]),
        .Q(info_reg__0[21]),
        .R(1'b0));
  FDRE \info_reg_reg[22] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[22]),
        .Q(info_reg__0[22]),
        .R(1'b0));
  FDRE \info_reg_reg[23] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[23]),
        .Q(info_reg__0[23]),
        .R(1'b0));
  FDRE \info_reg_reg[24] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[24]),
        .Q(info_reg__0[24]),
        .R(1'b0));
  FDRE \info_reg_reg[25] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[25]),
        .Q(info_reg__0[25]),
        .R(1'b0));
  FDRE \info_reg_reg[26] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[26]),
        .Q(info_reg__0[26]),
        .R(1'b0));
  FDRE \info_reg_reg[27] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[27]),
        .Q(info_reg__0[27]),
        .R(1'b0));
  FDRE \info_reg_reg[28] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[28]),
        .Q(info_reg__0[28]),
        .R(1'b0));
  FDRE \info_reg_reg[29] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[29]),
        .Q(info_reg__0[29]),
        .R(1'b0));
  FDRE \info_reg_reg[2] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[2]),
        .Q(info_reg__0[2]),
        .R(1'b0));
  FDRE \info_reg_reg[30] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[30]),
        .Q(info_reg__0[30]),
        .R(1'b0));
  FDRE \info_reg_reg[31] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[31]),
        .Q(info_reg__0[31]),
        .R(1'b0));
  FDRE \info_reg_reg[3] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[3]),
        .Q(info_reg__0[3]),
        .R(1'b0));
  FDRE \info_reg_reg[4] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[4]),
        .Q(info_reg__0[4]),
        .R(1'b0));
  FDRE \info_reg_reg[5] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[5]),
        .Q(info_reg__0[5]),
        .R(1'b0));
  FDRE \info_reg_reg[6] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[6]),
        .Q(info_reg__0[6]),
        .R(1'b0));
  FDRE \info_reg_reg[7] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[7]),
        .Q(info_reg__0[7]),
        .R(1'b0));
  FDRE \info_reg_reg[8] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[8]),
        .Q(info_reg__0[8]),
        .R(1'b0));
  FDRE \info_reg_reg[9] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(info_in[9]),
        .Q(info_reg__0[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hF0F0F1E0)) 
    last_flag_i_1
       (.I0(state[0]),
        .I1(state[2]),
        .I2(last_flag),
        .I3(info_in[0]),
        .I4(state[1]),
        .O(last_flag_i_1_n_0));
  FDCE last_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(last_flag_i_1_n_0),
        .Q(last_flag));
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[80]_i_1 
       (.I0(plusOp_carry_n_5),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[80]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[81]_i_1 
       (.I0(plusOp_carry_n_4),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[81]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[82]_i_1 
       (.I0(plusOp_carry__0_n_7),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[82]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[83]_i_1 
       (.I0(plusOp_carry__0_n_6),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[83]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[84]_i_1 
       (.I0(plusOp_carry__0_n_5),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[84]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[85]_i_1 
       (.I0(plusOp_carry__0_n_4),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[85]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[86]_i_1 
       (.I0(plusOp_carry__1_n_7),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[86]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[87]_i_1 
       (.I0(plusOp_carry__1_n_6),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[87]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[88]_i_1 
       (.I0(plusOp_carry__1_n_5),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[88]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[89]_i_1 
       (.I0(plusOp_carry__1_n_4),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[89]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[90]_i_1 
       (.I0(plusOp_carry__2_n_7),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[90]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[91]_i_1 
       (.I0(plusOp_carry__2_n_6),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[91]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[92]_i_1 
       (.I0(plusOp_carry__2_n_5),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[92]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[93]_i_1 
       (.I0(plusOp_carry__2_n_4),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[93]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \out_reg[94]_i_1 
       (.I0(\clip1_inferred__0/i__carry__0_n_2 ),
        .I1(rst),
        .I2(\state_reg[1]_rep__1_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(\sec_reg[0]_rep__0_n_0 ),
        .O(\out_reg[94]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \out_reg[94]_i_2 
       (.I0(plusOp_carry__3_n_7),
        .I1(clip1_carry__0_n_2),
        .O(\out_reg[94]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0080)) 
    \out_reg[95]_i_1 
       (.I0(\sec_reg[0]_rep__0_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(\state_reg[1]_rep__1_n_0 ),
        .I3(rst),
        .O(\out_reg[95]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h0E)) 
    \out_reg[95]_i_2 
       (.I0(plusOp_carry__3_n_6),
        .I1(clip1_carry__0_n_2),
        .I2(\clip1_inferred__0/i__carry__0_n_2 ),
        .O(p_3_out));
  FDRE \out_reg_reg[0] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[16] ),
        .Q(\out_reg_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \out_reg_reg[10] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[26] ),
        .Q(\out_reg_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \out_reg_reg[11] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[27] ),
        .Q(\out_reg_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \out_reg_reg[12] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[28] ),
        .Q(\out_reg_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \out_reg_reg[13] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[29] ),
        .Q(\out_reg_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \out_reg_reg[14] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[30] ),
        .Q(\out_reg_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \out_reg_reg[15] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[31] ),
        .Q(\out_reg_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \out_reg_reg[16] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[32] ),
        .Q(\out_reg_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \out_reg_reg[17] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[33] ),
        .Q(\out_reg_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \out_reg_reg[18] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[34] ),
        .Q(\out_reg_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \out_reg_reg[19] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[35] ),
        .Q(\out_reg_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \out_reg_reg[1] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[17] ),
        .Q(\out_reg_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \out_reg_reg[20] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[36] ),
        .Q(\out_reg_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \out_reg_reg[21] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[37] ),
        .Q(\out_reg_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \out_reg_reg[22] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[38] ),
        .Q(\out_reg_reg_n_0_[22] ),
        .R(1'b0));
  FDRE \out_reg_reg[23] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[39] ),
        .Q(\out_reg_reg_n_0_[23] ),
        .R(1'b0));
  FDRE \out_reg_reg[24] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[40] ),
        .Q(\out_reg_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \out_reg_reg[25] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[41] ),
        .Q(\out_reg_reg_n_0_[25] ),
        .R(1'b0));
  FDRE \out_reg_reg[26] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[42] ),
        .Q(\out_reg_reg_n_0_[26] ),
        .R(1'b0));
  FDRE \out_reg_reg[27] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[43] ),
        .Q(\out_reg_reg_n_0_[27] ),
        .R(1'b0));
  FDRE \out_reg_reg[28] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[44] ),
        .Q(\out_reg_reg_n_0_[28] ),
        .R(1'b0));
  FDRE \out_reg_reg[29] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[45] ),
        .Q(\out_reg_reg_n_0_[29] ),
        .R(1'b0));
  FDRE \out_reg_reg[2] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[18] ),
        .Q(\out_reg_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \out_reg_reg[30] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[46] ),
        .Q(\out_reg_reg_n_0_[30] ),
        .R(1'b0));
  FDRE \out_reg_reg[31] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[47] ),
        .Q(\out_reg_reg_n_0_[31] ),
        .R(1'b0));
  FDRE \out_reg_reg[32] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[48] ),
        .Q(\out_reg_reg_n_0_[32] ),
        .R(1'b0));
  FDRE \out_reg_reg[33] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[49] ),
        .Q(\out_reg_reg_n_0_[33] ),
        .R(1'b0));
  FDRE \out_reg_reg[34] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[50] ),
        .Q(\out_reg_reg_n_0_[34] ),
        .R(1'b0));
  FDRE \out_reg_reg[35] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[51] ),
        .Q(\out_reg_reg_n_0_[35] ),
        .R(1'b0));
  FDRE \out_reg_reg[36] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[52] ),
        .Q(\out_reg_reg_n_0_[36] ),
        .R(1'b0));
  FDRE \out_reg_reg[37] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[53] ),
        .Q(\out_reg_reg_n_0_[37] ),
        .R(1'b0));
  FDRE \out_reg_reg[38] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[54] ),
        .Q(\out_reg_reg_n_0_[38] ),
        .R(1'b0));
  FDRE \out_reg_reg[39] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[55] ),
        .Q(\out_reg_reg_n_0_[39] ),
        .R(1'b0));
  FDRE \out_reg_reg[3] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[19] ),
        .Q(\out_reg_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \out_reg_reg[40] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[56] ),
        .Q(\out_reg_reg_n_0_[40] ),
        .R(1'b0));
  FDRE \out_reg_reg[41] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[57] ),
        .Q(\out_reg_reg_n_0_[41] ),
        .R(1'b0));
  FDRE \out_reg_reg[42] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[58] ),
        .Q(\out_reg_reg_n_0_[42] ),
        .R(1'b0));
  FDRE \out_reg_reg[43] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[59] ),
        .Q(\out_reg_reg_n_0_[43] ),
        .R(1'b0));
  FDRE \out_reg_reg[44] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[60] ),
        .Q(\out_reg_reg_n_0_[44] ),
        .R(1'b0));
  FDRE \out_reg_reg[45] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[61] ),
        .Q(\out_reg_reg_n_0_[45] ),
        .R(1'b0));
  FDRE \out_reg_reg[46] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[62] ),
        .Q(\out_reg_reg_n_0_[46] ),
        .R(1'b0));
  FDRE \out_reg_reg[47] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[63] ),
        .Q(\out_reg_reg_n_0_[47] ),
        .R(1'b0));
  FDRE \out_reg_reg[48] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[64] ),
        .Q(\out_reg_reg_n_0_[48] ),
        .R(1'b0));
  FDRE \out_reg_reg[49] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[65] ),
        .Q(\out_reg_reg_n_0_[49] ),
        .R(1'b0));
  FDRE \out_reg_reg[4] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[20] ),
        .Q(\out_reg_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \out_reg_reg[50] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[66] ),
        .Q(\out_reg_reg_n_0_[50] ),
        .R(1'b0));
  FDRE \out_reg_reg[51] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[67] ),
        .Q(\out_reg_reg_n_0_[51] ),
        .R(1'b0));
  FDRE \out_reg_reg[52] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[68] ),
        .Q(\out_reg_reg_n_0_[52] ),
        .R(1'b0));
  FDRE \out_reg_reg[53] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[69] ),
        .Q(\out_reg_reg_n_0_[53] ),
        .R(1'b0));
  FDRE \out_reg_reg[54] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[70] ),
        .Q(\out_reg_reg_n_0_[54] ),
        .R(1'b0));
  FDRE \out_reg_reg[55] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[71] ),
        .Q(\out_reg_reg_n_0_[55] ),
        .R(1'b0));
  FDRE \out_reg_reg[56] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[72] ),
        .Q(\out_reg_reg_n_0_[56] ),
        .R(1'b0));
  FDRE \out_reg_reg[57] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[73] ),
        .Q(\out_reg_reg_n_0_[57] ),
        .R(1'b0));
  FDRE \out_reg_reg[58] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[74] ),
        .Q(\out_reg_reg_n_0_[58] ),
        .R(1'b0));
  FDRE \out_reg_reg[59] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[75] ),
        .Q(\out_reg_reg_n_0_[59] ),
        .R(1'b0));
  FDRE \out_reg_reg[5] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[21] ),
        .Q(\out_reg_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \out_reg_reg[60] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[76] ),
        .Q(\out_reg_reg_n_0_[60] ),
        .R(1'b0));
  FDRE \out_reg_reg[61] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[77] ),
        .Q(\out_reg_reg_n_0_[61] ),
        .R(1'b0));
  FDRE \out_reg_reg[62] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[78] ),
        .Q(\out_reg_reg_n_0_[62] ),
        .R(1'b0));
  FDRE \out_reg_reg[63] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[79] ),
        .Q(\out_reg_reg_n_0_[63] ),
        .R(1'b0));
  FDRE \out_reg_reg[64] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[80] ),
        .Q(\out_reg_reg_n_0_[64] ),
        .R(1'b0));
  FDRE \out_reg_reg[65] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[81] ),
        .Q(\out_reg_reg_n_0_[65] ),
        .R(1'b0));
  FDRE \out_reg_reg[66] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[82] ),
        .Q(\out_reg_reg_n_0_[66] ),
        .R(1'b0));
  FDRE \out_reg_reg[67] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[83] ),
        .Q(\out_reg_reg_n_0_[67] ),
        .R(1'b0));
  FDRE \out_reg_reg[68] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[84] ),
        .Q(\out_reg_reg_n_0_[68] ),
        .R(1'b0));
  FDRE \out_reg_reg[69] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[85] ),
        .Q(\out_reg_reg_n_0_[69] ),
        .R(1'b0));
  FDRE \out_reg_reg[6] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[22] ),
        .Q(\out_reg_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \out_reg_reg[70] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[86] ),
        .Q(\out_reg_reg_n_0_[70] ),
        .R(1'b0));
  FDRE \out_reg_reg[71] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[87] ),
        .Q(\out_reg_reg_n_0_[71] ),
        .R(1'b0));
  FDRE \out_reg_reg[72] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[88] ),
        .Q(\out_reg_reg_n_0_[72] ),
        .R(1'b0));
  FDRE \out_reg_reg[73] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[89] ),
        .Q(\out_reg_reg_n_0_[73] ),
        .R(1'b0));
  FDRE \out_reg_reg[74] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[90] ),
        .Q(\out_reg_reg_n_0_[74] ),
        .R(1'b0));
  FDRE \out_reg_reg[75] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[91] ),
        .Q(\out_reg_reg_n_0_[75] ),
        .R(1'b0));
  FDRE \out_reg_reg[76] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[92] ),
        .Q(\out_reg_reg_n_0_[76] ),
        .R(1'b0));
  FDRE \out_reg_reg[77] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[93] ),
        .Q(\out_reg_reg_n_0_[77] ),
        .R(1'b0));
  FDRE \out_reg_reg[78] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[94] ),
        .Q(\out_reg_reg_n_0_[78] ),
        .R(1'b0));
  FDRE \out_reg_reg[79] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[95] ),
        .Q(\out_reg_reg_n_0_[79] ),
        .R(1'b0));
  FDRE \out_reg_reg[7] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[23] ),
        .Q(\out_reg_reg_n_0_[7] ),
        .R(1'b0));
  FDSE \out_reg_reg[80] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[80]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[80] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[81] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[81]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[81] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[82] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[82]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[82] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[83] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[83]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[83] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[84] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[84]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[84] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[85] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[85]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[85] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[86] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[86]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[86] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[87] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[87]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[87] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[88] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[88]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[88] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[89] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[89]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[89] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDRE \out_reg_reg[8] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[24] ),
        .Q(\out_reg_reg_n_0_[8] ),
        .R(1'b0));
  FDSE \out_reg_reg[90] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[90]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[90] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[91] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[91]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[91] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[92] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[92]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[92] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[93] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[93]_i_1_n_0 ),
        .Q(\out_reg_reg_n_0_[93] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDSE \out_reg_reg[94] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg[94]_i_2_n_0 ),
        .Q(\out_reg_reg_n_0_[94] ),
        .S(\out_reg[94]_i_1_n_0 ));
  FDRE \out_reg_reg[95] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(p_3_out),
        .Q(\out_reg_reg_n_0_[95] ),
        .R(1'b0));
  FDRE \out_reg_reg[9] 
       (.C(clk),
        .CE(\out_reg[95]_i_1_n_0 ),
        .D(\out_reg_reg_n_0_[25] ),
        .Q(\out_reg_reg_n_0_[9] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFF66666660)) 
    overrun_i_1
       (.I0(last_flag),
        .I1(info_in[0]),
        .I2(state[1]),
        .I3(state[0]),
        .I4(state[2]),
        .I5(dbg_led[4]),
        .O(overrun_i_1_n_0));
  FDCE overrun_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(overrun_i_1_n_0),
        .Q(dbg_led[4]));
  CARRY4 plusOp_carry
       (.CI(1'b0),
        .CO({plusOp_carry_n_0,plusOp_carry_n_1,plusOp_carry_n_2,plusOp_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b0}),
        .O({plusOp_carry_n_4,plusOp_carry_n_5,NLW_plusOp_carry_O_UNCONNECTED[1:0]}),
        .S({plusOp_carry_i_1_n_0,plusOp_carry_i_2_n_0,plusOp_carry_i_3_n_0,plusOp_carry_i_4_n_0}));
  CARRY4 plusOp_carry__0
       (.CI(plusOp_carry_n_0),
        .CO({plusOp_carry__0_n_0,plusOp_carry__0_n_1,plusOp_carry__0_n_2,plusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({plusOp_carry__0_n_4,plusOp_carry__0_n_5,plusOp_carry__0_n_6,plusOp_carry__0_n_7}),
        .S({plusOp_carry__0_i_1_n_0,plusOp_carry__0_i_2_n_0,plusOp_carry__0_i_3_n_0,plusOp_carry__0_i_4_n_0}));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__0_i_1
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_4),
        .O(plusOp_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__0_i_2
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_5),
        .O(plusOp_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__0_i_3
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_6),
        .O(plusOp_carry__0_i_3_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__0_i_4
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__2_n_7),
        .O(plusOp_carry__0_i_4_n_0));
  CARRY4 plusOp_carry__1
       (.CI(plusOp_carry__0_n_0),
        .CO({plusOp_carry__1_n_0,plusOp_carry__1_n_1,plusOp_carry__1_n_2,plusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({plusOp_carry__1_n_4,plusOp_carry__1_n_5,plusOp_carry__1_n_6,plusOp_carry__1_n_7}),
        .S({plusOp_carry__1_i_1_n_0,plusOp_carry__1_i_2_n_0,plusOp_carry__1_i_3_n_0,plusOp_carry__1_i_4_n_0}));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__1_i_1
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_4),
        .O(plusOp_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__1_i_2
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_5),
        .O(plusOp_carry__1_i_2_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__1_i_3
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_6),
        .O(plusOp_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__1_i_4
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__3_n_7),
        .O(plusOp_carry__1_i_4_n_0));
  CARRY4 plusOp_carry__2
       (.CI(plusOp_carry__1_n_0),
        .CO({plusOp_carry__2_n_0,plusOp_carry__2_n_1,plusOp_carry__2_n_2,plusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({plusOp_carry__2_n_4,plusOp_carry__2_n_5,plusOp_carry__2_n_6,plusOp_carry__2_n_7}),
        .S({plusOp_carry__2_i_1_n_0,plusOp_carry__2_i_2_n_0,plusOp_carry__2_i_3_n_0,plusOp_carry__2_i_4_n_0}));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__2_i_1
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_4),
        .O(plusOp_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__2_i_2
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_5),
        .O(plusOp_carry__2_i_2_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__2_i_3
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_6),
        .O(plusOp_carry__2_i_3_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__2_i_4
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__4_n_7),
        .O(plusOp_carry__2_i_4_n_0));
  CARRY4 plusOp_carry__3
       (.CI(plusOp_carry__2_n_0),
        .CO({plusOp_carry__3_n_0,NLW_plusOp_carry__3_CO_UNCONNECTED[2],plusOp_carry__3_n_2,plusOp_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b1,1'b0,1'b0}),
        .O({NLW_plusOp_carry__3_O_UNCONNECTED[3],plusOp_carry__3_n_5,plusOp_carry__3_n_6,plusOp_carry__3_n_7}),
        .S({1'b1,plusOp_carry__3_i_1_n_0,plusOp_carry__3_i_2_n_0,plusOp_carry__3_i_3_n_0}));
  LUT3 #(
    .INIT(8'h0E)) 
    plusOp_carry__3_i_1
       (.I0(p_0_out0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .O(plusOp_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__3_i_2
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__5_n_6),
        .O(plusOp_carry__3_i_2_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry__3_i_3
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__5_n_7),
        .O(plusOp_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry_i_1
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_4),
        .O(plusOp_carry_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry_i_2
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_5),
        .O(plusOp_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'h0D)) 
    plusOp_carry_i_3
       (.I0(ARG_carry__1_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .O(plusOp_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    plusOp_carry_i_4
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_7),
        .O(plusOp_carry_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h38)) 
    \sec[0]_i_1 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(\sec_reg[0]_rep__0_n_0 ),
        .O(\sec[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \sec[0]_rep_i_1 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(\sec_reg[0]_rep__0_n_0 ),
        .O(\sec[0]_rep_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \sec[0]_rep_i_1__0 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(\sec_reg[0]_rep__0_n_0 ),
        .O(\sec[0]_rep_i_1__0_n_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \sec[0]_rep_i_1__1 
       (.I0(\state_reg[1]_rep_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(\sec_reg[0]_rep__0_n_0 ),
        .O(\sec[0]_rep_i_1__1_n_0 ));
  (* ORIG_CELL_NAME = "sec_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sec_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sec[0]_i_1_n_0 ),
        .Q(data30));
  (* ORIG_CELL_NAME = "sec_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sec_reg[0]_rep 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sec[0]_rep_i_1_n_0 ),
        .Q(\sec_reg[0]_rep_n_0 ));
  (* ORIG_CELL_NAME = "sec_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sec_reg[0]_rep__0 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sec[0]_rep_i_1__0_n_0 ),
        .Q(\sec_reg[0]_rep__0_n_0 ));
  (* ORIG_CELL_NAME = "sec_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \sec_reg[0]_rep__1 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\sec[0]_rep_i_1__1_n_0 ),
        .Q(\sec_reg[0]_rep__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00010100)) 
    \stale_cnt[0]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .I3(last_flag),
        .I4(info_in[0]),
        .I5(stale_i_3_n_0),
        .O(\stale_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[0]_i_3 
       (.I0(\stale_cnt_reg_n_0_[0] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[0]_i_4 
       (.I0(\stale_cnt_reg_n_0_[3] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[0]_i_5 
       (.I0(\stale_cnt_reg_n_0_[2] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[0]_i_6 
       (.I0(\stale_cnt_reg_n_0_[1] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h5555555455545555)) 
    \stale_cnt[0]_i_7 
       (.I0(\stale_cnt_reg_n_0_[0] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[12]_i_2 
       (.I0(stale_cnt_reg[15]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[12]_i_3 
       (.I0(stale_cnt_reg[14]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[12]_i_4 
       (.I0(stale_cnt_reg[13]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[12]_i_5 
       (.I0(stale_cnt_reg[12]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[4]_i_2 
       (.I0(stale_cnt_reg[7]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[4]_i_3 
       (.I0(stale_cnt_reg[6]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[4]_i_4 
       (.I0(stale_cnt_reg[5]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[4]_i_5 
       (.I0(stale_cnt_reg[4]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[8]_i_2 
       (.I0(stale_cnt_reg[11]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[8]_i_3 
       (.I0(stale_cnt_reg[10]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[8]_i_4 
       (.I0(stale_cnt_reg[9]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAA8AAAA)) 
    \stale_cnt[8]_i_5 
       (.I0(stale_cnt_reg[8]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(last_flag),
        .I5(info_in[0]),
        .O(\stale_cnt[8]_i_5_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[0] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[0]_i_2_n_7 ),
        .Q(\stale_cnt_reg_n_0_[0] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stale_cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\stale_cnt_reg[0]_i_2_n_0 ,\stale_cnt_reg[0]_i_2_n_1 ,\stale_cnt_reg[0]_i_2_n_2 ,\stale_cnt_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\stale_cnt[0]_i_3_n_0 }),
        .O({\stale_cnt_reg[0]_i_2_n_4 ,\stale_cnt_reg[0]_i_2_n_5 ,\stale_cnt_reg[0]_i_2_n_6 ,\stale_cnt_reg[0]_i_2_n_7 }),
        .S({\stale_cnt[0]_i_4_n_0 ,\stale_cnt[0]_i_5_n_0 ,\stale_cnt[0]_i_6_n_0 ,\stale_cnt[0]_i_7_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[10] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[8]_i_1_n_5 ),
        .Q(stale_cnt_reg[10]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[11] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[8]_i_1_n_4 ),
        .Q(stale_cnt_reg[11]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[12] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[12]_i_1_n_7 ),
        .Q(stale_cnt_reg[12]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stale_cnt_reg[12]_i_1 
       (.CI(\stale_cnt_reg[8]_i_1_n_0 ),
        .CO({\NLW_stale_cnt_reg[12]_i_1_CO_UNCONNECTED [3],\stale_cnt_reg[12]_i_1_n_1 ,\stale_cnt_reg[12]_i_1_n_2 ,\stale_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stale_cnt_reg[12]_i_1_n_4 ,\stale_cnt_reg[12]_i_1_n_5 ,\stale_cnt_reg[12]_i_1_n_6 ,\stale_cnt_reg[12]_i_1_n_7 }),
        .S({\stale_cnt[12]_i_2_n_0 ,\stale_cnt[12]_i_3_n_0 ,\stale_cnt[12]_i_4_n_0 ,\stale_cnt[12]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[13] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[12]_i_1_n_6 ),
        .Q(stale_cnt_reg[13]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[14] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[12]_i_1_n_5 ),
        .Q(stale_cnt_reg[14]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[15] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[12]_i_1_n_4 ),
        .Q(stale_cnt_reg[15]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[1] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[0]_i_2_n_6 ),
        .Q(\stale_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[2] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[0]_i_2_n_5 ),
        .Q(\stale_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[3] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[0]_i_2_n_4 ),
        .Q(\stale_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[4] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[4]_i_1_n_7 ),
        .Q(stale_cnt_reg[4]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stale_cnt_reg[4]_i_1 
       (.CI(\stale_cnt_reg[0]_i_2_n_0 ),
        .CO({\stale_cnt_reg[4]_i_1_n_0 ,\stale_cnt_reg[4]_i_1_n_1 ,\stale_cnt_reg[4]_i_1_n_2 ,\stale_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stale_cnt_reg[4]_i_1_n_4 ,\stale_cnt_reg[4]_i_1_n_5 ,\stale_cnt_reg[4]_i_1_n_6 ,\stale_cnt_reg[4]_i_1_n_7 }),
        .S({\stale_cnt[4]_i_2_n_0 ,\stale_cnt[4]_i_3_n_0 ,\stale_cnt[4]_i_4_n_0 ,\stale_cnt[4]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[5] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[4]_i_1_n_6 ),
        .Q(stale_cnt_reg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[6] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[4]_i_1_n_5 ),
        .Q(stale_cnt_reg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[7] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[4]_i_1_n_4 ),
        .Q(stale_cnt_reg[7]));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[8] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[8]_i_1_n_7 ),
        .Q(stale_cnt_reg[8]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stale_cnt_reg[8]_i_1 
       (.CI(\stale_cnt_reg[4]_i_1_n_0 ),
        .CO({\stale_cnt_reg[8]_i_1_n_0 ,\stale_cnt_reg[8]_i_1_n_1 ,\stale_cnt_reg[8]_i_1_n_2 ,\stale_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stale_cnt_reg[8]_i_1_n_4 ,\stale_cnt_reg[8]_i_1_n_5 ,\stale_cnt_reg[8]_i_1_n_6 ,\stale_cnt_reg[8]_i_1_n_7 }),
        .S({\stale_cnt[8]_i_2_n_0 ,\stale_cnt[8]_i_3_n_0 ,\stale_cnt[8]_i_4_n_0 ,\stale_cnt[8]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \stale_cnt_reg[9] 
       (.C(clk),
        .CE(\stale_cnt[0]_i_1_n_0 ),
        .CLR(rst),
        .D(\stale_cnt_reg[8]_i_1_n_6 ),
        .Q(stale_cnt_reg[9]));
  LUT3 #(
    .INIT(8'h51)) 
    stale_i_1
       (.I0(stale_i_2_n_0),
        .I1(stale_i_3_n_0),
        .I2(dbg_led[0]),
        .O(stale_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000006)) 
    stale_i_2
       (.I0(info_in[0]),
        .I1(last_flag),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state[1]),
        .O(stale_i_2_n_0));
  LUT4 #(
    .INIT(16'h4FFF)) 
    stale_i_3
       (.I0(stale_i_4_n_0),
        .I1(stale_i_5_n_0),
        .I2(stale_cnt_reg[15]),
        .I3(stale_cnt_reg[14]),
        .O(stale_i_3_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    stale_i_4
       (.I0(stale_cnt_reg[11]),
        .I1(stale_cnt_reg[10]),
        .I2(stale_cnt_reg[13]),
        .I3(stale_cnt_reg[12]),
        .O(stale_i_4_n_0));
  LUT6 #(
    .INIT(64'h0155FFFFFFFFFFFF)) 
    stale_i_5
       (.I0(stale_cnt_reg[7]),
        .I1(stale_cnt_reg[4]),
        .I2(stale_cnt_reg[5]),
        .I3(stale_cnt_reg[6]),
        .I4(stale_cnt_reg[9]),
        .I5(stale_cnt_reg[8]),
        .O(stale_i_5_n_0));
  FDCE stale_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(stale_i_1_n_0),
        .Q(dbg_led[0]));
  LUT6 #(
    .INIT(64'h1111011000000110)) 
    \state[0]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(info_in[0]),
        .I3(last_flag),
        .I4(state[1]),
        .I5(\state[0]_i_2_n_0 ),
        .O(\state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \state[0]_i_2 
       (.I0(term[2]),
        .I1(term[0]),
        .I2(term[1]),
        .O(\state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1111011000000110)) 
    \state[0]_rep_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(info_in[0]),
        .I3(last_flag),
        .I4(state[1]),
        .I5(\state[0]_i_2_n_0 ),
        .O(\state[0]_rep_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1111011000000110)) 
    \state[0]_rep_i_1__0 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(info_in[0]),
        .I3(last_flag),
        .I4(state[1]),
        .I5(\state[0]_i_2_n_0 ),
        .O(\state[0]_rep_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h1111011000000110)) 
    \state[0]_rep_i_1__1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(info_in[0]),
        .I3(last_flag),
        .I4(state[1]),
        .I5(\state[0]_i_2_n_0 ),
        .O(\state[0]_rep_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFF000000)) 
    \state[1]_i_1 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep_n_0 ),
        .I2(\state[1]_i_2_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(\state[2]_i_3_n_0 ),
        .I5(state[1]),
        .O(\state[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \state[1]_i_2 
       (.I0(\ch_reg_n_0_[1] ),
        .I1(data30),
        .O(\state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFF000000)) 
    \state[1]_rep_i_1 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep__0_n_0 ),
        .I2(\state[1]_i_2_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(\state[2]_i_3_n_0 ),
        .I5(state[1]),
        .O(\state[1]_rep_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFF000000)) 
    \state[1]_rep_i_1__0 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep__0_n_0 ),
        .I2(\state[1]_i_2_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(\state[2]_i_3_n_0 ),
        .I5(state[1]),
        .O(\state[1]_rep_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFF000000)) 
    \state[1]_rep_i_1__1 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep__0_n_0 ),
        .I2(\state[1]_i_2_n_0 ),
        .I3(\state_reg[0]_rep_n_0 ),
        .I4(\state[2]_i_3_n_0 ),
        .I5(state[1]),
        .O(\state[1]_rep_i_1__1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \state[2]_i_1 
       (.I0(\state[2]_i_2_n_0 ),
        .I1(\state[2]_i_3_n_0 ),
        .I2(state[2]),
        .O(\state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    \state[2]_i_2 
       (.I0(data30),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\state_reg[1]_rep__1_n_0 ),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[0]_rep_n_0 ),
        .I5(\ch_reg_n_0_[2] ),
        .O(\state[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFFEEEEEEFFE)) 
    \state[2]_i_3 
       (.I0(state[2]),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(info_in[0]),
        .I3(last_flag),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .I5(\state[0]_i_2_n_0 ),
        .O(\state[2]_i_3_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[0]_i_1_n_0 ),
        .Q(state[0]));
  (* ORIG_CELL_NAME = "state_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[0]_rep 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[0]_rep_i_1_n_0 ),
        .Q(\state_reg[0]_rep_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[0]_rep__0 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[0]_rep_i_1__0_n_0 ),
        .Q(\state_reg[0]_rep__0_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[0]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[0]_rep__1 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[0]_rep_i_1__1_n_0 ),
        .Q(\state_reg[0]_rep__1_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[1]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[1]_i_1_n_0 ),
        .Q(state[1]));
  (* ORIG_CELL_NAME = "state_reg[1]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[1]_rep 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[1]_rep_i_1_n_0 ),
        .Q(\state_reg[1]_rep_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[1]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[1]_rep__0 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[1]_rep_i_1__0_n_0 ),
        .Q(\state_reg[1]_rep__0_n_0 ));
  (* ORIG_CELL_NAME = "state_reg[1]" *) 
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[1]_rep__1 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[1]_rep_i_1__1_n_0 ),
        .Q(\state_reg[1]_rep__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\state[2]_i_1_n_0 ),
        .Q(state[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hF00F0D00)) 
    \term[0]_i_1 
       (.I0(term[2]),
        .I1(term[1]),
        .I2(\state_reg[0]_rep_n_0 ),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .I4(term[0]),
        .O(\term[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hD320)) 
    \term[1]_i_1 
       (.I0(term[0]),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(\state_reg[1]_rep__1_n_0 ),
        .I3(term[1]),
        .O(\term[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hF60F0800)) 
    \term[2]_i_1 
       (.I0(term[0]),
        .I1(term[1]),
        .I2(\state_reg[0]_rep_n_0 ),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .I4(term[2]),
        .O(\term[2]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \term_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\term[0]_i_1_n_0 ),
        .Q(term[0]));
  FDCE #(
    .INIT(1'b0)) 
    \term_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\term[1]_i_1_n_0 ),
        .Q(term[1]));
  FDCE #(
    .INIT(1'b0)) 
    \term_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\term[2]_i_1_n_0 ),
        .Q(term[2]));
  FDCE \ts_out_reg[0] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[0]),
        .Q(ts_out[0]));
  FDCE \ts_out_reg[10] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[10]),
        .Q(ts_out[10]));
  FDCE \ts_out_reg[11] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[11]),
        .Q(ts_out[11]));
  FDCE \ts_out_reg[12] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[12]),
        .Q(ts_out[12]));
  FDCE \ts_out_reg[13] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[13]),
        .Q(ts_out[13]));
  FDCE \ts_out_reg[14] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[14]),
        .Q(ts_out[14]));
  FDCE \ts_out_reg[15] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[15]),
        .Q(ts_out[15]));
  FDCE \ts_out_reg[16] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[16]),
        .Q(ts_out[16]));
  FDCE \ts_out_reg[17] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[17]),
        .Q(ts_out[17]));
  FDCE \ts_out_reg[18] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[18]),
        .Q(ts_out[18]));
  FDCE \ts_out_reg[19] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[19]),
        .Q(ts_out[19]));
  FDCE \ts_out_reg[1] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[1]),
        .Q(ts_out[1]));
  FDCE \ts_out_reg[20] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[20]),
        .Q(ts_out[20]));
  FDCE \ts_out_reg[21] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[21]),
        .Q(ts_out[21]));
  FDCE \ts_out_reg[22] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[22]),
        .Q(ts_out[22]));
  FDCE \ts_out_reg[23] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[23]),
        .Q(ts_out[23]));
  FDCE \ts_out_reg[24] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[24]),
        .Q(ts_out[24]));
  FDCE \ts_out_reg[25] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[25]),
        .Q(ts_out[25]));
  FDCE \ts_out_reg[26] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[26]),
        .Q(ts_out[26]));
  FDCE \ts_out_reg[27] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[27]),
        .Q(ts_out[27]));
  FDCE \ts_out_reg[28] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[28]),
        .Q(ts_out[28]));
  FDCE \ts_out_reg[29] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[29]),
        .Q(ts_out[29]));
  FDCE \ts_out_reg[2] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[2]),
        .Q(ts_out[2]));
  FDCE \ts_out_reg[30] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[30]),
        .Q(ts_out[30]));
  FDCE \ts_out_reg[31] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[31]),
        .Q(ts_out[31]));
  FDCE \ts_out_reg[3] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[3]),
        .Q(ts_out[3]));
  FDCE \ts_out_reg[4] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[4]),
        .Q(ts_out[4]));
  FDCE \ts_out_reg[5] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[5]),
        .Q(ts_out[5]));
  FDCE \ts_out_reg[6] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[6]),
        .Q(ts_out[6]));
  FDCE \ts_out_reg[7] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[7]),
        .Q(ts_out[7]));
  FDCE \ts_out_reg[8] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[8]),
        .Q(ts_out[8]));
  FDCE \ts_out_reg[9] 
       (.C(clk),
        .CE(state[2]),
        .CLR(rst),
        .D(ts_reg[9]),
        .Q(ts_out[9]));
  FDRE \ts_reg_reg[0] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[0]),
        .Q(ts_reg[0]),
        .R(1'b0));
  FDRE \ts_reg_reg[10] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[10]),
        .Q(ts_reg[10]),
        .R(1'b0));
  FDRE \ts_reg_reg[11] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[11]),
        .Q(ts_reg[11]),
        .R(1'b0));
  FDRE \ts_reg_reg[12] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[12]),
        .Q(ts_reg[12]),
        .R(1'b0));
  FDRE \ts_reg_reg[13] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[13]),
        .Q(ts_reg[13]),
        .R(1'b0));
  FDRE \ts_reg_reg[14] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[14]),
        .Q(ts_reg[14]),
        .R(1'b0));
  FDRE \ts_reg_reg[15] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[15]),
        .Q(ts_reg[15]),
        .R(1'b0));
  FDRE \ts_reg_reg[16] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[16]),
        .Q(ts_reg[16]),
        .R(1'b0));
  FDRE \ts_reg_reg[17] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[17]),
        .Q(ts_reg[17]),
        .R(1'b0));
  FDRE \ts_reg_reg[18] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[18]),
        .Q(ts_reg[18]),
        .R(1'b0));
  FDRE \ts_reg_reg[19] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[19]),
        .Q(ts_reg[19]),
        .R(1'b0));
  FDRE \ts_reg_reg[1] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[1]),
        .Q(ts_reg[1]),
        .R(1'b0));
  FDRE \ts_reg_reg[20] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[20]),
        .Q(ts_reg[20]),
        .R(1'b0));
  FDRE \ts_reg_reg[21] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[21]),
        .Q(ts_reg[21]),
        .R(1'b0));
  FDRE \ts_reg_reg[22] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[22]),
        .Q(ts_reg[22]),
        .R(1'b0));
  FDRE \ts_reg_reg[23] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[23]),
        .Q(ts_reg[23]),
        .R(1'b0));
  FDRE \ts_reg_reg[24] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[24]),
        .Q(ts_reg[24]),
        .R(1'b0));
  FDRE \ts_reg_reg[25] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[25]),
        .Q(ts_reg[25]),
        .R(1'b0));
  FDRE \ts_reg_reg[26] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[26]),
        .Q(ts_reg[26]),
        .R(1'b0));
  FDRE \ts_reg_reg[27] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[27]),
        .Q(ts_reg[27]),
        .R(1'b0));
  FDRE \ts_reg_reg[28] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[28]),
        .Q(ts_reg[28]),
        .R(1'b0));
  FDRE \ts_reg_reg[29] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[29]),
        .Q(ts_reg[29]),
        .R(1'b0));
  FDRE \ts_reg_reg[2] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[2]),
        .Q(ts_reg[2]),
        .R(1'b0));
  FDRE \ts_reg_reg[30] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[30]),
        .Q(ts_reg[30]),
        .R(1'b0));
  FDRE \ts_reg_reg[31] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[31]),
        .Q(ts_reg[31]),
        .R(1'b0));
  FDRE \ts_reg_reg[3] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[3]),
        .Q(ts_reg[3]),
        .R(1'b0));
  FDRE \ts_reg_reg[4] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[4]),
        .Q(ts_reg[4]),
        .R(1'b0));
  FDRE \ts_reg_reg[5] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[5]),
        .Q(ts_reg[5]),
        .R(1'b0));
  FDRE \ts_reg_reg[6] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[6]),
        .Q(ts_reg[6]),
        .R(1'b0));
  FDRE \ts_reg_reg[7] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[7]),
        .Q(ts_reg[7]),
        .R(1'b0));
  FDRE \ts_reg_reg[8] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[8]),
        .Q(ts_reg[8]),
        .R(1'b0));
  FDRE \ts_reg_reg[9] 
       (.C(clk),
        .CE(\in_reg[95]_i_1_n_0 ),
        .D(ts_in[9]),
        .Q(ts_reg[9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][10]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[2] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][10]_i_2 
       (.I0(\cur_reg_n_0_[10] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][11]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[3] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][11]_i_2 
       (.I0(\cur_reg_n_0_[11] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][12]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[4] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][12]_i_2 
       (.I0(\cur_reg_n_0_[12] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][13]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[5] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][13]_i_2 
       (.I0(\cur_reg_n_0_[13] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][14]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[6] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][14]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][14]_i_2 
       (.I0(\cur_reg_n_0_[14] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][15]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[7] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][15]_i_2 
       (.I0(\cur_reg_n_0_[15] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][16]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[8] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][16]_i_2 
       (.I0(\cur_reg_n_0_[16] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][17]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[9] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][17]_i_2 
       (.I0(\cur_reg_n_0_[17] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][18]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[10] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][18]_i_2 
       (.I0(\cur_reg_n_0_[18] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][18]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][19]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[11] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][19]_i_2 
       (.I0(\cur_reg_n_0_[19] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][20]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[12] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][20]_i_2 
       (.I0(\cur_reg_n_0_[20] ),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[0][20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][21]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[13] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][21]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][21]_i_2 
       (.I0(\cur_reg_n_0_[21] ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][22]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[14] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][22]_i_2 
       (.I0(\cur_reg_n_0_[22] ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][22]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][23]_i_1 
       (.I0(\cur_reg_n_0_[23] ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][24]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(channel0),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][24]_i_2 
       (.I0(\cur_reg_n_0_[24] ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][24]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[0][7]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[0][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[0][7]_i_2 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .O(\x1[0][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0001FFFF00010000)) 
    \x1[0][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(data30),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[0][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][8]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[0] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][8]_i_2 
       (.I0(\cur_reg_n_0_[8] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[0][9]_i_1 
       (.I0(\x1[0][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[1] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x1[0][9]_i_2 
       (.I0(\cur_reg_n_0_[9] ),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[0][9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][10]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[82] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][11]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[83] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][12]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[84] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][13]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[85] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][14]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[86] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][15]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[87] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][16]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[88] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][17]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[89] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][18]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[90] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][19]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[91] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][20]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[92] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][21]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[93] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[10][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][22]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[94] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[10][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][24]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[95] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[10][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[10][7]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[10][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[10][7]_i_2 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\x1[10][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1000FFFF10000000)) 
    \x1[10][7]_i_3 
       (.I0(data30),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\ch_reg_n_0_[2] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[10][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][8]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[80] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[10][9]_i_1 
       (.I0(\x1[10][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[81] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[10][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][10]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[82] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][11]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[83] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][12]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[84] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][13]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[85] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][14]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[86] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][15]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[87] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][16]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[88] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][17]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[89] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][18]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[90] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][19]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[91] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][20]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[92] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][21]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[93] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[11][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][22]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[94] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[11][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][24]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[95] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[11][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[11][7]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[11][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[11][7]_i_2 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\x1[11][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2000FFFF20000000)) 
    \x1[11][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(data30),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[11][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][8]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[80] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[11][9]_i_1 
       (.I0(\x1[11][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[81] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[11][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][10]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[2] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][11]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[3] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][12]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[4] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][13]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[5] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][14]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[6] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][15]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[7] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][16]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[8] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][17]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[9] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][18]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[10] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][19]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[11] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][20]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[12] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[1][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][21]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[13] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[1][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][22]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[14] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[1][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][24]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(channel0),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[1][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[1][7]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[1][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[1][7]_i_2 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .O(\x1[1][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0010FFFF00100000)) 
    \x1[1][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(data30),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[1][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][8]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[0] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[1][9]_i_1 
       (.I0(\x1[1][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[1] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[1][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][10]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[18] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][11]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[19] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][12]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[20] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][13]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[21] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][14]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[22] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][15]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[23] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][16]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[24] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][17]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[25] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][18]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[26] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][19]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[27] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][20]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[28] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[2][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][21]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[29] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[2][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][22]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[30] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[2][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][24]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[31] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[2][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[2][7]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[2][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[2][7]_i_2 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .O(\x1[2][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0010FFFF00100000)) 
    \x1[2][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(data30),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[2][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][8]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[16] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[2][9]_i_1 
       (.I0(\x1[2][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__1_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[17] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[2][9]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][10]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[18] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][11]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[19] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][12]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[20] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][13]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[21] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][14]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[22] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][15]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[23] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][16]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[24] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][17]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[25] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][17]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][18]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[26] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][19]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[27] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][20]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[28] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][20]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][21]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[29] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][21]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][22]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[30] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][22]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][24]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[31] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][24]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \x1[3][7]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000001F100000)) 
    \x1[3][7]_i_2 
       (.I0(\x1[3][7]_i_3_n_0 ),
        .I1(\x1[3][7]_i_4_n_0 ),
        .I2(\state_reg[1]_rep_n_0 ),
        .I3(first),
        .I4(\state_reg[0]_rep__0_n_0 ),
        .I5(rst),
        .O(\x1[3][7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \x1[3][7]_i_3 
       (.I0(\ch_reg_n_0_[1] ),
        .I1(\ch_reg_n_0_[2] ),
        .O(\x1[3][7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \x1[3][7]_i_4 
       (.I0(\ch_reg[0]_rep__0_n_0 ),
        .I1(data30),
        .O(\x1[3][7]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][8]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[16] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[3][9]_i_1 
       (.I0(\x1[3][7]_i_2_n_0 ),
        .I1(\in_reg_reg_n_0_[17] ),
        .I2(\state_reg[1]_rep_n_0 ),
        .O(\x1[3][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][10]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[34] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][11]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[35] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][12]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[36] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][13]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[37] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][14]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[38] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][15]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[39] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][16]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[40] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][17]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[41] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][18]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[42] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][19]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[43] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][20]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[44] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[4][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][21]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[45] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[4][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][22]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[46] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[4][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][24]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[47] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[4][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[4][7]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[4][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[4][7]_i_2 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .O(\x1[4][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0010FFFF00100000)) 
    \x1[4][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(data30),
        .I2(\ch_reg_n_0_[1] ),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[4][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][8]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[32] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[4][9]_i_1 
       (.I0(\x1[4][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[33] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[4][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][10]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[34] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][11]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[35] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][12]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[36] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][13]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[37] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][14]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[38] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][15]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[39] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][16]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[40] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][17]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[41] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][18]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[42] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][19]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[43] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][20]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[44] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[5][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][21]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[45] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[5][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][22]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[46] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[5][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][24]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[47] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[5][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[5][7]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[5][7]_i_2 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .O(\x1[5][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1000FFFF10000000)) 
    \x1[5][7]_i_3 
       (.I0(\ch_reg_n_0_[2] ),
        .I1(\ch_reg[0]_rep__0_n_0 ),
        .I2(data30),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[5][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][8]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[32] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[5][9]_i_1 
       (.I0(\x1[5][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[33] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[5][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][10]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[50] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][11]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[51] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][12]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[52] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][13]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[53] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][14]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[54] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][15]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[55] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][16]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[56] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][17]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[57] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][18]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[58] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][19]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[59] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][20]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[60] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[6][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][21]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[61] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[6][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][22]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[62] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[6][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][24]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[63] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[6][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[6][7]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[6][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[6][7]_i_2 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .O(\x1[6][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0008FFFF00080000)) 
    \x1[6][7]_i_3 
       (.I0(\ch_reg[0]_rep__0_n_0 ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\ch_reg_n_0_[2] ),
        .I3(data30),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[6][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][8]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[48] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[6][9]_i_1 
       (.I0(\x1[6][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[49] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[6][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][10]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[50] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][11]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[51] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][12]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[52] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][13]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[53] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][14]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[54] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][15]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[55] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][16]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[56] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][17]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[57] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][18]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[58] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][19]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[59] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][20]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[60] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[7][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][21]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[61] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[7][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][22]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[62] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[7][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][24]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[63] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[7][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[7][7]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[7][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[7][7]_i_2 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\x1[7][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2000FFFF20000000)) 
    \x1[7][7]_i_3 
       (.I0(\ch_reg_n_0_[1] ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(data30),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[7][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][8]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[48] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[7][9]_i_1 
       (.I0(\x1[7][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep__0_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[49] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[7][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][10]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[66] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][11]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[67] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][12]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[68] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][13]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[69] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][14]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[70] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][15]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[71] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][16]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[72] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][17]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[73] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][18]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[74] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][19]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[75] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][20]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[76] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][21]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[77] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[8][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][22]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[78] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[8][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][24]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[79] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[8][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[8][7]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\x1[8][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[8][7]_i_2 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\x1[8][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0010FFFF00100000)) 
    \x1[8][7]_i_3 
       (.I0(data30),
        .I1(\ch_reg_n_0_[1] ),
        .I2(\ch_reg_n_0_[2] ),
        .I3(\ch_reg[0]_rep__0_n_0 ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[8][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][8]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[64] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[8][9]_i_1 
       (.I0(\x1[8][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[65] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[8][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][10]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[66] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][11]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[67] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][12]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[68] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][13]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[69] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][14]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[70] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][15]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[71] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][16]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[72] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][17]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[73] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][18]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[74] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][19]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[75] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][20]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[76] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][21]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[77] ),
        .I4(\state_reg[1]_rep__0_n_0 ),
        .O(\x1[9][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][22]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[78] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[9][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][24]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[79] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .O(\x1[9][24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \x1[9][7]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \x1[9][7]_i_2 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .O(\x1[9][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1000FFFF10000000)) 
    \x1[9][7]_i_3 
       (.I0(\ch_reg[0]_rep__0_n_0 ),
        .I1(\ch_reg_n_0_[1] ),
        .I2(data30),
        .I3(\ch_reg_n_0_[2] ),
        .I4(\state_reg[1]_rep_n_0 ),
        .I5(first),
        .O(\x1[9][7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][8]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[64] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \x1[9][9]_i_1 
       (.I0(\x1[9][7]_i_3_n_0 ),
        .I1(\state_reg[0]_rep_n_0 ),
        .I2(rst),
        .I3(\in_reg_reg_n_0_[65] ),
        .I4(\state_reg[1]_rep__1_n_0 ),
        .O(\x1[9][9]_i_1_n_0 ));
  FDRE \x1_reg[0][0] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[0]_0 [0]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x1_reg[0][10] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [10]),
        .S(\x1[0][10]_i_1_n_0 ));
  FDSE \x1_reg[0][11] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [11]),
        .S(\x1[0][11]_i_1_n_0 ));
  FDSE \x1_reg[0][12] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [12]),
        .S(\x1[0][12]_i_1_n_0 ));
  FDSE \x1_reg[0][13] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [13]),
        .S(\x1[0][13]_i_1_n_0 ));
  FDSE \x1_reg[0][14] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [14]),
        .S(\x1[0][14]_i_1_n_0 ));
  FDSE \x1_reg[0][15] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [15]),
        .S(\x1[0][15]_i_1_n_0 ));
  FDSE \x1_reg[0][16] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [16]),
        .S(\x1[0][16]_i_1_n_0 ));
  FDSE \x1_reg[0][17] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [17]),
        .S(\x1[0][17]_i_1_n_0 ));
  FDSE \x1_reg[0][18] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [18]),
        .S(\x1[0][18]_i_1_n_0 ));
  FDSE \x1_reg[0][19] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [19]),
        .S(\x1[0][19]_i_1_n_0 ));
  FDRE \x1_reg[0][1] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[0]_0 [1]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x1_reg[0][20] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [20]),
        .S(\x1[0][20]_i_1_n_0 ));
  FDSE \x1_reg[0][21] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [21]),
        .S(\x1[0][21]_i_1_n_0 ));
  FDSE \x1_reg[0][22] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [22]),
        .S(\x1[0][22]_i_1_n_0 ));
  FDSE \x1_reg[0][23] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[0]_0 [23]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDSE \x1_reg[0][24] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [24]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDRE \x1_reg[0][2] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[0]_0 [2]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x1_reg[0][3] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[0]_0 [3]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x1_reg[0][4] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[0]_0 [4]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x1_reg[0][5] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[0]_0 [5]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x1_reg[0][6] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[0]_0 [6]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x1_reg[0][7] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[0]_0 [7]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x1_reg[0][8] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [8]),
        .S(\x1[0][8]_i_1_n_0 ));
  FDSE \x1_reg[0][9] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[0]_0 [9]),
        .S(\x1[0][9]_i_1_n_0 ));
  FDRE \x1_reg[10][0] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[10]_10 [0]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x1_reg[10][10] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [10]),
        .S(\x1[10][10]_i_1_n_0 ));
  FDSE \x1_reg[10][11] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [11]),
        .S(\x1[10][11]_i_1_n_0 ));
  FDSE \x1_reg[10][12] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [12]),
        .S(\x1[10][12]_i_1_n_0 ));
  FDSE \x1_reg[10][13] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [13]),
        .S(\x1[10][13]_i_1_n_0 ));
  FDSE \x1_reg[10][14] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [14]),
        .S(\x1[10][14]_i_1_n_0 ));
  FDSE \x1_reg[10][15] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [15]),
        .S(\x1[10][15]_i_1_n_0 ));
  FDSE \x1_reg[10][16] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [16]),
        .S(\x1[10][16]_i_1_n_0 ));
  FDSE \x1_reg[10][17] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [17]),
        .S(\x1[10][17]_i_1_n_0 ));
  FDSE \x1_reg[10][18] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [18]),
        .S(\x1[10][18]_i_1_n_0 ));
  FDSE \x1_reg[10][19] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [19]),
        .S(\x1[10][19]_i_1_n_0 ));
  FDRE \x1_reg[10][1] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[10]_10 [1]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x1_reg[10][20] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [20]),
        .S(\x1[10][20]_i_1_n_0 ));
  FDSE \x1_reg[10][21] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [21]),
        .S(\x1[10][21]_i_1_n_0 ));
  FDSE \x1_reg[10][22] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [22]),
        .S(\x1[10][22]_i_1_n_0 ));
  FDSE \x1_reg[10][23] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[10]_10 [23]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDSE \x1_reg[10][24] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [24]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDRE \x1_reg[10][2] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[10]_10 [2]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x1_reg[10][3] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[10]_10 [3]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x1_reg[10][4] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[10]_10 [4]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x1_reg[10][5] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[10]_10 [5]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x1_reg[10][6] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[10]_10 [6]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x1_reg[10][7] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[10]_10 [7]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x1_reg[10][8] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [8]),
        .S(\x1[10][8]_i_1_n_0 ));
  FDSE \x1_reg[10][9] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[10]_10 [9]),
        .S(\x1[10][9]_i_1_n_0 ));
  FDRE \x1_reg[11][0] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[11]_11 [0]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x1_reg[11][10] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [10]),
        .S(\x1[11][10]_i_1_n_0 ));
  FDSE \x1_reg[11][11] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [11]),
        .S(\x1[11][11]_i_1_n_0 ));
  FDSE \x1_reg[11][12] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [12]),
        .S(\x1[11][12]_i_1_n_0 ));
  FDSE \x1_reg[11][13] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [13]),
        .S(\x1[11][13]_i_1_n_0 ));
  FDSE \x1_reg[11][14] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [14]),
        .S(\x1[11][14]_i_1_n_0 ));
  FDSE \x1_reg[11][15] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [15]),
        .S(\x1[11][15]_i_1_n_0 ));
  FDSE \x1_reg[11][16] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [16]),
        .S(\x1[11][16]_i_1_n_0 ));
  FDSE \x1_reg[11][17] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [17]),
        .S(\x1[11][17]_i_1_n_0 ));
  FDSE \x1_reg[11][18] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [18]),
        .S(\x1[11][18]_i_1_n_0 ));
  FDSE \x1_reg[11][19] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [19]),
        .S(\x1[11][19]_i_1_n_0 ));
  FDRE \x1_reg[11][1] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[11]_11 [1]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x1_reg[11][20] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [20]),
        .S(\x1[11][20]_i_1_n_0 ));
  FDSE \x1_reg[11][21] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [21]),
        .S(\x1[11][21]_i_1_n_0 ));
  FDSE \x1_reg[11][22] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [22]),
        .S(\x1[11][22]_i_1_n_0 ));
  FDSE \x1_reg[11][23] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[11]_11 [23]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDSE \x1_reg[11][24] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [24]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDRE \x1_reg[11][2] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[11]_11 [2]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x1_reg[11][3] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[11]_11 [3]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x1_reg[11][4] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[11]_11 [4]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x1_reg[11][5] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[11]_11 [5]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x1_reg[11][6] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[11]_11 [6]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x1_reg[11][7] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[11]_11 [7]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x1_reg[11][8] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [8]),
        .S(\x1[11][8]_i_1_n_0 ));
  FDSE \x1_reg[11][9] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[11]_11 [9]),
        .S(\x1[11][9]_i_1_n_0 ));
  FDRE \x1_reg[1][0] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[1]_1 [0]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x1_reg[1][10] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [10]),
        .S(\x1[1][10]_i_1_n_0 ));
  FDSE \x1_reg[1][11] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [11]),
        .S(\x1[1][11]_i_1_n_0 ));
  FDSE \x1_reg[1][12] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [12]),
        .S(\x1[1][12]_i_1_n_0 ));
  FDSE \x1_reg[1][13] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [13]),
        .S(\x1[1][13]_i_1_n_0 ));
  FDSE \x1_reg[1][14] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [14]),
        .S(\x1[1][14]_i_1_n_0 ));
  FDSE \x1_reg[1][15] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [15]),
        .S(\x1[1][15]_i_1_n_0 ));
  FDSE \x1_reg[1][16] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [16]),
        .S(\x1[1][16]_i_1_n_0 ));
  FDSE \x1_reg[1][17] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [17]),
        .S(\x1[1][17]_i_1_n_0 ));
  FDSE \x1_reg[1][18] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [18]),
        .S(\x1[1][18]_i_1_n_0 ));
  FDSE \x1_reg[1][19] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [19]),
        .S(\x1[1][19]_i_1_n_0 ));
  FDRE \x1_reg[1][1] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[1]_1 [1]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x1_reg[1][20] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [20]),
        .S(\x1[1][20]_i_1_n_0 ));
  FDSE \x1_reg[1][21] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [21]),
        .S(\x1[1][21]_i_1_n_0 ));
  FDSE \x1_reg[1][22] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [22]),
        .S(\x1[1][22]_i_1_n_0 ));
  FDSE \x1_reg[1][23] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[1]_1 [23]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDSE \x1_reg[1][24] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [24]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDRE \x1_reg[1][2] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[1]_1 [2]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x1_reg[1][3] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[1]_1 [3]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x1_reg[1][4] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[1]_1 [4]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x1_reg[1][5] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[1]_1 [5]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x1_reg[1][6] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[1]_1 [6]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x1_reg[1][7] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[1]_1 [7]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x1_reg[1][8] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [8]),
        .S(\x1[1][8]_i_1_n_0 ));
  FDSE \x1_reg[1][9] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[1]_1 [9]),
        .S(\x1[1][9]_i_1_n_0 ));
  FDRE \x1_reg[2][0] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[2]_2 [0]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x1_reg[2][10] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [10]),
        .S(\x1[2][10]_i_1_n_0 ));
  FDSE \x1_reg[2][11] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [11]),
        .S(\x1[2][11]_i_1_n_0 ));
  FDSE \x1_reg[2][12] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [12]),
        .S(\x1[2][12]_i_1_n_0 ));
  FDSE \x1_reg[2][13] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [13]),
        .S(\x1[2][13]_i_1_n_0 ));
  FDSE \x1_reg[2][14] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [14]),
        .S(\x1[2][14]_i_1_n_0 ));
  FDSE \x1_reg[2][15] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [15]),
        .S(\x1[2][15]_i_1_n_0 ));
  FDSE \x1_reg[2][16] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [16]),
        .S(\x1[2][16]_i_1_n_0 ));
  FDSE \x1_reg[2][17] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [17]),
        .S(\x1[2][17]_i_1_n_0 ));
  FDSE \x1_reg[2][18] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [18]),
        .S(\x1[2][18]_i_1_n_0 ));
  FDSE \x1_reg[2][19] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [19]),
        .S(\x1[2][19]_i_1_n_0 ));
  FDRE \x1_reg[2][1] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[2]_2 [1]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x1_reg[2][20] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [20]),
        .S(\x1[2][20]_i_1_n_0 ));
  FDSE \x1_reg[2][21] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [21]),
        .S(\x1[2][21]_i_1_n_0 ));
  FDSE \x1_reg[2][22] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [22]),
        .S(\x1[2][22]_i_1_n_0 ));
  FDSE \x1_reg[2][23] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[2]_2 [23]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDSE \x1_reg[2][24] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [24]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDRE \x1_reg[2][2] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[2]_2 [2]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x1_reg[2][3] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[2]_2 [3]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x1_reg[2][4] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[2]_2 [4]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x1_reg[2][5] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[2]_2 [5]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x1_reg[2][6] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[2]_2 [6]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x1_reg[2][7] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[2]_2 [7]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x1_reg[2][8] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [8]),
        .S(\x1[2][8]_i_1_n_0 ));
  FDSE \x1_reg[2][9] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[2]_2 [9]),
        .S(\x1[2][9]_i_1_n_0 ));
  FDRE \x1_reg[3][0] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[3]_3 [0]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x1_reg[3][10] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [10]),
        .S(\x1[3][10]_i_1_n_0 ));
  FDSE \x1_reg[3][11] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [11]),
        .S(\x1[3][11]_i_1_n_0 ));
  FDSE \x1_reg[3][12] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [12]),
        .S(\x1[3][12]_i_1_n_0 ));
  FDSE \x1_reg[3][13] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [13]),
        .S(\x1[3][13]_i_1_n_0 ));
  FDSE \x1_reg[3][14] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [14]),
        .S(\x1[3][14]_i_1_n_0 ));
  FDSE \x1_reg[3][15] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [15]),
        .S(\x1[3][15]_i_1_n_0 ));
  FDSE \x1_reg[3][16] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [16]),
        .S(\x1[3][16]_i_1_n_0 ));
  FDSE \x1_reg[3][17] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [17]),
        .S(\x1[3][17]_i_1_n_0 ));
  FDSE \x1_reg[3][18] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [18]),
        .S(\x1[3][18]_i_1_n_0 ));
  FDSE \x1_reg[3][19] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [19]),
        .S(\x1[3][19]_i_1_n_0 ));
  FDRE \x1_reg[3][1] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[3]_3 [1]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x1_reg[3][20] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [20]),
        .S(\x1[3][20]_i_1_n_0 ));
  FDSE \x1_reg[3][21] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [21]),
        .S(\x1[3][21]_i_1_n_0 ));
  FDSE \x1_reg[3][22] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [22]),
        .S(\x1[3][22]_i_1_n_0 ));
  FDSE \x1_reg[3][23] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[3]_3 [23]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDSE \x1_reg[3][24] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [24]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDRE \x1_reg[3][2] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[3]_3 [2]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x1_reg[3][3] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[3]_3 [3]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x1_reg[3][4] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[3]_3 [4]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x1_reg[3][5] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[3]_3 [5]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x1_reg[3][6] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[3]_3 [6]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x1_reg[3][7] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[3]_3 [7]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x1_reg[3][8] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [8]),
        .S(\x1[3][8]_i_1_n_0 ));
  FDSE \x1_reg[3][9] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[3]_3 [9]),
        .S(\x1[3][9]_i_1_n_0 ));
  FDRE \x1_reg[4][0] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[4]_4 [0]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x1_reg[4][10] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [10]),
        .S(\x1[4][10]_i_1_n_0 ));
  FDSE \x1_reg[4][11] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [11]),
        .S(\x1[4][11]_i_1_n_0 ));
  FDSE \x1_reg[4][12] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [12]),
        .S(\x1[4][12]_i_1_n_0 ));
  FDSE \x1_reg[4][13] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [13]),
        .S(\x1[4][13]_i_1_n_0 ));
  FDSE \x1_reg[4][14] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [14]),
        .S(\x1[4][14]_i_1_n_0 ));
  FDSE \x1_reg[4][15] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [15]),
        .S(\x1[4][15]_i_1_n_0 ));
  FDSE \x1_reg[4][16] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [16]),
        .S(\x1[4][16]_i_1_n_0 ));
  FDSE \x1_reg[4][17] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [17]),
        .S(\x1[4][17]_i_1_n_0 ));
  FDSE \x1_reg[4][18] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [18]),
        .S(\x1[4][18]_i_1_n_0 ));
  FDSE \x1_reg[4][19] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [19]),
        .S(\x1[4][19]_i_1_n_0 ));
  FDRE \x1_reg[4][1] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[4]_4 [1]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x1_reg[4][20] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [20]),
        .S(\x1[4][20]_i_1_n_0 ));
  FDSE \x1_reg[4][21] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [21]),
        .S(\x1[4][21]_i_1_n_0 ));
  FDSE \x1_reg[4][22] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [22]),
        .S(\x1[4][22]_i_1_n_0 ));
  FDSE \x1_reg[4][23] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[4]_4 [23]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDSE \x1_reg[4][24] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [24]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDRE \x1_reg[4][2] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[4]_4 [2]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x1_reg[4][3] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[4]_4 [3]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x1_reg[4][4] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[4]_4 [4]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x1_reg[4][5] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[4]_4 [5]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x1_reg[4][6] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[4]_4 [6]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x1_reg[4][7] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[4]_4 [7]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x1_reg[4][8] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [8]),
        .S(\x1[4][8]_i_1_n_0 ));
  FDSE \x1_reg[4][9] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[4]_4 [9]),
        .S(\x1[4][9]_i_1_n_0 ));
  FDRE \x1_reg[5][0] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[5]_5 [0]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x1_reg[5][10] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [10]),
        .S(\x1[5][10]_i_1_n_0 ));
  FDSE \x1_reg[5][11] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [11]),
        .S(\x1[5][11]_i_1_n_0 ));
  FDSE \x1_reg[5][12] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [12]),
        .S(\x1[5][12]_i_1_n_0 ));
  FDSE \x1_reg[5][13] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [13]),
        .S(\x1[5][13]_i_1_n_0 ));
  FDSE \x1_reg[5][14] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [14]),
        .S(\x1[5][14]_i_1_n_0 ));
  FDSE \x1_reg[5][15] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [15]),
        .S(\x1[5][15]_i_1_n_0 ));
  FDSE \x1_reg[5][16] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [16]),
        .S(\x1[5][16]_i_1_n_0 ));
  FDSE \x1_reg[5][17] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [17]),
        .S(\x1[5][17]_i_1_n_0 ));
  FDSE \x1_reg[5][18] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [18]),
        .S(\x1[5][18]_i_1_n_0 ));
  FDSE \x1_reg[5][19] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [19]),
        .S(\x1[5][19]_i_1_n_0 ));
  FDRE \x1_reg[5][1] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[5]_5 [1]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x1_reg[5][20] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [20]),
        .S(\x1[5][20]_i_1_n_0 ));
  FDSE \x1_reg[5][21] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [21]),
        .S(\x1[5][21]_i_1_n_0 ));
  FDSE \x1_reg[5][22] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [22]),
        .S(\x1[5][22]_i_1_n_0 ));
  FDSE \x1_reg[5][23] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[5]_5 [23]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDSE \x1_reg[5][24] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [24]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDRE \x1_reg[5][2] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[5]_5 [2]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x1_reg[5][3] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[5]_5 [3]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x1_reg[5][4] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[5]_5 [4]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x1_reg[5][5] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[5]_5 [5]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x1_reg[5][6] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[5]_5 [6]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x1_reg[5][7] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[5]_5 [7]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x1_reg[5][8] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [8]),
        .S(\x1[5][8]_i_1_n_0 ));
  FDSE \x1_reg[5][9] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[5]_5 [9]),
        .S(\x1[5][9]_i_1_n_0 ));
  FDRE \x1_reg[6][0] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[6]_6 [0]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x1_reg[6][10] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [10]),
        .S(\x1[6][10]_i_1_n_0 ));
  FDSE \x1_reg[6][11] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [11]),
        .S(\x1[6][11]_i_1_n_0 ));
  FDSE \x1_reg[6][12] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [12]),
        .S(\x1[6][12]_i_1_n_0 ));
  FDSE \x1_reg[6][13] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [13]),
        .S(\x1[6][13]_i_1_n_0 ));
  FDSE \x1_reg[6][14] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [14]),
        .S(\x1[6][14]_i_1_n_0 ));
  FDSE \x1_reg[6][15] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [15]),
        .S(\x1[6][15]_i_1_n_0 ));
  FDSE \x1_reg[6][16] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [16]),
        .S(\x1[6][16]_i_1_n_0 ));
  FDSE \x1_reg[6][17] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [17]),
        .S(\x1[6][17]_i_1_n_0 ));
  FDSE \x1_reg[6][18] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [18]),
        .S(\x1[6][18]_i_1_n_0 ));
  FDSE \x1_reg[6][19] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [19]),
        .S(\x1[6][19]_i_1_n_0 ));
  FDRE \x1_reg[6][1] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[6]_6 [1]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x1_reg[6][20] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [20]),
        .S(\x1[6][20]_i_1_n_0 ));
  FDSE \x1_reg[6][21] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [21]),
        .S(\x1[6][21]_i_1_n_0 ));
  FDSE \x1_reg[6][22] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [22]),
        .S(\x1[6][22]_i_1_n_0 ));
  FDSE \x1_reg[6][23] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[6]_6 [23]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDSE \x1_reg[6][24] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [24]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDRE \x1_reg[6][2] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[6]_6 [2]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x1_reg[6][3] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[6]_6 [3]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x1_reg[6][4] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[6]_6 [4]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x1_reg[6][5] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[6]_6 [5]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x1_reg[6][6] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[6]_6 [6]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x1_reg[6][7] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[6]_6 [7]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x1_reg[6][8] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [8]),
        .S(\x1[6][8]_i_1_n_0 ));
  FDSE \x1_reg[6][9] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[6]_6 [9]),
        .S(\x1[6][9]_i_1_n_0 ));
  FDRE \x1_reg[7][0] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[7]_7 [0]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x1_reg[7][10] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [10]),
        .S(\x1[7][10]_i_1_n_0 ));
  FDSE \x1_reg[7][11] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [11]),
        .S(\x1[7][11]_i_1_n_0 ));
  FDSE \x1_reg[7][12] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [12]),
        .S(\x1[7][12]_i_1_n_0 ));
  FDSE \x1_reg[7][13] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [13]),
        .S(\x1[7][13]_i_1_n_0 ));
  FDSE \x1_reg[7][14] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [14]),
        .S(\x1[7][14]_i_1_n_0 ));
  FDSE \x1_reg[7][15] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [15]),
        .S(\x1[7][15]_i_1_n_0 ));
  FDSE \x1_reg[7][16] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [16]),
        .S(\x1[7][16]_i_1_n_0 ));
  FDSE \x1_reg[7][17] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [17]),
        .S(\x1[7][17]_i_1_n_0 ));
  FDSE \x1_reg[7][18] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [18]),
        .S(\x1[7][18]_i_1_n_0 ));
  FDSE \x1_reg[7][19] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [19]),
        .S(\x1[7][19]_i_1_n_0 ));
  FDRE \x1_reg[7][1] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[7]_7 [1]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x1_reg[7][20] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [20]),
        .S(\x1[7][20]_i_1_n_0 ));
  FDSE \x1_reg[7][21] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [21]),
        .S(\x1[7][21]_i_1_n_0 ));
  FDSE \x1_reg[7][22] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [22]),
        .S(\x1[7][22]_i_1_n_0 ));
  FDSE \x1_reg[7][23] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[7]_7 [23]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDSE \x1_reg[7][24] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [24]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDRE \x1_reg[7][2] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[7]_7 [2]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x1_reg[7][3] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[7]_7 [3]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x1_reg[7][4] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[7]_7 [4]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x1_reg[7][5] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[7]_7 [5]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x1_reg[7][6] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[7]_7 [6]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x1_reg[7][7] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[7]_7 [7]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x1_reg[7][8] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [8]),
        .S(\x1[7][8]_i_1_n_0 ));
  FDSE \x1_reg[7][9] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[7]_7 [9]),
        .S(\x1[7][9]_i_1_n_0 ));
  FDRE \x1_reg[8][0] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[8]_8 [0]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x1_reg[8][10] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [10]),
        .S(\x1[8][10]_i_1_n_0 ));
  FDSE \x1_reg[8][11] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [11]),
        .S(\x1[8][11]_i_1_n_0 ));
  FDSE \x1_reg[8][12] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [12]),
        .S(\x1[8][12]_i_1_n_0 ));
  FDSE \x1_reg[8][13] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [13]),
        .S(\x1[8][13]_i_1_n_0 ));
  FDSE \x1_reg[8][14] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [14]),
        .S(\x1[8][14]_i_1_n_0 ));
  FDSE \x1_reg[8][15] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [15]),
        .S(\x1[8][15]_i_1_n_0 ));
  FDSE \x1_reg[8][16] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [16]),
        .S(\x1[8][16]_i_1_n_0 ));
  FDSE \x1_reg[8][17] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [17]),
        .S(\x1[8][17]_i_1_n_0 ));
  FDSE \x1_reg[8][18] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [18]),
        .S(\x1[8][18]_i_1_n_0 ));
  FDSE \x1_reg[8][19] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [19]),
        .S(\x1[8][19]_i_1_n_0 ));
  FDRE \x1_reg[8][1] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[8]_8 [1]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x1_reg[8][20] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [20]),
        .S(\x1[8][20]_i_1_n_0 ));
  FDSE \x1_reg[8][21] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [21]),
        .S(\x1[8][21]_i_1_n_0 ));
  FDSE \x1_reg[8][22] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [22]),
        .S(\x1[8][22]_i_1_n_0 ));
  FDSE \x1_reg[8][23] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[8]_8 [23]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDSE \x1_reg[8][24] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [24]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDRE \x1_reg[8][2] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[8]_8 [2]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x1_reg[8][3] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[8]_8 [3]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x1_reg[8][4] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[8]_8 [4]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x1_reg[8][5] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[8]_8 [5]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x1_reg[8][6] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[8]_8 [6]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x1_reg[8][7] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[8]_8 [7]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x1_reg[8][8] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [8]),
        .S(\x1[8][8]_i_1_n_0 ));
  FDSE \x1_reg[8][9] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[8]_8 [9]),
        .S(\x1[8][9]_i_1_n_0 ));
  FDRE \x1_reg[9][0] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[0] ),
        .Q(\x1_reg[9]_9 [0]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x1_reg[9][10] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][10]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [10]),
        .S(\x1[9][10]_i_1_n_0 ));
  FDSE \x1_reg[9][11] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][11]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [11]),
        .S(\x1[9][11]_i_1_n_0 ));
  FDSE \x1_reg[9][12] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][12]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [12]),
        .S(\x1[9][12]_i_1_n_0 ));
  FDSE \x1_reg[9][13] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][13]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [13]),
        .S(\x1[9][13]_i_1_n_0 ));
  FDSE \x1_reg[9][14] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][14]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [14]),
        .S(\x1[9][14]_i_1_n_0 ));
  FDSE \x1_reg[9][15] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][15]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [15]),
        .S(\x1[9][15]_i_1_n_0 ));
  FDSE \x1_reg[9][16] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][16]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [16]),
        .S(\x1[9][16]_i_1_n_0 ));
  FDSE \x1_reg[9][17] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][17]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [17]),
        .S(\x1[9][17]_i_1_n_0 ));
  FDSE \x1_reg[9][18] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][18]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [18]),
        .S(\x1[9][18]_i_1_n_0 ));
  FDSE \x1_reg[9][19] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][19]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [19]),
        .S(\x1[9][19]_i_1_n_0 ));
  FDRE \x1_reg[9][1] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[1] ),
        .Q(\x1_reg[9]_9 [1]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x1_reg[9][20] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][20]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [20]),
        .S(\x1[9][20]_i_1_n_0 ));
  FDSE \x1_reg[9][21] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][21]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [21]),
        .S(\x1[9][21]_i_1_n_0 ));
  FDSE \x1_reg[9][22] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][22]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [22]),
        .S(\x1[9][22]_i_1_n_0 ));
  FDSE \x1_reg[9][23] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][23]_i_1_n_0 ),
        .Q(\x1_reg[9]_9 [23]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDSE \x1_reg[9][24] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][24]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [24]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDRE \x1_reg[9][2] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[2] ),
        .Q(\x1_reg[9]_9 [2]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x1_reg[9][3] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[3] ),
        .Q(\x1_reg[9]_9 [3]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x1_reg[9][4] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[4] ),
        .Q(\x1_reg[9]_9 [4]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x1_reg[9][5] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[5] ),
        .Q(\x1_reg[9]_9 [5]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x1_reg[9][6] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[6] ),
        .Q(\x1_reg[9]_9 [6]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x1_reg[9][7] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\cur_reg_n_0_[7] ),
        .Q(\x1_reg[9]_9 [7]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x1_reg[9][8] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][8]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [8]),
        .S(\x1[9][8]_i_1_n_0 ));
  FDSE \x1_reg[9][9] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0][9]_i_2_n_0 ),
        .Q(\x1_reg[9]_9 [9]),
        .S(\x1[9][9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][0]_i_1 
       (.I0(\x2[0][0]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][0]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][0]_i_4_n_0 ),
        .O(\x1[0]__3 [0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][0]_i_2 
       (.I0(\x1_reg[11]_11 [0]),
        .I1(\x1_reg[10]_10 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [0]),
        .O(\x2[0][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][0]_i_3 
       (.I0(\x1_reg[7]_7 [0]),
        .I1(\x1_reg[6]_6 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [0]),
        .O(\x2[0][0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][0]_i_4 
       (.I0(\x1_reg[3]_3 [0]),
        .I1(\x1_reg[2]_2 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [0]),
        .O(\x2[0][0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][10]_i_1 
       (.I0(\x1[0]__3 [10]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][10]_i_2 
       (.I0(\x2[0][10]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][10]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][10]_i_5_n_0 ),
        .O(\x1[0]__3 [10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][10]_i_3 
       (.I0(\x1_reg[11]_11 [10]),
        .I1(\x1_reg[10]_10 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [10]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [10]),
        .O(\x2[0][10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][10]_i_4 
       (.I0(\x1_reg[7]_7 [10]),
        .I1(\x1_reg[6]_6 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [10]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [10]),
        .O(\x2[0][10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][10]_i_5 
       (.I0(\x1_reg[3]_3 [10]),
        .I1(\x1_reg[2]_2 [10]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [10]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [10]),
        .O(\x2[0][10]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][11]_i_1 
       (.I0(\x1[0]__3 [11]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][11]_i_2 
       (.I0(\x2[0][11]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][11]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][11]_i_5_n_0 ),
        .O(\x1[0]__3 [11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][11]_i_3 
       (.I0(\x1_reg[11]_11 [11]),
        .I1(\x1_reg[10]_10 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [11]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [11]),
        .O(\x2[0][11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][11]_i_4 
       (.I0(\x1_reg[7]_7 [11]),
        .I1(\x1_reg[6]_6 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [11]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [11]),
        .O(\x2[0][11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][11]_i_5 
       (.I0(\x1_reg[3]_3 [11]),
        .I1(\x1_reg[2]_2 [11]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [11]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [11]),
        .O(\x2[0][11]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][12]_i_1 
       (.I0(\x1[0]__3 [12]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][12]_i_2 
       (.I0(\x2[0][12]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][12]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][12]_i_5_n_0 ),
        .O(\x1[0]__3 [12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][12]_i_3 
       (.I0(\x1_reg[11]_11 [12]),
        .I1(\x1_reg[10]_10 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [12]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [12]),
        .O(\x2[0][12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][12]_i_4 
       (.I0(\x1_reg[7]_7 [12]),
        .I1(\x1_reg[6]_6 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [12]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [12]),
        .O(\x2[0][12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][12]_i_5 
       (.I0(\x1_reg[3]_3 [12]),
        .I1(\x1_reg[2]_2 [12]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [12]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [12]),
        .O(\x2[0][12]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][13]_i_1 
       (.I0(\x1[0]__3 [13]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][13]_i_2 
       (.I0(\x2[0][13]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][13]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][13]_i_5_n_0 ),
        .O(\x1[0]__3 [13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][13]_i_3 
       (.I0(\x1_reg[11]_11 [13]),
        .I1(\x1_reg[10]_10 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [13]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [13]),
        .O(\x2[0][13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][13]_i_4 
       (.I0(\x1_reg[7]_7 [13]),
        .I1(\x1_reg[6]_6 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [13]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [13]),
        .O(\x2[0][13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][13]_i_5 
       (.I0(\x1_reg[3]_3 [13]),
        .I1(\x1_reg[2]_2 [13]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [13]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [13]),
        .O(\x2[0][13]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][14]_i_1 
       (.I0(\x1[0]__3 [14]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][14]_i_2 
       (.I0(\x2[0][14]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][14]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][14]_i_5_n_0 ),
        .O(\x1[0]__3 [14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][14]_i_3 
       (.I0(\x1_reg[11]_11 [14]),
        .I1(\x1_reg[10]_10 [14]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [14]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [14]),
        .O(\x2[0][14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][14]_i_4 
       (.I0(\x1_reg[7]_7 [14]),
        .I1(\x1_reg[6]_6 [14]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [14]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [14]),
        .O(\x2[0][14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][14]_i_5 
       (.I0(\x1_reg[3]_3 [14]),
        .I1(\x1_reg[2]_2 [14]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [14]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [14]),
        .O(\x2[0][14]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][15]_i_1 
       (.I0(\x1[0]__3 [15]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][15]_i_2 
       (.I0(\x2[0][15]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][15]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][15]_i_5_n_0 ),
        .O(\x1[0]__3 [15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][15]_i_3 
       (.I0(\x1_reg[11]_11 [15]),
        .I1(\x1_reg[10]_10 [15]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [15]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [15]),
        .O(\x2[0][15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][15]_i_4 
       (.I0(\x1_reg[7]_7 [15]),
        .I1(\x1_reg[6]_6 [15]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [15]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [15]),
        .O(\x2[0][15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][15]_i_5 
       (.I0(\x1_reg[3]_3 [15]),
        .I1(\x1_reg[2]_2 [15]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [15]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [15]),
        .O(\x2[0][15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][16]_i_1 
       (.I0(\x1[0]__3 [16]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][16]_i_2 
       (.I0(\x2[0][16]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][16]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][16]_i_5_n_0 ),
        .O(\x1[0]__3 [16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][16]_i_3 
       (.I0(\x1_reg[11]_11 [16]),
        .I1(\x1_reg[10]_10 [16]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [16]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [16]),
        .O(\x2[0][16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][16]_i_4 
       (.I0(\x1_reg[7]_7 [16]),
        .I1(\x1_reg[6]_6 [16]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [16]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [16]),
        .O(\x2[0][16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][16]_i_5 
       (.I0(\x1_reg[3]_3 [16]),
        .I1(\x1_reg[2]_2 [16]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [16]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [16]),
        .O(\x2[0][16]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][17]_i_1 
       (.I0(\x1[0]__3 [17]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][17]_i_2 
       (.I0(\x2[0][17]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][17]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][17]_i_5_n_0 ),
        .O(\x1[0]__3 [17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][17]_i_3 
       (.I0(\x1_reg[11]_11 [17]),
        .I1(\x1_reg[10]_10 [17]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [17]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [17]),
        .O(\x2[0][17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][17]_i_4 
       (.I0(\x1_reg[7]_7 [17]),
        .I1(\x1_reg[6]_6 [17]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [17]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [17]),
        .O(\x2[0][17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][17]_i_5 
       (.I0(\x1_reg[3]_3 [17]),
        .I1(\x1_reg[2]_2 [17]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [17]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [17]),
        .O(\x2[0][17]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][18]_i_1 
       (.I0(\x1[0]__3 [18]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][18]_i_2 
       (.I0(\x2[0][18]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][18]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][18]_i_5_n_0 ),
        .O(\x1[0]__3 [18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][18]_i_3 
       (.I0(\x1_reg[11]_11 [18]),
        .I1(\x1_reg[10]_10 [18]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [18]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [18]),
        .O(\x2[0][18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][18]_i_4 
       (.I0(\x1_reg[7]_7 [18]),
        .I1(\x1_reg[6]_6 [18]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [18]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [18]),
        .O(\x2[0][18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][18]_i_5 
       (.I0(\x1_reg[3]_3 [18]),
        .I1(\x1_reg[2]_2 [18]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [18]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [18]),
        .O(\x2[0][18]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][19]_i_1 
       (.I0(\x1[0]__3 [19]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][19]_i_2 
       (.I0(\x2[0][19]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][19]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][19]_i_5_n_0 ),
        .O(\x1[0]__3 [19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][19]_i_3 
       (.I0(\x1_reg[11]_11 [19]),
        .I1(\x1_reg[10]_10 [19]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [19]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [19]),
        .O(\x2[0][19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][19]_i_4 
       (.I0(\x1_reg[7]_7 [19]),
        .I1(\x1_reg[6]_6 [19]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [19]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [19]),
        .O(\x2[0][19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][19]_i_5 
       (.I0(\x1_reg[3]_3 [19]),
        .I1(\x1_reg[2]_2 [19]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [19]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [19]),
        .O(\x2[0][19]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][1]_i_1 
       (.I0(\x2[0][1]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][1]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][1]_i_4_n_0 ),
        .O(\x1[0]__3 [1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][1]_i_2 
       (.I0(\x1_reg[11]_11 [1]),
        .I1(\x1_reg[10]_10 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [1]),
        .O(\x2[0][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][1]_i_3 
       (.I0(\x1_reg[7]_7 [1]),
        .I1(\x1_reg[6]_6 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [1]),
        .O(\x2[0][1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][1]_i_4 
       (.I0(\x1_reg[3]_3 [1]),
        .I1(\x1_reg[2]_2 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [1]),
        .O(\x2[0][1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][20]_i_1 
       (.I0(\x1[0]__3 [20]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\x2[0][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][20]_i_2 
       (.I0(\x2[0][20]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][20]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][20]_i_5_n_0 ),
        .O(\x1[0]__3 [20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][20]_i_3 
       (.I0(\x1_reg[11]_11 [20]),
        .I1(\x1_reg[10]_10 [20]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [20]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [20]),
        .O(\x2[0][20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][20]_i_4 
       (.I0(\x1_reg[7]_7 [20]),
        .I1(\x1_reg[6]_6 [20]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [20]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [20]),
        .O(\x2[0][20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][20]_i_5 
       (.I0(\x1_reg[3]_3 [20]),
        .I1(\x1_reg[2]_2 [20]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [20]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [20]),
        .O(\x2[0][20]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][21]_i_1 
       (.I0(\x1[0]__3 [21]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x2[0][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][21]_i_2 
       (.I0(\x2[0][21]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][21]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][21]_i_5_n_0 ),
        .O(\x1[0]__3 [21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][21]_i_3 
       (.I0(\x1_reg[11]_11 [21]),
        .I1(\x1_reg[10]_10 [21]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [21]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [21]),
        .O(\x2[0][21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][21]_i_4 
       (.I0(\x1_reg[7]_7 [21]),
        .I1(\x1_reg[6]_6 [21]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [21]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [21]),
        .O(\x2[0][21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][21]_i_5 
       (.I0(\x1_reg[3]_3 [21]),
        .I1(\x1_reg[2]_2 [21]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [21]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [21]),
        .O(\x2[0][21]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][22]_i_1 
       (.I0(\x1[0]__3 [22]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x2[0][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][22]_i_2 
       (.I0(\x2[0][22]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][22]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][22]_i_5_n_0 ),
        .O(\x1[0]__3 [22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][22]_i_3 
       (.I0(\x1_reg[11]_11 [22]),
        .I1(\x1_reg[10]_10 [22]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [22]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [22]),
        .O(\x2[0][22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][22]_i_4 
       (.I0(\x1_reg[7]_7 [22]),
        .I1(\x1_reg[6]_6 [22]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [22]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [22]),
        .O(\x2[0][22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][22]_i_5 
       (.I0(\x1_reg[3]_3 [22]),
        .I1(\x1_reg[2]_2 [22]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [22]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [22]),
        .O(\x2[0][22]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][23]_i_1 
       (.I0(\x1[0]__3 [23]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x2[0][23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][23]_i_2 
       (.I0(\x2[0][23]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][23]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][23]_i_5_n_0 ),
        .O(\x1[0]__3 [23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][23]_i_3 
       (.I0(\x1_reg[11]_11 [23]),
        .I1(\x1_reg[10]_10 [23]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [23]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [23]),
        .O(\x2[0][23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][23]_i_4 
       (.I0(\x1_reg[7]_7 [23]),
        .I1(\x1_reg[6]_6 [23]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [23]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [23]),
        .O(\x2[0][23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][23]_i_5 
       (.I0(\x1_reg[3]_3 [23]),
        .I1(\x1_reg[2]_2 [23]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [23]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [23]),
        .O(\x2[0][23]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][24]_i_1 
       (.I0(\x1[0]__3 [24]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\x2[0][24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][24]_i_2 
       (.I0(\x2[0][24]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][24]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][24]_i_5_n_0 ),
        .O(\x1[0]__3 [24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][24]_i_3 
       (.I0(\x1_reg[11]_11 [24]),
        .I1(\x1_reg[10]_10 [24]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [24]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [24]),
        .O(\x2[0][24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][24]_i_4 
       (.I0(\x1_reg[7]_7 [24]),
        .I1(\x1_reg[6]_6 [24]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [24]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [24]),
        .O(\x2[0][24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][24]_i_5 
       (.I0(\x1_reg[3]_3 [24]),
        .I1(\x1_reg[2]_2 [24]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [24]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [24]),
        .O(\x2[0][24]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][2]_i_1 
       (.I0(\x2[0][2]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][2]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][2]_i_4_n_0 ),
        .O(\x1[0]__3 [2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][2]_i_2 
       (.I0(\x1_reg[11]_11 [2]),
        .I1(\x1_reg[10]_10 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [2]),
        .O(\x2[0][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][2]_i_3 
       (.I0(\x1_reg[7]_7 [2]),
        .I1(\x1_reg[6]_6 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [2]),
        .O(\x2[0][2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][2]_i_4 
       (.I0(\x1_reg[3]_3 [2]),
        .I1(\x1_reg[2]_2 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [2]),
        .O(\x2[0][2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][3]_i_1 
       (.I0(\x2[0][3]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][3]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][3]_i_4_n_0 ),
        .O(\x1[0]__3 [3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][3]_i_2 
       (.I0(\x1_reg[11]_11 [3]),
        .I1(\x1_reg[10]_10 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [3]),
        .O(\x2[0][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][3]_i_3 
       (.I0(\x1_reg[7]_7 [3]),
        .I1(\x1_reg[6]_6 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [3]),
        .O(\x2[0][3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][3]_i_4 
       (.I0(\x1_reg[3]_3 [3]),
        .I1(\x1_reg[2]_2 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [3]),
        .O(\x2[0][3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][4]_i_1 
       (.I0(\x2[0][4]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][4]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][4]_i_4_n_0 ),
        .O(\x1[0]__3 [4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][4]_i_2 
       (.I0(\x1_reg[11]_11 [4]),
        .I1(\x1_reg[10]_10 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [4]),
        .O(\x2[0][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][4]_i_3 
       (.I0(\x1_reg[7]_7 [4]),
        .I1(\x1_reg[6]_6 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [4]),
        .O(\x2[0][4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][4]_i_4 
       (.I0(\x1_reg[3]_3 [4]),
        .I1(\x1_reg[2]_2 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [4]),
        .O(\x2[0][4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][5]_i_1 
       (.I0(\x2[0][5]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][5]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][5]_i_4_n_0 ),
        .O(\x1[0]__3 [5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][5]_i_2 
       (.I0(\x1_reg[11]_11 [5]),
        .I1(\x1_reg[10]_10 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [5]),
        .O(\x2[0][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][5]_i_3 
       (.I0(\x1_reg[7]_7 [5]),
        .I1(\x1_reg[6]_6 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [5]),
        .O(\x2[0][5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][5]_i_4 
       (.I0(\x1_reg[3]_3 [5]),
        .I1(\x1_reg[2]_2 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [5]),
        .O(\x2[0][5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][6]_i_1 
       (.I0(\x2[0][6]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][6]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][6]_i_4_n_0 ),
        .O(\x1[0]__3 [6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][6]_i_2 
       (.I0(\x1_reg[11]_11 [6]),
        .I1(\x1_reg[10]_10 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [6]),
        .O(\x2[0][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][6]_i_3 
       (.I0(\x1_reg[7]_7 [6]),
        .I1(\x1_reg[6]_6 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [6]),
        .O(\x2[0][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][6]_i_4 
       (.I0(\x1_reg[3]_3 [6]),
        .I1(\x1_reg[2]_2 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [6]),
        .O(\x2[0][6]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][7]_i_1 
       (.I0(\x2[0][7]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][7]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][7]_i_4_n_0 ),
        .O(\x1[0]__3 [7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][7]_i_2 
       (.I0(\x1_reg[11]_11 [7]),
        .I1(\x1_reg[10]_10 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[9]_9 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[8]_8 [7]),
        .O(\x2[0][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][7]_i_3 
       (.I0(\x1_reg[7]_7 [7]),
        .I1(\x1_reg[6]_6 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[5]_5 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[4]_4 [7]),
        .O(\x2[0][7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][7]_i_4 
       (.I0(\x1_reg[3]_3 [7]),
        .I1(\x1_reg[2]_2 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\x1_reg[1]_1 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\x1_reg[0]_0 [7]),
        .O(\x2[0][7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][8]_i_1 
       (.I0(\x1[0]__3 [8]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][8]_i_2 
       (.I0(\x2[0][8]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][8]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][8]_i_5_n_0 ),
        .O(\x1[0]__3 [8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][8]_i_3 
       (.I0(\x1_reg[11]_11 [8]),
        .I1(\x1_reg[10]_10 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [8]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [8]),
        .O(\x2[0][8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][8]_i_4 
       (.I0(\x1_reg[7]_7 [8]),
        .I1(\x1_reg[6]_6 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [8]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [8]),
        .O(\x2[0][8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][8]_i_5 
       (.I0(\x1_reg[3]_3 [8]),
        .I1(\x1_reg[2]_2 [8]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [8]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [8]),
        .O(\x2[0][8]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x2[0][9]_i_1 
       (.I0(\x1[0]__3 [9]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\x2[0][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \x2[0][9]_i_2 
       (.I0(\x2[0][9]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\x2[0][9]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\x2[0][9]_i_5_n_0 ),
        .O(\x1[0]__3 [9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][9]_i_3 
       (.I0(\x1_reg[11]_11 [9]),
        .I1(\x1_reg[10]_10 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[9]_9 [9]),
        .I4(data30),
        .I5(\x1_reg[8]_8 [9]),
        .O(\x2[0][9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][9]_i_4 
       (.I0(\x1_reg[7]_7 [9]),
        .I1(\x1_reg[6]_6 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[5]_5 [9]),
        .I4(data30),
        .I5(\x1_reg[4]_4 [9]),
        .O(\x2[0][9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \x2[0][9]_i_5 
       (.I0(\x1_reg[3]_3 [9]),
        .I1(\x1_reg[2]_2 [9]),
        .I2(\ch_reg[0]_rep_n_0 ),
        .I3(\x1_reg[1]_1 [9]),
        .I4(data30),
        .I5(\x1_reg[0]_0 [9]),
        .O(\x2[0][9]_i_5_n_0 ));
  FDRE \x2_reg[0][0] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[0]_12 [0]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x2_reg[0][10] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [10]),
        .S(\x1[0][10]_i_1_n_0 ));
  FDSE \x2_reg[0][11] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [11]),
        .S(\x1[0][11]_i_1_n_0 ));
  FDSE \x2_reg[0][12] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [12]),
        .S(\x1[0][12]_i_1_n_0 ));
  FDSE \x2_reg[0][13] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [13]),
        .S(\x1[0][13]_i_1_n_0 ));
  FDSE \x2_reg[0][14] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [14]),
        .S(\x1[0][14]_i_1_n_0 ));
  FDSE \x2_reg[0][15] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [15]),
        .S(\x1[0][15]_i_1_n_0 ));
  FDSE \x2_reg[0][16] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [16]),
        .S(\x1[0][16]_i_1_n_0 ));
  FDSE \x2_reg[0][17] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [17]),
        .S(\x1[0][17]_i_1_n_0 ));
  FDSE \x2_reg[0][18] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [18]),
        .S(\x1[0][18]_i_1_n_0 ));
  FDSE \x2_reg[0][19] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [19]),
        .S(\x1[0][19]_i_1_n_0 ));
  FDRE \x2_reg[0][1] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[0]_12 [1]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x2_reg[0][20] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [20]),
        .S(\x1[0][20]_i_1_n_0 ));
  FDSE \x2_reg[0][21] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [21]),
        .S(\x1[0][21]_i_1_n_0 ));
  FDSE \x2_reg[0][22] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [22]),
        .S(\x1[0][22]_i_1_n_0 ));
  FDSE \x2_reg[0][23] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [23]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDSE \x2_reg[0][24] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [24]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDRE \x2_reg[0][2] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[0]_12 [2]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x2_reg[0][3] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[0]_12 [3]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x2_reg[0][4] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[0]_12 [4]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x2_reg[0][5] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[0]_12 [5]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x2_reg[0][6] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[0]_12 [6]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \x2_reg[0][7] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[0]_12 [7]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \x2_reg[0][8] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [8]),
        .S(\x1[0][8]_i_1_n_0 ));
  FDSE \x2_reg[0][9] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[0]_12 [9]),
        .S(\x1[0][9]_i_1_n_0 ));
  FDRE \x2_reg[10][0] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[10]_22 [0]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x2_reg[10][10] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [10]),
        .S(\x1[10][10]_i_1_n_0 ));
  FDSE \x2_reg[10][11] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [11]),
        .S(\x1[10][11]_i_1_n_0 ));
  FDSE \x2_reg[10][12] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [12]),
        .S(\x1[10][12]_i_1_n_0 ));
  FDSE \x2_reg[10][13] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [13]),
        .S(\x1[10][13]_i_1_n_0 ));
  FDSE \x2_reg[10][14] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [14]),
        .S(\x1[10][14]_i_1_n_0 ));
  FDSE \x2_reg[10][15] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [15]),
        .S(\x1[10][15]_i_1_n_0 ));
  FDSE \x2_reg[10][16] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [16]),
        .S(\x1[10][16]_i_1_n_0 ));
  FDSE \x2_reg[10][17] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [17]),
        .S(\x1[10][17]_i_1_n_0 ));
  FDSE \x2_reg[10][18] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [18]),
        .S(\x1[10][18]_i_1_n_0 ));
  FDSE \x2_reg[10][19] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [19]),
        .S(\x1[10][19]_i_1_n_0 ));
  FDRE \x2_reg[10][1] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[10]_22 [1]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x2_reg[10][20] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [20]),
        .S(\x1[10][20]_i_1_n_0 ));
  FDSE \x2_reg[10][21] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [21]),
        .S(\x1[10][21]_i_1_n_0 ));
  FDSE \x2_reg[10][22] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [22]),
        .S(\x1[10][22]_i_1_n_0 ));
  FDSE \x2_reg[10][23] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [23]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDSE \x2_reg[10][24] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [24]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDRE \x2_reg[10][2] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[10]_22 [2]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x2_reg[10][3] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[10]_22 [3]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x2_reg[10][4] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[10]_22 [4]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x2_reg[10][5] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[10]_22 [5]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x2_reg[10][6] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[10]_22 [6]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \x2_reg[10][7] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[10]_22 [7]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \x2_reg[10][8] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [8]),
        .S(\x1[10][8]_i_1_n_0 ));
  FDSE \x2_reg[10][9] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[10]_22 [9]),
        .S(\x1[10][9]_i_1_n_0 ));
  FDRE \x2_reg[11][0] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[11]_23 [0]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x2_reg[11][10] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [10]),
        .S(\x1[11][10]_i_1_n_0 ));
  FDSE \x2_reg[11][11] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [11]),
        .S(\x1[11][11]_i_1_n_0 ));
  FDSE \x2_reg[11][12] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [12]),
        .S(\x1[11][12]_i_1_n_0 ));
  FDSE \x2_reg[11][13] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [13]),
        .S(\x1[11][13]_i_1_n_0 ));
  FDSE \x2_reg[11][14] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [14]),
        .S(\x1[11][14]_i_1_n_0 ));
  FDSE \x2_reg[11][15] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [15]),
        .S(\x1[11][15]_i_1_n_0 ));
  FDSE \x2_reg[11][16] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [16]),
        .S(\x1[11][16]_i_1_n_0 ));
  FDSE \x2_reg[11][17] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [17]),
        .S(\x1[11][17]_i_1_n_0 ));
  FDSE \x2_reg[11][18] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [18]),
        .S(\x1[11][18]_i_1_n_0 ));
  FDSE \x2_reg[11][19] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [19]),
        .S(\x1[11][19]_i_1_n_0 ));
  FDRE \x2_reg[11][1] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[11]_23 [1]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x2_reg[11][20] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [20]),
        .S(\x1[11][20]_i_1_n_0 ));
  FDSE \x2_reg[11][21] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [21]),
        .S(\x1[11][21]_i_1_n_0 ));
  FDSE \x2_reg[11][22] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [22]),
        .S(\x1[11][22]_i_1_n_0 ));
  FDSE \x2_reg[11][23] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [23]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDSE \x2_reg[11][24] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [24]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDRE \x2_reg[11][2] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[11]_23 [2]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x2_reg[11][3] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[11]_23 [3]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x2_reg[11][4] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[11]_23 [4]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x2_reg[11][5] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[11]_23 [5]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x2_reg[11][6] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[11]_23 [6]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \x2_reg[11][7] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[11]_23 [7]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \x2_reg[11][8] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [8]),
        .S(\x1[11][8]_i_1_n_0 ));
  FDSE \x2_reg[11][9] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[11]_23 [9]),
        .S(\x1[11][9]_i_1_n_0 ));
  FDRE \x2_reg[1][0] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[1]_13 [0]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x2_reg[1][10] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [10]),
        .S(\x1[1][10]_i_1_n_0 ));
  FDSE \x2_reg[1][11] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [11]),
        .S(\x1[1][11]_i_1_n_0 ));
  FDSE \x2_reg[1][12] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [12]),
        .S(\x1[1][12]_i_1_n_0 ));
  FDSE \x2_reg[1][13] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [13]),
        .S(\x1[1][13]_i_1_n_0 ));
  FDSE \x2_reg[1][14] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [14]),
        .S(\x1[1][14]_i_1_n_0 ));
  FDSE \x2_reg[1][15] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [15]),
        .S(\x1[1][15]_i_1_n_0 ));
  FDSE \x2_reg[1][16] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [16]),
        .S(\x1[1][16]_i_1_n_0 ));
  FDSE \x2_reg[1][17] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [17]),
        .S(\x1[1][17]_i_1_n_0 ));
  FDSE \x2_reg[1][18] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [18]),
        .S(\x1[1][18]_i_1_n_0 ));
  FDSE \x2_reg[1][19] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [19]),
        .S(\x1[1][19]_i_1_n_0 ));
  FDRE \x2_reg[1][1] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[1]_13 [1]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x2_reg[1][20] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [20]),
        .S(\x1[1][20]_i_1_n_0 ));
  FDSE \x2_reg[1][21] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [21]),
        .S(\x1[1][21]_i_1_n_0 ));
  FDSE \x2_reg[1][22] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [22]),
        .S(\x1[1][22]_i_1_n_0 ));
  FDSE \x2_reg[1][23] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [23]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDSE \x2_reg[1][24] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [24]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDRE \x2_reg[1][2] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[1]_13 [2]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x2_reg[1][3] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[1]_13 [3]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x2_reg[1][4] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[1]_13 [4]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x2_reg[1][5] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[1]_13 [5]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x2_reg[1][6] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[1]_13 [6]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \x2_reg[1][7] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[1]_13 [7]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \x2_reg[1][8] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [8]),
        .S(\x1[1][8]_i_1_n_0 ));
  FDSE \x2_reg[1][9] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[1]_13 [9]),
        .S(\x1[1][9]_i_1_n_0 ));
  FDRE \x2_reg[2][0] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[2]_14 [0]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x2_reg[2][10] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [10]),
        .S(\x1[2][10]_i_1_n_0 ));
  FDSE \x2_reg[2][11] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [11]),
        .S(\x1[2][11]_i_1_n_0 ));
  FDSE \x2_reg[2][12] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [12]),
        .S(\x1[2][12]_i_1_n_0 ));
  FDSE \x2_reg[2][13] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [13]),
        .S(\x1[2][13]_i_1_n_0 ));
  FDSE \x2_reg[2][14] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [14]),
        .S(\x1[2][14]_i_1_n_0 ));
  FDSE \x2_reg[2][15] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [15]),
        .S(\x1[2][15]_i_1_n_0 ));
  FDSE \x2_reg[2][16] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [16]),
        .S(\x1[2][16]_i_1_n_0 ));
  FDSE \x2_reg[2][17] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [17]),
        .S(\x1[2][17]_i_1_n_0 ));
  FDSE \x2_reg[2][18] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [18]),
        .S(\x1[2][18]_i_1_n_0 ));
  FDSE \x2_reg[2][19] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [19]),
        .S(\x1[2][19]_i_1_n_0 ));
  FDRE \x2_reg[2][1] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[2]_14 [1]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x2_reg[2][20] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [20]),
        .S(\x1[2][20]_i_1_n_0 ));
  FDSE \x2_reg[2][21] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [21]),
        .S(\x1[2][21]_i_1_n_0 ));
  FDSE \x2_reg[2][22] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [22]),
        .S(\x1[2][22]_i_1_n_0 ));
  FDSE \x2_reg[2][23] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [23]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDSE \x2_reg[2][24] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [24]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDRE \x2_reg[2][2] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[2]_14 [2]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x2_reg[2][3] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[2]_14 [3]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x2_reg[2][4] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[2]_14 [4]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x2_reg[2][5] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[2]_14 [5]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x2_reg[2][6] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[2]_14 [6]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \x2_reg[2][7] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[2]_14 [7]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \x2_reg[2][8] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [8]),
        .S(\x1[2][8]_i_1_n_0 ));
  FDSE \x2_reg[2][9] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[2]_14 [9]),
        .S(\x1[2][9]_i_1_n_0 ));
  FDRE \x2_reg[3][0] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[3]_15 [0]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x2_reg[3][10] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [10]),
        .S(\x1[3][10]_i_1_n_0 ));
  FDSE \x2_reg[3][11] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [11]),
        .S(\x1[3][11]_i_1_n_0 ));
  FDSE \x2_reg[3][12] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [12]),
        .S(\x1[3][12]_i_1_n_0 ));
  FDSE \x2_reg[3][13] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [13]),
        .S(\x1[3][13]_i_1_n_0 ));
  FDSE \x2_reg[3][14] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [14]),
        .S(\x1[3][14]_i_1_n_0 ));
  FDSE \x2_reg[3][15] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [15]),
        .S(\x1[3][15]_i_1_n_0 ));
  FDSE \x2_reg[3][16] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [16]),
        .S(\x1[3][16]_i_1_n_0 ));
  FDSE \x2_reg[3][17] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [17]),
        .S(\x1[3][17]_i_1_n_0 ));
  FDSE \x2_reg[3][18] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [18]),
        .S(\x1[3][18]_i_1_n_0 ));
  FDSE \x2_reg[3][19] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [19]),
        .S(\x1[3][19]_i_1_n_0 ));
  FDRE \x2_reg[3][1] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[3]_15 [1]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x2_reg[3][20] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [20]),
        .S(\x1[3][20]_i_1_n_0 ));
  FDSE \x2_reg[3][21] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [21]),
        .S(\x1[3][21]_i_1_n_0 ));
  FDSE \x2_reg[3][22] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [22]),
        .S(\x1[3][22]_i_1_n_0 ));
  FDSE \x2_reg[3][23] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [23]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDSE \x2_reg[3][24] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [24]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDRE \x2_reg[3][2] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[3]_15 [2]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x2_reg[3][3] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[3]_15 [3]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x2_reg[3][4] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[3]_15 [4]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x2_reg[3][5] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[3]_15 [5]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x2_reg[3][6] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[3]_15 [6]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \x2_reg[3][7] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[3]_15 [7]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \x2_reg[3][8] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [8]),
        .S(\x1[3][8]_i_1_n_0 ));
  FDSE \x2_reg[3][9] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[3]_15 [9]),
        .S(\x1[3][9]_i_1_n_0 ));
  FDRE \x2_reg[4][0] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[4]_16 [0]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x2_reg[4][10] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [10]),
        .S(\x1[4][10]_i_1_n_0 ));
  FDSE \x2_reg[4][11] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [11]),
        .S(\x1[4][11]_i_1_n_0 ));
  FDSE \x2_reg[4][12] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [12]),
        .S(\x1[4][12]_i_1_n_0 ));
  FDSE \x2_reg[4][13] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [13]),
        .S(\x1[4][13]_i_1_n_0 ));
  FDSE \x2_reg[4][14] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [14]),
        .S(\x1[4][14]_i_1_n_0 ));
  FDSE \x2_reg[4][15] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [15]),
        .S(\x1[4][15]_i_1_n_0 ));
  FDSE \x2_reg[4][16] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [16]),
        .S(\x1[4][16]_i_1_n_0 ));
  FDSE \x2_reg[4][17] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [17]),
        .S(\x1[4][17]_i_1_n_0 ));
  FDSE \x2_reg[4][18] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [18]),
        .S(\x1[4][18]_i_1_n_0 ));
  FDSE \x2_reg[4][19] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [19]),
        .S(\x1[4][19]_i_1_n_0 ));
  FDRE \x2_reg[4][1] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[4]_16 [1]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x2_reg[4][20] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [20]),
        .S(\x1[4][20]_i_1_n_0 ));
  FDSE \x2_reg[4][21] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [21]),
        .S(\x1[4][21]_i_1_n_0 ));
  FDSE \x2_reg[4][22] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [22]),
        .S(\x1[4][22]_i_1_n_0 ));
  FDSE \x2_reg[4][23] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [23]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDSE \x2_reg[4][24] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [24]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDRE \x2_reg[4][2] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[4]_16 [2]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x2_reg[4][3] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[4]_16 [3]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x2_reg[4][4] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[4]_16 [4]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x2_reg[4][5] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[4]_16 [5]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x2_reg[4][6] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[4]_16 [6]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \x2_reg[4][7] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[4]_16 [7]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \x2_reg[4][8] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [8]),
        .S(\x1[4][8]_i_1_n_0 ));
  FDSE \x2_reg[4][9] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[4]_16 [9]),
        .S(\x1[4][9]_i_1_n_0 ));
  FDRE \x2_reg[5][0] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[5]_17 [0]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x2_reg[5][10] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [10]),
        .S(\x1[5][10]_i_1_n_0 ));
  FDSE \x2_reg[5][11] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [11]),
        .S(\x1[5][11]_i_1_n_0 ));
  FDSE \x2_reg[5][12] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [12]),
        .S(\x1[5][12]_i_1_n_0 ));
  FDSE \x2_reg[5][13] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [13]),
        .S(\x1[5][13]_i_1_n_0 ));
  FDSE \x2_reg[5][14] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [14]),
        .S(\x1[5][14]_i_1_n_0 ));
  FDSE \x2_reg[5][15] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [15]),
        .S(\x1[5][15]_i_1_n_0 ));
  FDSE \x2_reg[5][16] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [16]),
        .S(\x1[5][16]_i_1_n_0 ));
  FDSE \x2_reg[5][17] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [17]),
        .S(\x1[5][17]_i_1_n_0 ));
  FDSE \x2_reg[5][18] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [18]),
        .S(\x1[5][18]_i_1_n_0 ));
  FDSE \x2_reg[5][19] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [19]),
        .S(\x1[5][19]_i_1_n_0 ));
  FDRE \x2_reg[5][1] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[5]_17 [1]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x2_reg[5][20] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [20]),
        .S(\x1[5][20]_i_1_n_0 ));
  FDSE \x2_reg[5][21] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [21]),
        .S(\x1[5][21]_i_1_n_0 ));
  FDSE \x2_reg[5][22] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [22]),
        .S(\x1[5][22]_i_1_n_0 ));
  FDSE \x2_reg[5][23] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [23]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDSE \x2_reg[5][24] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [24]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDRE \x2_reg[5][2] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[5]_17 [2]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x2_reg[5][3] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[5]_17 [3]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x2_reg[5][4] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[5]_17 [4]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x2_reg[5][5] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[5]_17 [5]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x2_reg[5][6] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[5]_17 [6]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \x2_reg[5][7] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[5]_17 [7]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \x2_reg[5][8] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [8]),
        .S(\x1[5][8]_i_1_n_0 ));
  FDSE \x2_reg[5][9] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[5]_17 [9]),
        .S(\x1[5][9]_i_1_n_0 ));
  FDRE \x2_reg[6][0] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[6]_18 [0]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x2_reg[6][10] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [10]),
        .S(\x1[6][10]_i_1_n_0 ));
  FDSE \x2_reg[6][11] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [11]),
        .S(\x1[6][11]_i_1_n_0 ));
  FDSE \x2_reg[6][12] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [12]),
        .S(\x1[6][12]_i_1_n_0 ));
  FDSE \x2_reg[6][13] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [13]),
        .S(\x1[6][13]_i_1_n_0 ));
  FDSE \x2_reg[6][14] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [14]),
        .S(\x1[6][14]_i_1_n_0 ));
  FDSE \x2_reg[6][15] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [15]),
        .S(\x1[6][15]_i_1_n_0 ));
  FDSE \x2_reg[6][16] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [16]),
        .S(\x1[6][16]_i_1_n_0 ));
  FDSE \x2_reg[6][17] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [17]),
        .S(\x1[6][17]_i_1_n_0 ));
  FDSE \x2_reg[6][18] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [18]),
        .S(\x1[6][18]_i_1_n_0 ));
  FDSE \x2_reg[6][19] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [19]),
        .S(\x1[6][19]_i_1_n_0 ));
  FDRE \x2_reg[6][1] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[6]_18 [1]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x2_reg[6][20] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [20]),
        .S(\x1[6][20]_i_1_n_0 ));
  FDSE \x2_reg[6][21] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [21]),
        .S(\x1[6][21]_i_1_n_0 ));
  FDSE \x2_reg[6][22] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [22]),
        .S(\x1[6][22]_i_1_n_0 ));
  FDSE \x2_reg[6][23] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [23]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDSE \x2_reg[6][24] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [24]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDRE \x2_reg[6][2] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[6]_18 [2]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x2_reg[6][3] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[6]_18 [3]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x2_reg[6][4] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[6]_18 [4]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x2_reg[6][5] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[6]_18 [5]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x2_reg[6][6] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[6]_18 [6]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \x2_reg[6][7] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[6]_18 [7]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \x2_reg[6][8] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [8]),
        .S(\x1[6][8]_i_1_n_0 ));
  FDSE \x2_reg[6][9] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[6]_18 [9]),
        .S(\x1[6][9]_i_1_n_0 ));
  FDRE \x2_reg[7][0] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[7]_19 [0]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x2_reg[7][10] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [10]),
        .S(\x1[7][10]_i_1_n_0 ));
  FDSE \x2_reg[7][11] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [11]),
        .S(\x1[7][11]_i_1_n_0 ));
  FDSE \x2_reg[7][12] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [12]),
        .S(\x1[7][12]_i_1_n_0 ));
  FDSE \x2_reg[7][13] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [13]),
        .S(\x1[7][13]_i_1_n_0 ));
  FDSE \x2_reg[7][14] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [14]),
        .S(\x1[7][14]_i_1_n_0 ));
  FDSE \x2_reg[7][15] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [15]),
        .S(\x1[7][15]_i_1_n_0 ));
  FDSE \x2_reg[7][16] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [16]),
        .S(\x1[7][16]_i_1_n_0 ));
  FDSE \x2_reg[7][17] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [17]),
        .S(\x1[7][17]_i_1_n_0 ));
  FDSE \x2_reg[7][18] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [18]),
        .S(\x1[7][18]_i_1_n_0 ));
  FDSE \x2_reg[7][19] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [19]),
        .S(\x1[7][19]_i_1_n_0 ));
  FDRE \x2_reg[7][1] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[7]_19 [1]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x2_reg[7][20] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [20]),
        .S(\x1[7][20]_i_1_n_0 ));
  FDSE \x2_reg[7][21] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [21]),
        .S(\x1[7][21]_i_1_n_0 ));
  FDSE \x2_reg[7][22] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [22]),
        .S(\x1[7][22]_i_1_n_0 ));
  FDSE \x2_reg[7][23] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [23]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDSE \x2_reg[7][24] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [24]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDRE \x2_reg[7][2] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[7]_19 [2]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x2_reg[7][3] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[7]_19 [3]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x2_reg[7][4] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[7]_19 [4]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x2_reg[7][5] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[7]_19 [5]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x2_reg[7][6] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[7]_19 [6]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \x2_reg[7][7] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[7]_19 [7]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \x2_reg[7][8] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [8]),
        .S(\x1[7][8]_i_1_n_0 ));
  FDSE \x2_reg[7][9] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[7]_19 [9]),
        .S(\x1[7][9]_i_1_n_0 ));
  FDRE \x2_reg[8][0] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[8]_20 [0]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x2_reg[8][10] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [10]),
        .S(\x1[8][10]_i_1_n_0 ));
  FDSE \x2_reg[8][11] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [11]),
        .S(\x1[8][11]_i_1_n_0 ));
  FDSE \x2_reg[8][12] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [12]),
        .S(\x1[8][12]_i_1_n_0 ));
  FDSE \x2_reg[8][13] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [13]),
        .S(\x1[8][13]_i_1_n_0 ));
  FDSE \x2_reg[8][14] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [14]),
        .S(\x1[8][14]_i_1_n_0 ));
  FDSE \x2_reg[8][15] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [15]),
        .S(\x1[8][15]_i_1_n_0 ));
  FDSE \x2_reg[8][16] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [16]),
        .S(\x1[8][16]_i_1_n_0 ));
  FDSE \x2_reg[8][17] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [17]),
        .S(\x1[8][17]_i_1_n_0 ));
  FDSE \x2_reg[8][18] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [18]),
        .S(\x1[8][18]_i_1_n_0 ));
  FDSE \x2_reg[8][19] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [19]),
        .S(\x1[8][19]_i_1_n_0 ));
  FDRE \x2_reg[8][1] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[8]_20 [1]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x2_reg[8][20] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [20]),
        .S(\x1[8][20]_i_1_n_0 ));
  FDSE \x2_reg[8][21] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [21]),
        .S(\x1[8][21]_i_1_n_0 ));
  FDSE \x2_reg[8][22] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [22]),
        .S(\x1[8][22]_i_1_n_0 ));
  FDSE \x2_reg[8][23] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [23]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDSE \x2_reg[8][24] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [24]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDRE \x2_reg[8][2] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[8]_20 [2]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x2_reg[8][3] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[8]_20 [3]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x2_reg[8][4] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[8]_20 [4]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x2_reg[8][5] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[8]_20 [5]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x2_reg[8][6] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[8]_20 [6]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \x2_reg[8][7] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[8]_20 [7]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \x2_reg[8][8] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [8]),
        .S(\x1[8][8]_i_1_n_0 ));
  FDSE \x2_reg[8][9] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[8]_20 [9]),
        .S(\x1[8][9]_i_1_n_0 ));
  FDRE \x2_reg[9][0] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [0]),
        .Q(\x2_reg[9]_21 [0]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x2_reg[9][10] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][10]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [10]),
        .S(\x1[9][10]_i_1_n_0 ));
  FDSE \x2_reg[9][11] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][11]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [11]),
        .S(\x1[9][11]_i_1_n_0 ));
  FDSE \x2_reg[9][12] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][12]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [12]),
        .S(\x1[9][12]_i_1_n_0 ));
  FDSE \x2_reg[9][13] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][13]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [13]),
        .S(\x1[9][13]_i_1_n_0 ));
  FDSE \x2_reg[9][14] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][14]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [14]),
        .S(\x1[9][14]_i_1_n_0 ));
  FDSE \x2_reg[9][15] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][15]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [15]),
        .S(\x1[9][15]_i_1_n_0 ));
  FDSE \x2_reg[9][16] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][16]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [16]),
        .S(\x1[9][16]_i_1_n_0 ));
  FDSE \x2_reg[9][17] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][17]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [17]),
        .S(\x1[9][17]_i_1_n_0 ));
  FDSE \x2_reg[9][18] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][18]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [18]),
        .S(\x1[9][18]_i_1_n_0 ));
  FDSE \x2_reg[9][19] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][19]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [19]),
        .S(\x1[9][19]_i_1_n_0 ));
  FDRE \x2_reg[9][1] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [1]),
        .Q(\x2_reg[9]_21 [1]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x2_reg[9][20] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][20]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [20]),
        .S(\x1[9][20]_i_1_n_0 ));
  FDSE \x2_reg[9][21] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][21]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [21]),
        .S(\x1[9][21]_i_1_n_0 ));
  FDSE \x2_reg[9][22] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][22]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [22]),
        .S(\x1[9][22]_i_1_n_0 ));
  FDSE \x2_reg[9][23] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][23]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [23]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDSE \x2_reg[9][24] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][24]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [24]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDRE \x2_reg[9][2] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [2]),
        .Q(\x2_reg[9]_21 [2]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x2_reg[9][3] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [3]),
        .Q(\x2_reg[9]_21 [3]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x2_reg[9][4] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [4]),
        .Q(\x2_reg[9]_21 [4]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x2_reg[9][5] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [5]),
        .Q(\x2_reg[9]_21 [5]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x2_reg[9][6] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [6]),
        .Q(\x2_reg[9]_21 [6]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \x2_reg[9][7] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x1[0]__3 [7]),
        .Q(\x2_reg[9]_21 [7]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \x2_reg[9][8] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][8]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [8]),
        .S(\x1[9][8]_i_1_n_0 ));
  FDSE \x2_reg[9][9] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\x2[0][9]_i_1_n_0 ),
        .Q(\x2_reg[9]_21 [9]),
        .S(\x1[9][9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][0]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry_n_5),
        .O(RESIZE__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][10]_i_1 
       (.I0(ARG_carry__2_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][11]_i_1 
       (.I0(ARG_carry__2_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][12]_i_1 
       (.I0(ARG_carry__2_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][13]_i_1 
       (.I0(ARG_carry__2_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][14]_i_1 
       (.I0(ARG_carry__3_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][15]_i_1 
       (.I0(ARG_carry__3_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][16]_i_1 
       (.I0(ARG_carry__3_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][17]_i_1 
       (.I0(ARG_carry__3_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][18]_i_1 
       (.I0(ARG_carry__4_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][19]_i_1 
       (.I0(ARG_carry__4_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][1]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry_n_4),
        .O(RESIZE__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][20]_i_1 
       (.I0(ARG_carry__4_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__0_n_0 ),
        .O(\y1[0][20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][21]_i_1 
       (.I0(ARG_carry__4_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\y1[0][21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][22]_i_1 
       (.I0(ARG_carry__5_n_7),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\y1[0][22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][23]_i_1 
       (.I0(ARG_carry__5_n_6),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\y1[0][23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h5400)) 
    \y1[0][24]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(p_0_out0),
        .I3(\state_reg[1]_rep_n_0 ),
        .O(\y1[0][24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][2]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__0_n_7),
        .O(RESIZE__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][3]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__0_n_6),
        .O(RESIZE__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][4]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__0_n_5),
        .O(RESIZE__0[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][5]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__0_n_4),
        .O(RESIZE__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][6]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_7),
        .O(RESIZE[6]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \y1[0][7]_i_1 
       (.I0(y1_carry__1_n_0),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(ARG_carry__1_n_6),
        .O(RESIZE[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][8]_i_1 
       (.I0(ARG_carry__1_n_5),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \y1[0][9]_i_1 
       (.I0(ARG_carry__1_n_4),
        .I1(\y1_inferred__0/i__carry__1_n_0 ),
        .I2(y1_carry__1_n_0),
        .I3(\state_reg[1]_rep__1_n_0 ),
        .O(\y1[0][9]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y1_carry
       (.CI(1'b0),
        .CO({y1_carry_n_0,y1_carry_n_1,y1_carry_n_2,y1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({y1_carry_i_1_n_0,y1_carry_i_2_n_0,y1_carry_i_3_n_0,y1_carry_i_4_n_0}),
        .O(NLW_y1_carry_O_UNCONNECTED[3:0]),
        .S({y1_carry_i_5_n_0,y1_carry_i_6_n_0,y1_carry_i_7_n_0,y1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y1_carry__0
       (.CI(y1_carry_n_0),
        .CO({y1_carry__0_n_0,y1_carry__0_n_1,y1_carry__0_n_2,y1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_0_out0,p_0_out0,p_0_out0,p_0_out0}),
        .O(NLW_y1_carry__0_O_UNCONNECTED[3:0]),
        .S({y1_carry__0_i_1_n_0,y1_carry__0_i_2_n_0,y1_carry__0_i_3_n_0,y1_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__0_i_1
       (.I0(p_0_out0),
        .O(y1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__0_i_2
       (.I0(p_0_out0),
        .O(y1_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__0_i_3
       (.I0(p_0_out0),
        .O(y1_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__0_i_4
       (.I0(p_0_out0),
        .O(y1_carry__0_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y1_carry__1
       (.CI(y1_carry__0_n_0),
        .CO({y1_carry__1_n_0,y1_carry__1_n_1,y1_carry__1_n_2,y1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_0_out0,p_0_out0,p_0_out0}),
        .O(NLW_y1_carry__1_O_UNCONNECTED[3:0]),
        .S({y1_carry__1_i_1_n_0,y1_carry__1_i_2_n_0,y1_carry__1_i_3_n_0,y1_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__1_i_1
       (.I0(p_0_out0),
        .O(y1_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__1_i_2
       (.I0(p_0_out0),
        .O(y1_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__1_i_3
       (.I0(p_0_out0),
        .O(y1_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    y1_carry__1_i_4
       (.I0(p_0_out0),
        .O(y1_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    y1_carry_i_1
       (.I0(ARG_carry__7_n_7),
        .I1(p_0_out0),
        .O(y1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    y1_carry_i_2
       (.I0(ARG_carry__6_n_5),
        .I1(ARG_carry__6_n_4),
        .O(y1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    y1_carry_i_3
       (.I0(ARG_carry__6_n_7),
        .I1(ARG_carry__6_n_6),
        .O(y1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    y1_carry_i_4
       (.I0(ARG_carry__5_n_5),
        .I1(ARG_carry__5_n_4),
        .O(y1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    y1_carry_i_5
       (.I0(ARG_carry__7_n_7),
        .I1(p_0_out0),
        .O(y1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    y1_carry_i_6
       (.I0(ARG_carry__6_n_5),
        .I1(ARG_carry__6_n_4),
        .O(y1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    y1_carry_i_7
       (.I0(ARG_carry__6_n_7),
        .I1(ARG_carry__6_n_6),
        .O(y1_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    y1_carry_i_8
       (.I0(ARG_carry__5_n_5),
        .I1(ARG_carry__5_n_4),
        .O(y1_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \y1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\y1_inferred__0/i__carry_n_0 ,\y1_inferred__0/i__carry_n_1 ,\y1_inferred__0/i__carry_n_2 ,\y1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4_n_0}),
        .O(\NLW_y1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \y1_inferred__0/i__carry__0 
       (.CI(\y1_inferred__0/i__carry_n_0 ),
        .CO({\y1_inferred__0/i__carry__0_n_0 ,\y1_inferred__0/i__carry__0_n_1 ,\y1_inferred__0/i__carry__0_n_2 ,\y1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1__0_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_y1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({p_0_out0,p_0_out0,p_0_out0,p_0_out0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \y1_inferred__0/i__carry__1 
       (.CI(\y1_inferred__0/i__carry__0_n_0 ),
        .CO({\y1_inferred__0/i__carry__1_n_0 ,\y1_inferred__0/i__carry__1_n_1 ,\y1_inferred__0/i__carry__1_n_2 ,\y1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0}),
        .O(\NLW_y1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({p_0_out0,p_0_out0,p_0_out0,p_0_out0}));
  FDRE \y1_reg[0][0] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[0]_24 [0]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y1_reg[0][10] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [10]),
        .S(\x1[0][10]_i_1_n_0 ));
  FDSE \y1_reg[0][11] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [11]),
        .S(\x1[0][11]_i_1_n_0 ));
  FDSE \y1_reg[0][12] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [12]),
        .S(\x1[0][12]_i_1_n_0 ));
  FDSE \y1_reg[0][13] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [13]),
        .S(\x1[0][13]_i_1_n_0 ));
  FDSE \y1_reg[0][14] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [14]),
        .S(\x1[0][14]_i_1_n_0 ));
  FDSE \y1_reg[0][15] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [15]),
        .S(\x1[0][15]_i_1_n_0 ));
  FDSE \y1_reg[0][16] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [16]),
        .S(\x1[0][16]_i_1_n_0 ));
  FDSE \y1_reg[0][17] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [17]),
        .S(\x1[0][17]_i_1_n_0 ));
  FDSE \y1_reg[0][18] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [18]),
        .S(\x1[0][18]_i_1_n_0 ));
  FDSE \y1_reg[0][19] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [19]),
        .S(\x1[0][19]_i_1_n_0 ));
  FDRE \y1_reg[0][1] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[0]_24 [1]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y1_reg[0][20] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [20]),
        .S(\x1[0][20]_i_1_n_0 ));
  FDSE \y1_reg[0][21] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [21]),
        .S(\x1[0][21]_i_1_n_0 ));
  FDSE \y1_reg[0][22] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [22]),
        .S(\x1[0][22]_i_1_n_0 ));
  FDSE \y1_reg[0][23] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [23]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDSE \y1_reg[0][24] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [24]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDRE \y1_reg[0][2] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[0]_24 [2]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y1_reg[0][3] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[0]_24 [3]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y1_reg[0][4] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[0]_24 [4]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y1_reg[0][5] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[0]_24 [5]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y1_reg[0][6] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[0]_24 [6]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y1_reg[0][7] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[0]_24 [7]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y1_reg[0][8] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [8]),
        .S(\x1[0][8]_i_1_n_0 ));
  FDSE \y1_reg[0][9] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[0]_24 [9]),
        .S(\x1[0][9]_i_1_n_0 ));
  FDRE \y1_reg[10][0] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[10]_34 [0]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y1_reg[10][10] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [10]),
        .S(\x1[10][10]_i_1_n_0 ));
  FDSE \y1_reg[10][11] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [11]),
        .S(\x1[10][11]_i_1_n_0 ));
  FDSE \y1_reg[10][12] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [12]),
        .S(\x1[10][12]_i_1_n_0 ));
  FDSE \y1_reg[10][13] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [13]),
        .S(\x1[10][13]_i_1_n_0 ));
  FDSE \y1_reg[10][14] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [14]),
        .S(\x1[10][14]_i_1_n_0 ));
  FDSE \y1_reg[10][15] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [15]),
        .S(\x1[10][15]_i_1_n_0 ));
  FDSE \y1_reg[10][16] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [16]),
        .S(\x1[10][16]_i_1_n_0 ));
  FDSE \y1_reg[10][17] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [17]),
        .S(\x1[10][17]_i_1_n_0 ));
  FDSE \y1_reg[10][18] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [18]),
        .S(\x1[10][18]_i_1_n_0 ));
  FDSE \y1_reg[10][19] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [19]),
        .S(\x1[10][19]_i_1_n_0 ));
  FDRE \y1_reg[10][1] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[10]_34 [1]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y1_reg[10][20] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [20]),
        .S(\x1[10][20]_i_1_n_0 ));
  FDSE \y1_reg[10][21] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [21]),
        .S(\x1[10][21]_i_1_n_0 ));
  FDSE \y1_reg[10][22] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [22]),
        .S(\x1[10][22]_i_1_n_0 ));
  FDSE \y1_reg[10][23] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [23]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDSE \y1_reg[10][24] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [24]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDRE \y1_reg[10][2] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[10]_34 [2]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y1_reg[10][3] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[10]_34 [3]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y1_reg[10][4] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[10]_34 [4]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y1_reg[10][5] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[10]_34 [5]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y1_reg[10][6] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[10]_34 [6]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y1_reg[10][7] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[10]_34 [7]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y1_reg[10][8] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [8]),
        .S(\x1[10][8]_i_1_n_0 ));
  FDSE \y1_reg[10][9] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[10]_34 [9]),
        .S(\x1[10][9]_i_1_n_0 ));
  FDRE \y1_reg[11][0] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[11]_35 [0]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y1_reg[11][10] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [10]),
        .S(\x1[11][10]_i_1_n_0 ));
  FDSE \y1_reg[11][11] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [11]),
        .S(\x1[11][11]_i_1_n_0 ));
  FDSE \y1_reg[11][12] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [12]),
        .S(\x1[11][12]_i_1_n_0 ));
  FDSE \y1_reg[11][13] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [13]),
        .S(\x1[11][13]_i_1_n_0 ));
  FDSE \y1_reg[11][14] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [14]),
        .S(\x1[11][14]_i_1_n_0 ));
  FDSE \y1_reg[11][15] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [15]),
        .S(\x1[11][15]_i_1_n_0 ));
  FDSE \y1_reg[11][16] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [16]),
        .S(\x1[11][16]_i_1_n_0 ));
  FDSE \y1_reg[11][17] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [17]),
        .S(\x1[11][17]_i_1_n_0 ));
  FDSE \y1_reg[11][18] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [18]),
        .S(\x1[11][18]_i_1_n_0 ));
  FDSE \y1_reg[11][19] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [19]),
        .S(\x1[11][19]_i_1_n_0 ));
  FDRE \y1_reg[11][1] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[11]_35 [1]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y1_reg[11][20] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [20]),
        .S(\x1[11][20]_i_1_n_0 ));
  FDSE \y1_reg[11][21] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [21]),
        .S(\x1[11][21]_i_1_n_0 ));
  FDSE \y1_reg[11][22] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [22]),
        .S(\x1[11][22]_i_1_n_0 ));
  FDSE \y1_reg[11][23] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [23]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDSE \y1_reg[11][24] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [24]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDRE \y1_reg[11][2] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[11]_35 [2]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y1_reg[11][3] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[11]_35 [3]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y1_reg[11][4] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[11]_35 [4]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y1_reg[11][5] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[11]_35 [5]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y1_reg[11][6] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[11]_35 [6]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y1_reg[11][7] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[11]_35 [7]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y1_reg[11][8] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [8]),
        .S(\x1[11][8]_i_1_n_0 ));
  FDSE \y1_reg[11][9] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[11]_35 [9]),
        .S(\x1[11][9]_i_1_n_0 ));
  FDRE \y1_reg[1][0] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[1]_25 [0]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y1_reg[1][10] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [10]),
        .S(\x1[1][10]_i_1_n_0 ));
  FDSE \y1_reg[1][11] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [11]),
        .S(\x1[1][11]_i_1_n_0 ));
  FDSE \y1_reg[1][12] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [12]),
        .S(\x1[1][12]_i_1_n_0 ));
  FDSE \y1_reg[1][13] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [13]),
        .S(\x1[1][13]_i_1_n_0 ));
  FDSE \y1_reg[1][14] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [14]),
        .S(\x1[1][14]_i_1_n_0 ));
  FDSE \y1_reg[1][15] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [15]),
        .S(\x1[1][15]_i_1_n_0 ));
  FDSE \y1_reg[1][16] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [16]),
        .S(\x1[1][16]_i_1_n_0 ));
  FDSE \y1_reg[1][17] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [17]),
        .S(\x1[1][17]_i_1_n_0 ));
  FDSE \y1_reg[1][18] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [18]),
        .S(\x1[1][18]_i_1_n_0 ));
  FDSE \y1_reg[1][19] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [19]),
        .S(\x1[1][19]_i_1_n_0 ));
  FDRE \y1_reg[1][1] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[1]_25 [1]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y1_reg[1][20] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [20]),
        .S(\x1[1][20]_i_1_n_0 ));
  FDSE \y1_reg[1][21] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [21]),
        .S(\x1[1][21]_i_1_n_0 ));
  FDSE \y1_reg[1][22] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [22]),
        .S(\x1[1][22]_i_1_n_0 ));
  FDSE \y1_reg[1][23] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [23]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDSE \y1_reg[1][24] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [24]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDRE \y1_reg[1][2] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[1]_25 [2]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y1_reg[1][3] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[1]_25 [3]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y1_reg[1][4] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[1]_25 [4]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y1_reg[1][5] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[1]_25 [5]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y1_reg[1][6] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[1]_25 [6]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y1_reg[1][7] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[1]_25 [7]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y1_reg[1][8] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [8]),
        .S(\x1[1][8]_i_1_n_0 ));
  FDSE \y1_reg[1][9] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[1]_25 [9]),
        .S(\x1[1][9]_i_1_n_0 ));
  FDRE \y1_reg[2][0] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[2]_26 [0]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y1_reg[2][10] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [10]),
        .S(\x1[2][10]_i_1_n_0 ));
  FDSE \y1_reg[2][11] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [11]),
        .S(\x1[2][11]_i_1_n_0 ));
  FDSE \y1_reg[2][12] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [12]),
        .S(\x1[2][12]_i_1_n_0 ));
  FDSE \y1_reg[2][13] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [13]),
        .S(\x1[2][13]_i_1_n_0 ));
  FDSE \y1_reg[2][14] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [14]),
        .S(\x1[2][14]_i_1_n_0 ));
  FDSE \y1_reg[2][15] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [15]),
        .S(\x1[2][15]_i_1_n_0 ));
  FDSE \y1_reg[2][16] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [16]),
        .S(\x1[2][16]_i_1_n_0 ));
  FDSE \y1_reg[2][17] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [17]),
        .S(\x1[2][17]_i_1_n_0 ));
  FDSE \y1_reg[2][18] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [18]),
        .S(\x1[2][18]_i_1_n_0 ));
  FDSE \y1_reg[2][19] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [19]),
        .S(\x1[2][19]_i_1_n_0 ));
  FDRE \y1_reg[2][1] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[2]_26 [1]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y1_reg[2][20] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [20]),
        .S(\x1[2][20]_i_1_n_0 ));
  FDSE \y1_reg[2][21] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [21]),
        .S(\x1[2][21]_i_1_n_0 ));
  FDSE \y1_reg[2][22] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [22]),
        .S(\x1[2][22]_i_1_n_0 ));
  FDSE \y1_reg[2][23] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [23]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDSE \y1_reg[2][24] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [24]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDRE \y1_reg[2][2] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[2]_26 [2]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y1_reg[2][3] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[2]_26 [3]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y1_reg[2][4] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[2]_26 [4]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y1_reg[2][5] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[2]_26 [5]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y1_reg[2][6] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[2]_26 [6]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y1_reg[2][7] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[2]_26 [7]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y1_reg[2][8] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [8]),
        .S(\x1[2][8]_i_1_n_0 ));
  FDSE \y1_reg[2][9] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[2]_26 [9]),
        .S(\x1[2][9]_i_1_n_0 ));
  FDRE \y1_reg[3][0] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[3]_27 [0]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y1_reg[3][10] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [10]),
        .S(\x1[3][10]_i_1_n_0 ));
  FDSE \y1_reg[3][11] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [11]),
        .S(\x1[3][11]_i_1_n_0 ));
  FDSE \y1_reg[3][12] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [12]),
        .S(\x1[3][12]_i_1_n_0 ));
  FDSE \y1_reg[3][13] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [13]),
        .S(\x1[3][13]_i_1_n_0 ));
  FDSE \y1_reg[3][14] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [14]),
        .S(\x1[3][14]_i_1_n_0 ));
  FDSE \y1_reg[3][15] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [15]),
        .S(\x1[3][15]_i_1_n_0 ));
  FDSE \y1_reg[3][16] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [16]),
        .S(\x1[3][16]_i_1_n_0 ));
  FDSE \y1_reg[3][17] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [17]),
        .S(\x1[3][17]_i_1_n_0 ));
  FDSE \y1_reg[3][18] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [18]),
        .S(\x1[3][18]_i_1_n_0 ));
  FDSE \y1_reg[3][19] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [19]),
        .S(\x1[3][19]_i_1_n_0 ));
  FDRE \y1_reg[3][1] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[3]_27 [1]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y1_reg[3][20] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [20]),
        .S(\x1[3][20]_i_1_n_0 ));
  FDSE \y1_reg[3][21] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [21]),
        .S(\x1[3][21]_i_1_n_0 ));
  FDSE \y1_reg[3][22] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [22]),
        .S(\x1[3][22]_i_1_n_0 ));
  FDSE \y1_reg[3][23] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [23]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDSE \y1_reg[3][24] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [24]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDRE \y1_reg[3][2] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[3]_27 [2]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y1_reg[3][3] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[3]_27 [3]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y1_reg[3][4] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[3]_27 [4]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y1_reg[3][5] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[3]_27 [5]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y1_reg[3][6] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[3]_27 [6]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y1_reg[3][7] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[3]_27 [7]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y1_reg[3][8] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [8]),
        .S(\x1[3][8]_i_1_n_0 ));
  FDSE \y1_reg[3][9] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[3]_27 [9]),
        .S(\x1[3][9]_i_1_n_0 ));
  FDRE \y1_reg[4][0] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[4]_28 [0]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y1_reg[4][10] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [10]),
        .S(\x1[4][10]_i_1_n_0 ));
  FDSE \y1_reg[4][11] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [11]),
        .S(\x1[4][11]_i_1_n_0 ));
  FDSE \y1_reg[4][12] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [12]),
        .S(\x1[4][12]_i_1_n_0 ));
  FDSE \y1_reg[4][13] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [13]),
        .S(\x1[4][13]_i_1_n_0 ));
  FDSE \y1_reg[4][14] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [14]),
        .S(\x1[4][14]_i_1_n_0 ));
  FDSE \y1_reg[4][15] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [15]),
        .S(\x1[4][15]_i_1_n_0 ));
  FDSE \y1_reg[4][16] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [16]),
        .S(\x1[4][16]_i_1_n_0 ));
  FDSE \y1_reg[4][17] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [17]),
        .S(\x1[4][17]_i_1_n_0 ));
  FDSE \y1_reg[4][18] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [18]),
        .S(\x1[4][18]_i_1_n_0 ));
  FDSE \y1_reg[4][19] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [19]),
        .S(\x1[4][19]_i_1_n_0 ));
  FDRE \y1_reg[4][1] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[4]_28 [1]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y1_reg[4][20] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [20]),
        .S(\x1[4][20]_i_1_n_0 ));
  FDSE \y1_reg[4][21] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [21]),
        .S(\x1[4][21]_i_1_n_0 ));
  FDSE \y1_reg[4][22] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [22]),
        .S(\x1[4][22]_i_1_n_0 ));
  FDSE \y1_reg[4][23] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [23]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDSE \y1_reg[4][24] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [24]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDRE \y1_reg[4][2] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[4]_28 [2]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y1_reg[4][3] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[4]_28 [3]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y1_reg[4][4] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[4]_28 [4]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y1_reg[4][5] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[4]_28 [5]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y1_reg[4][6] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[4]_28 [6]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y1_reg[4][7] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[4]_28 [7]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y1_reg[4][8] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [8]),
        .S(\x1[4][8]_i_1_n_0 ));
  FDSE \y1_reg[4][9] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[4]_28 [9]),
        .S(\x1[4][9]_i_1_n_0 ));
  FDRE \y1_reg[5][0] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[5]_29 [0]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y1_reg[5][10] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [10]),
        .S(\x1[5][10]_i_1_n_0 ));
  FDSE \y1_reg[5][11] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [11]),
        .S(\x1[5][11]_i_1_n_0 ));
  FDSE \y1_reg[5][12] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [12]),
        .S(\x1[5][12]_i_1_n_0 ));
  FDSE \y1_reg[5][13] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [13]),
        .S(\x1[5][13]_i_1_n_0 ));
  FDSE \y1_reg[5][14] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [14]),
        .S(\x1[5][14]_i_1_n_0 ));
  FDSE \y1_reg[5][15] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [15]),
        .S(\x1[5][15]_i_1_n_0 ));
  FDSE \y1_reg[5][16] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [16]),
        .S(\x1[5][16]_i_1_n_0 ));
  FDSE \y1_reg[5][17] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [17]),
        .S(\x1[5][17]_i_1_n_0 ));
  FDSE \y1_reg[5][18] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [18]),
        .S(\x1[5][18]_i_1_n_0 ));
  FDSE \y1_reg[5][19] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [19]),
        .S(\x1[5][19]_i_1_n_0 ));
  FDRE \y1_reg[5][1] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[5]_29 [1]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y1_reg[5][20] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [20]),
        .S(\x1[5][20]_i_1_n_0 ));
  FDSE \y1_reg[5][21] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [21]),
        .S(\x1[5][21]_i_1_n_0 ));
  FDSE \y1_reg[5][22] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [22]),
        .S(\x1[5][22]_i_1_n_0 ));
  FDSE \y1_reg[5][23] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [23]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDSE \y1_reg[5][24] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [24]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDRE \y1_reg[5][2] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[5]_29 [2]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y1_reg[5][3] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[5]_29 [3]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y1_reg[5][4] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[5]_29 [4]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y1_reg[5][5] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[5]_29 [5]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y1_reg[5][6] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[5]_29 [6]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y1_reg[5][7] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[5]_29 [7]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y1_reg[5][8] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [8]),
        .S(\x1[5][8]_i_1_n_0 ));
  FDSE \y1_reg[5][9] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[5]_29 [9]),
        .S(\x1[5][9]_i_1_n_0 ));
  FDRE \y1_reg[6][0] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[6]_30 [0]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y1_reg[6][10] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [10]),
        .S(\x1[6][10]_i_1_n_0 ));
  FDSE \y1_reg[6][11] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [11]),
        .S(\x1[6][11]_i_1_n_0 ));
  FDSE \y1_reg[6][12] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [12]),
        .S(\x1[6][12]_i_1_n_0 ));
  FDSE \y1_reg[6][13] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [13]),
        .S(\x1[6][13]_i_1_n_0 ));
  FDSE \y1_reg[6][14] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [14]),
        .S(\x1[6][14]_i_1_n_0 ));
  FDSE \y1_reg[6][15] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [15]),
        .S(\x1[6][15]_i_1_n_0 ));
  FDSE \y1_reg[6][16] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [16]),
        .S(\x1[6][16]_i_1_n_0 ));
  FDSE \y1_reg[6][17] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [17]),
        .S(\x1[6][17]_i_1_n_0 ));
  FDSE \y1_reg[6][18] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [18]),
        .S(\x1[6][18]_i_1_n_0 ));
  FDSE \y1_reg[6][19] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [19]),
        .S(\x1[6][19]_i_1_n_0 ));
  FDRE \y1_reg[6][1] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[6]_30 [1]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y1_reg[6][20] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [20]),
        .S(\x1[6][20]_i_1_n_0 ));
  FDSE \y1_reg[6][21] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [21]),
        .S(\x1[6][21]_i_1_n_0 ));
  FDSE \y1_reg[6][22] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [22]),
        .S(\x1[6][22]_i_1_n_0 ));
  FDSE \y1_reg[6][23] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [23]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDSE \y1_reg[6][24] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [24]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDRE \y1_reg[6][2] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[6]_30 [2]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y1_reg[6][3] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[6]_30 [3]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y1_reg[6][4] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[6]_30 [4]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y1_reg[6][5] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[6]_30 [5]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y1_reg[6][6] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[6]_30 [6]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y1_reg[6][7] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[6]_30 [7]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y1_reg[6][8] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [8]),
        .S(\x1[6][8]_i_1_n_0 ));
  FDSE \y1_reg[6][9] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[6]_30 [9]),
        .S(\x1[6][9]_i_1_n_0 ));
  FDRE \y1_reg[7][0] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[7]_31 [0]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y1_reg[7][10] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [10]),
        .S(\x1[7][10]_i_1_n_0 ));
  FDSE \y1_reg[7][11] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [11]),
        .S(\x1[7][11]_i_1_n_0 ));
  FDSE \y1_reg[7][12] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [12]),
        .S(\x1[7][12]_i_1_n_0 ));
  FDSE \y1_reg[7][13] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [13]),
        .S(\x1[7][13]_i_1_n_0 ));
  FDSE \y1_reg[7][14] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [14]),
        .S(\x1[7][14]_i_1_n_0 ));
  FDSE \y1_reg[7][15] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [15]),
        .S(\x1[7][15]_i_1_n_0 ));
  FDSE \y1_reg[7][16] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [16]),
        .S(\x1[7][16]_i_1_n_0 ));
  FDSE \y1_reg[7][17] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [17]),
        .S(\x1[7][17]_i_1_n_0 ));
  FDSE \y1_reg[7][18] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [18]),
        .S(\x1[7][18]_i_1_n_0 ));
  FDSE \y1_reg[7][19] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [19]),
        .S(\x1[7][19]_i_1_n_0 ));
  FDRE \y1_reg[7][1] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[7]_31 [1]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y1_reg[7][20] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [20]),
        .S(\x1[7][20]_i_1_n_0 ));
  FDSE \y1_reg[7][21] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [21]),
        .S(\x1[7][21]_i_1_n_0 ));
  FDSE \y1_reg[7][22] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [22]),
        .S(\x1[7][22]_i_1_n_0 ));
  FDSE \y1_reg[7][23] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [23]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDSE \y1_reg[7][24] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [24]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDRE \y1_reg[7][2] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[7]_31 [2]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y1_reg[7][3] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[7]_31 [3]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y1_reg[7][4] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[7]_31 [4]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y1_reg[7][5] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[7]_31 [5]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y1_reg[7][6] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[7]_31 [6]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y1_reg[7][7] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[7]_31 [7]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y1_reg[7][8] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [8]),
        .S(\x1[7][8]_i_1_n_0 ));
  FDSE \y1_reg[7][9] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[7]_31 [9]),
        .S(\x1[7][9]_i_1_n_0 ));
  FDRE \y1_reg[8][0] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[8]_32 [0]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y1_reg[8][10] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [10]),
        .S(\x1[8][10]_i_1_n_0 ));
  FDSE \y1_reg[8][11] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [11]),
        .S(\x1[8][11]_i_1_n_0 ));
  FDSE \y1_reg[8][12] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [12]),
        .S(\x1[8][12]_i_1_n_0 ));
  FDSE \y1_reg[8][13] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [13]),
        .S(\x1[8][13]_i_1_n_0 ));
  FDSE \y1_reg[8][14] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [14]),
        .S(\x1[8][14]_i_1_n_0 ));
  FDSE \y1_reg[8][15] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [15]),
        .S(\x1[8][15]_i_1_n_0 ));
  FDSE \y1_reg[8][16] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [16]),
        .S(\x1[8][16]_i_1_n_0 ));
  FDSE \y1_reg[8][17] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [17]),
        .S(\x1[8][17]_i_1_n_0 ));
  FDSE \y1_reg[8][18] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [18]),
        .S(\x1[8][18]_i_1_n_0 ));
  FDSE \y1_reg[8][19] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [19]),
        .S(\x1[8][19]_i_1_n_0 ));
  FDRE \y1_reg[8][1] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[8]_32 [1]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y1_reg[8][20] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [20]),
        .S(\x1[8][20]_i_1_n_0 ));
  FDSE \y1_reg[8][21] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [21]),
        .S(\x1[8][21]_i_1_n_0 ));
  FDSE \y1_reg[8][22] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [22]),
        .S(\x1[8][22]_i_1_n_0 ));
  FDSE \y1_reg[8][23] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [23]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDSE \y1_reg[8][24] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [24]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDRE \y1_reg[8][2] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[8]_32 [2]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y1_reg[8][3] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[8]_32 [3]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y1_reg[8][4] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[8]_32 [4]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y1_reg[8][5] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[8]_32 [5]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y1_reg[8][6] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[8]_32 [6]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y1_reg[8][7] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[8]_32 [7]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y1_reg[8][8] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [8]),
        .S(\x1[8][8]_i_1_n_0 ));
  FDSE \y1_reg[8][9] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[8]_32 [9]),
        .S(\x1[8][9]_i_1_n_0 ));
  FDRE \y1_reg[9][0] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[0]),
        .Q(\y1_reg[9]_33 [0]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y1_reg[9][10] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][10]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [10]),
        .S(\x1[9][10]_i_1_n_0 ));
  FDSE \y1_reg[9][11] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][11]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [11]),
        .S(\x1[9][11]_i_1_n_0 ));
  FDSE \y1_reg[9][12] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][12]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [12]),
        .S(\x1[9][12]_i_1_n_0 ));
  FDSE \y1_reg[9][13] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][13]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [13]),
        .S(\x1[9][13]_i_1_n_0 ));
  FDSE \y1_reg[9][14] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][14]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [14]),
        .S(\x1[9][14]_i_1_n_0 ));
  FDSE \y1_reg[9][15] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][15]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [15]),
        .S(\x1[9][15]_i_1_n_0 ));
  FDSE \y1_reg[9][16] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][16]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [16]),
        .S(\x1[9][16]_i_1_n_0 ));
  FDSE \y1_reg[9][17] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][17]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [17]),
        .S(\x1[9][17]_i_1_n_0 ));
  FDSE \y1_reg[9][18] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][18]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [18]),
        .S(\x1[9][18]_i_1_n_0 ));
  FDSE \y1_reg[9][19] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][19]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [19]),
        .S(\x1[9][19]_i_1_n_0 ));
  FDRE \y1_reg[9][1] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[1]),
        .Q(\y1_reg[9]_33 [1]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y1_reg[9][20] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][20]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [20]),
        .S(\x1[9][20]_i_1_n_0 ));
  FDSE \y1_reg[9][21] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][21]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [21]),
        .S(\x1[9][21]_i_1_n_0 ));
  FDSE \y1_reg[9][22] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][22]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [22]),
        .S(\x1[9][22]_i_1_n_0 ));
  FDSE \y1_reg[9][23] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][23]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [23]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDSE \y1_reg[9][24] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][24]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [24]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDRE \y1_reg[9][2] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[2]),
        .Q(\y1_reg[9]_33 [2]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y1_reg[9][3] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[3]),
        .Q(\y1_reg[9]_33 [3]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y1_reg[9][4] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[4]),
        .Q(\y1_reg[9]_33 [4]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y1_reg[9][5] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE__0[5]),
        .Q(\y1_reg[9]_33 [5]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y1_reg[9][6] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE[6]),
        .Q(\y1_reg[9]_33 [6]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y1_reg[9][7] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(RESIZE[7]),
        .Q(\y1_reg[9]_33 [7]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y1_reg[9][8] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][8]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [8]),
        .S(\x1[9][8]_i_1_n_0 ));
  FDSE \y1_reg[9][9] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0][9]_i_1_n_0 ),
        .Q(\y1_reg[9]_33 [9]),
        .S(\x1[9][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][0]_i_1 
       (.I0(\y2[0][0]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][0]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][0]_i_4_n_0 ),
        .O(\y1[0]__16 [0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][0]_i_2 
       (.I0(\y1_reg[11]_35 [0]),
        .I1(\y1_reg[10]_34 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [0]),
        .O(\y2[0][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][0]_i_3 
       (.I0(\y1_reg[7]_31 [0]),
        .I1(\y1_reg[6]_30 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [0]),
        .O(\y2[0][0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][0]_i_4 
       (.I0(\y1_reg[3]_27 [0]),
        .I1(\y1_reg[2]_26 [0]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [0]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [0]),
        .O(\y2[0][0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][10]_i_1 
       (.I0(\y1[0]__16 [10]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][10]_i_2 
       (.I0(\y2[0][10]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][10]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][10]_i_5_n_0 ),
        .O(\y1[0]__16 [10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][10]_i_3 
       (.I0(\y1_reg[11]_35 [10]),
        .I1(\y1_reg[10]_34 [10]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [10]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [10]),
        .O(\y2[0][10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][10]_i_4 
       (.I0(\y1_reg[7]_31 [10]),
        .I1(\y1_reg[6]_30 [10]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [10]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [10]),
        .O(\y2[0][10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][10]_i_5 
       (.I0(\y1_reg[3]_27 [10]),
        .I1(\y1_reg[2]_26 [10]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [10]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [10]),
        .O(\y2[0][10]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][11]_i_1 
       (.I0(\y1[0]__16 [11]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][11]_i_2 
       (.I0(\y2[0][11]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][11]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][11]_i_5_n_0 ),
        .O(\y1[0]__16 [11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][11]_i_3 
       (.I0(\y1_reg[11]_35 [11]),
        .I1(\y1_reg[10]_34 [11]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [11]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [11]),
        .O(\y2[0][11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][11]_i_4 
       (.I0(\y1_reg[7]_31 [11]),
        .I1(\y1_reg[6]_30 [11]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [11]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [11]),
        .O(\y2[0][11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][11]_i_5 
       (.I0(\y1_reg[3]_27 [11]),
        .I1(\y1_reg[2]_26 [11]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [11]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [11]),
        .O(\y2[0][11]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][12]_i_1 
       (.I0(\y1[0]__16 [12]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][12]_i_2 
       (.I0(\y2[0][12]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][12]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][12]_i_5_n_0 ),
        .O(\y1[0]__16 [12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][12]_i_3 
       (.I0(\y1_reg[11]_35 [12]),
        .I1(\y1_reg[10]_34 [12]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [12]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [12]),
        .O(\y2[0][12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][12]_i_4 
       (.I0(\y1_reg[7]_31 [12]),
        .I1(\y1_reg[6]_30 [12]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [12]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [12]),
        .O(\y2[0][12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][12]_i_5 
       (.I0(\y1_reg[3]_27 [12]),
        .I1(\y1_reg[2]_26 [12]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [12]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [12]),
        .O(\y2[0][12]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][13]_i_1 
       (.I0(\y1[0]__16 [13]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][13]_i_2 
       (.I0(\y2[0][13]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][13]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][13]_i_5_n_0 ),
        .O(\y1[0]__16 [13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][13]_i_3 
       (.I0(\y1_reg[11]_35 [13]),
        .I1(\y1_reg[10]_34 [13]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [13]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [13]),
        .O(\y2[0][13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][13]_i_4 
       (.I0(\y1_reg[7]_31 [13]),
        .I1(\y1_reg[6]_30 [13]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [13]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [13]),
        .O(\y2[0][13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][13]_i_5 
       (.I0(\y1_reg[3]_27 [13]),
        .I1(\y1_reg[2]_26 [13]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [13]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [13]),
        .O(\y2[0][13]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][14]_i_1 
       (.I0(\y1[0]__16 [14]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][14]_i_2 
       (.I0(\y2[0][14]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][14]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][14]_i_5_n_0 ),
        .O(\y1[0]__16 [14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][14]_i_3 
       (.I0(\y1_reg[11]_35 [14]),
        .I1(\y1_reg[10]_34 [14]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [14]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [14]),
        .O(\y2[0][14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][14]_i_4 
       (.I0(\y1_reg[7]_31 [14]),
        .I1(\y1_reg[6]_30 [14]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [14]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [14]),
        .O(\y2[0][14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][14]_i_5 
       (.I0(\y1_reg[3]_27 [14]),
        .I1(\y1_reg[2]_26 [14]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [14]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [14]),
        .O(\y2[0][14]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][15]_i_1 
       (.I0(\y1[0]__16 [15]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][15]_i_2 
       (.I0(\y2[0][15]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][15]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][15]_i_5_n_0 ),
        .O(\y1[0]__16 [15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][15]_i_3 
       (.I0(\y1_reg[11]_35 [15]),
        .I1(\y1_reg[10]_34 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [15]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [15]),
        .O(\y2[0][15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][15]_i_4 
       (.I0(\y1_reg[7]_31 [15]),
        .I1(\y1_reg[6]_30 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [15]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [15]),
        .O(\y2[0][15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][15]_i_5 
       (.I0(\y1_reg[3]_27 [15]),
        .I1(\y1_reg[2]_26 [15]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [15]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [15]),
        .O(\y2[0][15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][16]_i_1 
       (.I0(\y1[0]__16 [16]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][16]_i_2 
       (.I0(\y2[0][16]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][16]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][16]_i_5_n_0 ),
        .O(\y1[0]__16 [16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][16]_i_3 
       (.I0(\y1_reg[11]_35 [16]),
        .I1(\y1_reg[10]_34 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [16]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [16]),
        .O(\y2[0][16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][16]_i_4 
       (.I0(\y1_reg[7]_31 [16]),
        .I1(\y1_reg[6]_30 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [16]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [16]),
        .O(\y2[0][16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][16]_i_5 
       (.I0(\y1_reg[3]_27 [16]),
        .I1(\y1_reg[2]_26 [16]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [16]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [16]),
        .O(\y2[0][16]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][17]_i_1 
       (.I0(\y1[0]__16 [17]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][17]_i_2 
       (.I0(\y2[0][17]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][17]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][17]_i_5_n_0 ),
        .O(\y1[0]__16 [17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][17]_i_3 
       (.I0(\y1_reg[11]_35 [17]),
        .I1(\y1_reg[10]_34 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [17]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [17]),
        .O(\y2[0][17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][17]_i_4 
       (.I0(\y1_reg[7]_31 [17]),
        .I1(\y1_reg[6]_30 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [17]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [17]),
        .O(\y2[0][17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][17]_i_5 
       (.I0(\y1_reg[3]_27 [17]),
        .I1(\y1_reg[2]_26 [17]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [17]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [17]),
        .O(\y2[0][17]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][18]_i_1 
       (.I0(\y1[0]__16 [18]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][18]_i_2 
       (.I0(\y2[0][18]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][18]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][18]_i_5_n_0 ),
        .O(\y1[0]__16 [18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][18]_i_3 
       (.I0(\y1_reg[11]_35 [18]),
        .I1(\y1_reg[10]_34 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [18]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [18]),
        .O(\y2[0][18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][18]_i_4 
       (.I0(\y1_reg[7]_31 [18]),
        .I1(\y1_reg[6]_30 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [18]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [18]),
        .O(\y2[0][18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][18]_i_5 
       (.I0(\y1_reg[3]_27 [18]),
        .I1(\y1_reg[2]_26 [18]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [18]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [18]),
        .O(\y2[0][18]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][19]_i_1 
       (.I0(\y1[0]__16 [19]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][19]_i_2 
       (.I0(\y2[0][19]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][19]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][19]_i_5_n_0 ),
        .O(\y1[0]__16 [19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][19]_i_3 
       (.I0(\y1_reg[11]_35 [19]),
        .I1(\y1_reg[10]_34 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [19]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [19]),
        .O(\y2[0][19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][19]_i_4 
       (.I0(\y1_reg[7]_31 [19]),
        .I1(\y1_reg[6]_30 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [19]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [19]),
        .O(\y2[0][19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][19]_i_5 
       (.I0(\y1_reg[3]_27 [19]),
        .I1(\y1_reg[2]_26 [19]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [19]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [19]),
        .O(\y2[0][19]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][1]_i_1 
       (.I0(\y2[0][1]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][1]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][1]_i_4_n_0 ),
        .O(\y1[0]__16 [1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][1]_i_2 
       (.I0(\y1_reg[11]_35 [1]),
        .I1(\y1_reg[10]_34 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [1]),
        .O(\y2[0][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][1]_i_3 
       (.I0(\y1_reg[7]_31 [1]),
        .I1(\y1_reg[6]_30 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [1]),
        .O(\y2[0][1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][1]_i_4 
       (.I0(\y1_reg[3]_27 [1]),
        .I1(\y1_reg[2]_26 [1]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [1]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [1]),
        .O(\y2[0][1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][20]_i_1 
       (.I0(\y1[0]__16 [20]),
        .I1(\state_reg[1]_rep__0_n_0 ),
        .O(\y2[0][20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][20]_i_2 
       (.I0(\y2[0][20]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][20]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][20]_i_5_n_0 ),
        .O(\y1[0]__16 [20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][20]_i_3 
       (.I0(\y1_reg[11]_35 [20]),
        .I1(\y1_reg[10]_34 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [20]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [20]),
        .O(\y2[0][20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][20]_i_4 
       (.I0(\y1_reg[7]_31 [20]),
        .I1(\y1_reg[6]_30 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [20]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [20]),
        .O(\y2[0][20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][20]_i_5 
       (.I0(\y1_reg[3]_27 [20]),
        .I1(\y1_reg[2]_26 [20]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [20]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [20]),
        .O(\y2[0][20]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][21]_i_1 
       (.I0(\y1[0]__16 [21]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\y2[0][21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][21]_i_2 
       (.I0(\y2[0][21]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][21]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][21]_i_5_n_0 ),
        .O(\y1[0]__16 [21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][21]_i_3 
       (.I0(\y1_reg[11]_35 [21]),
        .I1(\y1_reg[10]_34 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [21]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [21]),
        .O(\y2[0][21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][21]_i_4 
       (.I0(\y1_reg[7]_31 [21]),
        .I1(\y1_reg[6]_30 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [21]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [21]),
        .O(\y2[0][21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][21]_i_5 
       (.I0(\y1_reg[3]_27 [21]),
        .I1(\y1_reg[2]_26 [21]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [21]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [21]),
        .O(\y2[0][21]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][22]_i_1 
       (.I0(\y1[0]__16 [22]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\y2[0][22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][22]_i_2 
       (.I0(\y2[0][22]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][22]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][22]_i_5_n_0 ),
        .O(\y1[0]__16 [22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][22]_i_3 
       (.I0(\y1_reg[11]_35 [22]),
        .I1(\y1_reg[10]_34 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [22]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [22]),
        .O(\y2[0][22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][22]_i_4 
       (.I0(\y1_reg[7]_31 [22]),
        .I1(\y1_reg[6]_30 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [22]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [22]),
        .O(\y2[0][22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][22]_i_5 
       (.I0(\y1_reg[3]_27 [22]),
        .I1(\y1_reg[2]_26 [22]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [22]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [22]),
        .O(\y2[0][22]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][23]_i_1 
       (.I0(\y1[0]__16 [23]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\y2[0][23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][23]_i_2 
       (.I0(\y2[0][23]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][23]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][23]_i_5_n_0 ),
        .O(\y1[0]__16 [23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][23]_i_3 
       (.I0(\y1_reg[11]_35 [23]),
        .I1(\y1_reg[10]_34 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [23]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [23]),
        .O(\y2[0][23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][23]_i_4 
       (.I0(\y1_reg[7]_31 [23]),
        .I1(\y1_reg[6]_30 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [23]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [23]),
        .O(\y2[0][23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][23]_i_5 
       (.I0(\y1_reg[3]_27 [23]),
        .I1(\y1_reg[2]_26 [23]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [23]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [23]),
        .O(\y2[0][23]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][24]_i_1 
       (.I0(\y1[0]__16 [24]),
        .I1(\state_reg[1]_rep_n_0 ),
        .O(\y2[0][24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][24]_i_2 
       (.I0(\y2[0][24]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][24]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][24]_i_5_n_0 ),
        .O(\y1[0]__16 [24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][24]_i_3 
       (.I0(\y1_reg[11]_35 [24]),
        .I1(\y1_reg[10]_34 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [24]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [24]),
        .O(\y2[0][24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][24]_i_4 
       (.I0(\y1_reg[7]_31 [24]),
        .I1(\y1_reg[6]_30 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [24]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [24]),
        .O(\y2[0][24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][24]_i_5 
       (.I0(\y1_reg[3]_27 [24]),
        .I1(\y1_reg[2]_26 [24]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [24]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [24]),
        .O(\y2[0][24]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][2]_i_1 
       (.I0(\y2[0][2]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][2]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][2]_i_4_n_0 ),
        .O(\y1[0]__16 [2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][2]_i_2 
       (.I0(\y1_reg[11]_35 [2]),
        .I1(\y1_reg[10]_34 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [2]),
        .O(\y2[0][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][2]_i_3 
       (.I0(\y1_reg[7]_31 [2]),
        .I1(\y1_reg[6]_30 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [2]),
        .O(\y2[0][2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][2]_i_4 
       (.I0(\y1_reg[3]_27 [2]),
        .I1(\y1_reg[2]_26 [2]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [2]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [2]),
        .O(\y2[0][2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][3]_i_1 
       (.I0(\y2[0][3]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][3]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][3]_i_4_n_0 ),
        .O(\y1[0]__16 [3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][3]_i_2 
       (.I0(\y1_reg[11]_35 [3]),
        .I1(\y1_reg[10]_34 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [3]),
        .O(\y2[0][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][3]_i_3 
       (.I0(\y1_reg[7]_31 [3]),
        .I1(\y1_reg[6]_30 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [3]),
        .O(\y2[0][3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][3]_i_4 
       (.I0(\y1_reg[3]_27 [3]),
        .I1(\y1_reg[2]_26 [3]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [3]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [3]),
        .O(\y2[0][3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][4]_i_1 
       (.I0(\y2[0][4]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][4]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][4]_i_4_n_0 ),
        .O(\y1[0]__16 [4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][4]_i_2 
       (.I0(\y1_reg[11]_35 [4]),
        .I1(\y1_reg[10]_34 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [4]),
        .O(\y2[0][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][4]_i_3 
       (.I0(\y1_reg[7]_31 [4]),
        .I1(\y1_reg[6]_30 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [4]),
        .O(\y2[0][4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][4]_i_4 
       (.I0(\y1_reg[3]_27 [4]),
        .I1(\y1_reg[2]_26 [4]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [4]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [4]),
        .O(\y2[0][4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][5]_i_1 
       (.I0(\y2[0][5]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][5]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][5]_i_4_n_0 ),
        .O(\y1[0]__16 [5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][5]_i_2 
       (.I0(\y1_reg[11]_35 [5]),
        .I1(\y1_reg[10]_34 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [5]),
        .O(\y2[0][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][5]_i_3 
       (.I0(\y1_reg[7]_31 [5]),
        .I1(\y1_reg[6]_30 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [5]),
        .O(\y2[0][5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][5]_i_4 
       (.I0(\y1_reg[3]_27 [5]),
        .I1(\y1_reg[2]_26 [5]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [5]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [5]),
        .O(\y2[0][5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][6]_i_1 
       (.I0(\y2[0][6]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][6]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][6]_i_4_n_0 ),
        .O(\y1[0]__16 [6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][6]_i_2 
       (.I0(\y1_reg[11]_35 [6]),
        .I1(\y1_reg[10]_34 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [6]),
        .O(\y2[0][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][6]_i_3 
       (.I0(\y1_reg[7]_31 [6]),
        .I1(\y1_reg[6]_30 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [6]),
        .O(\y2[0][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][6]_i_4 
       (.I0(\y1_reg[3]_27 [6]),
        .I1(\y1_reg[2]_26 [6]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [6]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [6]),
        .O(\y2[0][6]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][7]_i_1 
       (.I0(\y2[0][7]_i_2_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][7]_i_3_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][7]_i_4_n_0 ),
        .O(\y1[0]__16 [7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][7]_i_2 
       (.I0(\y1_reg[11]_35 [7]),
        .I1(\y1_reg[10]_34 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[9]_33 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[8]_32 [7]),
        .O(\y2[0][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][7]_i_3 
       (.I0(\y1_reg[7]_31 [7]),
        .I1(\y1_reg[6]_30 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[5]_29 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[4]_28 [7]),
        .O(\y2[0][7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][7]_i_4 
       (.I0(\y1_reg[3]_27 [7]),
        .I1(\y1_reg[2]_26 [7]),
        .I2(\ch_reg_n_0_[0] ),
        .I3(\y1_reg[1]_25 [7]),
        .I4(\sec_reg[0]_rep__1_n_0 ),
        .I5(\y1_reg[0]_24 [7]),
        .O(\y2[0][7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][8]_i_1 
       (.I0(\y1[0]__16 [8]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][8]_i_2 
       (.I0(\y2[0][8]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][8]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][8]_i_5_n_0 ),
        .O(\y1[0]__16 [8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][8]_i_3 
       (.I0(\y1_reg[11]_35 [8]),
        .I1(\y1_reg[10]_34 [8]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [8]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [8]),
        .O(\y2[0][8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][8]_i_4 
       (.I0(\y1_reg[7]_31 [8]),
        .I1(\y1_reg[6]_30 [8]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [8]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [8]),
        .O(\y2[0][8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][8]_i_5 
       (.I0(\y1_reg[3]_27 [8]),
        .I1(\y1_reg[2]_26 [8]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [8]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [8]),
        .O(\y2[0][8]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y2[0][9]_i_1 
       (.I0(\y1[0]__16 [9]),
        .I1(\state_reg[1]_rep__1_n_0 ),
        .O(\y2[0][9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \y2[0][9]_i_2 
       (.I0(\y2[0][9]_i_3_n_0 ),
        .I1(\ch_reg_n_0_[2] ),
        .I2(\y2[0][9]_i_4_n_0 ),
        .I3(\ch_reg_n_0_[1] ),
        .I4(\y2[0][9]_i_5_n_0 ),
        .O(\y1[0]__16 [9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][9]_i_3 
       (.I0(\y1_reg[11]_35 [9]),
        .I1(\y1_reg[10]_34 [9]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[9]_33 [9]),
        .I4(data30),
        .I5(\y1_reg[8]_32 [9]),
        .O(\y2[0][9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][9]_i_4 
       (.I0(\y1_reg[7]_31 [9]),
        .I1(\y1_reg[6]_30 [9]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[5]_29 [9]),
        .I4(data30),
        .I5(\y1_reg[4]_28 [9]),
        .O(\y2[0][9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \y2[0][9]_i_5 
       (.I0(\y1_reg[3]_27 [9]),
        .I1(\y1_reg[2]_26 [9]),
        .I2(\ch_reg[0]_rep__0_n_0 ),
        .I3(\y1_reg[1]_25 [9]),
        .I4(data30),
        .I5(\y1_reg[0]_24 [9]),
        .O(\y2[0][9]_i_5_n_0 ));
  FDRE \y2_reg[0][0] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[0]_36 [0]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y2_reg[0][10] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [10]),
        .S(\x1[0][10]_i_1_n_0 ));
  FDSE \y2_reg[0][11] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [11]),
        .S(\x1[0][11]_i_1_n_0 ));
  FDSE \y2_reg[0][12] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [12]),
        .S(\x1[0][12]_i_1_n_0 ));
  FDSE \y2_reg[0][13] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [13]),
        .S(\x1[0][13]_i_1_n_0 ));
  FDSE \y2_reg[0][14] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [14]),
        .S(\x1[0][14]_i_1_n_0 ));
  FDSE \y2_reg[0][15] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [15]),
        .S(\x1[0][15]_i_1_n_0 ));
  FDSE \y2_reg[0][16] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [16]),
        .S(\x1[0][16]_i_1_n_0 ));
  FDSE \y2_reg[0][17] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [17]),
        .S(\x1[0][17]_i_1_n_0 ));
  FDSE \y2_reg[0][18] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [18]),
        .S(\x1[0][18]_i_1_n_0 ));
  FDSE \y2_reg[0][19] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [19]),
        .S(\x1[0][19]_i_1_n_0 ));
  FDRE \y2_reg[0][1] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[0]_36 [1]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y2_reg[0][20] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [20]),
        .S(\x1[0][20]_i_1_n_0 ));
  FDSE \y2_reg[0][21] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [21]),
        .S(\x1[0][21]_i_1_n_0 ));
  FDSE \y2_reg[0][22] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [22]),
        .S(\x1[0][22]_i_1_n_0 ));
  FDSE \y2_reg[0][23] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [23]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDSE \y2_reg[0][24] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [24]),
        .S(\x1[0][24]_i_1_n_0 ));
  FDRE \y2_reg[0][2] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[0]_36 [2]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y2_reg[0][3] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[0]_36 [3]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y2_reg[0][4] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[0]_36 [4]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y2_reg[0][5] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[0]_36 [5]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y2_reg[0][6] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[0]_36 [6]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDRE \y2_reg[0][7] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[0]_36 [7]),
        .R(\x1[0][7]_i_1_n_0 ));
  FDSE \y2_reg[0][8] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [8]),
        .S(\x1[0][8]_i_1_n_0 ));
  FDSE \y2_reg[0][9] 
       (.C(clk),
        .CE(\x1[0][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[0]_36 [9]),
        .S(\x1[0][9]_i_1_n_0 ));
  FDRE \y2_reg[10][0] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[10]_46 [0]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y2_reg[10][10] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [10]),
        .S(\x1[10][10]_i_1_n_0 ));
  FDSE \y2_reg[10][11] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [11]),
        .S(\x1[10][11]_i_1_n_0 ));
  FDSE \y2_reg[10][12] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [12]),
        .S(\x1[10][12]_i_1_n_0 ));
  FDSE \y2_reg[10][13] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [13]),
        .S(\x1[10][13]_i_1_n_0 ));
  FDSE \y2_reg[10][14] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [14]),
        .S(\x1[10][14]_i_1_n_0 ));
  FDSE \y2_reg[10][15] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [15]),
        .S(\x1[10][15]_i_1_n_0 ));
  FDSE \y2_reg[10][16] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [16]),
        .S(\x1[10][16]_i_1_n_0 ));
  FDSE \y2_reg[10][17] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [17]),
        .S(\x1[10][17]_i_1_n_0 ));
  FDSE \y2_reg[10][18] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [18]),
        .S(\x1[10][18]_i_1_n_0 ));
  FDSE \y2_reg[10][19] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [19]),
        .S(\x1[10][19]_i_1_n_0 ));
  FDRE \y2_reg[10][1] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[10]_46 [1]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y2_reg[10][20] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [20]),
        .S(\x1[10][20]_i_1_n_0 ));
  FDSE \y2_reg[10][21] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [21]),
        .S(\x1[10][21]_i_1_n_0 ));
  FDSE \y2_reg[10][22] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [22]),
        .S(\x1[10][22]_i_1_n_0 ));
  FDSE \y2_reg[10][23] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [23]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDSE \y2_reg[10][24] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [24]),
        .S(\x1[10][24]_i_1_n_0 ));
  FDRE \y2_reg[10][2] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[10]_46 [2]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y2_reg[10][3] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[10]_46 [3]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y2_reg[10][4] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[10]_46 [4]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y2_reg[10][5] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[10]_46 [5]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y2_reg[10][6] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[10]_46 [6]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDRE \y2_reg[10][7] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[10]_46 [7]),
        .R(\x1[10][7]_i_1_n_0 ));
  FDSE \y2_reg[10][8] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [8]),
        .S(\x1[10][8]_i_1_n_0 ));
  FDSE \y2_reg[10][9] 
       (.C(clk),
        .CE(\x1[10][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[10]_46 [9]),
        .S(\x1[10][9]_i_1_n_0 ));
  FDRE \y2_reg[11][0] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[11]_47 [0]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y2_reg[11][10] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [10]),
        .S(\x1[11][10]_i_1_n_0 ));
  FDSE \y2_reg[11][11] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [11]),
        .S(\x1[11][11]_i_1_n_0 ));
  FDSE \y2_reg[11][12] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [12]),
        .S(\x1[11][12]_i_1_n_0 ));
  FDSE \y2_reg[11][13] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [13]),
        .S(\x1[11][13]_i_1_n_0 ));
  FDSE \y2_reg[11][14] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [14]),
        .S(\x1[11][14]_i_1_n_0 ));
  FDSE \y2_reg[11][15] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [15]),
        .S(\x1[11][15]_i_1_n_0 ));
  FDSE \y2_reg[11][16] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [16]),
        .S(\x1[11][16]_i_1_n_0 ));
  FDSE \y2_reg[11][17] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [17]),
        .S(\x1[11][17]_i_1_n_0 ));
  FDSE \y2_reg[11][18] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [18]),
        .S(\x1[11][18]_i_1_n_0 ));
  FDSE \y2_reg[11][19] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [19]),
        .S(\x1[11][19]_i_1_n_0 ));
  FDRE \y2_reg[11][1] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[11]_47 [1]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y2_reg[11][20] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [20]),
        .S(\x1[11][20]_i_1_n_0 ));
  FDSE \y2_reg[11][21] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [21]),
        .S(\x1[11][21]_i_1_n_0 ));
  FDSE \y2_reg[11][22] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [22]),
        .S(\x1[11][22]_i_1_n_0 ));
  FDSE \y2_reg[11][23] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [23]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDSE \y2_reg[11][24] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [24]),
        .S(\x1[11][24]_i_1_n_0 ));
  FDRE \y2_reg[11][2] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[11]_47 [2]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y2_reg[11][3] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[11]_47 [3]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y2_reg[11][4] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[11]_47 [4]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y2_reg[11][5] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[11]_47 [5]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y2_reg[11][6] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[11]_47 [6]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDRE \y2_reg[11][7] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[11]_47 [7]),
        .R(\x1[11][7]_i_1_n_0 ));
  FDSE \y2_reg[11][8] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [8]),
        .S(\x1[11][8]_i_1_n_0 ));
  FDSE \y2_reg[11][9] 
       (.C(clk),
        .CE(\x1[11][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[11]_47 [9]),
        .S(\x1[11][9]_i_1_n_0 ));
  FDRE \y2_reg[1][0] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[1]_37 [0]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y2_reg[1][10] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [10]),
        .S(\x1[1][10]_i_1_n_0 ));
  FDSE \y2_reg[1][11] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [11]),
        .S(\x1[1][11]_i_1_n_0 ));
  FDSE \y2_reg[1][12] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [12]),
        .S(\x1[1][12]_i_1_n_0 ));
  FDSE \y2_reg[1][13] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [13]),
        .S(\x1[1][13]_i_1_n_0 ));
  FDSE \y2_reg[1][14] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [14]),
        .S(\x1[1][14]_i_1_n_0 ));
  FDSE \y2_reg[1][15] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [15]),
        .S(\x1[1][15]_i_1_n_0 ));
  FDSE \y2_reg[1][16] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [16]),
        .S(\x1[1][16]_i_1_n_0 ));
  FDSE \y2_reg[1][17] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [17]),
        .S(\x1[1][17]_i_1_n_0 ));
  FDSE \y2_reg[1][18] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [18]),
        .S(\x1[1][18]_i_1_n_0 ));
  FDSE \y2_reg[1][19] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [19]),
        .S(\x1[1][19]_i_1_n_0 ));
  FDRE \y2_reg[1][1] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[1]_37 [1]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y2_reg[1][20] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [20]),
        .S(\x1[1][20]_i_1_n_0 ));
  FDSE \y2_reg[1][21] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [21]),
        .S(\x1[1][21]_i_1_n_0 ));
  FDSE \y2_reg[1][22] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [22]),
        .S(\x1[1][22]_i_1_n_0 ));
  FDSE \y2_reg[1][23] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [23]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDSE \y2_reg[1][24] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [24]),
        .S(\x1[1][24]_i_1_n_0 ));
  FDRE \y2_reg[1][2] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[1]_37 [2]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y2_reg[1][3] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[1]_37 [3]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y2_reg[1][4] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[1]_37 [4]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y2_reg[1][5] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[1]_37 [5]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y2_reg[1][6] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[1]_37 [6]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDRE \y2_reg[1][7] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[1]_37 [7]),
        .R(\x1[1][7]_i_1_n_0 ));
  FDSE \y2_reg[1][8] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [8]),
        .S(\x1[1][8]_i_1_n_0 ));
  FDSE \y2_reg[1][9] 
       (.C(clk),
        .CE(\x1[1][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[1]_37 [9]),
        .S(\x1[1][9]_i_1_n_0 ));
  FDRE \y2_reg[2][0] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[2]_38 [0]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y2_reg[2][10] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [10]),
        .S(\x1[2][10]_i_1_n_0 ));
  FDSE \y2_reg[2][11] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [11]),
        .S(\x1[2][11]_i_1_n_0 ));
  FDSE \y2_reg[2][12] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [12]),
        .S(\x1[2][12]_i_1_n_0 ));
  FDSE \y2_reg[2][13] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [13]),
        .S(\x1[2][13]_i_1_n_0 ));
  FDSE \y2_reg[2][14] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [14]),
        .S(\x1[2][14]_i_1_n_0 ));
  FDSE \y2_reg[2][15] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [15]),
        .S(\x1[2][15]_i_1_n_0 ));
  FDSE \y2_reg[2][16] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [16]),
        .S(\x1[2][16]_i_1_n_0 ));
  FDSE \y2_reg[2][17] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [17]),
        .S(\x1[2][17]_i_1_n_0 ));
  FDSE \y2_reg[2][18] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [18]),
        .S(\x1[2][18]_i_1_n_0 ));
  FDSE \y2_reg[2][19] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [19]),
        .S(\x1[2][19]_i_1_n_0 ));
  FDRE \y2_reg[2][1] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[2]_38 [1]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y2_reg[2][20] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [20]),
        .S(\x1[2][20]_i_1_n_0 ));
  FDSE \y2_reg[2][21] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [21]),
        .S(\x1[2][21]_i_1_n_0 ));
  FDSE \y2_reg[2][22] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [22]),
        .S(\x1[2][22]_i_1_n_0 ));
  FDSE \y2_reg[2][23] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [23]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDSE \y2_reg[2][24] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [24]),
        .S(\x1[2][24]_i_1_n_0 ));
  FDRE \y2_reg[2][2] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[2]_38 [2]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y2_reg[2][3] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[2]_38 [3]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y2_reg[2][4] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[2]_38 [4]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y2_reg[2][5] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[2]_38 [5]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y2_reg[2][6] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[2]_38 [6]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDRE \y2_reg[2][7] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[2]_38 [7]),
        .R(\x1[2][7]_i_1_n_0 ));
  FDSE \y2_reg[2][8] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [8]),
        .S(\x1[2][8]_i_1_n_0 ));
  FDSE \y2_reg[2][9] 
       (.C(clk),
        .CE(\x1[2][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[2]_38 [9]),
        .S(\x1[2][9]_i_1_n_0 ));
  FDRE \y2_reg[3][0] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[3]_39 [0]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y2_reg[3][10] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [10]),
        .S(\x1[3][10]_i_1_n_0 ));
  FDSE \y2_reg[3][11] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [11]),
        .S(\x1[3][11]_i_1_n_0 ));
  FDSE \y2_reg[3][12] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [12]),
        .S(\x1[3][12]_i_1_n_0 ));
  FDSE \y2_reg[3][13] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [13]),
        .S(\x1[3][13]_i_1_n_0 ));
  FDSE \y2_reg[3][14] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [14]),
        .S(\x1[3][14]_i_1_n_0 ));
  FDSE \y2_reg[3][15] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [15]),
        .S(\x1[3][15]_i_1_n_0 ));
  FDSE \y2_reg[3][16] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [16]),
        .S(\x1[3][16]_i_1_n_0 ));
  FDSE \y2_reg[3][17] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [17]),
        .S(\x1[3][17]_i_1_n_0 ));
  FDSE \y2_reg[3][18] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [18]),
        .S(\x1[3][18]_i_1_n_0 ));
  FDSE \y2_reg[3][19] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [19]),
        .S(\x1[3][19]_i_1_n_0 ));
  FDRE \y2_reg[3][1] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[3]_39 [1]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y2_reg[3][20] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [20]),
        .S(\x1[3][20]_i_1_n_0 ));
  FDSE \y2_reg[3][21] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [21]),
        .S(\x1[3][21]_i_1_n_0 ));
  FDSE \y2_reg[3][22] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [22]),
        .S(\x1[3][22]_i_1_n_0 ));
  FDSE \y2_reg[3][23] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [23]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDSE \y2_reg[3][24] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [24]),
        .S(\x1[3][24]_i_1_n_0 ));
  FDRE \y2_reg[3][2] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[3]_39 [2]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y2_reg[3][3] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[3]_39 [3]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y2_reg[3][4] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[3]_39 [4]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y2_reg[3][5] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[3]_39 [5]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y2_reg[3][6] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[3]_39 [6]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDRE \y2_reg[3][7] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[3]_39 [7]),
        .R(\x1[3][7]_i_1_n_0 ));
  FDSE \y2_reg[3][8] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [8]),
        .S(\x1[3][8]_i_1_n_0 ));
  FDSE \y2_reg[3][9] 
       (.C(clk),
        .CE(\x1[3][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[3]_39 [9]),
        .S(\x1[3][9]_i_1_n_0 ));
  FDRE \y2_reg[4][0] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[4]_40 [0]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y2_reg[4][10] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [10]),
        .S(\x1[4][10]_i_1_n_0 ));
  FDSE \y2_reg[4][11] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [11]),
        .S(\x1[4][11]_i_1_n_0 ));
  FDSE \y2_reg[4][12] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [12]),
        .S(\x1[4][12]_i_1_n_0 ));
  FDSE \y2_reg[4][13] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [13]),
        .S(\x1[4][13]_i_1_n_0 ));
  FDSE \y2_reg[4][14] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [14]),
        .S(\x1[4][14]_i_1_n_0 ));
  FDSE \y2_reg[4][15] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [15]),
        .S(\x1[4][15]_i_1_n_0 ));
  FDSE \y2_reg[4][16] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [16]),
        .S(\x1[4][16]_i_1_n_0 ));
  FDSE \y2_reg[4][17] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [17]),
        .S(\x1[4][17]_i_1_n_0 ));
  FDSE \y2_reg[4][18] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [18]),
        .S(\x1[4][18]_i_1_n_0 ));
  FDSE \y2_reg[4][19] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [19]),
        .S(\x1[4][19]_i_1_n_0 ));
  FDRE \y2_reg[4][1] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[4]_40 [1]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y2_reg[4][20] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [20]),
        .S(\x1[4][20]_i_1_n_0 ));
  FDSE \y2_reg[4][21] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [21]),
        .S(\x1[4][21]_i_1_n_0 ));
  FDSE \y2_reg[4][22] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [22]),
        .S(\x1[4][22]_i_1_n_0 ));
  FDSE \y2_reg[4][23] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [23]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDSE \y2_reg[4][24] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [24]),
        .S(\x1[4][24]_i_1_n_0 ));
  FDRE \y2_reg[4][2] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[4]_40 [2]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y2_reg[4][3] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[4]_40 [3]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y2_reg[4][4] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[4]_40 [4]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y2_reg[4][5] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[4]_40 [5]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y2_reg[4][6] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[4]_40 [6]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDRE \y2_reg[4][7] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[4]_40 [7]),
        .R(\x1[4][7]_i_1_n_0 ));
  FDSE \y2_reg[4][8] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [8]),
        .S(\x1[4][8]_i_1_n_0 ));
  FDSE \y2_reg[4][9] 
       (.C(clk),
        .CE(\x1[4][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[4]_40 [9]),
        .S(\x1[4][9]_i_1_n_0 ));
  FDRE \y2_reg[5][0] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[5]_41 [0]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y2_reg[5][10] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [10]),
        .S(\x1[5][10]_i_1_n_0 ));
  FDSE \y2_reg[5][11] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [11]),
        .S(\x1[5][11]_i_1_n_0 ));
  FDSE \y2_reg[5][12] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [12]),
        .S(\x1[5][12]_i_1_n_0 ));
  FDSE \y2_reg[5][13] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [13]),
        .S(\x1[5][13]_i_1_n_0 ));
  FDSE \y2_reg[5][14] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [14]),
        .S(\x1[5][14]_i_1_n_0 ));
  FDSE \y2_reg[5][15] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [15]),
        .S(\x1[5][15]_i_1_n_0 ));
  FDSE \y2_reg[5][16] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [16]),
        .S(\x1[5][16]_i_1_n_0 ));
  FDSE \y2_reg[5][17] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [17]),
        .S(\x1[5][17]_i_1_n_0 ));
  FDSE \y2_reg[5][18] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [18]),
        .S(\x1[5][18]_i_1_n_0 ));
  FDSE \y2_reg[5][19] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [19]),
        .S(\x1[5][19]_i_1_n_0 ));
  FDRE \y2_reg[5][1] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[5]_41 [1]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y2_reg[5][20] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [20]),
        .S(\x1[5][20]_i_1_n_0 ));
  FDSE \y2_reg[5][21] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [21]),
        .S(\x1[5][21]_i_1_n_0 ));
  FDSE \y2_reg[5][22] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [22]),
        .S(\x1[5][22]_i_1_n_0 ));
  FDSE \y2_reg[5][23] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [23]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDSE \y2_reg[5][24] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [24]),
        .S(\x1[5][24]_i_1_n_0 ));
  FDRE \y2_reg[5][2] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[5]_41 [2]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y2_reg[5][3] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[5]_41 [3]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y2_reg[5][4] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[5]_41 [4]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y2_reg[5][5] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[5]_41 [5]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y2_reg[5][6] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[5]_41 [6]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDRE \y2_reg[5][7] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[5]_41 [7]),
        .R(\x1[5][7]_i_1_n_0 ));
  FDSE \y2_reg[5][8] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [8]),
        .S(\x1[5][8]_i_1_n_0 ));
  FDSE \y2_reg[5][9] 
       (.C(clk),
        .CE(\x1[5][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[5]_41 [9]),
        .S(\x1[5][9]_i_1_n_0 ));
  FDRE \y2_reg[6][0] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[6]_42 [0]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y2_reg[6][10] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [10]),
        .S(\x1[6][10]_i_1_n_0 ));
  FDSE \y2_reg[6][11] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [11]),
        .S(\x1[6][11]_i_1_n_0 ));
  FDSE \y2_reg[6][12] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [12]),
        .S(\x1[6][12]_i_1_n_0 ));
  FDSE \y2_reg[6][13] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [13]),
        .S(\x1[6][13]_i_1_n_0 ));
  FDSE \y2_reg[6][14] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [14]),
        .S(\x1[6][14]_i_1_n_0 ));
  FDSE \y2_reg[6][15] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [15]),
        .S(\x1[6][15]_i_1_n_0 ));
  FDSE \y2_reg[6][16] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [16]),
        .S(\x1[6][16]_i_1_n_0 ));
  FDSE \y2_reg[6][17] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [17]),
        .S(\x1[6][17]_i_1_n_0 ));
  FDSE \y2_reg[6][18] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [18]),
        .S(\x1[6][18]_i_1_n_0 ));
  FDSE \y2_reg[6][19] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [19]),
        .S(\x1[6][19]_i_1_n_0 ));
  FDRE \y2_reg[6][1] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[6]_42 [1]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y2_reg[6][20] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [20]),
        .S(\x1[6][20]_i_1_n_0 ));
  FDSE \y2_reg[6][21] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [21]),
        .S(\x1[6][21]_i_1_n_0 ));
  FDSE \y2_reg[6][22] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [22]),
        .S(\x1[6][22]_i_1_n_0 ));
  FDSE \y2_reg[6][23] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [23]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDSE \y2_reg[6][24] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [24]),
        .S(\x1[6][24]_i_1_n_0 ));
  FDRE \y2_reg[6][2] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[6]_42 [2]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y2_reg[6][3] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[6]_42 [3]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y2_reg[6][4] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[6]_42 [4]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y2_reg[6][5] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[6]_42 [5]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y2_reg[6][6] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[6]_42 [6]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDRE \y2_reg[6][7] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[6]_42 [7]),
        .R(\x1[6][7]_i_1_n_0 ));
  FDSE \y2_reg[6][8] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [8]),
        .S(\x1[6][8]_i_1_n_0 ));
  FDSE \y2_reg[6][9] 
       (.C(clk),
        .CE(\x1[6][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[6]_42 [9]),
        .S(\x1[6][9]_i_1_n_0 ));
  FDRE \y2_reg[7][0] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[7]_43 [0]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y2_reg[7][10] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [10]),
        .S(\x1[7][10]_i_1_n_0 ));
  FDSE \y2_reg[7][11] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [11]),
        .S(\x1[7][11]_i_1_n_0 ));
  FDSE \y2_reg[7][12] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [12]),
        .S(\x1[7][12]_i_1_n_0 ));
  FDSE \y2_reg[7][13] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [13]),
        .S(\x1[7][13]_i_1_n_0 ));
  FDSE \y2_reg[7][14] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [14]),
        .S(\x1[7][14]_i_1_n_0 ));
  FDSE \y2_reg[7][15] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [15]),
        .S(\x1[7][15]_i_1_n_0 ));
  FDSE \y2_reg[7][16] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [16]),
        .S(\x1[7][16]_i_1_n_0 ));
  FDSE \y2_reg[7][17] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [17]),
        .S(\x1[7][17]_i_1_n_0 ));
  FDSE \y2_reg[7][18] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [18]),
        .S(\x1[7][18]_i_1_n_0 ));
  FDSE \y2_reg[7][19] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [19]),
        .S(\x1[7][19]_i_1_n_0 ));
  FDRE \y2_reg[7][1] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[7]_43 [1]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y2_reg[7][20] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [20]),
        .S(\x1[7][20]_i_1_n_0 ));
  FDSE \y2_reg[7][21] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [21]),
        .S(\x1[7][21]_i_1_n_0 ));
  FDSE \y2_reg[7][22] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [22]),
        .S(\x1[7][22]_i_1_n_0 ));
  FDSE \y2_reg[7][23] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [23]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDSE \y2_reg[7][24] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [24]),
        .S(\x1[7][24]_i_1_n_0 ));
  FDRE \y2_reg[7][2] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[7]_43 [2]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y2_reg[7][3] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[7]_43 [3]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y2_reg[7][4] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[7]_43 [4]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y2_reg[7][5] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[7]_43 [5]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y2_reg[7][6] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[7]_43 [6]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDRE \y2_reg[7][7] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[7]_43 [7]),
        .R(\x1[7][7]_i_1_n_0 ));
  FDSE \y2_reg[7][8] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [8]),
        .S(\x1[7][8]_i_1_n_0 ));
  FDSE \y2_reg[7][9] 
       (.C(clk),
        .CE(\x1[7][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[7]_43 [9]),
        .S(\x1[7][9]_i_1_n_0 ));
  FDRE \y2_reg[8][0] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[8]_44 [0]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y2_reg[8][10] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [10]),
        .S(\x1[8][10]_i_1_n_0 ));
  FDSE \y2_reg[8][11] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [11]),
        .S(\x1[8][11]_i_1_n_0 ));
  FDSE \y2_reg[8][12] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [12]),
        .S(\x1[8][12]_i_1_n_0 ));
  FDSE \y2_reg[8][13] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [13]),
        .S(\x1[8][13]_i_1_n_0 ));
  FDSE \y2_reg[8][14] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [14]),
        .S(\x1[8][14]_i_1_n_0 ));
  FDSE \y2_reg[8][15] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [15]),
        .S(\x1[8][15]_i_1_n_0 ));
  FDSE \y2_reg[8][16] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [16]),
        .S(\x1[8][16]_i_1_n_0 ));
  FDSE \y2_reg[8][17] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [17]),
        .S(\x1[8][17]_i_1_n_0 ));
  FDSE \y2_reg[8][18] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [18]),
        .S(\x1[8][18]_i_1_n_0 ));
  FDSE \y2_reg[8][19] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [19]),
        .S(\x1[8][19]_i_1_n_0 ));
  FDRE \y2_reg[8][1] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[8]_44 [1]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y2_reg[8][20] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [20]),
        .S(\x1[8][20]_i_1_n_0 ));
  FDSE \y2_reg[8][21] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [21]),
        .S(\x1[8][21]_i_1_n_0 ));
  FDSE \y2_reg[8][22] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [22]),
        .S(\x1[8][22]_i_1_n_0 ));
  FDSE \y2_reg[8][23] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [23]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDSE \y2_reg[8][24] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [24]),
        .S(\x1[8][24]_i_1_n_0 ));
  FDRE \y2_reg[8][2] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[8]_44 [2]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y2_reg[8][3] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[8]_44 [3]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y2_reg[8][4] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[8]_44 [4]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y2_reg[8][5] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[8]_44 [5]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y2_reg[8][6] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[8]_44 [6]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDRE \y2_reg[8][7] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[8]_44 [7]),
        .R(\x1[8][7]_i_1_n_0 ));
  FDSE \y2_reg[8][8] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [8]),
        .S(\x1[8][8]_i_1_n_0 ));
  FDSE \y2_reg[8][9] 
       (.C(clk),
        .CE(\x1[8][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[8]_44 [9]),
        .S(\x1[8][9]_i_1_n_0 ));
  FDRE \y2_reg[9][0] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [0]),
        .Q(\y2_reg[9]_45 [0]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y2_reg[9][10] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][10]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [10]),
        .S(\x1[9][10]_i_1_n_0 ));
  FDSE \y2_reg[9][11] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][11]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [11]),
        .S(\x1[9][11]_i_1_n_0 ));
  FDSE \y2_reg[9][12] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][12]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [12]),
        .S(\x1[9][12]_i_1_n_0 ));
  FDSE \y2_reg[9][13] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][13]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [13]),
        .S(\x1[9][13]_i_1_n_0 ));
  FDSE \y2_reg[9][14] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][14]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [14]),
        .S(\x1[9][14]_i_1_n_0 ));
  FDSE \y2_reg[9][15] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][15]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [15]),
        .S(\x1[9][15]_i_1_n_0 ));
  FDSE \y2_reg[9][16] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][16]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [16]),
        .S(\x1[9][16]_i_1_n_0 ));
  FDSE \y2_reg[9][17] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][17]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [17]),
        .S(\x1[9][17]_i_1_n_0 ));
  FDSE \y2_reg[9][18] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][18]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [18]),
        .S(\x1[9][18]_i_1_n_0 ));
  FDSE \y2_reg[9][19] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][19]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [19]),
        .S(\x1[9][19]_i_1_n_0 ));
  FDRE \y2_reg[9][1] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [1]),
        .Q(\y2_reg[9]_45 [1]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y2_reg[9][20] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][20]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [20]),
        .S(\x1[9][20]_i_1_n_0 ));
  FDSE \y2_reg[9][21] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][21]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [21]),
        .S(\x1[9][21]_i_1_n_0 ));
  FDSE \y2_reg[9][22] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][22]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [22]),
        .S(\x1[9][22]_i_1_n_0 ));
  FDSE \y2_reg[9][23] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][23]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [23]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDSE \y2_reg[9][24] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][24]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [24]),
        .S(\x1[9][24]_i_1_n_0 ));
  FDRE \y2_reg[9][2] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [2]),
        .Q(\y2_reg[9]_45 [2]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y2_reg[9][3] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [3]),
        .Q(\y2_reg[9]_45 [3]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y2_reg[9][4] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [4]),
        .Q(\y2_reg[9]_45 [4]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y2_reg[9][5] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [5]),
        .Q(\y2_reg[9]_45 [5]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y2_reg[9][6] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [6]),
        .Q(\y2_reg[9]_45 [6]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDRE \y2_reg[9][7] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y1[0]__16 [7]),
        .Q(\y2_reg[9]_45 [7]),
        .R(\x1[9][7]_i_1_n_0 ));
  FDSE \y2_reg[9][8] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][8]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [8]),
        .S(\x1[9][8]_i_1_n_0 ));
  FDSE \y2_reg[9][9] 
       (.C(clk),
        .CE(\x1[9][7]_i_2_n_0 ),
        .D(\y2[0][9]_i_1_n_0 ),
        .Q(\y2_reg[9]_45 [9]),
        .S(\x1[9][9]_i_1_n_0 ));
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
