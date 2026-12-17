# The IMU / filter logic runs on clk_div (250 kHz), a register output of clk_divider (100 MHz / 400).
# Declaring it lets Vivado time that logic and estimate its power (without it: unconstrained endpoints).
# Used in implementation only (in top-level synthesis the block-design cells are still black boxes).
create_generated_clock -name clk_div -source [get_pins -hier -filter {NAME =~ *clk_divider_0/*clk_div_sig_reg/C}] -divide_by 400 [get_pins -hier -filter {NAME =~ *clk_divider_0/*clk_div_sig_reg/Q}]
# clk_div -> 100 MHz AXI crossings are handled by design (toggle flag + re-read in the PS, 2-FF
# synchroniser on sel in sample_mux), so the two clocks are timed independently.
set_clock_groups -asynchronous -group [get_clocks clk_div] -group [get_clocks clk_fpga_0]
