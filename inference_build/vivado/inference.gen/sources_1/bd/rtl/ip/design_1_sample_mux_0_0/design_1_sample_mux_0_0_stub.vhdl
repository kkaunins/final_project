-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Thu Dec 17 13:16:42 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_stub.vhdl
-- Design      : design_1_sample_mux_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_sample_mux_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s0_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_info : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_info : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_info : in STD_LOGIC_VECTOR ( 31 downto 0 );
    out_w0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_w1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_w2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_ts : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_info : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_valid : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_sample_mux_0_0 : entity is "design_1_sample_mux_0_0,sample_mux,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of design_1_sample_mux_0_0 : entity is "design_1_sample_mux_0_0,sample_mux,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=sample_mux,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,HOLD_CLKS=48}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_sample_mux_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_sample_mux_0_0 : entity is "module_ref";
end design_1_sample_mux_0_0;

architecture stub of design_1_sample_mux_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,sel[1:0],s0_w0[31:0],s0_w1[31:0],s0_w2[31:0],s0_ts[31:0],s0_info[31:0],s1_w0[31:0],s1_w1[31:0],s1_w2[31:0],s1_ts[31:0],s1_info[31:0],s2_w0[31:0],s2_w1[31:0],s2_w2[31:0],s2_ts[31:0],s2_info[31:0],out_w0[31:0],out_w1[31:0],out_w2[31:0],out_ts[31:0],out_info[31:0],out_valid";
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
  attribute x_core_info of stub : architecture is "sample_mux,Vivado 2026.1";
begin
end;
