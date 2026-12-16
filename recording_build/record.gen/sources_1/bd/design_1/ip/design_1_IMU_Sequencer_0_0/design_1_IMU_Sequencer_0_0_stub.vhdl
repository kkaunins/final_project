-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Wed Dec 16 15:03:26 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/aless/FPGAs/course_project/recording_build/record.gen/sources_1/bd/design_1/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_stub.vhdl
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
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_IMU_Sequencer_0_0 : entity is "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=IMU_Sequencer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=VHDL}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_IMU_Sequencer_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_IMU_Sequencer_0_0 : entity is "module_ref";
end design_1_IMU_Sequencer_0_0;

architecture stub of design_1_IMU_Sequencer_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,data_ready,data1[7:0],frame_done,conf_done,en_out,addr_out[7:0],nbytes_out[3:0],sample_w0[31:0],sample_w1[31:0],sample_w2[31:0],timestamp[31:0],info[31:0],cpu_flag,led[3:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute X_INTERFACE_MODE of rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "IMU_Sequencer,Vivado 2026.1";
begin
end;
