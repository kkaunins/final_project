# Mini Project checklist — IMU gesture recognition, CNN vs SNN, FIR vs IIR (PYNQ-Z2 / ZYNQ-7020)

Deadline: 30/12/2026 23:59 (DigitalExam). Deliverables: report ≤ 5 pages PDF, 15-min video link, code link.

Final live-demo pipeline:
IMU (SPI) → PL SPI master + sequencer (timestamp, seq) → PL FIR or IIR → normalization → window → CNN (PL) / spike encoder + SNN (PL) → PS → UART: `model id, gesture, seq/timestamp, active filter`.

## 0. Definitions (write down before recording)
- [ ] Classes: circle, square, triangle, stroke, idle (≥ 4 gestures + idle)
- [ ] Sensor placement, axis orientation, gesture execution, start/end procedure (trigger or automatic segmentation)
- [ ] Channels: gx gy gz ax ay az; units and full-scale ranges (±500 dps, ±4 g); ODR 104 Hz; timestamp clock 250 kHz
- [ ] Recording length, window length, overlap — with justification

## 1. Acquisition hardware (PL + PS)
- [ ] PL: SPI master (CTRL) + IMU_Sequencer: configure IMU, WHO_AM_I check, burst-read 12 bytes, timestamp + seq + toggle flag
- [ ] Single clock source (FCLK_CLK0 → 250 kHz divider), active-high resets from `peripheral_reset`, AXI on `peripheral_aresetn`
- [ ] PS: read PL via AXI GPIO, send framed packets over UART (sync, type, seq, timestamp, 6×int16, checksum)
- [ ] Python live viewer/recorder decodes packets, detects gaps (seq) and bad checksums

## 2. Filter design (Python, training/validation data only)
- [ ] Noise/signal spectrum from raw recordings → choose passband/stopband, cutoff, order
- [ ] IIR design script (biquads) → float coeffs → fixed-point coeffs → VHDL package; stability check after quantization (poles < 1)
- [ ] FIR design script (causal, linear phase) → fixed-point coeffs → VHDL package; accumulator width / overflow analysis
- [ ] Python fixed-point models of both filters, bit-exact with the RTL (same rounding, saturation, init)
- [ ] Frequency responses, group delay, noise attenuation in a justified band, distortion — float vs fixed

## 3. Filters in PL
- [ ] `iir_filter.vhd`, `fir_filter.vhd`: 6 channels, shared MAC, state kept between samples, documented init (steady-state start), reset per recording
- [ ] Simulation testbenches with test vectors from Python → bit-exact check (`tb_iir_filter`, FIR tb)
- [ ] On-board check: Python script compares HW-filtered stream vs Python model on the same raw samples (`verify_hw_iir.py`, `verify_hw_fir.py`)
- [ ] Report filter-only LUT/FF/DSP/BRAM, latency in clocks, timing

## 4. Recording build (dataset)
- [ ] PL: raw + IIR + FIR of the same sample sent together (sample_mux record mode); PS forwards 3 packets/sample
- [ ] `gesture_recorder.py`: saves raw/IIR/FIR CSV per trial, per class, per session; no dropped samples (check seq)
- [ ] Record many repetitions per class, multiple sessions, multiple users if possible; log user/session in metadata
- [ ] Dataset README: rate, units, durations, labels, class counts

## 5. Dataset preparation (Python)
- [ ] Split by recording (and by user if claiming generalization) into train/val/test BEFORE windowing
- [ ] Normalization fitted on train only; save mean/std (needed in PL/PS later)
- [ ] Windowing with fixed length/overlap; same windows for raw/FIR/IIR
- [ ] Optional augmentation on train only

## 6. CNN (software reference)
- [ ] Compact 1-D temporal CNN sized for the ZYNQ-7020 (DSP/BRAM budget)
- [ ] Train raw / FIR / IIR with identical protocol; val-based model selection, early stopping
- [ ] Quantize (fixed-point / int8), measure accuracy drop; export weights for HDL/HLS
- [ ] Test metrics: accuracy, per-class precision/recall, confusion matrix

## 7. SNN (software reference)
- [ ] Spike encoding (e.g. signed delta/threshold, positive/negative channels), justified
- [ ] Neuron model (LIF), threshold, reset, time steps, temporal readout (spike count / membrane)
- [ ] Training (surrogate gradient, e.g. snnTorch) or ANN→SNN conversion; raw / FIR / IIR
- [ ] Trade-off study: threshold or time steps vs accuracy vs spike count
- [ ] Quantize, export weights; same test metrics as CNN

## 8. Accelerators in PL (HLS or HDL)
- [ ] CNN accelerator: datapath, buffers, weight ROM, fixed point; testbench vs Python on identical windows
- [ ] SNN accelerator: encoder, neuron-state memory, time-step loop; testbench vs Python
- [ ] Test reset, framing, handshakes, buffer boundaries, missing/malformed samples
- [ ] Synthesis/implementation reports (LUT/FF/BRAM/DSP, Fmax) per accelerator

## 9. Inference build (final system)
- [ ] PL: acquisition → selected filter → normalization → window buffer → CNN or SNN (sequential bitstreams allowed; DFX optional)
- [ ] PS: control, PS–PL transfers, UART output `model, gesture, seq/timestamp, filter`
- [ ] Replay mode: feed stored test recordings through the same pipeline (deterministic replay, unfiltered path kept)
- [ ] Timing instrumentation: acquisition/window delay, filter, transfers, inference, UART — repeated runs, mean/std
- [ ] Show no silent sample drops (seq counters), sustainable sample and prediction rates
- [ ] SW-vs-HW prediction agreement on the test set

## 10. Evaluation & comparison
- [ ] 6 configurations: {CNN, SNN} × {raw, FIR, IIR} on identical splits/windows
- [ ] Choose the live filter (accuracy, delay, cost) and justify
- [ ] Idle false positives, incomplete/unknown gestures, robustness (speed, orientation) — separate from main test
- [ ] Side-by-side table: accuracy, params/storage, precision, window length, latency, end-to-end, throughput, LUT/FF/BRAM/DSP, clock, spikes/ops, power (measured or labelled estimate)

## 11. Deliverables
- [ ] Report ≤ 5 pages: block diagram with PS/PL boundary, dataflow, filter design, results, conclusions
- [ ] Repo: design scripts, coefficients, RTL/HLS, testbenches + vectors, training/eval configs, weights, build instructions, dataset (or access)
- [ ] 15-min video: setup, raw vs filtered traces, live demo with both models + UART output, results
- [ ] (EE students only) XC7S6 PCB: lightweight model + FIR/IIR on the integrated IMU
- [ ] (Bonus) DFX CNN↔SNN swap
