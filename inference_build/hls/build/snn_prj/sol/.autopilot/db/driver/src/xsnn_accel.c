// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xsnn_accel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XSnn_accel_CfgInitialize(XSnn_accel *InstancePtr, XSnn_accel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XSnn_accel_Start(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL) & 0x80;
    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XSnn_accel_IsDone(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XSnn_accel_IsIdle(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XSnn_accel_IsReady(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XSnn_accel_EnableAutoRestart(XSnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL, 0x80);
}

void XSnn_accel_DisableAutoRestart(XSnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_AP_CTRL, 0);
}

void XSnn_accel_Set_wsel(XSnn_accel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_WSEL_DATA, Data);
}

u32 XSnn_accel_Get_wsel(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_WSEL_DATA);
    return Data;
}

u32 XSnn_accel_Get_cls(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_CLS_DATA);
    return Data;
}

u32 XSnn_accel_Get_cls_vld(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_CLS_CTRL);
    return Data & 0x1;
}

u32 XSnn_accel_Get_n_in(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_N_IN_DATA);
    return Data;
}

u32 XSnn_accel_Get_n_in_vld(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_N_IN_CTRL);
    return Data & 0x1;
}

u32 XSnn_accel_Get_n_hid(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_N_HID_DATA);
    return Data;
}

u32 XSnn_accel_Get_n_hid_vld(XSnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_N_HID_CTRL);
    return Data & 0x1;
}

u32 XSnn_accel_Get_scores_BaseAddress(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_BASE);
}

u32 XSnn_accel_Get_scores_HighAddress(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH);
}

u32 XSnn_accel_Get_scores_TotalBytes(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH - XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + 1);
}

u32 XSnn_accel_Get_scores_BitWidth(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSNN_ACCEL_CTRL_WIDTH_SCORES;
}

u32 XSnn_accel_Get_scores_Depth(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSNN_ACCEL_CTRL_DEPTH_SCORES;
}

u32 XSnn_accel_Write_scores_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH - XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XSnn_accel_Read_scores_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH - XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + (offset + i)*4);
    }
    return length;
}

u32 XSnn_accel_Write_scores_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH - XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XSnn_accel_Read_scores_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XSNN_ACCEL_CTRL_ADDR_SCORES_HIGH - XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_SCORES_BASE + offset + i);
    }
    return length;
}

u32 XSnn_accel_Get_x_BaseAddress(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_BASE);
}

u32 XSnn_accel_Get_x_HighAddress(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_HIGH);
}

u32 XSnn_accel_Get_x_TotalBytes(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XSNN_ACCEL_CTRL_ADDR_X_HIGH - XSNN_ACCEL_CTRL_ADDR_X_BASE + 1);
}

u32 XSnn_accel_Get_x_BitWidth(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSNN_ACCEL_CTRL_WIDTH_X;
}

u32 XSnn_accel_Get_x_Depth(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSNN_ACCEL_CTRL_DEPTH_X;
}

u32 XSnn_accel_Write_x_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XSNN_ACCEL_CTRL_ADDR_X_HIGH - XSNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XSnn_accel_Read_x_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XSNN_ACCEL_CTRL_ADDR_X_HIGH - XSNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_BASE + (offset + i)*4);
    }
    return length;
}

u32 XSnn_accel_Write_x_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XSNN_ACCEL_CTRL_ADDR_X_HIGH - XSNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XSnn_accel_Read_x_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XSNN_ACCEL_CTRL_ADDR_X_HIGH - XSNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XSNN_ACCEL_CTRL_ADDR_X_BASE + offset + i);
    }
    return length;
}

void XSnn_accel_InterruptGlobalEnable(XSnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_GIE, 1);
}

void XSnn_accel_InterruptGlobalDisable(XSnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_GIE, 0);
}

void XSnn_accel_InterruptEnable(XSnn_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_IER);
    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_IER, Register | Mask);
}

void XSnn_accel_InterruptDisable(XSnn_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_IER);
    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_IER, Register & (~Mask));
}

void XSnn_accel_InterruptClear(XSnn_accel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_ISR, Mask);
}

u32 XSnn_accel_InterruptGetEnabled(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_IER);
}

u32 XSnn_accel_InterruptGetStatus(XSnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XSNN_ACCEL_CTRL_ADDR_ISR);
}

