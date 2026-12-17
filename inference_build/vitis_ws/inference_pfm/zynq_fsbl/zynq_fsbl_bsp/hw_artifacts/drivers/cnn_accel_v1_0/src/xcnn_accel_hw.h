// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// ctrl
// 0x000 : Control signals
//         bit 0  - ap_start (Read/Write/COH)
//         bit 1  - ap_done (Read/COR)
//         bit 2  - ap_idle (Read)
//         bit 3  - ap_ready (Read/COR)
//         bit 7  - auto_restart (Read/Write)
//         bit 9  - interrupt (Read)
//         others - reserved
// 0x004 : Global Interrupt Enable Register
//         bit 0  - Global Interrupt Enable (Read/Write)
//         others - reserved
// 0x008 : IP Interrupt Enable Register (Read/Write)
//         bit 0 - enable ap_done interrupt (Read/Write)
//         bit 1 - enable ap_ready interrupt (Read/Write)
//         others - reserved
// 0x00c : IP Interrupt Status Register (Read/TOW)
//         bit 0 - ap_done (Read/TOW)
//         bit 1 - ap_ready (Read/TOW)
//         others - reserved
// 0x010 : Data signal of wsel
//         bit 31~0 - wsel[31:0] (Read/Write)
// 0x014 : reserved
// 0x040 : Data signal of cls
//         bit 31~0 - cls[31:0] (Read)
// 0x044 : Control signal of cls
//         bit 0  - cls_ap_vld (Read/COR)
//         others - reserved
// 0x020 ~
// 0x03f : Memory 'logits' (5 * 32b)
//         Word n : bit [31:0] - logits[n]
// 0x800 ~
// 0xfff : Memory 'x' (384 * 32b)
//         Word n : bit [31:0] - x[n]
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XCNN_ACCEL_CTRL_ADDR_AP_CTRL     0x000
#define XCNN_ACCEL_CTRL_ADDR_GIE         0x004
#define XCNN_ACCEL_CTRL_ADDR_IER         0x008
#define XCNN_ACCEL_CTRL_ADDR_ISR         0x00c
#define XCNN_ACCEL_CTRL_ADDR_WSEL_DATA   0x010
#define XCNN_ACCEL_CTRL_BITS_WSEL_DATA   32
#define XCNN_ACCEL_CTRL_ADDR_CLS_DATA    0x040
#define XCNN_ACCEL_CTRL_BITS_CLS_DATA    32
#define XCNN_ACCEL_CTRL_ADDR_CLS_CTRL    0x044
#define XCNN_ACCEL_CTRL_ADDR_LOGITS_BASE 0x020
#define XCNN_ACCEL_CTRL_ADDR_LOGITS_HIGH 0x03f
#define XCNN_ACCEL_CTRL_WIDTH_LOGITS     32
#define XCNN_ACCEL_CTRL_DEPTH_LOGITS     5
#define XCNN_ACCEL_CTRL_ADDR_X_BASE      0x800
#define XCNN_ACCEL_CTRL_ADDR_X_HIGH      0xfff
#define XCNN_ACCEL_CTRL_WIDTH_X          32
#define XCNN_ACCEL_CTRL_DEPTH_X          384

