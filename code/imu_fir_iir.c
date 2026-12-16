/* Vitis 2026.1, Zynq standalone application. Based on the IIR helloworld.c.
 * Use this as the only main() in the application. Build the platform from
 * the Vivado design containing axi_gpio_0, _1, _2, _3, _7 and _8.
 *
 * Both filters process the same IMU_Sequencer sample in parallel. FIR provides
 * the shared raw words and acquisition timestamp. Each filter provides its
 * own info_out and three filtered words. The PL does all the filtering.
 *
 * UART, 22 bytes per packet, multibyte fields little-endian
 *   A5 5A | type (1) | seq (2) | timestamp (4) | gx gy gz ax ay az (12) | sum (1)
 *   0 = raw, 1 = IIR, 2 = FIR. Each axis is a signed 16-bit value.
 *   Timestamp is the original IMU acquisition time in sequencer clock ticks.
 *   Checksum is the sum of bytes 2 through 20, modulo 256.
 */
#include <stdint.h>
#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"

/* These switches control UART output. Both filters must still be connected. */
#define SEND_RAW    1
#define SEND_IIR    1
#define SEND_FIR    1
#define DEBUG_TEXT  1       /* Set to 0 for a binary-only UART stream. */
#define IDLE_POLLS  5000000u

#define PKT_RAW  0u
#define PKT_IIR  1u
#define PKT_FIR  2u

/* Use Vivado instance names here, independent of SmartConnect port numbers.
 * Each AXI GPIO has two 32-bit input channels. Check these against the XSA. */
#if !defined(XPAR_AXI_GPIO_0_BASEADDR) || !defined(XPAR_AXI_GPIO_1_BASEADDR) || \
    !defined(XPAR_AXI_GPIO_2_BASEADDR) || !defined(XPAR_AXI_GPIO_3_BASEADDR) || \
    !defined(XPAR_AXI_GPIO_7_BASEADDR) || !defined(XPAR_AXI_GPIO_8_BASEADDR)
#error "Check the platform XSA and xparameters.h for AXI GPIO instances 0, 1, 2, 3, 7 and 8."
#endif

#define CH1  0x00u
#define CH2  0x08u

#define REG_TS        (XPAR_AXI_GPIO_0_BASEADDR + CH1)  /* FIR ts_out */
#define REG_RAW_W2    (XPAR_AXI_GPIO_0_BASEADDR + CH2)  /* FIR raw_w2 */
#define REG_RAW_W0    (XPAR_AXI_GPIO_1_BASEADDR + CH1)  /* FIR raw_w0 */
#define REG_RAW_W1    (XPAR_AXI_GPIO_1_BASEADDR + CH2)  /* FIR raw_w1 */
#define REG_IIR_INFO  (XPAR_AXI_GPIO_2_BASEADDR + CH1)
#define REG_IIR_W0    (XPAR_AXI_GPIO_2_BASEADDR + CH2)
#define REG_IIR_W1    (XPAR_AXI_GPIO_3_BASEADDR + CH1)
#define REG_IIR_W2    (XPAR_AXI_GPIO_3_BASEADDR + CH2)
#define REG_FIR_INFO  (XPAR_AXI_GPIO_7_BASEADDR + CH1)
#define REG_FIR_W2    (XPAR_AXI_GPIO_7_BASEADDR + CH2)
#define REG_FIR_W0    (XPAR_AXI_GPIO_8_BASEADDR + CH1)
#define REG_FIR_W1    (XPAR_AXI_GPIO_8_BASEADDR + CH2)

typedef struct {
    uint16_t seq;
    uint32_t ts;
    uint32_t raw[3];
    uint32_t iir[3];
    uint32_t fir[3];
} ImuSample;

extern void outbyte(char c);

/* Each filter publishes info_out together with its data. Bits 31..16 hold
 * the sample number, bit 1 is who_ok and bit 0 is the toggling cpu_flag. */
static int read_sample(uint16_t last_seq, ImuSample *s)
{
    uint32_t info = Xil_In32(REG_FIR_INFO);
    uint16_t seq = (uint16_t)(info >> 16);

    /* Comparing the counter also detects an even number of missed toggles.
     * Either filter can finish first. Wait until both have the same sample. */
    if (seq == last_seq || Xil_In32(REG_IIR_INFO) != info)
        return 0;

    s->ts     = Xil_In32(REG_TS);
    s->raw[0] = Xil_In32(REG_RAW_W0);
    s->raw[1] = Xil_In32(REG_RAW_W1);
    s->raw[2] = Xil_In32(REG_RAW_W2);
    s->iir[0] = Xil_In32(REG_IIR_W0);
    s->iir[1] = Xil_In32(REG_IIR_W1);
    s->iir[2] = Xil_In32(REG_IIR_W2);
    s->fir[0] = Xil_In32(REG_FIR_W0);
    s->fir[1] = Xil_In32(REG_FIR_W1);
    s->fir[2] = Xil_In32(REG_FIR_W2);

    /* Retry if either filter published another sample during the reads. */
    if (Xil_In32(REG_IIR_INFO) != info || Xil_In32(REG_FIR_INFO) != info)
        return 0;
    if (info == 0u && s->ts == 0u)  /* PL reset. Sequence zero alone is valid. */
        return 0;

    s->seq = seq;
    return 1;
}

static void send_packet(uint8_t type, uint16_t seq, uint32_t ts, const uint32_t w[3])
{
    uint8_t p[22];
    p[0] = 0xA5; p[1] = 0x5A; p[2] = type;
    p[3] = seq & 0xFF; p[4] = seq >> 8;
    for (int i = 0; i < 4; i++) p[5 + i] = (ts >> (8 * i)) & 0xFF;
    for (int k = 0; k < 3; k++)
        for (int i = 0; i < 4; i++) p[9 + 4 * k + i] = (w[k] >> (8 * i)) & 0xFF;
    uint8_t sum = 0;
    for (int i = 2; i < 21; i++) sum += p[i];
    p[21] = sum;
    for (int i = 0; i < 22; i++) outbyte((char)p[i]);
}

#if DEBUG_TEXT
/* Print the address before reading it to help diagnose an outdated XSA. */
#define SHOW(reg) do { \
    xil_printf("[fw] %s @%08x = ", #reg, (unsigned)(reg)); \
    xil_printf("%08x\r\n", (unsigned)Xil_In32(reg)); \
} while (0)
#endif

int main(void)
{
    ImuSample sample;
#if DEBUG_TEXT
    uint32_t idle_polls = 0;
    xil_printf("\r\n[fw] started - IMU raw, IIR and FIR\r\n");
    SHOW(REG_TS);
    SHOW(REG_RAW_W0);
    SHOW(REG_RAW_W1);
    SHOW(REG_RAW_W2);
    SHOW(REG_IIR_INFO);
    SHOW(REG_IIR_W0);
    SHOW(REG_IIR_W1);
    SHOW(REG_IIR_W2);
    SHOW(REG_FIR_INFO);
    SHOW(REG_FIR_W0);
    SHOW(REG_FIR_W1);
    SHOW(REG_FIR_W2);
    xil_printf("[fw] waiting for the next matched sample\r\n");
#endif

    uint16_t last_seq = (uint16_t)(Xil_In32(REG_FIR_INFO) >> 16);
    while (1) {
        if (!read_sample(last_seq, &sample)) {
#if DEBUG_TEXT
            if (++idle_polls >= IDLE_POLLS) {
                idle_polls = 0;
                xil_printf("\r\n[fw] waiting - IIR info=%08x FIR info=%08x\r\n",
                           (unsigned)Xil_In32(REG_IIR_INFO),
                           (unsigned)Xil_In32(REG_FIR_INFO));
            }
#endif
            continue;
        }
#if DEBUG_TEXT
        idle_polls = 0;
#endif
        last_seq = sample.seq;
#if SEND_RAW
        send_packet(PKT_RAW, sample.seq, sample.ts, sample.raw);
#endif
#if SEND_IIR
        send_packet(PKT_IIR, sample.seq, sample.ts, sample.iir);
#endif
#if SEND_FIR
        send_packet(PKT_FIR, sample.seq, sample.ts, sample.fir);
#endif
    }
}