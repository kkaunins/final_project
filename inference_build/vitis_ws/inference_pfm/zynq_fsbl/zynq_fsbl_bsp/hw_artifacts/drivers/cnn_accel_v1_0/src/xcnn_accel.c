// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xcnn_accel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XCnn_accel_CfgInitialize(XCnn_accel *InstancePtr, XCnn_accel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XCnn_accel_Start(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL) & 0x80;
    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XCnn_accel_IsDone(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XCnn_accel_IsIdle(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XCnn_accel_IsReady(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XCnn_accel_EnableAutoRestart(XCnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL, 0x80);
}

void XCnn_accel_DisableAutoRestart(XCnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_AP_CTRL, 0);
}

void XCnn_accel_Set_wsel(XCnn_accel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_WSEL_DATA, Data);
}

u32 XCnn_accel_Get_wsel(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_WSEL_DATA);
    return Data;
}

u32 XCnn_accel_Get_cls(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_CLS_DATA);
    return Data;
}

u32 XCnn_accel_Get_cls_vld(XCnn_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_CLS_CTRL);
    return Data & 0x1;
}

u32 XCnn_accel_Get_logits_BaseAddress(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE);
}

u32 XCnn_accel_Get_logits_HighAddress(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH);
}

u32 XCnn_accel_Get_logits_TotalBytes(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH - XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + 1);
}

u32 XCnn_accel_Get_logits_BitWidth(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCNN_ACCEL_CTRL_WIDTH_LOGITS;
}

u32 XCnn_accel_Get_logits_Depth(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCNN_ACCEL_CTRL_DEPTH_LOGITS;
}

u32 XCnn_accel_Write_logits_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH - XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCnn_accel_Read_logits_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH - XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCnn_accel_Write_logits_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH - XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCnn_accel_Read_logits_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH - XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE + offset + i);
    }
    return length;
}

u32 XCnn_accel_Get_x_BaseAddress(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_BASE);
}

u32 XCnn_accel_Get_x_HighAddress(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_HIGH);
}

u32 XCnn_accel_Get_x_TotalBytes(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCNN_ACCEL_CTRL_ADDR_X_HIGH - XCNN_ACCEL_CTRL_ADDR_X_BASE + 1);
}

u32 XCnn_accel_Get_x_BitWidth(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCNN_ACCEL_CTRL_WIDTH_X;
}

u32 XCnn_accel_Get_x_Depth(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCNN_ACCEL_CTRL_DEPTH_X;
}

u32 XCnn_accel_Write_x_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCNN_ACCEL_CTRL_ADDR_X_HIGH - XCNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCnn_accel_Read_x_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCNN_ACCEL_CTRL_ADDR_X_HIGH - XCNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCnn_accel_Write_x_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCNN_ACCEL_CTRL_ADDR_X_HIGH - XCNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCnn_accel_Read_x_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCNN_ACCEL_CTRL_ADDR_X_HIGH - XCNN_ACCEL_CTRL_ADDR_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCNN_ACCEL_CTRL_ADDR_X_BASE + offset + i);
    }
    return length;
}

void XCnn_accel_InterruptGlobalEnable(XCnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_GIE, 1);
}

void XCnn_accel_InterruptGlobalDisable(XCnn_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_GIE, 0);
}

void XCnn_accel_InterruptEnable(XCnn_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_IER);
    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_IER, Register | Mask);
}

void XCnn_accel_InterruptDisable(XCnn_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_IER);
    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_IER, Register & (~Mask));
}

void XCnn_accel_InterruptClear(XCnn_accel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCnn_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_ISR, Mask);
}

u32 XCnn_accel_InterruptGetEnabled(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_IER);
}

u32 XCnn_accel_InterruptGetStatus(XCnn_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCnn_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XCNN_ACCEL_CTRL_ADDR_ISR);
}

