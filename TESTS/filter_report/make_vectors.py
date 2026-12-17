"""Test vectors for tb_filter_replay.vhd: one validation recording + full-scale stress + step.
Expected outputs come from the bit-exact models in analyze_filters.py.
    python make_vectors.py      -> sim/tb_{iir,fir}_input.txt, sim/tb_{iir,fir}_expected.txt
"""
import numpy as np

import analyze_filters as af

out = af.HERE / "sim"
out.mkdir(exist_ok=True)
recs, _ = af.recordings()
name, _, _, _, x = next(r for r in recs if r[1] == "val")
rng = np.random.default_rng(1)
stress = rng.choice([-32768, 32767], size=(40, 6)).repeat(8, axis=0)          # worst-case swings
alt = np.tile(np.array([[-32768] * 6, [32767] * 6]), (30, 1))                  # Nyquist full scale
step = np.vstack([np.zeros((20, 6)), np.full((40, 6), 20000)]).astype(np.int64)
vec = np.vstack([x, stress, alt, step]).astype(np.int64)
np.savetxt(out / "tb_input.txt", vec, fmt="%d")
np.savetxt(out / "tb_iir_expected.txt", af.iir_fixed(vec)[0], fmt="%d")
np.savetxt(out / "tb_fir_expected.txt", af.fir_fixed(vec)[0], fmt="%d")
print(f"{len(vec)} samples ({name} + stress + step)")
