transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/xil_defaultlib
vlib activehdl/proc_sys_reset_v5_0_17
vlib activehdl/axi_lite_ipif_v3_1_0
vlib activehdl/interrupt_control_v3_2_0
vlib activehdl/axi_gpio_v2_0_38

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap xil_defaultlib activehdl/xil_defaultlib
vmap proc_sys_reset_v5_0_17 activehdl/proc_sys_reset_v5_0_17
vmap axi_lite_ipif_v3_1_0 activehdl/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 activehdl/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 activehdl/axi_gpio_v2_0_38

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_gpio_v2_0_38 \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_gpio_v2_0_38 \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_CTRL_0_0/design_1_CTRL_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_clk_divider_0_0/design_1_clk_divider_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_iir_filter_0_0/design_1_iir_filter_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_fir_filter_0_0/design_1_fir_filter_0_0_sim_netlist.vhdl" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \
"c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_smartconnect_0_0/design_1_smartconnect_0_0_sim_netlist.vhdl" \

vcom -work axi_lite_ipif_v3_1_0 -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0 -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38 -93  \
"../../../../record.gen/sources_1/bd/design_1/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_axi_gpio_0_0/sim/design_1_axi_gpio_0_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_gpio_1_0/sim/design_1_axi_gpio_1_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_gpio_2_0/sim/design_1_axi_gpio_2_0.vhd" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../record.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_gpio_v2_0_38 \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

