/* Recording build, PS side (Vitis 2026.1, Zynq standalone).
 * Create the app from the Hello World template, then replace its helloworld.c with this file.
 * Platform: recording_build/record_fixed.xsa (axi_gpio_0, _1, _2 behind sample_mux).
 *
 * Everything the PS sees comes through the PL sample_mux:
 *   '3' = RECORD (default): for every IMU sample the mux outputs raw, IIR and FIR of that SAME
 *         sample one after the other. The PS checks that they belong together (same seq and
 *         timestamp, tags 0,1,2 in order) and sends three packets. Use with gesture_recorder.py.
 *   '0' = raw only, '1' = IIR only, '2' = FIR only: one packet per sample, the stream that will
 *         feed normalisation / window / NN in the inference build.
 * Commands: single characters '0'..'3' sent from the PC. The PS does no filtering.
 *
 * UART packet, 22 bytes, little endian:
 *   A5 5A | type(1) | seq(2) | timestamp(4, PL ticks @ 250 kHz) | gx gy gz ax ay az (6 x int16) | sum(1)
 *   type 0 = RAW, 1 = IIR, 2 = FIR (the tag written by the mux). sum = bytes [2..20] mod 256.
 *
 * AXI GPIO map (32 bit):
 *   axi_gpio_0  ch1 = mux out_w0 (gy:gx)   ch2 = mux out_w1 (ax:gz)     inputs
 *   axi_gpio_1  ch1 = mux out_w2 (az:ay)   ch2 = mux out_ts             inputs
 *   axi_gpio_2  ch1 = mux out_info (input): [31:16] seq, [3:2] tag, [1] who_ok, [0] toggle
 *               ch2 = mux sel[1:0]  (output, 2 bit)
 *
 * Timing (record mode): each of the three mux outputs is held 48 PL clocks (192 us); a sample
 * arrives every ~9.6 ms (104 Hz); three packets = 66 bytes = 5.7 ms at 115200 baud.
 *
 * Text lines start with "[fw]" (only at start-up, on a command, and when nothing was sent for a
 * while). The Python tools skip everything that is not a valid packet. DEBUG_TEXT 0 = binary only.
 */
#include <stdint.h>
#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"

#ifndef DEBUG_TEXT
#define DEBUG_TEXT     1
#endif

#if !defined(XPAR_AXI_GPIO_0_BASEADDR) || !defined(XPAR_AXI_GPIO_1_BASEADDR) || \
    !defined(XPAR_AXI_GPIO_2_BASEADDR)
#error "Platform must come from recording_build/record_fixed.xsa (axi_gpio_0, _1, _2)."
#endif

#define GPIO_W  XPAR_AXI_GPIO_0_BASEADDR
#define GPIO_V  XPAR_AXI_GPIO_1_BASEADDR
#define GPIO_I  XPAR_AXI_GPIO_2_BASEADDR
#define CH1     0x0
#define CH2     0x8

#define REG_W0    (GPIO_W + CH1)
#define REG_W1    (GPIO_W + CH2)
#define REG_W2    (GPIO_V + CH1)
#define REG_TS    (GPIO_V + CH2)
#define REG_INFO  (GPIO_I + CH1)
#define REG_SEL   (GPIO_I + CH2)

/* PS UART behind the USB serial port (read side, for the PC commands). */
#if defined(STDIN_BASEADDRESS)
#define UART_BASE  STDIN_BASEADDRESS
#elif defined(XPAR_XUARTPS_0_BASEADDR)
#define UART_BASE  XPAR_XUARTPS_0_BASEADDR
#else
#error "Define UART_BASE as the base address of the PS UART used for the USB serial port"
#endif
#define UART_SR_OFFSET    0x2C
#define UART_FIFO_OFFSET  0x30
#define UART_SR_RXEMPTY   0x2

#define MODE_RECORD    3u
#define DEFAULT_SEL    MODE_RECORD            /* 0 raw, 1 IIR, 2 FIR, 3 record (all three) */
#define IDLE_POLLS     5000000u               /* polls without a sent packet before a status line */
#define SEL_REFRESH    4096u                  /* rewrite sel every N polls (survives a PL reset) */

extern void outbyte(char c);                  /* raw UART byte out (BSP) */

typedef struct {
    uint32_t groups;      /* record mode: complete raw/IIR/FIR groups sent */
    uint32_t singles;     /* single-stream packets sent */
    uint32_t incomplete;  /* record mode: groups dropped because a part was missing/mismatched */
    uint32_t lost;        /* IMU samples skipped, from gaps in seq between sent samples */
} Stats;

static void send_packet(uint8_t type, uint16_t seq, uint32_t ts, const uint32_t w[3])
{
    uint8_t p[22];
    p[0] = 0xA5; p[1] = 0x5A; p[2] = type;
    p[3] = seq & 0xFF;  p[4] = seq >> 8;
    for (int i = 0; i < 4; i++) p[5 + i] = (ts >> (8 * i)) & 0xFF;
    for (int k = 0; k < 3; k++)
        for (int i = 0; i < 4; i++) p[9 + 4 * k + i] = (w[k] >> (8 * i)) & 0xFF;
    uint8_t sum = 0;
    for (int i = 2; i < 21; i++) sum += p[i];
    p[21] = sum;
    for (int i = 0; i < 22; i++) outbyte((char)p[i]);
}

/* Next received byte, or -1 if there is none (never blocks). */
static int uart_rx_byte(void)
{
    if (Xil_In32(UART_BASE + UART_SR_OFFSET) & UART_SR_RXEMPTY) return -1;
    return (int)(Xil_In32(UART_BASE + UART_FIFO_OFFSET) & 0xFF);
}

/* Count IMU samples skipped between two sent samples (first call only sets the reference). */
static void track_seq(Stats *st, int *have_last, uint16_t *last_seq, uint16_t seq)
{
    if (*have_last) {
        uint16_t step = (uint16_t)(seq - *last_seq);
        if (step > 1u && step < 0x8000u) st->lost += step - 1u;   /* ignore restarts after a PL reset */
    }
    *last_seq = seq;
    *have_last = 1;
}

#if DEBUG_TEXT
/* Print name and address first, then read: if the CPU hangs on a bad address (outdated XSA,
 * AXI held in reset), the last line on the terminal shows which register it was. */
#define SHOW(reg) do { \
        xil_printf("[fw] %-8s @%08x = ", #reg, (unsigned)(reg)); \
        xil_printf("%08x\r\n", (unsigned)Xil_In32(reg)); } while (0)
#define STATUS(msg, info, sel, st) \
        xil_printf("\r\n[fw] %s: info=%08x mode=%d groups=%u single=%u incomplete=%u lost=%u\r\n", \
                   (msg), (unsigned)(info), (int)(sel), (unsigned)(st).groups, (unsigned)(st).singles, \
                   (unsigned)(st).incomplete, (unsigned)(st).lost)
#else
#define SHOW(reg)                  do { } while (0)
#define STATUS(msg, info, sel, st) do { } while (0)
#endif

int main(void)
{
    Stats st = {0, 0, 0, 0};
    uint32_t idle_polls = 0, refresh = 0;
    uint32_t sel_wanted = DEFAULT_SEL;
    uint32_t last_flag;
    uint16_t last_sent_seq = 0;
    int have_last = 0;

    /* record mode: the three outputs of one sample are collected here */
    uint32_t gw[3][3];                        /* [tag][word] */
    uint32_t g_ts = 0;
    uint16_t g_seq = 0;
    uint32_t expect = 0;                      /* next tag expected (0 = start of a new group) */

#if DEBUG_TEXT
    /* 1. Prove the PS program and the UART work BEFORE touching any PL register. */
    xil_printf("\r\n[fw] recording build started\r\n");
    xil_printf("[fw] GPIO_W=%08x GPIO_V=%08x GPIO_I=%08x\r\n",
               (unsigned)GPIO_W, (unsigned)GPIO_V, (unsigned)GPIO_I);
#endif

    /* 2. Select the mode, then read every register once. */
    Xil_Out32(REG_SEL, sel_wanted);
    SHOW(REG_INFO);
    SHOW(REG_W0);
    SHOW(REG_W1);
    SHOW(REG_W2);
    SHOW(REG_TS);

    last_flag = Xil_In32(REG_INFO) & 1u;
#if DEBUG_TEXT
    xil_printf("[fw] streaming, mode=%d (send '0' raw, '1' IIR, '2' FIR, '3' record all three)\r\n",
               (int)sel_wanted);
#endif

    while (1) {
        /* commands from the PC */
        int c = uart_rx_byte();
        if (c >= '0' && c <= '3') {
            sel_wanted = (uint32_t)(c - '0');
            expect = 0;
            have_last = 0;                    /* seq gaps across a mode change are not losses */
            Xil_Out32(REG_SEL, sel_wanted);
            STATUS("mode changed", Xil_In32(REG_INFO), sel_wanted, st);
        }
        /* sel is cleared by a PL reset (BTN0): write it again from time to time */
        if (++refresh >= SEL_REFRESH) {
            refresh = 0;
            Xil_Out32(REG_SEL, sel_wanted);
        }

        uint32_t info = Xil_In32(REG_INFO);
        /* Counts polls since the last packet was SENT, so a stall where the mux toggles but every
         * record group is incomplete is reported as well. */
        if (++idle_polls >= IDLE_POLLS) {
            idle_polls = 0;
            STATUS("no packet sent recently", info, sel_wanted, st);
        }
        if ((info & 1u) == last_flag)          /* no new output from the mux */
            continue;

        uint32_t w[3], ts, i1, i2;
        do {                                   /* re-read until the info word is stable */
            i1   = Xil_In32(REG_INFO);
            w[0] = Xil_In32(REG_W0);
            w[1] = Xil_In32(REG_W1);
            w[2] = Xil_In32(REG_W2);
            ts   = Xil_In32(REG_TS);
            i2   = Xil_In32(REG_INFO);
        } while (i1 != i2);

        last_flag = i1 & 1u;
        if (i1 == 0u && ts == 0u) {            /* PL just reset: outputs cleared, not a sample */
            expect = 0;
            have_last = 0;
            continue;
        }
        uint16_t seq = (uint16_t)(i1 >> 16);
        uint32_t tag = (i1 >> 2) & 3u;         /* stream that produced this output */
        if (tag > 2u) continue;                /* never produced by the mux */

        if (sel_wanted != MODE_RECORD) {       /* single stream: one packet per output */
            send_packet((uint8_t)tag, seq, ts, w);
            st.singles++;
            idle_polls = 0;
            track_seq(&st, &have_last, &last_sent_seq, seq);
            continue;
        }

        /* record mode: raw, IIR, FIR in this order, all of the same sample */
        if (tag == 0u) {
            if (expect != 0u) st.incomplete++; /* previous group never finished */
            for (int k = 0; k < 3; k++) gw[0][k] = w[k];
            g_seq = seq;
            g_ts = ts;
            expect = 1;
        } else if (tag == expect && seq == g_seq && ts == g_ts) {
            for (int k = 0; k < 3; k++) gw[tag][k] = w[k];
            if (++expect == 3u) {
                for (int t = 0; t < 3; t++) send_packet((uint8_t)t, g_seq, g_ts, gw[t]);
                st.groups++;
                idle_polls = 0;
                expect = 0;
                track_seq(&st, &have_last, &last_sent_seq, g_seq);
            }
        } else {                               /* a part is missing or does not belong */
            if (expect != 0u) st.incomplete++;
            expect = 0;
        }
    }
}
