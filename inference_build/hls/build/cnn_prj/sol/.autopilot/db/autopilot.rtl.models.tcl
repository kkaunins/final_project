set SynModuleInfo {
  {SRCNAME cnn_accel_Pipeline_UNPACK MODELNAME cnn_accel_Pipeline_UNPACK RTLNAME cnn_accel_cnn_accel_Pipeline_UNPACK
    SUBMODULES {
      {MODELNAME cnn_accel_flow_control_loop_pipe_sequential_init RTLNAME cnn_accel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME cnn_accel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME {conv<6, 16, 5, 2, 2, 256, 128>_Pipeline_T_CI_KK} MODELNAME conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK
    SUBMODULES {
      {MODELNAME cnn_accel_sparsemux_13_3_8_1_1 RTLNAME cnn_accel_sparsemux_13_3_8_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME cnn_accel_mac_muladd_8s_8s_32s_32_4_1 RTLNAME cnn_accel_mac_muladd_8s_8s_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_0_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_1_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_2_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_3_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_3_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_4_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_4_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_5_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_5_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_6_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_6_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_7_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_7_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_8_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_8_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_9_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_9_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_10_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_10_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_11_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_11_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_12_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_12_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_13_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_13_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_14_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_14_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_15_ROM_AUTO_1R RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_p_ZL3CW0_15_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {conv<6, 16, 5, 2, 2, 256, 128>} MODELNAME conv_6_16_5_2_2_256_128_s RTLNAME cnn_accel_conv_6_16_5_2_2_256_128_s
    SUBMODULES {
      {MODELNAME cnn_accel_sparsemux_7_2_9_1_1 RTLNAME cnn_accel_sparsemux_7_2_9_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_10_1_1 RTLNAME cnn_accel_sparsemux_7_2_10_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_12_1_1 RTLNAME cnn_accel_sparsemux_7_2_12_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_11_1_1 RTLNAME cnn_accel_sparsemux_7_2_11_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME {conv<16, 32, 5, 2, 2, 128, 64>} MODELNAME conv_16_32_5_2_2_128_64_s RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s
    SUBMODULES {
      {MODELNAME cnn_accel_sparsemux_7_2_6_1_1 RTLNAME cnn_accel_sparsemux_7_2_6_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_7_1_1 RTLNAME cnn_accel_sparsemux_7_2_7_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_8_1_1 RTLNAME cnn_accel_sparsemux_7_2_8_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_3_1_1 RTLNAME cnn_accel_sparsemux_7_2_3_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_9_1_1_x RTLNAME cnn_accel_sparsemux_7_2_9_1_1_x BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_5_1_1 RTLNAME cnn_accel_sparsemux_7_2_5_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_33_4_7_1_1 RTLNAME cnn_accel_sparsemux_33_4_7_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME cnn_accel_mac_muladd_7s_7ns_32s_32_4_1 RTLNAME cnn_accel_mac_muladd_7s_7ns_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME cnn_accel_mac_muladd_7ns_6s_32s_32_4_1 RTLNAME cnn_accel_mac_muladd_7ns_6s_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME cnn_accel_mac_muladd_8s_7ns_32s_32_4_1 RTLNAME cnn_accel_mac_muladd_8s_7ns_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_0_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_1_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_2_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_3_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_3_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_4_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_4_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_5_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_5_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_6_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_6_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_7_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_7_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_8_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_8_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_9_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_9_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_10_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_10_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_11_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_11_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_12_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_12_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_13_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_13_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_14_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_14_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_15_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_15_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_16_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_16_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_17_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_17_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_18_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_18_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_19_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_19_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_20_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_20_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_21_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_21_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_22_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_22_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_23_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_23_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_24_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_24_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_25_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_25_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_26_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_26_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_27_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_27_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_28_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_28_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_29_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_29_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_30_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_30_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_31_ROM_AUTO_1R RTLNAME cnn_accel_conv_16_32_5_2_2_128_64_s_p_ZL3CW1_31_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {conv<32, 32, 3, 2, 1, 64, 32>} MODELNAME conv_32_32_3_2_1_64_32_s RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s
    SUBMODULES {
      {MODELNAME cnn_accel_sparsemux_7_2_5_1_1_x RTLNAME cnn_accel_sparsemux_7_2_5_1_1_x BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_7_2_6_1_1_x RTLNAME cnn_accel_sparsemux_7_2_6_1_1_x BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cnn_accel_sparsemux_65_5_7_1_1 RTLNAME cnn_accel_sparsemux_65_5_7_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_0_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_1_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_2_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_3_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_3_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_4_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_4_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_5_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_5_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_6_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_6_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_7_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_7_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_8_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_8_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_10_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_10_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_11_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_11_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_12_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_12_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_13_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_13_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_14_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_14_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_15_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_15_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_16_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_16_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_17_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_17_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_18_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_18_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_19_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_19_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_20_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_20_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_21_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_21_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_22_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_22_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_23_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_23_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_24_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_24_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_25_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_25_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_26_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_26_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_27_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_27_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_28_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_28_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_29_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_29_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_30_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_30_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_31_ROM_AUTO_1R RTLNAME cnn_accel_conv_32_32_3_2_1_64_32_s_p_ZL3CW2_31_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME cnn_accel_Pipeline_GAP MODELNAME cnn_accel_Pipeline_GAP RTLNAME cnn_accel_cnn_accel_Pipeline_GAP}
  {SRCNAME cnn_accel_Pipeline_FC_VITIS_LOOP_114_4 MODELNAME cnn_accel_Pipeline_FC_VITIS_LOOP_114_4 RTLNAME cnn_accel_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4
    SUBMODULES {
      {MODELNAME cnn_accel_sparsemux_65_5_13_1_1 RTLNAME cnn_accel_sparsemux_65_5_13_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME cnn_accel_mac_muladd_8ns_8s_32s_32_4_1 RTLNAME cnn_accel_mac_muladd_8ns_8s_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME cnn_accel_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4_CFB_ROM_AUTO_1R RTLNAME cnn_accel_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4_CFB_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4_CFW_ROM_AUTO_1R RTLNAME cnn_accel_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4_CFW_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME cnn_accel MODELNAME cnn_accel RTLNAME cnn_accel IS_TOP 1
    SUBMODULES {
      {MODELNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_RAM_AUTO_1R1W RTLNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a0_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_RAM_AUTO_1R1W RTLNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a1_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_RAM_AUTO_1R1W RTLNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a2_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_RAM_AUTO_1R1W RTLNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_32_RAM_AUTO_1R1W RTLNAME cnn_accel_cnn_accel_unsigned_int_const_unsigned_int_int_int_a3_32_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cnn_accel_ctrl_s_axi RTLNAME cnn_accel_ctrl_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
