// 1-D CNN accelerator (Vitis HLS). Bit-exact with python/models.py: cnn_int_ref().
//
//   x      : one window, int8 [256 samples][6 channels] sample-major, packed 4 per 32-bit word (384 words)
//   wsel   : weight set 0 = raw, 1 = IIR, 2 = FIR (same code as the PL sample_mux select)
//   logits : int32 [5],  cls : argmax (first maximum)
//
//   conv1  6->16 k5 s2 p2 -> 128 | conv2 16->32 k5 s2 p2 -> 64 | conv3 32->32 k3 s2 p1 -> 32
//   each : acc = b + sum w*a (int32);  a = clamp((acc + 2^(sh-1)) >> sh, 0, 127)
//   gap  : g = (sum_t a3) >> 5 ;  fc 32->5
//
// Every conv reads one input value per clock and multiplies it with all COUT weights in parallel.
// All control and data go through one AXI4-Lite slave (bundle ctrl).
#include <ap_int.h>
#include "cnn_weights.h"

#define T0 256
#define NWORDS 384

typedef ap_int<8> i8;

template <int CIN, int COUT, int K, int S, int P, int TIN, int TOUT>
static void conv(const i8 in[CIN][TIN], i8 out[COUT][TOUT],
                 const i8 w[CNN_NSETS][COUT][CIN][K], const int b[CNN_NSETS][COUT],
                 const unsigned char sh[CNN_NSETS], int set)
{
    const int shift = sh[set];
    const int rnd = 1 << (shift - 1);
T:  for (int t = 0; t < TOUT; t++) {
        int acc[COUT];
#pragma HLS ARRAY_PARTITION variable=acc complete
        for (int co = 0; co < COUT; co++) {
#pragma HLS UNROLL
            acc[co] = b[set][co];
        }
CI:     for (int ci = 0; ci < CIN; ci++) {
KK:         for (int j = 0; j < K; j++) {
#pragma HLS PIPELINE II=1
                const int idx = t * S + j - P;
                const i8 v = (idx >= 0 && idx < TIN) ? in[ci][idx] : i8(0);
                for (int co = 0; co < COUT; co++) {
#pragma HLS UNROLL
                    acc[co] += (int)v * (int)w[set][co][ci][j];
                }
            }
        }
        for (int co = 0; co < COUT; co++) {
#pragma HLS UNROLL
            int r = (acc[co] + rnd) >> shift;
            out[co][t] = (i8)(r < 0 ? 0 : (r > 127 ? 127 : r));
        }
    }
}

void cnn_accel(const unsigned int x[NWORDS], unsigned int wsel, int logits[5], int *cls)
{
#pragma HLS INTERFACE mode=s_axilite port=x bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=wsel bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=logits bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=cls bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=return bundle=ctrl

#pragma HLS ARRAY_PARTITION variable=CW0 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=CW1 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=CW2 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=CB0 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=CB1 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=CB2 dim=2 complete

    static i8 a0[6][T0];
    static i8 a1[16][128];
    static i8 a2[32][64];
    static i8 a3[32][32];
#pragma HLS ARRAY_PARTITION variable=a0 dim=1 complete
#pragma HLS ARRAY_PARTITION variable=a1 dim=1 complete
#pragma HLS ARRAY_PARTITION variable=a2 dim=1 complete
#pragma HLS ARRAY_PARTITION variable=a3 dim=1 complete

    const int set = (wsel < CNN_NSETS) ? (int)wsel : 0;

    // unpack: 3 words = 12 bytes = samples 2p and 2p+1, channels 0..5 each
UNPACK:
    for (int p = 0; p < T0 / 2; p++) {
#pragma HLS PIPELINE II=3
        const ap_uint<96> w = (ap_uint<32>(x[3 * p + 2]), ap_uint<32>(x[3 * p + 1]), ap_uint<32>(x[3 * p]));
        for (int b = 0; b < 12; b++) {
#pragma HLS UNROLL
            a0[b % 6][2 * p + b / 6] = (i8)w.range(8 * b + 7, 8 * b);
        }
    }

    conv<6, 16, 5, 2, 2, 256, 128>(a0, a1, CW0, CB0, CS0, set);
    conv<16, 32, 5, 2, 2, 128, 64>(a1, a2, CW1, CB1, CS1, set);
    conv<32, 32, 3, 2, 1, 64, 32>(a2, a3, CW2, CB2, CS2, set);

    int g[32];
#pragma HLS ARRAY_PARTITION variable=g complete
    for (int co = 0; co < 32; co++) {
#pragma HLS UNROLL
        g[co] = 0;
    }
GAP:
    for (int tt = 0; tt < 32; tt++) {
#pragma HLS PIPELINE II=1
        for (int co = 0; co < 32; co++) {
#pragma HLS UNROLL
            g[co] += (int)a3[co][tt];
        }
    }

    int best = 0, bestv = 0;
FC:
    for (int k = 0; k < 5; k++) {
        int acc = CFB[set][k];
        for (int ci = 0; ci < 32; ci++) {
#pragma HLS PIPELINE II=1
            acc += (int)CFW[set][k][ci] * (g[ci] >> 5);
        }
        logits[k] = acc;
        if (k == 0 || acc > bestv) { bestv = acc; best = k; }
    }
    *cls = best;
}
