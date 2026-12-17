// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xsnn_accel.h"

extern XSnn_accel_Config XSnn_accel_ConfigTable[];

#ifdef SDT
XSnn_accel_Config *XSnn_accel_LookupConfig(UINTPTR BaseAddress) {
	XSnn_accel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XSnn_accel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XSnn_accel_ConfigTable[Index].Ctrl_BaseAddress == BaseAddress) {
			ConfigPtr = &XSnn_accel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XSnn_accel_Initialize(XSnn_accel *InstancePtr, UINTPTR BaseAddress) {
	XSnn_accel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XSnn_accel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XSnn_accel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XSnn_accel_Config *XSnn_accel_LookupConfig(u16 DeviceId) {
	XSnn_accel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XSNN_ACCEL_NUM_INSTANCES; Index++) {
		if (XSnn_accel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XSnn_accel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XSnn_accel_Initialize(XSnn_accel *InstancePtr, u16 DeviceId) {
	XSnn_accel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XSnn_accel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XSnn_accel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

