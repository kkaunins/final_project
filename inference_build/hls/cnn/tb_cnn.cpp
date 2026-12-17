// C-simulation / co-simulation testbench: the accelerator must reproduce the Python integer
// reference exactly (logits, not only the class) for TB_N test-user windows of every weight set.
#include <cstdio>
#include "tb_vectors.h"

void cnn_accel(const unsigned int x[384], unsigned int wsel, int logits[5], int *cls);

int main()
{
    int errors = 0;
    for (int s = 0; s < 3; s++) {
        for (int n = 0; n < TB_N; n++) {
            int lg[5], cls;
            cnn_accel(TB_X[s][n], s, lg, &cls);
            int best = 0;
            for (int k = 0; k < 5; k++) {
                if (lg[k] != TB_LOGITS[s][n][k]) errors++;
                if (TB_LOGITS[s][n][k] > TB_LOGITS[s][n][best]) best = k;
            }
            if (cls != best) errors++;
            if (n == 0)
                printf("set %d win 0: logits %d %d %d %d %d (expected %d %d %d %d %d) class %d\n", s,
                       lg[0], lg[1], lg[2], lg[3], lg[4], TB_LOGITS[s][n][0], TB_LOGITS[s][n][1],
                       TB_LOGITS[s][n][2], TB_LOGITS[s][n][3], TB_LOGITS[s][n][4], cls);
        }
    }
    printf(errors ? "TEST FAILED: %d mismatches\n" : "TEST PASSED (%d mismatches)\n", errors);
    return errors ? 1 : 0;
}
