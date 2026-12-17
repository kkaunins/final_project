# Noise filtering: FIR vs IIR

*Draft text for the filter section of the report. Numbers come from `filter_facts.json` (regenerate with `analyze_filters.py`).*

## Design

The IMU runs at a nominal 104 Hz, but the timestamps give 102.46 Hz, and that is the rate both filters were designed for. On the training recordings almost all of the motion sits at low frequency: 95 % of the gyro power is below 8 Hz and 95 % of the accelerometer power below 12 Hz. What is left above 25 Hz is mostly sensor noise and small impacts (0.2 % of gyro power, 2.4 % of accelerometer power). From this we set the same low-pass spec for both filters: flat within 1 dB up to 8 Hz, −3 dB at 12 Hz and at least 30 dB attenuation from 25 Hz up. Only training and validation recordings were used; the test recordings were never opened.

The **FIR** is a 15-tap linear-phase filter (Hamming window). We scanned odd lengths from 7 to 41 and took the shortest one that meets the spec: 13 taps reach only 25 dB at 25 Hz, 15 taps reach 34 dB. The **IIR** is a 4th-order Butterworth split into two biquads. Order 2 would only give 16 dB at 25 Hz; order 4 gives 32 dB.

Both run in the PL, between the IMU sequencer and the sample mux, on the 250 kHz IMU clock. Each filter uses one multiplier shared by all six channels, with coefficients in signed 18-bit Q2.16. The FIR works directly on int16 samples with a 33-bit accumulator. The IIR keeps its state in 25-bit Q17.8 with a 48-bit accumulator, in direct form I. After a reset, both fill their state with the first sample, so the accelerometer does not see a 1 g step at start-up.

<!-- Fig. A: fig_A_spectrum_response.png -->

## Verification

Quantisation changes almost nothing. The IIR response differs from the floating-point design by less than 0.001 dB below 25 Hz, and its poles stay at radius 0.769 and 0.484, so the filter is stable with a wide margin. For both filters the DC gain is exactly 1 after quantisation. The overflow analysis covers the worst possible int16 input: the FIR needs 33 accumulator bits and has 33, and the IIR's internal values stay below 44 500 counts against a register limit of 65 536. On real data nothing clipped, and the fixed-point output never differed from floating point by more than half a count.

The VHDL was checked bit-exactly against the Python fixed-point models in simulation (955 samples × 6 channels: a validation recording plus full-scale stress and step inputs, 0 mismatches for both filters). On the board, the IIR output was captured over UART for 30 s and compared with the model on the same raw samples: 2864 samples per channel, all identical. *(FIR on-board check: to do with the recording build.)*

## Comparison

| | FIR (15 taps) | IIR (Butterworth, order 4) |
|---|---|---|
| Gain at 8 Hz / 25 Hz | −0.85 / −34 dB | −0.14 / −32 dB |
| Noise attenuation above 25 Hz on our data (gyro / accel) | 39 / 48 dB | 37 / 41 dB |
| Signal delay | 68 ms, same for all frequencies | ≈ 37 ms, varies with frequency |
| Step overshoot | 4 % | 13 % |
| PL resources (filter alone) | 1300 LUT, 1941 FF, 1 DSP | 885 LUT, 1738 FF, 1 DSP |
| Processing time per sample | 400 µs (100 clocks) | 304 µs (76 clocks) |
| State | 1440 bits | 1200 bits |
| Fmax (alone) / clock used | 97 MHz / 0.25 MHz | 99.6 MHz / 0.25 MHz |
| Power | < 1 mW (vectorless estimate) | < 1 mW (vectorless estimate) |

Both filters remove the high-frequency noise about equally well and leave the 0–8 Hz band unchanged (< 0.1 dB power change). The differences are in delay and waveform shape. The FIR delays everything by the same 68 ms, so the gesture shape is preserved and only shifted. The IIR is almost twice as fast to respond, but its delay changes with frequency, which shows up as more ringing (13 % step overshoot) and a slightly larger shape change once delay is compensated. In hardware the IIR is cheaper (35 % fewer LUTs, fewer multiplications per sample). Both use only a few percent of the 9.8 ms sample period and about 2 % of the ZYNQ-7020. Their power is negligible: the whole design is estimated at 1.41 W, and 1.26 W of that is the PS.

<!-- Fig. B: fig_B_traces_zoom.png -->

The live filter will be chosen from the CNN/SNN accuracy results. On cost alone the IIR wins on delay and area, and the FIR wins on phase linearity and stability.

## Notes for the discussion

- The filters run continuously and are only reset by a PL reset. Each recording is preceded by a 2 s countdown, far longer than the filter memory (FIR 146 ms; IIR impulse response below 1 % after 195 ms). In practice, no state carries from one recording into the next.
- The 250 kHz filter clock has no timing constraint in the full design, so the filter timing figures come from implementing each filter on its own.
- The spec was derived mostly from square gestures; re-check it on the full 5-class dataset.

---

### Figures

| File | Use in report? |
|---|---|
| `fig_A_spectrum_response.png` – spectrum, both responses, group delay | **yes** (one column) |
| `fig_B_traces_zoom.png` – raw/FIR/IIR, two channels, one stroke | **yes** (one column) |
| `images/iir_onboard_check_console.png` – IIR board vs model, PASS | crop to the last 4 lines, or quote the numbers in the text |
| `fig_raw_fir_iir_traces.png` – all 6 channels, 5 s | appendix / video |
| `fig_iir_polezero.png`, `fig_step.png` | optional, small |
| `images/vivado_power_summary.png` | quote numbers instead of showing it |
| `images/xsim_tb_iir_waveform.png` | video only (unreadable at report size) |
| `images/utilization_*.png`, `images/iir_response_and_spectrum_old.png` | replaced by the table / fig. A (older builds) |
