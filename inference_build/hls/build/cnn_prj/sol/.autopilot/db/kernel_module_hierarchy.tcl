set ModuleHierarchy {[{
"Name" : "cnn_accel", "RefName" : "cnn_accel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_cnn_accel_Pipeline_UNPACK_fu_551", "RefName" : "cnn_accel_Pipeline_UNPACK","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "UNPACK","RefName" : "UNPACK","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_conv_6_16_5_2_2_256_128_s_fu_569", "RefName" : "conv_6_16_5_2_2_256_128_s","ID" : "3","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK_fu_210", "RefName" : "conv_6_16_5_2_2_256_128_Pipeline_T_CI_KK","ID" : "4","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "T_CI_KK","RefName" : "T_CI_KK","ID" : "5","Type" : "pipeline"},]},]},
	{"Name" : "grp_conv_16_32_5_2_2_128_64_s_fu_650", "RefName" : "conv_16_32_5_2_2_128_64_s","ID" : "6","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "T_CI_KK","RefName" : "T_CI_KK","ID" : "7","Type" : "pipeline"},]},
	{"Name" : "grp_conv_32_32_3_2_1_64_32_s_fu_815", "RefName" : "conv_32_32_3_2_1_64_32_s","ID" : "8","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "T_CI_KK","RefName" : "T_CI_KK","ID" : "9","Type" : "pipeline"},]},
	{"Name" : "grp_cnn_accel_Pipeline_GAP_fu_1010", "RefName" : "cnn_accel_Pipeline_GAP","ID" : "10","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "GAP","RefName" : "GAP","ID" : "11","Type" : "pipeline"},]},
	{"Name" : "grp_cnn_accel_Pipeline_FC_VITIS_LOOP_114_4_fu_1110", "RefName" : "cnn_accel_Pipeline_FC_VITIS_LOOP_114_4","ID" : "12","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "FC_VITIS_LOOP_114_4","RefName" : "FC_VITIS_LOOP_114_4","ID" : "13","Type" : "pipeline"},]},]
}]}