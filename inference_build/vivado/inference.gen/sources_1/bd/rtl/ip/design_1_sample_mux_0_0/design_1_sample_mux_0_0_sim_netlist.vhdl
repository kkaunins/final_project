-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Thu Dec 17 13:16:42 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_sample_mux_0_0/design_1_sample_mux_0_0_sim_netlist.vhdl
-- Design      : design_1_sample_mux_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_sample_mux_0_0_sample_mux is
  port (
    out_w0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_w1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_w2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_ts : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_info : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_valid : out STD_LOGIC;
    s0_info : in STD_LOGIC_VECTOR ( 29 downto 0 );
    s1_info : in STD_LOGIC_VECTOR ( 29 downto 0 );
    s2_info : in STD_LOGIC_VECTOR ( 29 downto 0 );
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s1_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_ts : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_w2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_w1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s1_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s2_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s0_w0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_sample_mux_0_0_sample_mux : entity is "sample_mux";
end design_1_sample_mux_0_0_sample_mux;

architecture STRUCTURE of design_1_sample_mux_0_0_sample_mux is
  signal \FSM_sequential_rec_st[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_rec_st[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_rec_st[1]_i_2_n_0\ : STD_LOGIC;
  signal armed : STD_LOGIC;
  signal cnt : STD_LOGIC_VECTOR ( 5 downto 1 );
  signal \cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[5]_i_3_n_0\ : STD_LOGIC;
  signal \cnt[5]_i_4_n_0\ : STD_LOGIC;
  signal \cnt[5]_i_5_n_0\ : STD_LOGIC;
  signal \cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal last_flag : STD_LOGIC;
  signal last_flag_i_1_n_0 : STD_LOGIC;
  signal last_flag_i_3_n_0 : STD_LOGIC;
  signal last_flag_i_4_n_0 : STD_LOGIC;
  signal last_flag_i_5_n_0 : STD_LOGIC;
  signal last_flag_i_6_n_0 : STD_LOGIC;
  signal last_flag_i_7_n_0 : STD_LOGIC;
  signal last_flag_i_8_n_0 : STD_LOGIC;
  signal \out_info[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[10]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[11]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[12]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[13]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[14]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[15]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[16]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[17]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[18]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[19]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[20]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[21]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[22]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[23]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[24]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[25]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[26]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[27]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[28]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[29]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[30]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[31]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[4]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[5]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[6]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[7]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[8]_i_1_n_0\ : STD_LOGIC;
  signal \out_info[9]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[10]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[11]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[12]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[13]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[14]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[15]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[16]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[17]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[18]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[19]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[20]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[21]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[22]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[23]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[24]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[25]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[26]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[27]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[28]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[29]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[30]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[31]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[4]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[5]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[6]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[7]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[8]_i_1_n_0\ : STD_LOGIC;
  signal \out_ts[9]_i_1_n_0\ : STD_LOGIC;
  signal out_valid0 : STD_LOGIC;
  signal \out_valid1__0\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \out_valid1_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal out_valid2 : STD_LOGIC;
  signal \out_valid2_inferred__1/i__carry__0_n_3\ : STD_LOGIC;
  signal \out_valid2_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \out_valid2_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \out_valid2_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \out_valid2_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \out_w0[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[10]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[11]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[12]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[13]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[14]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[15]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[16]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[17]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[18]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[19]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[20]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[21]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[22]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[23]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[24]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[25]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[26]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[27]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[28]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[29]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[30]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_10_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_2_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_3_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_5_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_7_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_8_n_0\ : STD_LOGIC;
  signal \out_w0[31]_i_9_n_0\ : STD_LOGIC;
  signal \out_w0[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[4]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[5]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[6]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[7]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[8]_i_1_n_0\ : STD_LOGIC;
  signal \out_w0[9]_i_1_n_0\ : STD_LOGIC;
  signal out_w10_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \out_w2[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[10]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[11]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[12]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[13]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[14]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[15]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[16]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[17]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[18]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[19]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[20]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[21]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[22]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[23]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[24]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[25]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[26]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[27]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[28]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[29]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[30]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[31]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[4]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[5]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[6]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[7]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[8]_i_1_n_0\ : STD_LOGIC;
  signal \out_w2[9]_i_1_n_0\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal rec_st : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal sel_act : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \sel_act[0]_i_1_n_0\ : STD_LOGIC;
  signal \sel_act[1]_i_1_n_0\ : STD_LOGIC;
  signal \sel_act[1]_i_2_n_0\ : STD_LOGIC;
  signal sel_act_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal sync1 : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of sync1 : signal is "true";
  signal sync2 : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg of sync2 : signal is "true";
  signal sync_prev : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal toggle : STD_LOGIC;
  signal toggle_i_1_n_0 : STD_LOGIC;
  signal \NLW_out_valid1_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_out_valid1_inferred__0/i__carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_out_valid1_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_out_valid2_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_out_valid2_inferred__1/i__carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_out_valid2_inferred__1/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_rec_st_reg[0]\ : label is "iSTATE:01,iSTATE0:10,iSTATE1:11,iSTATE2:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_rec_st_reg[1]\ : label is "iSTATE:01,iSTATE0:10,iSTATE1:11,iSTATE2:00";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cnt[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cnt[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cnt[4]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[5]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[5]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \cnt[5]_i_5\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of last_flag_i_6 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \out_w0[31]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \out_w0[31]_i_7\ : label is "soft_lutpair1";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \sync1_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \sync1_reg[0]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sync1_reg[1]\ : label is std.standard.true;
  attribute KEEP of \sync1_reg[1]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sync2_reg[0]\ : label is std.standard.true;
  attribute KEEP of \sync2_reg[0]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sync2_reg[1]\ : label is std.standard.true;
  attribute KEEP of \sync2_reg[1]\ : label is "yes";
begin
\FSM_sequential_rec_st[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFFC44C0000"
    )
        port map (
      I0 => rec_st(1),
      I1 => \out_w0[31]_i_5_n_0\,
      I2 => s0_info(0),
      I3 => last_flag,
      I4 => \FSM_sequential_rec_st[1]_i_2_n_0\,
      I5 => rec_st(0),
      O => \FSM_sequential_rec_st[0]_i_1_n_0\
    );
\FSM_sequential_rec_st[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0090FFFF90000000"
    )
        port map (
      I0 => last_flag,
      I1 => s0_info(0),
      I2 => \out_w0[31]_i_5_n_0\,
      I3 => rec_st(0),
      I4 => \FSM_sequential_rec_st[1]_i_2_n_0\,
      I5 => rec_st(1),
      O => \FSM_sequential_rec_st[1]_i_1_n_0\
    );
\FSM_sequential_rec_st[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0F0F0FFF6F0F0"
    )
        port map (
      I0 => s0_info(0),
      I1 => last_flag,
      I2 => sel_act_0(0),
      I3 => \out_w0[31]_i_3_n_0\,
      I4 => armed,
      I5 => \out_w0[31]_i_7_n_0\,
      O => \FSM_sequential_rec_st[1]_i_2_n_0\
    );
\FSM_sequential_rec_st[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4004000000004004"
    )
        port map (
      I0 => last_flag_i_3_n_0,
      I1 => armed,
      I2 => sync_prev(1),
      I3 => sync2(1),
      I4 => sync_prev(0),
      I5 => sync2(0),
      O => sel_act_0(0)
    );
\FSM_sequential_rec_st_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_sequential_rec_st[0]_i_1_n_0\,
      Q => rec_st(0)
    );
\FSM_sequential_rec_st_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_sequential_rec_st[1]_i_1_n_0\,
      Q => rec_st(1)
    );
armed_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => '1',
      Q => armed
    );
\cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => rec_st(1),
      I1 => \cnt_reg_n_0_[0]\,
      O => \cnt[0]_i_1_n_0\
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \cnt[4]_i_2_n_0\,
      I1 => \cnt_reg_n_0_[1]\,
      I2 => \cnt_reg_n_0_[0]\,
      O => cnt(1)
    );
\cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \cnt[4]_i_2_n_0\,
      I1 => \cnt_reg_n_0_[2]\,
      I2 => \cnt_reg_n_0_[0]\,
      I3 => \cnt_reg_n_0_[1]\,
      O => cnt(2)
    );
\cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \cnt[4]_i_2_n_0\,
      I1 => \cnt_reg_n_0_[3]\,
      I2 => \cnt_reg_n_0_[1]\,
      I3 => \cnt_reg_n_0_[0]\,
      I4 => \cnt_reg_n_0_[2]\,
      O => cnt(3)
    );
\cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \cnt[4]_i_2_n_0\,
      I1 => \cnt_reg_n_0_[4]\,
      I2 => \cnt_reg_n_0_[2]\,
      I3 => \cnt_reg_n_0_[0]\,
      I4 => \cnt_reg_n_0_[1]\,
      I5 => \cnt_reg_n_0_[3]\,
      O => cnt(4)
    );
\cnt[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF00"
    )
        port map (
      I0 => \cnt[5]_i_5_n_0\,
      I1 => \cnt_reg_n_0_[4]\,
      I2 => \cnt_reg_n_0_[5]\,
      I3 => rec_st(1),
      O => \cnt[4]_i_2_n_0\
    );
\cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A888888888888888"
    )
        port map (
      I0 => \cnt[5]_i_3_n_0\,
      I1 => rec_st(1),
      I2 => \out_valid1_inferred__0/i__carry__0_n_2\,
      I3 => out_valid2,
      I4 => rec_st(0),
      I5 => \cnt[5]_i_4_n_0\,
      O => \cnt[5]_i_1_n_0\
    );
\cnt[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8820"
    )
        port map (
      I0 => rec_st(1),
      I1 => \cnt_reg_n_0_[5]\,
      I2 => \cnt_reg_n_0_[4]\,
      I3 => \cnt[5]_i_5_n_0\,
      O => cnt(5)
    );
\cnt[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9000000000000000"
    )
        port map (
      I0 => last_flag,
      I1 => s0_info(0),
      I2 => \out_w0[31]_i_5_n_0\,
      I3 => sel_act(0),
      I4 => sel_act(1),
      I5 => armed,
      O => \cnt[5]_i_3_n_0\
    );
\cnt[5]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"81"
    )
        port map (
      I0 => s1_info(0),
      I1 => last_flag,
      I2 => s2_info(0),
      O => \cnt[5]_i_4_n_0\
    );
\cnt[5]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \cnt_reg_n_0_[2]\,
      I1 => \cnt_reg_n_0_[0]\,
      I2 => \cnt_reg_n_0_[1]\,
      I3 => \cnt_reg_n_0_[3]\,
      O => \cnt[5]_i_5_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => \cnt[0]_i_1_n_0\,
      Q => \cnt_reg_n_0_[0]\
    );
\cnt_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => cnt(1),
      Q => \cnt_reg_n_0_[1]\
    );
\cnt_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => cnt(2),
      Q => \cnt_reg_n_0_[2]\
    );
\cnt_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => cnt(3),
      Q => \cnt_reg_n_0_[3]\
    );
\cnt_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => cnt(4),
      Q => \cnt_reg_n_0_[4]\
    );
\cnt_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \cnt[5]_i_1_n_0\,
      CLR => rst,
      D => cnt(5),
      Q => \cnt_reg_n_0_[5]\
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s0_info(29),
      I1 => s1_info(29),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(28),
      I1 => s1_info(28),
      I2 => s0_info(27),
      I3 => s1_info(27),
      I4 => s1_info(26),
      I5 => s0_info(26),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(25),
      I1 => s1_info(25),
      I2 => s0_info(24),
      I3 => s1_info(24),
      I4 => s1_info(23),
      I5 => s0_info(23),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(25),
      I1 => s2_info(25),
      I2 => s0_info(24),
      I3 => s2_info(24),
      I4 => s2_info(23),
      I5 => s0_info(23),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s0_info(29),
      I1 => s2_info(29),
      O => \i__carry_i_1__1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(22),
      I1 => s1_info(22),
      I2 => s0_info(21),
      I3 => s1_info(21),
      I4 => s1_info(20),
      I5 => s0_info(20),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(22),
      I1 => s2_info(22),
      I2 => s0_info(21),
      I3 => s2_info(21),
      I4 => s2_info(20),
      I5 => s0_info(20),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(28),
      I1 => s2_info(28),
      I2 => s0_info(27),
      I3 => s2_info(27),
      I4 => s2_info(26),
      I5 => s0_info(26),
      O => \i__carry_i_2__1_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(19),
      I1 => s1_info(19),
      I2 => s0_info(18),
      I3 => s1_info(18),
      I4 => s1_info(17),
      I5 => s0_info(17),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(19),
      I1 => s2_info(19),
      I2 => s0_info(18),
      I3 => s2_info(18),
      I4 => s2_info(17),
      I5 => s0_info(17),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(16),
      I1 => s1_info(16),
      I2 => s0_info(15),
      I3 => s1_info(15),
      I4 => s1_info(14),
      I5 => s0_info(14),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => s0_info(16),
      I1 => s2_info(16),
      I2 => s0_info(15),
      I3 => s2_info(15),
      I4 => s2_info(14),
      I5 => s0_info(14),
      O => \i__carry_i_4__0_n_0\
    );
last_flag_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAEFAA20"
    )
        port map (
      I0 => p_1_in,
      I1 => last_flag_i_3_n_0,
      I2 => \sel_act[1]_i_2_n_0\,
      I3 => last_flag_i_4_n_0,
      I4 => last_flag,
      O => last_flag_i_1_n_0
    );
last_flag_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FAEAEAFAEAEAEAEA"
    )
        port map (
      I0 => last_flag_i_5_n_0,
      I1 => last_flag_i_6_n_0,
      I2 => \out_w0[31]_i_5_n_0\,
      I3 => sel_act(0),
      I4 => sel_act(1),
      I5 => s0_info(0),
      O => p_1_in
    );
last_flag_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => sync2(0),
      I1 => sel_act(0),
      I2 => sync2(1),
      I3 => sel_act(1),
      O => last_flag_i_3_n_0
    );
last_flag_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5D5D5D5D5DFD5D5"
    )
        port map (
      I0 => armed,
      I1 => out_valid0,
      I2 => \out_w0[31]_i_7_n_0\,
      I3 => rec_st(1),
      I4 => \out_valid1__0\,
      I5 => rec_st(0),
      O => last_flag_i_4_n_0
    );
last_flag_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAEEFAEE"
    )
        port map (
      I0 => last_flag_i_7_n_0,
      I1 => s0_info(0),
      I2 => last_flag_i_8_n_0,
      I3 => armed,
      I4 => last_flag_i_3_n_0,
      O => last_flag_i_5_n_0
    );
last_flag_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"38080000"
    )
        port map (
      I0 => s2_info(0),
      I1 => sel_act(1),
      I2 => sel_act(0),
      I3 => s1_info(0),
      I4 => armed,
      O => last_flag_i_6_n_0
    );
last_flag_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000004"
    )
        port map (
      I0 => last_flag_i_3_n_0,
      I1 => s0_info(0),
      I2 => sync_prev(1),
      I3 => sync2(1),
      I4 => sync_prev(0),
      I5 => sync2(0),
      O => last_flag_i_7_n_0
    );
last_flag_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000220000C00000"
    )
        port map (
      I0 => s1_info(0),
      I1 => sync2(1),
      I2 => s2_info(0),
      I3 => sync2(0),
      I4 => sync_prev(1),
      I5 => sync_prev(0),
      O => last_flag_i_8_n_0
    );
last_flag_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => last_flag_i_1_n_0,
      Q => last_flag
    );
\out_info[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => toggle,
      O => \out_info[0]_i_1_n_0\
    );
\out_info[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(8),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(8),
      I4 => s0_info(8),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[10]_i_1_n_0\
    );
\out_info[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(9),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(9),
      I4 => s0_info(9),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[11]_i_1_n_0\
    );
\out_info[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(10),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(10),
      I4 => s0_info(10),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[12]_i_1_n_0\
    );
\out_info[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(11),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(11),
      I4 => s0_info(11),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[13]_i_1_n_0\
    );
\out_info[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(12),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(12),
      I4 => s0_info(12),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[14]_i_1_n_0\
    );
\out_info[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(13),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(13),
      I4 => s0_info(13),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[15]_i_1_n_0\
    );
\out_info[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(14),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(14),
      I4 => s0_info(14),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[16]_i_1_n_0\
    );
\out_info[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(15),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(15),
      I4 => s0_info(15),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[17]_i_1_n_0\
    );
\out_info[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(16),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(16),
      I4 => s0_info(16),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[18]_i_1_n_0\
    );
\out_info[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(17),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(17),
      I4 => s0_info(17),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[19]_i_1_n_0\
    );
\out_info[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(1),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(1),
      I4 => s0_info(1),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[1]_i_1_n_0\
    );
\out_info[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(18),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(18),
      I4 => s0_info(18),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[20]_i_1_n_0\
    );
\out_info[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(19),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(19),
      I4 => s0_info(19),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[21]_i_1_n_0\
    );
\out_info[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(20),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(20),
      I4 => s0_info(20),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[22]_i_1_n_0\
    );
\out_info[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(21),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(21),
      I4 => s0_info(21),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[23]_i_1_n_0\
    );
\out_info[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(22),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(22),
      I4 => s0_info(22),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[24]_i_1_n_0\
    );
\out_info[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(23),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(23),
      I4 => s0_info(23),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[25]_i_1_n_0\
    );
\out_info[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(24),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(24),
      I4 => s0_info(24),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[26]_i_1_n_0\
    );
\out_info[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(25),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(25),
      I4 => s0_info(25),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[27]_i_1_n_0\
    );
\out_info[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(26),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(26),
      I4 => s0_info(26),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[28]_i_1_n_0\
    );
\out_info[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(27),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(27),
      I4 => s0_info(27),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[29]_i_1_n_0\
    );
\out_info[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"70"
    )
        port map (
      I0 => rec_st(0),
      I1 => sel_act(1),
      I2 => sel_act(0),
      O => \out_info[2]_i_1_n_0\
    );
\out_info[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(28),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(28),
      I4 => s0_info(28),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[30]_i_1_n_0\
    );
\out_info[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(29),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(29),
      I4 => s0_info(29),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[31]_i_1_n_0\
    );
\out_info[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D500"
    )
        port map (
      I0 => sel_act(0),
      I1 => rec_st(0),
      I2 => rec_st(1),
      I3 => sel_act(1),
      O => \out_info[3]_i_1_n_0\
    );
\out_info[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(2),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(2),
      I4 => s0_info(2),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[4]_i_1_n_0\
    );
\out_info[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(3),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(3),
      I4 => s0_info(3),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[5]_i_1_n_0\
    );
\out_info[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(4),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(4),
      I4 => s0_info(4),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[6]_i_1_n_0\
    );
\out_info[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(5),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(5),
      I4 => s0_info(5),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[7]_i_1_n_0\
    );
\out_info[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(6),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(6),
      I4 => s0_info(6),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[8]_i_1_n_0\
    );
\out_info[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_info[3]_i_1_n_0\,
      I1 => s2_info(7),
      I2 => \out_w0[31]_i_8_n_0\,
      I3 => s1_info(7),
      I4 => s0_info(7),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_info[9]_i_1_n_0\
    );
\out_info_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[0]_i_1_n_0\,
      Q => out_info(0)
    );
\out_info_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[10]_i_1_n_0\,
      Q => out_info(10)
    );
\out_info_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[11]_i_1_n_0\,
      Q => out_info(11)
    );
\out_info_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[12]_i_1_n_0\,
      Q => out_info(12)
    );
\out_info_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[13]_i_1_n_0\,
      Q => out_info(13)
    );
\out_info_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[14]_i_1_n_0\,
      Q => out_info(14)
    );
\out_info_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[15]_i_1_n_0\,
      Q => out_info(15)
    );
\out_info_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[16]_i_1_n_0\,
      Q => out_info(16)
    );
\out_info_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[17]_i_1_n_0\,
      Q => out_info(17)
    );
\out_info_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[18]_i_1_n_0\,
      Q => out_info(18)
    );
\out_info_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[19]_i_1_n_0\,
      Q => out_info(19)
    );
\out_info_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[1]_i_1_n_0\,
      Q => out_info(1)
    );
\out_info_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[20]_i_1_n_0\,
      Q => out_info(20)
    );
\out_info_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[21]_i_1_n_0\,
      Q => out_info(21)
    );
\out_info_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[22]_i_1_n_0\,
      Q => out_info(22)
    );
\out_info_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[23]_i_1_n_0\,
      Q => out_info(23)
    );
\out_info_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[24]_i_1_n_0\,
      Q => out_info(24)
    );
\out_info_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[25]_i_1_n_0\,
      Q => out_info(25)
    );
\out_info_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[26]_i_1_n_0\,
      Q => out_info(26)
    );
\out_info_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[27]_i_1_n_0\,
      Q => out_info(27)
    );
\out_info_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[28]_i_1_n_0\,
      Q => out_info(28)
    );
\out_info_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[29]_i_1_n_0\,
      Q => out_info(29)
    );
\out_info_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[2]_i_1_n_0\,
      Q => out_info(2)
    );
\out_info_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[30]_i_1_n_0\,
      Q => out_info(30)
    );
\out_info_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[31]_i_1_n_0\,
      Q => out_info(31)
    );
\out_info_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[3]_i_1_n_0\,
      Q => out_info(3)
    );
\out_info_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[4]_i_1_n_0\,
      Q => out_info(4)
    );
\out_info_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[5]_i_1_n_0\,
      Q => out_info(5)
    );
\out_info_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[6]_i_1_n_0\,
      Q => out_info(6)
    );
\out_info_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[7]_i_1_n_0\,
      Q => out_info(7)
    );
\out_info_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[8]_i_1_n_0\,
      Q => out_info(8)
    );
\out_info_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_info[9]_i_1_n_0\,
      Q => out_info(9)
    );
\out_ts[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(0),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(0),
      I4 => s0_ts(0),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[0]_i_1_n_0\
    );
\out_ts[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(10),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(10),
      I4 => s0_ts(10),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[10]_i_1_n_0\
    );
\out_ts[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(11),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(11),
      I4 => s0_ts(11),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[11]_i_1_n_0\
    );
\out_ts[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(12),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(12),
      I4 => s0_ts(12),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[12]_i_1_n_0\
    );
\out_ts[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(13),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(13),
      I4 => s0_ts(13),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[13]_i_1_n_0\
    );
\out_ts[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(14),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(14),
      I4 => s0_ts(14),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[14]_i_1_n_0\
    );
\out_ts[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(15),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(15),
      I4 => s0_ts(15),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[15]_i_1_n_0\
    );
\out_ts[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(16),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(16),
      I4 => s0_ts(16),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[16]_i_1_n_0\
    );
\out_ts[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(17),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(17),
      I4 => s0_ts(17),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[17]_i_1_n_0\
    );
\out_ts[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(18),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(18),
      I4 => s0_ts(18),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[18]_i_1_n_0\
    );
\out_ts[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(19),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(19),
      I4 => s0_ts(19),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[19]_i_1_n_0\
    );
\out_ts[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(1),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(1),
      I4 => s0_ts(1),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[1]_i_1_n_0\
    );
\out_ts[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(20),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(20),
      I4 => s0_ts(20),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[20]_i_1_n_0\
    );
\out_ts[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(21),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(21),
      I4 => s0_ts(21),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[21]_i_1_n_0\
    );
\out_ts[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(22),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(22),
      I4 => s0_ts(22),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[22]_i_1_n_0\
    );
\out_ts[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(23),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(23),
      I4 => s0_ts(23),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[23]_i_1_n_0\
    );
\out_ts[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(24),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(24),
      I4 => s0_ts(24),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[24]_i_1_n_0\
    );
\out_ts[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(25),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(25),
      I4 => s0_ts(25),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[25]_i_1_n_0\
    );
\out_ts[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(26),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(26),
      I4 => s0_ts(26),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[26]_i_1_n_0\
    );
\out_ts[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(27),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(27),
      I4 => s0_ts(27),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[27]_i_1_n_0\
    );
\out_ts[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(28),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(28),
      I4 => s0_ts(28),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[28]_i_1_n_0\
    );
\out_ts[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(29),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(29),
      I4 => s0_ts(29),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[29]_i_1_n_0\
    );
\out_ts[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(2),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(2),
      I4 => s0_ts(2),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[2]_i_1_n_0\
    );
\out_ts[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(30),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(30),
      I4 => s0_ts(30),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[30]_i_1_n_0\
    );
\out_ts[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(31),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(31),
      I4 => s0_ts(31),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[31]_i_1_n_0\
    );
\out_ts[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(3),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(3),
      I4 => s0_ts(3),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[3]_i_1_n_0\
    );
\out_ts[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(4),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(4),
      I4 => s0_ts(4),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[4]_i_1_n_0\
    );
\out_ts[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(5),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(5),
      I4 => s0_ts(5),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[5]_i_1_n_0\
    );
\out_ts[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(6),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(6),
      I4 => s0_ts(6),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[6]_i_1_n_0\
    );
\out_ts[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(7),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(7),
      I4 => s0_ts(7),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[7]_i_1_n_0\
    );
\out_ts[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(8),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(8),
      I4 => s0_ts(8),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[8]_i_1_n_0\
    );
\out_ts[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_ts(9),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_ts(9),
      I4 => s0_ts(9),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_ts[9]_i_1_n_0\
    );
\out_ts_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[0]_i_1_n_0\,
      Q => out_ts(0)
    );
\out_ts_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[10]_i_1_n_0\,
      Q => out_ts(10)
    );
\out_ts_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[11]_i_1_n_0\,
      Q => out_ts(11)
    );
\out_ts_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[12]_i_1_n_0\,
      Q => out_ts(12)
    );
\out_ts_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[13]_i_1_n_0\,
      Q => out_ts(13)
    );
\out_ts_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[14]_i_1_n_0\,
      Q => out_ts(14)
    );
\out_ts_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[15]_i_1_n_0\,
      Q => out_ts(15)
    );
\out_ts_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[16]_i_1_n_0\,
      Q => out_ts(16)
    );
\out_ts_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[17]_i_1_n_0\,
      Q => out_ts(17)
    );
\out_ts_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[18]_i_1_n_0\,
      Q => out_ts(18)
    );
\out_ts_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[19]_i_1_n_0\,
      Q => out_ts(19)
    );
\out_ts_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[1]_i_1_n_0\,
      Q => out_ts(1)
    );
\out_ts_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[20]_i_1_n_0\,
      Q => out_ts(20)
    );
\out_ts_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[21]_i_1_n_0\,
      Q => out_ts(21)
    );
\out_ts_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[22]_i_1_n_0\,
      Q => out_ts(22)
    );
\out_ts_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[23]_i_1_n_0\,
      Q => out_ts(23)
    );
\out_ts_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[24]_i_1_n_0\,
      Q => out_ts(24)
    );
\out_ts_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[25]_i_1_n_0\,
      Q => out_ts(25)
    );
\out_ts_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[26]_i_1_n_0\,
      Q => out_ts(26)
    );
\out_ts_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[27]_i_1_n_0\,
      Q => out_ts(27)
    );
\out_ts_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[28]_i_1_n_0\,
      Q => out_ts(28)
    );
\out_ts_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[29]_i_1_n_0\,
      Q => out_ts(29)
    );
\out_ts_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[2]_i_1_n_0\,
      Q => out_ts(2)
    );
\out_ts_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[30]_i_1_n_0\,
      Q => out_ts(30)
    );
\out_ts_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[31]_i_1_n_0\,
      Q => out_ts(31)
    );
\out_ts_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[3]_i_1_n_0\,
      Q => out_ts(3)
    );
\out_ts_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[4]_i_1_n_0\,
      Q => out_ts(4)
    );
\out_ts_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[5]_i_1_n_0\,
      Q => out_ts(5)
    );
\out_ts_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[6]_i_1_n_0\,
      Q => out_ts(6)
    );
\out_ts_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[7]_i_1_n_0\,
      Q => out_ts(7)
    );
\out_ts_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[8]_i_1_n_0\,
      Q => out_ts(8)
    );
\out_ts_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_ts[9]_i_1_n_0\,
      Q => out_ts(9)
    );
\out_valid1_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \out_valid1_inferred__0/i__carry_n_0\,
      CO(2) => \out_valid1_inferred__0/i__carry_n_1\,
      CO(1) => \out_valid1_inferred__0/i__carry_n_2\,
      CO(0) => \out_valid1_inferred__0/i__carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_out_valid1_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_1__0_n_0\,
      S(2) => \i__carry_i_2__0_n_0\,
      S(1) => \i__carry_i_3__0_n_0\,
      S(0) => \i__carry_i_4__0_n_0\
    );
\out_valid1_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \out_valid1_inferred__0/i__carry_n_0\,
      CO(3 downto 2) => \NLW_out_valid1_inferred__0/i__carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \out_valid1_inferred__0/i__carry__0_n_2\,
      CO(0) => \out_valid1_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_out_valid1_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \i__carry_i_1__1_n_0\,
      S(0) => \i__carry_i_2__1_n_0\
    );
\out_valid2_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \out_valid2_inferred__1/i__carry_n_0\,
      CO(2) => \out_valid2_inferred__1/i__carry_n_1\,
      CO(1) => \out_valid2_inferred__1/i__carry_n_2\,
      CO(0) => \out_valid2_inferred__1/i__carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_out_valid2_inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_1_n_0\,
      S(2) => \i__carry_i_2_n_0\,
      S(1) => \i__carry_i_3_n_0\,
      S(0) => \i__carry_i_4_n_0\
    );
\out_valid2_inferred__1/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \out_valid2_inferred__1/i__carry_n_0\,
      CO(3 downto 2) => \NLW_out_valid2_inferred__1/i__carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => out_valid2,
      CO(0) => \out_valid2_inferred__1/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_out_valid2_inferred__1/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \i__carry__0_i_1_n_0\,
      S(0) => \i__carry__0_i_2_n_0\
    );
out_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \out_w0[31]_i_1_n_0\,
      Q => out_valid
    );
\out_w0[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(0),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(0),
      I4 => s0_w0(0),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[0]_i_1_n_0\
    );
\out_w0[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(10),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(10),
      I4 => s0_w0(10),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[10]_i_1_n_0\
    );
\out_w0[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(11),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(11),
      I4 => s0_w0(11),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[11]_i_1_n_0\
    );
\out_w0[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(12),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(12),
      I4 => s0_w0(12),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[12]_i_1_n_0\
    );
\out_w0[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(13),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(13),
      I4 => s0_w0(13),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[13]_i_1_n_0\
    );
\out_w0[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(14),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(14),
      I4 => s0_w0(14),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[14]_i_1_n_0\
    );
\out_w0[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(15),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(15),
      I4 => s0_w0(15),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[15]_i_1_n_0\
    );
\out_w0[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(16),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(16),
      I4 => s0_w0(16),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[16]_i_1_n_0\
    );
\out_w0[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(17),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(17),
      I4 => s0_w0(17),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[17]_i_1_n_0\
    );
\out_w0[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(18),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(18),
      I4 => s0_w0(18),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[18]_i_1_n_0\
    );
\out_w0[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(19),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(19),
      I4 => s0_w0(19),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[19]_i_1_n_0\
    );
\out_w0[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(1),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(1),
      I4 => s0_w0(1),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[1]_i_1_n_0\
    );
\out_w0[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(20),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(20),
      I4 => s0_w0(20),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[20]_i_1_n_0\
    );
\out_w0[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(21),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(21),
      I4 => s0_w0(21),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[21]_i_1_n_0\
    );
\out_w0[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(22),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(22),
      I4 => s0_w0(22),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[22]_i_1_n_0\
    );
\out_w0[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(23),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(23),
      I4 => s0_w0(23),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[23]_i_1_n_0\
    );
\out_w0[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(24),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(24),
      I4 => s0_w0(24),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[24]_i_1_n_0\
    );
\out_w0[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(25),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(25),
      I4 => s0_w0(25),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[25]_i_1_n_0\
    );
\out_w0[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(26),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(26),
      I4 => s0_w0(26),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[26]_i_1_n_0\
    );
\out_w0[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(27),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(27),
      I4 => s0_w0(27),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[27]_i_1_n_0\
    );
\out_w0[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(28),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(28),
      I4 => s0_w0(28),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[28]_i_1_n_0\
    );
\out_w0[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(29),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(29),
      I4 => s0_w0(29),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[29]_i_1_n_0\
    );
\out_w0[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(2),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(2),
      I4 => s0_w0(2),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[2]_i_1_n_0\
    );
\out_w0[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(30),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(30),
      I4 => s0_w0(30),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[30]_i_1_n_0\
    );
\out_w0[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F000000020002000"
    )
        port map (
      I0 => \out_w0[31]_i_3_n_0\,
      I1 => \out_valid1__0\,
      I2 => \out_w0[31]_i_5_n_0\,
      I3 => armed,
      I4 => out_valid0,
      I5 => \out_w0[31]_i_7_n_0\,
      O => \out_w0[31]_i_1_n_0\
    );
\out_w0[31]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \cnt_reg_n_0_[5]\,
      I1 => \cnt_reg_n_0_[4]\,
      I2 => \cnt_reg_n_0_[3]\,
      I3 => \cnt_reg_n_0_[1]\,
      I4 => \cnt_reg_n_0_[0]\,
      I5 => \cnt_reg_n_0_[2]\,
      O => \out_w0[31]_i_10_n_0\
    );
\out_w0[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(31),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(31),
      I4 => s0_w0(31),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[31]_i_2_n_0\
    );
\out_w0[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => \cnt[5]_i_4_n_0\,
      I1 => \out_valid1_inferred__0/i__carry__0_n_2\,
      I2 => rec_st(0),
      I3 => out_valid2,
      I4 => \out_w0[31]_i_10_n_0\,
      I5 => rec_st(1),
      O => \out_w0[31]_i_3_n_0\
    );
\out_w0[31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => last_flag,
      I1 => s0_info(0),
      O => \out_valid1__0\
    );
\out_w0[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E676FFFFFFFF6E67"
    )
        port map (
      I0 => sync_prev(1),
      I1 => sync2(1),
      I2 => sel_act(0),
      I3 => sel_act(1),
      I4 => sync2(0),
      I5 => sync_prev(0),
      O => \out_w0[31]_i_5_n_0\
    );
\out_w0[31]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55655A65A56AAA6A"
    )
        port map (
      I0 => last_flag,
      I1 => s1_info(0),
      I2 => sel_act(0),
      I3 => sel_act(1),
      I4 => s2_info(0),
      I5 => s0_info(0),
      O => out_valid0
    );
\out_w0[31]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => sel_act(0),
      I1 => sel_act(1),
      O => \out_w0[31]_i_7_n_0\
    );
\out_w0[31]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5D00"
    )
        port map (
      I0 => sel_act(1),
      I1 => rec_st(1),
      I2 => rec_st(0),
      I3 => sel_act(0),
      O => \out_w0[31]_i_8_n_0\
    );
\out_w0[31]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"19"
    )
        port map (
      I0 => sel_act(0),
      I1 => sel_act(1),
      I2 => rec_st(1),
      O => \out_w0[31]_i_9_n_0\
    );
\out_w0[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(3),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(3),
      I4 => s0_w0(3),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[3]_i_1_n_0\
    );
\out_w0[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(4),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(4),
      I4 => s0_w0(4),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[4]_i_1_n_0\
    );
\out_w0[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(5),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(5),
      I4 => s0_w0(5),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[5]_i_1_n_0\
    );
\out_w0[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(6),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(6),
      I4 => s0_w0(6),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[6]_i_1_n_0\
    );
\out_w0[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(7),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(7),
      I4 => s0_w0(7),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[7]_i_1_n_0\
    );
\out_w0[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(8),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(8),
      I4 => s0_w0(8),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[8]_i_1_n_0\
    );
\out_w0[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w0(9),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w0(9),
      I4 => s0_w0(9),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w0[9]_i_1_n_0\
    );
\out_w0_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[0]_i_1_n_0\,
      Q => out_w0(0)
    );
\out_w0_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[10]_i_1_n_0\,
      Q => out_w0(10)
    );
\out_w0_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[11]_i_1_n_0\,
      Q => out_w0(11)
    );
\out_w0_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[12]_i_1_n_0\,
      Q => out_w0(12)
    );
\out_w0_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[13]_i_1_n_0\,
      Q => out_w0(13)
    );
\out_w0_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[14]_i_1_n_0\,
      Q => out_w0(14)
    );
\out_w0_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[15]_i_1_n_0\,
      Q => out_w0(15)
    );
\out_w0_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[16]_i_1_n_0\,
      Q => out_w0(16)
    );
\out_w0_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[17]_i_1_n_0\,
      Q => out_w0(17)
    );
\out_w0_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[18]_i_1_n_0\,
      Q => out_w0(18)
    );
\out_w0_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[19]_i_1_n_0\,
      Q => out_w0(19)
    );
\out_w0_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[1]_i_1_n_0\,
      Q => out_w0(1)
    );
\out_w0_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[20]_i_1_n_0\,
      Q => out_w0(20)
    );
\out_w0_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[21]_i_1_n_0\,
      Q => out_w0(21)
    );
\out_w0_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[22]_i_1_n_0\,
      Q => out_w0(22)
    );
\out_w0_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[23]_i_1_n_0\,
      Q => out_w0(23)
    );
\out_w0_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[24]_i_1_n_0\,
      Q => out_w0(24)
    );
\out_w0_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[25]_i_1_n_0\,
      Q => out_w0(25)
    );
\out_w0_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[26]_i_1_n_0\,
      Q => out_w0(26)
    );
\out_w0_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[27]_i_1_n_0\,
      Q => out_w0(27)
    );
\out_w0_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[28]_i_1_n_0\,
      Q => out_w0(28)
    );
\out_w0_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[29]_i_1_n_0\,
      Q => out_w0(29)
    );
\out_w0_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[2]_i_1_n_0\,
      Q => out_w0(2)
    );
\out_w0_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[30]_i_1_n_0\,
      Q => out_w0(30)
    );
\out_w0_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[31]_i_2_n_0\,
      Q => out_w0(31)
    );
\out_w0_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[3]_i_1_n_0\,
      Q => out_w0(3)
    );
\out_w0_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[4]_i_1_n_0\,
      Q => out_w0(4)
    );
\out_w0_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[5]_i_1_n_0\,
      Q => out_w0(5)
    );
\out_w0_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[6]_i_1_n_0\,
      Q => out_w0(6)
    );
\out_w0_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[7]_i_1_n_0\,
      Q => out_w0(7)
    );
\out_w0_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[8]_i_1_n_0\,
      Q => out_w0(8)
    );
\out_w0_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w0[9]_i_1_n_0\,
      Q => out_w0(9)
    );
\out_w1[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(0),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(0),
      I4 => s0_w1(0),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(0)
    );
\out_w1[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(10),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(10),
      I4 => s0_w1(10),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(10)
    );
\out_w1[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(11),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(11),
      I4 => s0_w1(11),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(11)
    );
\out_w1[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(12),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(12),
      I4 => s0_w1(12),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(12)
    );
\out_w1[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(13),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(13),
      I4 => s0_w1(13),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(13)
    );
\out_w1[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(14),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(14),
      I4 => s0_w1(14),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(14)
    );
\out_w1[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(15),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(15),
      I4 => s0_w1(15),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(15)
    );
\out_w1[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(16),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(16),
      I4 => s0_w1(16),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(16)
    );
\out_w1[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(17),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(17),
      I4 => s0_w1(17),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(17)
    );
\out_w1[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(18),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(18),
      I4 => s0_w1(18),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(18)
    );
\out_w1[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(19),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(19),
      I4 => s0_w1(19),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(19)
    );
\out_w1[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(1),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(1),
      I4 => s0_w1(1),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(1)
    );
\out_w1[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(20),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(20),
      I4 => s0_w1(20),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(20)
    );
\out_w1[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(21),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(21),
      I4 => s0_w1(21),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(21)
    );
\out_w1[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(22),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(22),
      I4 => s0_w1(22),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(22)
    );
\out_w1[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(23),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(23),
      I4 => s0_w1(23),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(23)
    );
\out_w1[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(24),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(24),
      I4 => s0_w1(24),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(24)
    );
\out_w1[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(25),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(25),
      I4 => s0_w1(25),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(25)
    );
\out_w1[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(26),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(26),
      I4 => s0_w1(26),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(26)
    );
\out_w1[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(27),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(27),
      I4 => s0_w1(27),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(27)
    );
\out_w1[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(28),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(28),
      I4 => s0_w1(28),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(28)
    );
\out_w1[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(29),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(29),
      I4 => s0_w1(29),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(29)
    );
\out_w1[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(2),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(2),
      I4 => s0_w1(2),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(2)
    );
\out_w1[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(30),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(30),
      I4 => s0_w1(30),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(30)
    );
\out_w1[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(31),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(31),
      I4 => s0_w1(31),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(31)
    );
\out_w1[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(3),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(3),
      I4 => s0_w1(3),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(3)
    );
\out_w1[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(4),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(4),
      I4 => s0_w1(4),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(4)
    );
\out_w1[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(5),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(5),
      I4 => s0_w1(5),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(5)
    );
\out_w1[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(6),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(6),
      I4 => s0_w1(6),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(6)
    );
\out_w1[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(7),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(7),
      I4 => s0_w1(7),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(7)
    );
\out_w1[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(8),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(8),
      I4 => s0_w1(8),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(8)
    );
\out_w1[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w1(9),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w1(9),
      I4 => s0_w1(9),
      I5 => \out_w0[31]_i_9_n_0\,
      O => out_w10_in(9)
    );
\out_w1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(0),
      Q => out_w1(0)
    );
\out_w1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(10),
      Q => out_w1(10)
    );
\out_w1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(11),
      Q => out_w1(11)
    );
\out_w1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(12),
      Q => out_w1(12)
    );
\out_w1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(13),
      Q => out_w1(13)
    );
\out_w1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(14),
      Q => out_w1(14)
    );
\out_w1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(15),
      Q => out_w1(15)
    );
\out_w1_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(16),
      Q => out_w1(16)
    );
\out_w1_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(17),
      Q => out_w1(17)
    );
\out_w1_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(18),
      Q => out_w1(18)
    );
\out_w1_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(19),
      Q => out_w1(19)
    );
\out_w1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(1),
      Q => out_w1(1)
    );
\out_w1_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(20),
      Q => out_w1(20)
    );
\out_w1_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(21),
      Q => out_w1(21)
    );
\out_w1_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(22),
      Q => out_w1(22)
    );
\out_w1_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(23),
      Q => out_w1(23)
    );
\out_w1_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(24),
      Q => out_w1(24)
    );
\out_w1_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(25),
      Q => out_w1(25)
    );
\out_w1_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(26),
      Q => out_w1(26)
    );
\out_w1_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(27),
      Q => out_w1(27)
    );
\out_w1_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(28),
      Q => out_w1(28)
    );
\out_w1_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(29),
      Q => out_w1(29)
    );
\out_w1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(2),
      Q => out_w1(2)
    );
\out_w1_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(30),
      Q => out_w1(30)
    );
\out_w1_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(31),
      Q => out_w1(31)
    );
\out_w1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(3),
      Q => out_w1(3)
    );
\out_w1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(4),
      Q => out_w1(4)
    );
\out_w1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(5),
      Q => out_w1(5)
    );
\out_w1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(6),
      Q => out_w1(6)
    );
\out_w1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(7),
      Q => out_w1(7)
    );
\out_w1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(8),
      Q => out_w1(8)
    );
\out_w1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => out_w10_in(9),
      Q => out_w1(9)
    );
\out_w2[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(0),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(0),
      I4 => s0_w2(0),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[0]_i_1_n_0\
    );
\out_w2[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(10),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(10),
      I4 => s0_w2(10),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[10]_i_1_n_0\
    );
\out_w2[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(11),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(11),
      I4 => s0_w2(11),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[11]_i_1_n_0\
    );
\out_w2[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(12),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(12),
      I4 => s0_w2(12),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[12]_i_1_n_0\
    );
\out_w2[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(13),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(13),
      I4 => s0_w2(13),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[13]_i_1_n_0\
    );
\out_w2[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(14),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(14),
      I4 => s0_w2(14),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[14]_i_1_n_0\
    );
\out_w2[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(15),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(15),
      I4 => s0_w2(15),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[15]_i_1_n_0\
    );
\out_w2[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(16),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(16),
      I4 => s0_w2(16),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[16]_i_1_n_0\
    );
\out_w2[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(17),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(17),
      I4 => s0_w2(17),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[17]_i_1_n_0\
    );
\out_w2[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(18),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(18),
      I4 => s0_w2(18),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[18]_i_1_n_0\
    );
\out_w2[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(19),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(19),
      I4 => s0_w2(19),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[19]_i_1_n_0\
    );
\out_w2[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(1),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(1),
      I4 => s0_w2(1),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[1]_i_1_n_0\
    );
\out_w2[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(20),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(20),
      I4 => s0_w2(20),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[20]_i_1_n_0\
    );
\out_w2[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(21),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(21),
      I4 => s0_w2(21),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[21]_i_1_n_0\
    );
\out_w2[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(22),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(22),
      I4 => s0_w2(22),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[22]_i_1_n_0\
    );
\out_w2[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(23),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(23),
      I4 => s0_w2(23),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[23]_i_1_n_0\
    );
\out_w2[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(24),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(24),
      I4 => s0_w2(24),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[24]_i_1_n_0\
    );
\out_w2[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(25),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(25),
      I4 => s0_w2(25),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[25]_i_1_n_0\
    );
\out_w2[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(26),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(26),
      I4 => s0_w2(26),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[26]_i_1_n_0\
    );
\out_w2[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(27),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(27),
      I4 => s0_w2(27),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[27]_i_1_n_0\
    );
\out_w2[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(28),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(28),
      I4 => s0_w2(28),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[28]_i_1_n_0\
    );
\out_w2[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(29),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(29),
      I4 => s0_w2(29),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[29]_i_1_n_0\
    );
\out_w2[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(2),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(2),
      I4 => s0_w2(2),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[2]_i_1_n_0\
    );
\out_w2[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(30),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(30),
      I4 => s0_w2(30),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[30]_i_1_n_0\
    );
\out_w2[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(31),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(31),
      I4 => s0_w2(31),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[31]_i_1_n_0\
    );
\out_w2[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(3),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(3),
      I4 => s0_w2(3),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[3]_i_1_n_0\
    );
\out_w2[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(4),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(4),
      I4 => s0_w2(4),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[4]_i_1_n_0\
    );
\out_w2[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(5),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(5),
      I4 => s0_w2(5),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[5]_i_1_n_0\
    );
\out_w2[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(6),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(6),
      I4 => s0_w2(6),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[6]_i_1_n_0\
    );
\out_w2[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(7),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(7),
      I4 => s0_w2(7),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[7]_i_1_n_0\
    );
\out_w2[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(8),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(8),
      I4 => s0_w2(8),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[8]_i_1_n_0\
    );
\out_w2[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \out_w0[31]_i_8_n_0\,
      I1 => s1_w2(9),
      I2 => \out_info[3]_i_1_n_0\,
      I3 => s2_w2(9),
      I4 => s0_w2(9),
      I5 => \out_w0[31]_i_9_n_0\,
      O => \out_w2[9]_i_1_n_0\
    );
\out_w2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[0]_i_1_n_0\,
      Q => out_w2(0)
    );
\out_w2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[10]_i_1_n_0\,
      Q => out_w2(10)
    );
\out_w2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[11]_i_1_n_0\,
      Q => out_w2(11)
    );
\out_w2_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[12]_i_1_n_0\,
      Q => out_w2(12)
    );
\out_w2_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[13]_i_1_n_0\,
      Q => out_w2(13)
    );
\out_w2_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[14]_i_1_n_0\,
      Q => out_w2(14)
    );
\out_w2_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[15]_i_1_n_0\,
      Q => out_w2(15)
    );
\out_w2_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[16]_i_1_n_0\,
      Q => out_w2(16)
    );
\out_w2_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[17]_i_1_n_0\,
      Q => out_w2(17)
    );
\out_w2_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[18]_i_1_n_0\,
      Q => out_w2(18)
    );
\out_w2_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[19]_i_1_n_0\,
      Q => out_w2(19)
    );
\out_w2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[1]_i_1_n_0\,
      Q => out_w2(1)
    );
\out_w2_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[20]_i_1_n_0\,
      Q => out_w2(20)
    );
\out_w2_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[21]_i_1_n_0\,
      Q => out_w2(21)
    );
\out_w2_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[22]_i_1_n_0\,
      Q => out_w2(22)
    );
\out_w2_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[23]_i_1_n_0\,
      Q => out_w2(23)
    );
\out_w2_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[24]_i_1_n_0\,
      Q => out_w2(24)
    );
\out_w2_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[25]_i_1_n_0\,
      Q => out_w2(25)
    );
\out_w2_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[26]_i_1_n_0\,
      Q => out_w2(26)
    );
\out_w2_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[27]_i_1_n_0\,
      Q => out_w2(27)
    );
\out_w2_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[28]_i_1_n_0\,
      Q => out_w2(28)
    );
\out_w2_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[29]_i_1_n_0\,
      Q => out_w2(29)
    );
\out_w2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[2]_i_1_n_0\,
      Q => out_w2(2)
    );
\out_w2_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[30]_i_1_n_0\,
      Q => out_w2(30)
    );
\out_w2_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[31]_i_1_n_0\,
      Q => out_w2(31)
    );
\out_w2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[3]_i_1_n_0\,
      Q => out_w2(3)
    );
\out_w2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[4]_i_1_n_0\,
      Q => out_w2(4)
    );
\out_w2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[5]_i_1_n_0\,
      Q => out_w2(5)
    );
\out_w2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[6]_i_1_n_0\,
      Q => out_w2(6)
    );
\out_w2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[7]_i_1_n_0\,
      Q => out_w2(7)
    );
\out_w2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[8]_i_1_n_0\,
      Q => out_w2(8)
    );
\out_w2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \out_w0[31]_i_1_n_0\,
      CLR => rst,
      D => \out_w2[9]_i_1_n_0\,
      Q => out_w2(9)
    );
\sel_act[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ACCC"
    )
        port map (
      I0 => sync2(0),
      I1 => sel_act(0),
      I2 => armed,
      I3 => \sel_act[1]_i_2_n_0\,
      O => \sel_act[0]_i_1_n_0\
    );
\sel_act[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ACCC"
    )
        port map (
      I0 => sync2(1),
      I1 => sel_act(1),
      I2 => armed,
      I3 => \sel_act[1]_i_2_n_0\,
      O => \sel_act[1]_i_1_n_0\
    );
\sel_act[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => sync2(0),
      I1 => sync_prev(0),
      I2 => sync2(1),
      I3 => sync_prev(1),
      O => \sel_act[1]_i_2_n_0\
    );
\sel_act_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \sel_act[0]_i_1_n_0\,
      Q => sel_act(0)
    );
\sel_act_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \sel_act[1]_i_1_n_0\,
      Q => sel_act(1)
    );
\sync1_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sel(0),
      Q => sync1(0)
    );
\sync1_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sel(1),
      Q => sync1(1)
    );
\sync2_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sync1(0),
      Q => sync2(0)
    );
\sync2_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sync1(1),
      Q => sync2(1)
    );
\sync_prev_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sync2(0),
      Q => sync_prev(0)
    );
\sync_prev_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => sync2(1),
      Q => sync_prev(1)
    );
toggle_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \out_w0[31]_i_1_n_0\,
      I1 => toggle,
      O => toggle_i_1_n_0
    );
toggle_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => toggle_i_1_n_0,
      Q => toggle
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_sample_mux_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_sample_mux_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_sample_mux_0_0 : entity is "design_1_sample_mux_0_0,sample_mux,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_sample_mux_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_sample_mux_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of design_1_sample_mux_0_0 : entity is "sample_mux,Vivado 2026.1";
end design_1_sample_mux_0_0;

architecture STRUCTURE of design_1_sample_mux_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
U0: entity work.design_1_sample_mux_0_0_sample_mux
     port map (
      clk => clk,
      out_info(31 downto 0) => out_info(31 downto 0),
      out_ts(31 downto 0) => out_ts(31 downto 0),
      out_valid => out_valid,
      out_w0(31 downto 0) => out_w0(31 downto 0),
      out_w1(31 downto 0) => out_w1(31 downto 0),
      out_w2(31 downto 0) => out_w2(31 downto 0),
      rst => rst,
      s0_info(29 downto 2) => s0_info(31 downto 4),
      s0_info(1 downto 0) => s0_info(1 downto 0),
      s0_ts(31 downto 0) => s0_ts(31 downto 0),
      s0_w0(31 downto 0) => s0_w0(31 downto 0),
      s0_w1(31 downto 0) => s0_w1(31 downto 0),
      s0_w2(31 downto 0) => s0_w2(31 downto 0),
      s1_info(29 downto 2) => s1_info(31 downto 4),
      s1_info(1 downto 0) => s1_info(1 downto 0),
      s1_ts(31 downto 0) => s1_ts(31 downto 0),
      s1_w0(31 downto 0) => s1_w0(31 downto 0),
      s1_w1(31 downto 0) => s1_w1(31 downto 0),
      s1_w2(31 downto 0) => s1_w2(31 downto 0),
      s2_info(29 downto 2) => s2_info(31 downto 4),
      s2_info(1 downto 0) => s2_info(1 downto 0),
      s2_ts(31 downto 0) => s2_ts(31 downto 0),
      s2_w0(31 downto 0) => s2_w0(31 downto 0),
      s2_w1(31 downto 0) => s2_w1(31 downto 0),
      s2_w2(31 downto 0) => s2_w2(31 downto 0),
      sel(1 downto 0) => sel(1 downto 0)
    );
end STRUCTURE;
