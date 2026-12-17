# Vectorless power estimate per block of the routed recording build (labelled ESTIMATE in the report).
#   vivado -mode batch -source power_filters.tcl
# The 250 kHz clk_div is a fabric clock with no constraint in the project; it is defined here
# (in memory only) so its toggle rate is not guessed.
set here [file dirname [file normalize [info script]]]
open_checkpoint [file join $here .. record.runs impl_1 design_1_wrapper_routed.dcp]
set q [get_pins -hier -filter {NAME =~ *clk_divider_0*clk_div_sig_reg/Q}]
puts "clk_div source pin: $q"
create_generated_clock -name clk_div -source [get_pins -hier -filter {NAME =~ *clk_divider_0*clk_div_sig_reg/C}] -divide_by 400 $q
report_power -hierarchical_depth 3 -file [file join $here power_hier.rpt]
