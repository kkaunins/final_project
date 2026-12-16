vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/proc_sys_reset_v5_0_17
vlib modelsim_lib/msim/axi_lite_ipif_v3_1_0
vlib modelsim_lib/msim/interrupt_control_v3_2_0
vlib modelsim_lib/msim/axi_gpio_v2_0_38

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap proc_sys_reset_v5_0_17 modelsim_lib/msim/proc_sys_reset_v5_0_17
vmap axi_lite_ipif_v3_1_0 modelsim_lib/msim/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 modelsim_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 modelsim_lib/msim/axi_gpio_v2_0_38

vlog -work xilinx_vip  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib  -93  \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_CTRL_0_0/design_1_CTRL_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_clk_divider_0_0/design_1_clk_divider_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_iir_filter_0_0/design_1_iir_filter_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_fir_filter_0_0/design_1_fir_filter_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17  -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_smartconnect_0_0/design_1_smartconnect_0_0_sim_netlist.vhdl" \

vcom -work axi_lite_ipif_v3_1_0  -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0  -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38  -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_axi_gpio_0_0/sim/design_1_axi_gpio_0_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_gpio_1_0/sim/design_1_axi_gpio_1_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_gpio_2_0/sim/design_1_axi_gpio_2_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

