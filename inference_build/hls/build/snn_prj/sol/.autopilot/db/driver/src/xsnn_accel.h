// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XSNN_ACCEL_H
#define XSNN_ACCEL_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xsnn_accel_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Ctrl_BaseAddress;
} XSnn_accel_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XSnn_accel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XSnn_accel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XSnn_accel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XSnn_accel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XSnn_accel_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XSnn_accel_Initialize(XSnn_accel *InstancePtr, UINTPTR BaseAddress);
XSnn_accel_Config* XSnn_accel_LookupConfig(UINTPTR BaseAddress);
#else
int XSnn_accel_Initialize(XSnn_accel *InstancePtr, u16 DeviceId);
XSnn_accel_Config* XSnn_accel_LookupConfig(u16 DeviceId);
#endif
int XSnn_accel_CfgInitialize(XSnn_accel *InstancePtr, XSnn_accel_Config *ConfigPtr);
#else
int XSnn_accel_Initialize(XSnn_accel *InstancePtr, const char* InstanceName);
int XSnn_accel_Release(XSnn_accel *InstancePtr);
#endif

void XSnn_accel_Start(XSnn_accel *InstancePtr);
u32 XSnn_accel_IsDone(XSnn_accel *InstancePtr);
u32 XSnn_accel_IsIdle(XSnn_accel *InstancePtr);
u32 XSnn_accel_IsReady(XSnn_accel *InstancePtr);
void XSnn_accel_EnableAutoRestart(XSnn_accel *InstancePtr);
void XSnn_accel_DisableAutoRestart(XSnn_accel *InstancePtr);

void XSnn_accel_Set_wsel(XSnn_accel *InstancePtr, u32 Data);
u32 XSnn_accel_Get_wsel(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_cls(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_cls_vld(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_n_in(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_n_in_vld(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_n_hid(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_n_hid_vld(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_scores_BaseAddress(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_scores_HighAddress(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_scores_TotalBytes(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_scores_BitWidth(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_scores_Depth(XSnn_accel *InstancePtr);
u32 XSnn_accel_Write_scores_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XSnn_accel_Read_scores_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XSnn_accel_Write_scores_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length);
u32 XSnn_accel_Read_scores_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length);
u32 XSnn_accel_Get_x_BaseAddress(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_x_HighAddress(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_x_TotalBytes(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_x_BitWidth(XSnn_accel *InstancePtr);
u32 XSnn_accel_Get_x_Depth(XSnn_accel *InstancePtr);
u32 XSnn_accel_Write_x_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XSnn_accel_Read_x_Words(XSnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XSnn_accel_Write_x_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length);
u32 XSnn_accel_Read_x_Bytes(XSnn_accel *InstancePtr, int offset, char *data, int length);

void XSnn_accel_InterruptGlobalEnable(XSnn_accel *InstancePtr);
void XSnn_accel_InterruptGlobalDisable(XSnn_accel *InstancePtr);
void XSnn_accel_InterruptEnable(XSnn_accel *InstancePtr, u32 Mask);
void XSnn_accel_InterruptDisable(XSnn_accel *InstancePtr, u32 Mask);
void XSnn_accel_InterruptClear(XSnn_accel *InstancePtr, u32 Mask);
u32 XSnn_accel_InterruptGetEnabled(XSnn_accel *InstancePtr);
u32 XSnn_accel_InterruptGetStatus(XSnn_accel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
