// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XCNN_ACCEL_H
#define XCNN_ACCEL_H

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
#include "xcnn_accel_hw.h"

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
} XCnn_accel_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XCnn_accel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XCnn_accel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XCnn_accel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XCnn_accel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XCnn_accel_ReadReg(BaseAddress, RegOffset) \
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
int XCnn_accel_Initialize(XCnn_accel *InstancePtr, UINTPTR BaseAddress);
XCnn_accel_Config* XCnn_accel_LookupConfig(UINTPTR BaseAddress);
#else
int XCnn_accel_Initialize(XCnn_accel *InstancePtr, u16 DeviceId);
XCnn_accel_Config* XCnn_accel_LookupConfig(u16 DeviceId);
#endif
int XCnn_accel_CfgInitialize(XCnn_accel *InstancePtr, XCnn_accel_Config *ConfigPtr);
#else
int XCnn_accel_Initialize(XCnn_accel *InstancePtr, const char* InstanceName);
int XCnn_accel_Release(XCnn_accel *InstancePtr);
#endif

void XCnn_accel_Start(XCnn_accel *InstancePtr);
u32 XCnn_accel_IsDone(XCnn_accel *InstancePtr);
u32 XCnn_accel_IsIdle(XCnn_accel *InstancePtr);
u32 XCnn_accel_IsReady(XCnn_accel *InstancePtr);
void XCnn_accel_EnableAutoRestart(XCnn_accel *InstancePtr);
void XCnn_accel_DisableAutoRestart(XCnn_accel *InstancePtr);

void XCnn_accel_Set_wsel(XCnn_accel *InstancePtr, u32 Data);
u32 XCnn_accel_Get_wsel(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_cls(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_cls_vld(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_logits_BaseAddress(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_logits_HighAddress(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_logits_TotalBytes(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_logits_BitWidth(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_logits_Depth(XCnn_accel *InstancePtr);
u32 XCnn_accel_Write_logits_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XCnn_accel_Read_logits_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XCnn_accel_Write_logits_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length);
u32 XCnn_accel_Read_logits_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length);
u32 XCnn_accel_Get_x_BaseAddress(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_x_HighAddress(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_x_TotalBytes(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_x_BitWidth(XCnn_accel *InstancePtr);
u32 XCnn_accel_Get_x_Depth(XCnn_accel *InstancePtr);
u32 XCnn_accel_Write_x_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XCnn_accel_Read_x_Words(XCnn_accel *InstancePtr, int offset, word_type *data, int length);
u32 XCnn_accel_Write_x_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length);
u32 XCnn_accel_Read_x_Bytes(XCnn_accel *InstancePtr, int offset, char *data, int length);

void XCnn_accel_InterruptGlobalEnable(XCnn_accel *InstancePtr);
void XCnn_accel_InterruptGlobalDisable(XCnn_accel *InstancePtr);
void XCnn_accel_InterruptEnable(XCnn_accel *InstancePtr, u32 Mask);
void XCnn_accel_InterruptDisable(XCnn_accel *InstancePtr, u32 Mask);
void XCnn_accel_InterruptClear(XCnn_accel *InstancePtr, u32 Mask);
u32 XCnn_accel_InterruptGetEnabled(XCnn_accel *InstancePtr);
u32 XCnn_accel_InterruptGetStatus(XCnn_accel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
