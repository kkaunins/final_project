set ModuleHierarchy {[{
"Name" : "snn_accel", "RefName" : "snn_accel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_snn_accel_Pipeline_UNPACK_fu_1693", "RefName" : "snn_accel_Pipeline_UNPACK","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "UNPACK","RefName" : "UNPACK","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_snn_accel_Pipeline_VITIS_LOOP_155_13_fu_1711", "RefName" : "snn_accel_Pipeline_VITIS_LOOP_155_13","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_155_13","RefName" : "VITIS_LOOP_155_13","ID" : "4","Type" : "pipeline"},]},],
"SubLoops" : [
	{"Name" : "STEP","RefName" : "STEP","ID" : "5","Type" : "no",
	"SubInsts" : [
	{"Name" : "grp_snn_accel_Pipeline_IN_fu_1723", "RefName" : "snn_accel_Pipeline_IN","ID" : "6","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "IN","RefName" : "IN","ID" : "7","Type" : "pipeline"},]},
	{"Name" : "grp_snn_accel_Pipeline_REC_fu_1987", "RefName" : "snn_accel_Pipeline_REC","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "REC","RefName" : "REC","ID" : "9","Type" : "pipeline"},]},
	{"Name" : "grp_snn_accel_Pipeline_LIST_fu_2250", "RefName" : "snn_accel_Pipeline_LIST","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "LIST","RefName" : "LIST","ID" : "11","Type" : "pipeline"},]},
	{"Name" : "grp_snn_accel_Pipeline_OUT_fu_2320", "RefName" : "snn_accel_Pipeline_OUT","ID" : "12","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "OUT","RefName" : "OUT","ID" : "13","Type" : "pipeline"},]},]},]
}]}