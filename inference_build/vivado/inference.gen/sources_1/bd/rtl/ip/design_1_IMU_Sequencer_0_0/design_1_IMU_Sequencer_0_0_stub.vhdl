-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Thu Dec 17 13:16:38 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_stub.vhdl
-- Design      : design_1_IMU_Sequencer_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_IMU_Sequencer_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    data_ready : in STD_LOGIC;
    data1 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    frame_done : in STD_LOGIC;
    conf_done : in STD_LOGIC;
    en_out : out STD_LOGIC;
    addr_out : out STD_LOGIC_VECTOR ( 7 downto 0 );
    nbytes_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    sample_w0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sample_w1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sample_w2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    timestamp : out STD_LOGIC_VECTOR ( 31 downto 0 );
    info : out STD_LOGIC_VECTOR ( 31 downto 0 );
    cpu_flag : out STD_LOGIC;
    led : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_IMU_Sequencer_0_0 : entity is "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of design_1_IMU_Sequencer_0_0 : entity is "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=IMU_Sequencer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_IMU_Sequencer_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_IMU_Sequencer_0_0 : entity is "module_ref";
end design_1_IMU_Sequencer_0_0;

architecture stub of design_1_IMU_Sequencer_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,data_ready,data1[7:0],frame_done,conf_done,en_out,addr_out[7:0],nbytes_out[3:0],sample_w0[31:0],sample_w1[31:0],sample_w2[31:0],timestamp[31:0],info[31:0],cpu_flag,led[3:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "IMU_Sequencer,Vivado 2026.1";
begin
end;
