// Event-driven spiking network accelerator (Vitis HLS). Bit-exact with python/models.py: snn_int_ref().
//
//   x      : one window, int8 [256 samples][6 channels] sample-major, packed 4 per 32-bit word (384 words)
//   wsel   : weight set 0 = raw, 1 = IIR, 2 = FIR (same code as the PL sample_mux select)
//   scores : int32 [5] (sum over time of the output potentials), cls = argmax (first maximum)
//   n_in, n_hid : number of input / hidden spikes in this window (activity, for the report)
//
// Per time step (every SNN_DEC-th sample, 128 steps):
//   1. delta encoder: 6 channels -> up to 12 input spikes (+/- crossing of SNN_THETA)
//   2. v = v - (v >> L1)                                   all hidden neurons in parallel
//   3. for every input spike i     : v += W1[:, i]           one spike per clock
//      for every hidden spike j(t-1): v += WR[:, j]          (recurrent, previous step)
//   4. s = v >= TH; v -= TH where s; collect spiking neurons in a list (one neuron per clock)
//   5. u = u - (u >> L2) + B2; for every hidden spike j: u += W2[:, j];  score += u
// Steps 3 and 5 only cost time for neurons that spiked: the work follows the activity.
#include <ap_int.h>
#include "snn_weights.h"

#define T0 256
#define NWORDS 384
#define NSTEP (T0 / SNN_DEC)
#define H SNN_HIDDEN

typedef ap_int<8> i8;

void snn_accel(const unsigned int x[NWORDS], unsigned int wsel, int scores[5], int *cls, int *n_in, int *n_hid)
{
#pragma HLS INTERFACE mode=s_axilite port=x bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=wsel bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=scores bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=cls bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=n_in bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=n_hid bundle=ctrl
#pragma HLS INTERFACE mode=s_axilite port=return bundle=ctrl

#pragma HLS ARRAY_PARTITION variable=SW1 dim=2 complete
#pragma HLS ARRAY_PARTITION variable=SWR dim=2 complete
#pragma HLS ARRAY_PARTITION variable=SW2 dim=2 complete

    static i8 xd[6][NSTEP];
#pragma HLS ARRAY_PARTITION variable=xd dim=1 complete

    const int set = (wsel < SNN_NSETS) ? (int)wsel : 0;
    const int th = STH[set];

    // unpack, keeping every 2nd sample: words 3p, 3p+1 hold sample 2p in their first 6 bytes
#if SNN_DEC != 2
#error "unpack assumes SNN_DEC == 2"
#endif
UNPACK:
    for (int p = 0; p < NSTEP; p++) {
#pragma HLS PIPELINE II=2
        const ap_uint<64> w = (ap_uint<32>(x[3 * p + 1]), ap_uint<32>(x[3 * p]));
        for (int b = 0; b < 6; b++) {
#pragma HLS UNROLL
            xd[b][p] = (i8)w.range(8 * b + 7, 8 * b);
        }
    }

    int v[H], u[5], score[5], ref[6];
    ap_uint<7> prev[H], cur[H];               // lists of spiking hidden neurons
    ap_uint<4> act[12];                       // list of input spikes
#pragma HLS ARRAY_PARTITION variable=v complete
#pragma HLS ARRAY_PARTITION variable=u complete
#pragma HLS ARRAY_PARTITION variable=score complete
#pragma HLS ARRAY_PARTITION variable=ref complete
    int nprev = 0, cnt_in = 0, cnt_hid = 0;

    for (int h = 0; h < H; h++) {
#pragma HLS UNROLL
        v[h] = 0;
    }
    for (int k = 0; k < 5; k++) {
#pragma HLS UNROLL
        u[k] = 0; score[k] = 0;
    }
    for (int ch = 0; ch < 6; ch++) {
#pragma HLS UNROLL
        ref[ch] = xd[ch][0];
    }

STEP:
    for (int st = 0; st < NSTEP; st++) {
        // 1. delta encoder
        int na = 0;
        for (int ch = 0; ch < 6; ch++) {
#pragma HLS UNROLL
            const int d = (int)xd[ch][st] - ref[ch];
            if (d >= SNN_THETA) { ref[ch] += SNN_THETA; act[na++] = ch; }
            else if (d <= -SNN_THETA) { ref[ch] -= SNN_THETA; act[na++] = ch + 6; }
        }
        cnt_in += na;

        // 2. leak
        for (int h = 0; h < H; h++) {
#pragma HLS UNROLL
            v[h] -= v[h] >> SNN_L1;
        }
        // 3. input and recurrent spikes, one per clock
IN:     for (int a = 0; a < na; a++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT max=12
            const int i = act[a];
            for (int h = 0; h < H; h++) {
#pragma HLS UNROLL
                v[h] += (int)SW1[set][h][i];
            }
        }
REC:    for (int a = 0; a < nprev; a++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT max=64
            const int j = prev[a];
            for (int h = 0; h < H; h++) {
#pragma HLS UNROLL
                v[h] += (int)SWR[set][h][j];
            }
        }
        // 4. threshold, reset by subtraction, spike list
        bool s[H];
#pragma HLS ARRAY_PARTITION variable=s complete
        for (int h = 0; h < H; h++) {
#pragma HLS UNROLL
            s[h] = v[h] >= th;
            if (s[h]) v[h] -= th;
        }
        int ns = 0;
LIST:   for (int h = 0; h < H; h++) {
#pragma HLS PIPELINE II=1
            if (s[h]) cur[ns++] = h;
        }
        cnt_hid += ns;
        // 5. output layer
        for (int k = 0; k < 5; k++) {
#pragma HLS UNROLL
            u[k] += SB2[set][k] - (u[k] >> SNN_L2);
        }
OUT:    for (int a = 0; a < ns; a++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT max=64
            const int j = cur[a];
            for (int k = 0; k < 5; k++) {
#pragma HLS UNROLL
                u[k] += (int)SW2[set][k][j];
            }
            prev[a] = j;
        }
        nprev = ns;
        for (int k = 0; k < 5; k++) {
#pragma HLS UNROLL
            score[k] += u[k];
        }
    }

    int best = 0;
    for (int k = 0; k < 5; k++) {
        scores[k] = score[k];
        if (score[k] > score[best]) best = k;
    }
    *cls = best;
    *n_in = cnt_in;
    *n_hid = cnt_hid;
}
