// C-simulation / co-simulation testbench: scores and spike counts must equal the Python integer
// reference for TB_N test-user windows of every weight set.
#include <cstdio>
#include "tb_vectors.h"

void snn_accel(const unsigned int x[384], unsigned int wsel, int scores[5], int *cls, int *n_in, int *n_hid);

int main()
{
    int errors = 0;
    for (int s = 0; s < 3; s++) {
        for (int n = 0; n < TB_N; n++) {
            int sc[5], cls, nin, nh;
            snn_accel(TB_X[s][n], s, sc, &cls, &nin, &nh);
            int best = 0;
            for (int k = 0; k < 5; k++) {
                if (sc[k] != TB_SCORES[s][n][k]) errors++;
                if (TB_SCORES[s][n][k] > TB_SCORES[s][n][best]) best = k;
            }
            if (cls != best) errors++;
            if (nin != TB_NIN[s][n] || nh != TB_NHID[s][n]) errors++;
            if (n == 0)
                printf("set %d win 0: scores %d %d %d %d %d class %d spikes in %d hidden %d (expected %d %d)\n",
                       s, sc[0], sc[1], sc[2], sc[3], sc[4], cls, nin, nh, TB_NIN[s][n], TB_NHID[s][n]);
        }
    }
    printf(errors ? "TEST FAILED: %d mismatches\n" : "TEST PASSED (%d mismatches)\n", errors);
    return errors ? 1 : 0;
}
