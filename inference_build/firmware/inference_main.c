/* Inference build, PS side (Vitis 2026.1, Zynq standalone).
 * Create the app from the Hello World template on platform inference.xsa, replace helloworld.c with
 * this file and copy model_params.h, cnn_weights_fw.h, snn_weights_fw.h next to it.
 *
 * LIVE (default): the PL sample_mux delivers one stream (raw / IIR / FIR). The PS keeps the last 256
 *   samples, and every HOP samples it subtracts the window mean, scales to int8, and runs
 *     - the CNN accelerator and the SNN accelerator in the PL (weight set = the selected stream),
 *     - the same two networks in software on the ARM core (bit-exact, for timing and as a check).
 *   It sends a sample packet for every IMU sample and a result packet for every window.
 * REPLAY: the PC sends a filtered window (256 x 6 int16) and gets a result packet back. Used by
 *   python/replay_test.py to check the board against the Python integer reference.
 *
 * Commands (PC -> board):
 *   '0' raw, '1' IIR, '2' FIR        select the PL stream and the weight set
 *   'q' / 'v'                        quiet (no live packets) / verbose (default)
 *   'I'                              info packet (10 B): A5 5A | 0x13 | COUNTS_PER_SECOND(4) | set | verbose | sum
 *   'R' set id_lo id_hi <3072 bytes: int16 LE [256][6]> sum     replay one window
 *        sum = (sum of the 3072 data bytes) mod 256
 *
 * Packets (board -> PC), little endian, sum = bytes [2 .. n-2] mod 256:
 *   sample (22 B): A5 5A | stream 0/1/2 | seq(2) | ts(4) | gx gy gz ax ay az (int16) | sum
 *   result (82 B): A5 5A | 0x10 live / 0x11 replay | id(2) | set | cnn_cls | snn_cls | flags |
 *                  t_load_cnn(4) t_cnn(4) t_load_snn(4) t_snn(4) t_cnn_sw(4) t_snn_sw(4) |
 *                  cnn_logits 5 x int32 | snn_scores 5 x int32 | n_in(2) n_hid(2) | t_prep(4) | sum
 *     flags bit0: CNN software == hardware, bit1: SNN software == hardware
 *     times in global-timer ticks (COUNTS_PER_SECOND, printed at start-up)
 *   error  (6 B):  A5 5A | 0x12 | id(2) | sum        replay frame timed out or bad checksum
 */
#pragma GCC optimize("O2")          /* same speed in Debug and Release builds (fair CPU timing) */
#include <stdint.h>
#include <string.h>
#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"
/* Time stamps: the Cortex-A9 global timer (64 bit, CPU clock / 2), read directly. The 2026 BSP's
 * XTime_GetTime() needs xiltimer to be initialised first and returned 0 here. */
#if __has_include("xtimer_config.h")
#include "xtimer_config.h"           /* COUNTS_PER_SECOND */
#endif
#ifndef COUNTS_PER_SECOND
#define COUNTS_PER_SECOND (XPAR_CPU_CORTEXA9_CORE_CLOCK_FREQ_HZ / 2)
#endif
#define GTIMER_BASE 0xF8F00200u
typedef uint64_t XTime;
static void XTime_GetTime(XTime *t)
{
    uint32_t hi, lo, hi2;
    do {
        hi = Xil_In32(GTIMER_BASE + 4);
        lo = Xil_In32(GTIMER_BASE + 0);
        hi2 = Xil_In32(GTIMER_BASE + 4);
    } while (hi != hi2);
    *t = ((uint64_t)hi << 32) | lo;
}
static void gtimer_start(void) { Xil_Out32(GTIMER_BASE + 8, Xil_In32(GTIMER_BASE + 8) | 1u); }

#include "model_params.h"
#include "cnn_weights_fw.h"
#include "snn_weights_fw.h"

/* ---------------------------------------------------------------- addresses */
#if !defined(XPAR_AXI_GPIO_0_BASEADDR) || !defined(XPAR_AXI_GPIO_1_BASEADDR) || !defined(XPAR_AXI_GPIO_2_BASEADDR)
#error "Platform must come from inference_build/inference.xsa (axi_gpio_0, _1, _2)."
#endif
#if defined(XPAR_CNN_ACCEL_0_BASEADDR)
#define CNN_BASE XPAR_CNN_ACCEL_0_BASEADDR
#elif defined(XPAR_XCNN_ACCEL_0_S_AXI_CTRL_BASEADDR)
#define CNN_BASE XPAR_XCNN_ACCEL_0_S_AXI_CTRL_BASEADDR
#else
#error "cnn_accel_0 base address not found in xparameters.h: set CNN_BASE (see Vivado address editor)"
#endif
#if defined(XPAR_SNN_ACCEL_0_BASEADDR)
#define SNN_BASE XPAR_SNN_ACCEL_0_BASEADDR
#elif defined(XPAR_XSNN_ACCEL_0_S_AXI_CTRL_BASEADDR)
#define SNN_BASE XPAR_XSNN_ACCEL_0_S_AXI_CTRL_BASEADDR
#else
#error "snn_accel_0 base address not found in xparameters.h: set SNN_BASE (see Vivado address editor)"
#endif

#define REG_W0   (XPAR_AXI_GPIO_0_BASEADDR + 0x0)   /* gy:gx */
#define REG_W1   (XPAR_AXI_GPIO_0_BASEADDR + 0x8)   /* ax:gz */
#define REG_W2   (XPAR_AXI_GPIO_1_BASEADDR + 0x0)   /* az:ay */
#define REG_TS   (XPAR_AXI_GPIO_1_BASEADDR + 0x8)
#define REG_INFO (XPAR_AXI_GPIO_2_BASEADDR + 0x0)   /* [31:16] seq [3:2] tag [1] who_ok [0] toggle */
#define REG_SEL  (XPAR_AXI_GPIO_2_BASEADDR + 0x8)

/* HLS AXI4-Lite register map (from the generated drivers: xcnn_accel_hw.h, xsnn_accel_hw.h) */
#define AP_CTRL   0x000      /* bit0 start, bit1 done (clear on read), bit2 idle */
#define A_WSEL    0x010
#define A_OUT     0x020      /* logits / scores [5] */
#define A_CLS     0x040
#define A_NIN     0x050      /* SNN only */
#define A_NHID    0x060      /* SNN only */
#define A_X       0x800      /* input window, 384 words */

#if defined(STDIN_BASEADDRESS)
#define UART_BASE STDIN_BASEADDRESS
#elif defined(XPAR_XUARTPS_0_BASEADDR)
#define UART_BASE XPAR_XUARTPS_0_BASEADDR
#else
#error "PS UART base address not found"
#endif
#define UART_SR   0x2C
#define UART_FIFO 0x30
#define UART_RXEMPTY 0x2

#define HOP          26u          /* samples between two classifications (0.25 s) */
#define SEL_REFRESH  4096u
#define NWORDS       (WIN * NCH / 4)

extern void outbyte(char c);

/* ---------------------------------------------------------------- UART */
static int rx_byte(void)
{
    if (Xil_In32(UART_BASE + UART_SR) & UART_RXEMPTY) return -1;
    return (int)(Xil_In32(UART_BASE + UART_FIFO) & 0xFF);
}

static int rx_byte_timeout(XTime ticks)
{
    XTime t0, t;
    XTime_GetTime(&t0);
    for (;;) {
        int c = rx_byte();
        if (c >= 0) return c;
        XTime_GetTime(&t);
        if (t - t0 > ticks) return -1;
    }
}

static void send(const uint8_t *p, int n)
{
    for (int i = 0; i < n; i++) outbyte((char)p[i]);
}

static void put16(uint8_t *p, uint32_t v) { p[0] = v & 0xFF; p[1] = (v >> 8) & 0xFF; }
static void put32(uint8_t *p, uint32_t v) { for (int i = 0; i < 4; i++) p[i] = (v >> (8 * i)) & 0xFF; }

static void finish_and_send(uint8_t *p, int n)
{
    uint8_t s = 0;
    for (int i = 2; i < n - 1; i++) s += p[i];
    p[n - 1] = s;
    send(p, n);
}

/* ---------------------------------------------------------------- normalisation (= python/data.py) */
static void normalise(const int16_t w[WIN][NCH], int set, int8_t q[WIN][NCH])
{
    for (int c = 0; c < NCH; c++) {
        int32_t sum = 0;
        for (int t = 0; t < WIN; t++) sum += w[t][c];
        const int32_t mean = (sum + WIN / 2) >> WIN_LOG2;
        const int32_t k = NORM_MULT[set][c];
        for (int t = 0; t < WIN; t++) {
            int32_t v = ((w[t][c] - mean) * k + 32768) >> 16;
            q[t][c] = (int8_t)(v < -128 ? -128 : (v > 127 ? 127 : v));
        }
    }
}

/* ---------------------------------------------------------------- software CNN (= cnn_int_ref) */
static int8_t c_a1[16][128], c_a2[32][64], c_a3[32][32];

#define CONV_SW(IN, OUT, CIN, COUT, K, S, P, TIN, TOUT, W, B, SH)                         \
    do {                                                                                   \
        const int sh = SH[set], rnd = 1 << (sh - 1);                                       \
        for (int co = 0; co < COUT; co++)                                                  \
            for (int t = 0; t < TOUT; t++) {                                               \
                int32_t acc = B[set][co];                                                  \
                for (int ci = 0; ci < CIN; ci++)                                           \
                    for (int j = 0; j < K; j++) {                                          \
                        const int idx = t * S + j - P;                                     \
                        if (idx >= 0 && idx < TIN) acc += (int32_t)IN(ci, idx) * W[set][co][ci][j]; \
                    }                                                                      \
                int32_t r = (acc + rnd) >> sh;                                             \
                OUT[co][t] = (int8_t)(r < 0 ? 0 : (r > 127 ? 127 : r));                    \
            }                                                                              \
    } while (0)

static int cnn_sw(const int8_t q[WIN][NCH], int set, int32_t logits[5])
{
#define IN0(ci, i) q[i][ci]
#define IN1(ci, i) c_a1[ci][i]
#define IN2(ci, i) c_a2[ci][i]
    CONV_SW(IN0, c_a1, 6, 16, 5, 2, 2, 256, 128, CW0, CB0, CS0);
    CONV_SW(IN1, c_a2, 16, 32, 5, 2, 2, 128, 64, CW1, CB1, CS1);
    CONV_SW(IN2, c_a3, 32, 32, 3, 2, 1, 64, 32, CW2, CB2, CS2);
    int32_t g[32];
    for (int c = 0; c < 32; c++) {
        int32_t s = 0;
        for (int t = 0; t < 32; t++) s += c_a3[c][t];
        g[c] = s >> 5;
    }
    int best = 0;
    for (int k = 0; k < 5; k++) {
        int32_t acc = CFB[set][k];
        for (int c = 0; c < 32; c++) acc += (int32_t)CFW[set][k][c] * g[c];
        logits[k] = acc;
        if (acc > logits[best]) best = k;
    }
    return best;
}

/* ---------------------------------------------------------------- software SNN (= snn_int_ref) */
static int snn_sw(const int8_t q[WIN][NCH], int set, int32_t score[5], int *n_in, int *n_hid)
{
    int32_t v[SNN_HIDDEN] = {0}, u[5] = {0}, ref[6];
    uint8_t s[SNN_HIDDEN] = {0}, sn[SNN_HIDDEN];
    const int32_t th = STH[set];
    int nin = 0, nh = 0;
    for (int k = 0; k < 5; k++) score[k] = 0;
    for (int c = 0; c < 6; c++) ref[c] = q[0][c];
    for (int t = 0; t < WIN; t += SNN_DEC) {
        uint8_t sin[12];
        for (int c = 0; c < 6; c++) {
            const int32_t d = q[t][c] - ref[c];
            sin[c] = d >= SNN_THETA;
            sin[c + 6] = d <= -SNN_THETA;
            ref[c] += SNN_THETA * sin[c] - SNN_THETA * sin[c + 6];
            nin += sin[c] + sin[c + 6];
        }
        for (int h = 0; h < SNN_HIDDEN; h++) {
            int32_t a = v[h] - (v[h] >> SNN_L1);
            for (int i = 0; i < 12; i++) if (sin[i]) a += SW1[set][h][i];
            for (int j = 0; j < SNN_HIDDEN; j++) if (s[j]) a += SWR[set][h][j];
            sn[h] = a >= th;
            v[h] = sn[h] ? a - th : a;
        }
        for (int k = 0; k < 5; k++) {
            int32_t a = u[k] - (u[k] >> SNN_L2) + SB2[set][k];
            for (int j = 0; j < SNN_HIDDEN; j++) if (sn[j]) a += SW2[set][k][j];
            u[k] = a;
            score[k] += a;
        }
        for (int h = 0; h < SNN_HIDDEN; h++) { s[h] = sn[h]; nh += sn[h]; }
    }
    int best = 0;
    for (int k = 1; k < 5; k++) if (score[k] > score[best]) best = k;
    *n_in = nin;
    *n_hid = nh;
    return best;
}

/* ---------------------------------------------------------------- accelerators */
static void accel_load(uint32_t base, const int8_t q[WIN][NCH], uint32_t set)
{
    const uint32_t *w = (const uint32_t *)(const void *)q;
    for (int i = 0; i < NWORDS; i++) Xil_Out32(base + A_X + 4 * i, w[i]);
    Xil_Out32(base + A_WSEL, set);
}

static void accel_run(uint32_t base)
{
    Xil_Out32(base + AP_CTRL, 1);
    while (!(Xil_In32(base + AP_CTRL) & 0x2)) { }
}

/* ---------------------------------------------------------------- one classification */
static int16_t win[WIN][NCH];
static int8_t q[WIN][NCH] __attribute__((aligned(4)));

static void classify(uint8_t type, uint16_t id, int set)
{
    uint8_t p[82];
    XTime t0, t1, t2, t3, t4, t5, t6, t7;
    int32_t lc[5], ls[5], swc[5], sws[5];
    int nin_sw, nh_sw;

    XTime_GetTime(&t0);
    normalise(win, set, q);
    XTime_GetTime(&t1);
    accel_load(CNN_BASE, q, (uint32_t)set);
    XTime_GetTime(&t2);
    accel_run(CNN_BASE);
    XTime_GetTime(&t3);
    accel_load(SNN_BASE, q, (uint32_t)set);
    XTime_GetTime(&t4);
    accel_run(SNN_BASE);
    XTime_GetTime(&t5);
    const int cls_c_sw = cnn_sw(q, set, swc);
    XTime_GetTime(&t6);
    const int cls_s_sw = snn_sw(q, set, sws, &nin_sw, &nh_sw);
    XTime_GetTime(&t7);

    for (int k = 0; k < 5; k++) {
        lc[k] = (int32_t)Xil_In32(CNN_BASE + A_OUT + 4 * k);
        ls[k] = (int32_t)Xil_In32(SNN_BASE + A_OUT + 4 * k);
    }
    const uint32_t cls_c = Xil_In32(CNN_BASE + A_CLS);
    const uint32_t cls_s = Xil_In32(SNN_BASE + A_CLS);
    const uint32_t nin = Xil_In32(SNN_BASE + A_NIN);
    const uint32_t nhid = Xil_In32(SNN_BASE + A_NHID);

    uint8_t flags = 0;
    if ((int)cls_c == cls_c_sw && !memcmp(lc, swc, sizeof lc)) flags |= 1;
    if ((int)cls_s == cls_s_sw && !memcmp(ls, sws, sizeof ls) && (int)nin == nin_sw && (int)nhid == nh_sw) flags |= 2;

    p[0] = 0xA5; p[1] = 0x5A; p[2] = type;
    put16(p + 3, id);
    p[5] = (uint8_t)set; p[6] = (uint8_t)cls_c; p[7] = (uint8_t)cls_s; p[8] = flags;
    put32(p + 9, (uint32_t)(t2 - t1));
    put32(p + 13, (uint32_t)(t3 - t2));
    put32(p + 17, (uint32_t)(t4 - t3));
    put32(p + 21, (uint32_t)(t5 - t4));
    put32(p + 25, (uint32_t)(t6 - t5));
    put32(p + 29, (uint32_t)(t7 - t6));
    for (int k = 0; k < 5; k++) { put32(p + 33 + 4 * k, (uint32_t)lc[k]); put32(p + 53 + 4 * k, (uint32_t)ls[k]); }
    put16(p + 73, nin);
    put16(p + 75, nhid);
    put32(p + 77, (uint32_t)(t1 - t0));
    finish_and_send(p, 82);
}

/* ---------------------------------------------------------------- replay */
static void replay(void)
{
    const XTime tmo = COUNTS_PER_SECOND / 2;          /* 0.5 s per byte at most */
    int set = rx_byte_timeout(tmo);
    int lo = rx_byte_timeout(tmo), hi = rx_byte_timeout(tmo);
    uint16_t id = (uint16_t)((lo & 0xFF) | ((hi & 0xFF) << 8));
    uint8_t *b = (uint8_t *)win, sum = 0;
    int ok = set >= 0 && set <= 2 && lo >= 0 && hi >= 0;
    for (int i = 0; ok && i < WIN * NCH * 2; i++) {
        int c = rx_byte_timeout(tmo);
        if (c < 0) ok = 0;
        b[i] = (uint8_t)c;
        sum += (uint8_t)c;
    }
    if (ok) {
        int c = rx_byte_timeout(tmo);
        ok = c >= 0 && (uint8_t)c == sum;
    }
    if (!ok) {
        uint8_t e[6] = {0xA5, 0x5A, 0x12, 0, 0, 0};
        put16(e + 3, id);
        finish_and_send(e, 6);
        return;
    }
    classify(0x11, id, set);
}

/* ---------------------------------------------------------------- main */
int main(void)
{
    static int16_t ring[WIN][NCH];
    uint32_t head = 0, count = 0, since = 0, refresh = 0;
    uint32_t set = 1;                                 /* start with IIR */
    int verbose = 1;

    gtimer_start();
    xil_printf("\r\n[fw] inference build started, COUNTS_PER_SECOND=%u, CNN@%08x SNN@%08x\r\n",
               (unsigned)COUNTS_PER_SECOND, (unsigned)CNN_BASE, (unsigned)SNN_BASE);
    xil_printf("[fw] commands: 0 raw, 1 IIR, 2 FIR, q quiet, v verbose, R replay\r\n");
    Xil_Out32(REG_SEL, set);
    uint32_t last_flag = Xil_In32(REG_INFO) & 1u;

    for (;;) {
        int c = rx_byte();
        if (c >= '0' && c <= '2') {
            set = (uint32_t)(c - '0');
            Xil_Out32(REG_SEL, set);
            count = 0;                                /* new stream: refill the window */
            xil_printf("[fw] stream/weights = %d\r\n", (int)set);
        } else if (c == 'q') {
            verbose = 0;
        } else if (c == 'v') {
            verbose = 1;
        } else if (c == 'I') {                        /* info: timer frequency and current set */
            uint8_t p[10] = {0xA5, 0x5A, 0x13};
            put32(p + 3, (uint32_t)COUNTS_PER_SECOND);
            p[7] = (uint8_t)set; p[8] = (uint8_t)verbose;
            finish_and_send(p, 10);
        } else if (c == 'R') {
            replay();
            count = 0;
            last_flag = Xil_In32(REG_INFO) & 1u;
            continue;
        }
        if (++refresh >= SEL_REFRESH) { refresh = 0; Xil_Out32(REG_SEL, set); }

        uint32_t info = Xil_In32(REG_INFO);
        if ((info & 1u) == last_flag) continue;
        uint32_t w[3], ts, i1, i2;
        do {
            i1 = Xil_In32(REG_INFO);
            w[0] = Xil_In32(REG_W0); w[1] = Xil_In32(REG_W1); w[2] = Xil_In32(REG_W2);
            ts = Xil_In32(REG_TS);
            i2 = Xil_In32(REG_INFO);
        } while (i1 != i2);
        last_flag = i1 & 1u;
        if (i1 == 0u && ts == 0u) { count = 0; continue; }       /* PL reset */
        const uint32_t tag = (i1 >> 2) & 3u;
        if (tag != set) continue;                                /* mux still switching */
        const uint16_t seq = (uint16_t)(i1 >> 16);

        for (int k = 0; k < 3; k++) {
            ring[head][2 * k] = (int16_t)(w[k] & 0xFFFF);
            ring[head][2 * k + 1] = (int16_t)(w[k] >> 16);
        }
        head = (head + 1) % WIN;
        if (count < WIN) count++;

        if (verbose) {
            uint8_t p[22] = {0xA5, 0x5A, (uint8_t)tag};
            put16(p + 3, seq);
            put32(p + 5, ts);
            for (int k = 0; k < 3; k++) put32(p + 9 + 4 * k, w[k]);
            finish_and_send(p, 22);
        }
        if (count == WIN && ++since >= HOP) {
            since = 0;
            for (int t = 0; t < WIN; t++) memcpy(win[t], ring[(head + t) % WIN], sizeof win[t]);
            if (verbose) classify(0x10, seq, (int)set);
        }
    }
}
