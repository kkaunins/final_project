-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Thu Dec 17 13:16:39 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_CTRL_0_0/design_1_CTRL_0_0_sim_netlist.vhdl
-- Design      : design_1_CTRL_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_CTRL_0_0_CTRL is
  port (
    frame_done : out STD_LOGIC;
    conf_flag_reg_0 : out STD_LOGIC;
    data1 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    MOSI : out STD_LOGIC;
    SCLK : out STD_LOGIC;
    cs : out STD_LOGIC;
    data_ready : out STD_LOGIC;
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    nbytes : in STD_LOGIC_VECTOR ( 3 downto 0 );
    MISO : in STD_LOGIC;
    en : in STD_LOGIC;
    addr1 : in STD_LOGIC_VECTOR ( 6 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_CTRL_0_0_CTRL : entity is "CTRL";
end design_1_CTRL_0_0_CTRL;

architecture STRUCTURE of design_1_CTRL_0_0_CTRL is
  signal \FSM_onehot_current_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[4]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[5]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[6]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[7]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[8]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[9]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[9]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[9]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[9]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[4]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[6]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[7]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[9]\ : STD_LOGIC;
  signal SCLK_INST_0_i_1_n_0 : STD_LOGIC;
  signal addr_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \addr_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal addr_reg_conf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \addr_reg_conf[0]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[10]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[11]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[12]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[13]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[14]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[15]_i_2_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[2]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[4]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[5]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[6]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[7]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[8]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf[9]_i_1_n_0\ : STD_LOGIC;
  signal byte_cnt : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \byte_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \byte_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \byte_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \byte_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal byte_cnt_2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal byte_flag : STD_LOGIC;
  signal byte_flag_reg_n_0 : STD_LOGIC;
  signal conf_flag_i_1_n_0 : STD_LOGIC;
  signal conf_flag_i_2_n_0 : STD_LOGIC;
  signal \^conf_flag_reg_0\ : STD_LOGIC;
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[1]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_2_n_0\ : STD_LOGIC;
  signal count_conf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \count_conf[0]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[1]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[2]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[3]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg_n_0_[0]\ : STD_LOGIC;
  signal \count_reg_n_0_[1]\ : STD_LOGIC;
  signal \count_reg_n_0_[2]\ : STD_LOGIC;
  signal \^data1\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal data_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^frame_done\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal in17 : STD_LOGIC_VECTOR ( 11 downto 1 );
  signal in24 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal in26 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \init_step[0]_i_1_n_0\ : STD_LOGIC;
  signal \init_step[1]_i_1_n_0\ : STD_LOGIC;
  signal n_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal n_reg_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_0_in_1 : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal wait_cnt : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \wait_cnt0_carry__0_n_0\ : STD_LOGIC;
  signal \wait_cnt0_carry__0_n_1\ : STD_LOGIC;
  signal \wait_cnt0_carry__0_n_2\ : STD_LOGIC;
  signal \wait_cnt0_carry__0_n_3\ : STD_LOGIC;
  signal \wait_cnt0_carry__1_n_2\ : STD_LOGIC;
  signal \wait_cnt0_carry__1_n_3\ : STD_LOGIC;
  signal wait_cnt0_carry_n_0 : STD_LOGIC;
  signal wait_cnt0_carry_n_1 : STD_LOGIC;
  signal wait_cnt0_carry_n_2 : STD_LOGIC;
  signal wait_cnt0_carry_n_3 : STD_LOGIC;
  signal \wait_cnt0_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \wait_cnt0_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \wait_cnt0_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \wait_cnt0_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \wait_cnt0_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \wait_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[10]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[11]_i_2_n_0\ : STD_LOGIC;
  signal \wait_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[8]_i_1_n_0\ : STD_LOGIC;
  signal \wait_cnt[9]_i_1_n_0\ : STD_LOGIC;
  signal wait_cnt_3 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_wait_cnt0_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_wait_cnt0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_wait_cnt0_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_wait_cnt0_inferred__0/i__carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_wait_cnt0_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[1]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[2]_i_4\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[9]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[9]_i_3\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[0]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[10]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[1]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[2]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[3]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[4]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[5]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[6]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[7]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[8]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[9]\ : label is "s3:00010000000,s4:00100000000,s2:00001000000,s_conf_3:00000010000,s1:00000100000,s0:00000000001,s_conf_w:00000000010,s_conf_2:00000001000,s6:10000000000,s_conf_1:00000000100,s5:01000000000";
  attribute SOFT_HLUTNM of MOSI_INST_0 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of SCLK_INST_0_i_1 : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \addr_reg[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \addr_reg[7]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \addr_reg_conf[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \addr_reg_conf[10]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \addr_reg_conf[11]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \addr_reg_conf[13]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \addr_reg_conf[14]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_reg_conf[15]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \addr_reg_conf[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \addr_reg_conf[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_reg_conf[3]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \addr_reg_conf[4]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \addr_reg_conf[5]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \addr_reg_conf[7]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \addr_reg_conf[9]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \byte_cnt[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \byte_cnt[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \byte_cnt[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \byte_cnt[3]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of byte_flag_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of conf_flag_i_1 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \count[2]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count_conf[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count_conf[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of data_ready_INST_0 : label is "soft_lutpair10";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of wait_cnt0_carry : label is 35;
  attribute ADDER_THRESHOLD of \wait_cnt0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \wait_cnt0_carry__1\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \wait_cnt0_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \wait_cnt0_inferred__0/i__carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \wait_cnt[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \wait_cnt[10]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \wait_cnt[11]_i_2\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \wait_cnt[2]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \wait_cnt[3]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \wait_cnt[4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \wait_cnt[5]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \wait_cnt[6]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \wait_cnt[7]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \wait_cnt[8]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \wait_cnt[9]_i_1\ : label is "soft_lutpair18";
begin
  conf_flag_reg_0 <= \^conf_flag_reg_0\;
  data1(7 downto 0) <= \^data1\(7 downto 0);
  frame_done <= \^frame_done\;
\FSM_onehot_current_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFAEAEAEAEAEAEAE"
    )
        port map (
      I0 => \^frame_done\,
      I1 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I2 => en,
      I3 => p_0_in(0),
      I4 => p_0_in(1),
      I5 => conf_flag_i_2_n_0,
      O => \FSM_onehot_current_state[0]_i_1_n_0\
    );
\FSM_onehot_current_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF8F888888"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_current_state[2]_i_2_n_0\,
      I2 => \^conf_flag_reg_0\,
      I3 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I4 => en,
      I5 => \FSM_onehot_current_state[1]_i_2_n_0\,
      O => \FSM_onehot_current_state[1]_i_1_n_0\
    );
\FSM_onehot_current_state[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2A"
    )
        port map (
      I0 => conf_flag_i_2_n_0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      O => \FSM_onehot_current_state[1]_i_2_n_0\
    );
\FSM_onehot_current_state[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_current_state[2]_i_2_n_0\,
      O => \FSM_onehot_current_state[2]_i_1_n_0\
    );
\FSM_onehot_current_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFEFF"
    )
        port map (
      I0 => \FSM_onehot_current_state[2]_i_3_n_0\,
      I1 => wait_cnt(5),
      I2 => wait_cnt(4),
      I3 => wait_cnt(8),
      I4 => wait_cnt(9),
      I5 => \FSM_onehot_current_state[2]_i_4_n_0\,
      O => \FSM_onehot_current_state[2]_i_2_n_0\
    );
\FSM_onehot_current_state[2]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFFF"
    )
        port map (
      I0 => wait_cnt(11),
      I1 => wait_cnt(10),
      I2 => wait_cnt(7),
      I3 => wait_cnt(6),
      O => \FSM_onehot_current_state[2]_i_3_n_0\
    );
\FSM_onehot_current_state[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => wait_cnt(1),
      I1 => wait_cnt(0),
      I2 => wait_cnt(2),
      I3 => wait_cnt(3),
      O => \FSM_onehot_current_state[2]_i_4_n_0\
    );
\FSM_onehot_current_state[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF2AAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => p_0_in(5),
      I2 => p_0_in(3),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => \FSM_onehot_current_state_reg_n_0_[2]\,
      O => \FSM_onehot_current_state[3]_i_1_n_0\
    );
\FSM_onehot_current_state[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ECCCCCCC0CCCCCCC"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I2 => p_0_in(5),
      I3 => p_0_in(3),
      I4 => p_0_in(4),
      I5 => p_0_in(2),
      O => \FSM_onehot_current_state[4]_i_1_n_0\
    );
\FSM_onehot_current_state[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => \^conf_flag_reg_0\,
      I2 => en,
      O => \FSM_onehot_current_state[5]_i_1_n_0\
    );
\FSM_onehot_current_state[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF2AAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => n_reg_0(0),
      O => \FSM_onehot_current_state[6]_i_1_n_0\
    );
\FSM_onehot_current_state[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAA2AAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[6]\,
      O => \FSM_onehot_current_state[7]_i_1_n_0\
    );
\FSM_onehot_current_state[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF800080008000"
    )
        port map (
      I0 => \count_reg_n_0_[1]\,
      I1 => \count_reg_n_0_[0]\,
      I2 => \count_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I4 => data_reg(0),
      I5 => \FSM_onehot_current_state[9]_i_2_n_0\,
      O => \FSM_onehot_current_state[8]_i_1_n_0\
    );
\FSM_onehot_current_state[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_reg(0),
      I1 => \FSM_onehot_current_state[9]_i_2_n_0\,
      O => \FSM_onehot_current_state[9]_i_1_n_0\
    );
\FSM_onehot_current_state[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEFFEFEEFFFFF"
    )
        port map (
      I0 => \FSM_onehot_current_state[9]_i_3_n_0\,
      I1 => \FSM_onehot_current_state[9]_i_4_n_0\,
      I2 => n_reg(1),
      I3 => byte_cnt(1),
      I4 => byte_cnt(0),
      I5 => n_reg(0),
      O => \FSM_onehot_current_state[9]_i_2_n_0\
    );
\FSM_onehot_current_state[9]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \count_reg_n_0_[1]\,
      I1 => \count_reg_n_0_[0]\,
      I2 => \count_reg_n_0_[2]\,
      O => \FSM_onehot_current_state[9]_i_3_n_0\
    );
\FSM_onehot_current_state[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D56ABFFFBFFFD56A"
    )
        port map (
      I0 => n_reg(2),
      I1 => byte_cnt(0),
      I2 => byte_cnt(1),
      I3 => byte_cnt(2),
      I4 => byte_cnt(3),
      I5 => n_reg(3),
      O => \FSM_onehot_current_state[9]_i_4_n_0\
    );
\FSM_onehot_current_state_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_current_state[0]_i_1_n_0\,
      PRE => rst,
      Q => \FSM_onehot_current_state_reg_n_0_[0]\
    );
\FSM_onehot_current_state_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state_reg_n_0_[9]\,
      Q => \^frame_done\
    );
\FSM_onehot_current_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[1]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[1]\
    );
\FSM_onehot_current_state_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[2]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[2]\
    );
\FSM_onehot_current_state_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[3]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[3]\
    );
\FSM_onehot_current_state_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[4]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[4]\
    );
\FSM_onehot_current_state_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[5]_i_1_n_0\,
      Q => n_reg_0(0)
    );
\FSM_onehot_current_state_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[6]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[6]\
    );
\FSM_onehot_current_state_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[7]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[7]\
    );
\FSM_onehot_current_state_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[8]_i_1_n_0\,
      Q => data_reg(0)
    );
\FSM_onehot_current_state_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[9]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[9]\
    );
MOSI_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => p_0_in_1,
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => p_1_in,
      O => MOSI
    );
SCLK_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFCFFFCFFFFFFFE"
    )
        port map (
      I0 => SCLK_INST_0_i_1_n_0,
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \^frame_done\,
      I3 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I5 => clk,
      O => SCLK
    );
SCLK_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I1 => data_reg(0),
      O => SCLK_INST_0_i_1_n_0
    );
\addr_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => n_reg_0(0),
      I1 => addr1(0),
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[0]_i_1_n_0\
    );
\addr_reg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(1),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(1),
      O => \addr_reg[1]_i_1_n_0\
    );
\addr_reg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(2),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(2),
      O => \addr_reg[2]_i_1_n_0\
    );
\addr_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(3),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(3),
      O => \addr_reg[3]_i_1_n_0\
    );
\addr_reg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(4),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(4),
      O => \addr_reg[4]_i_1_n_0\
    );
\addr_reg[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(5),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(5),
      O => \addr_reg[5]_i_1_n_0\
    );
\addr_reg[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => in26(6),
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => n_reg_0(0),
      I4 => addr1(6),
      O => \addr_reg[6]_i_1_n_0\
    );
\addr_reg[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I1 => n_reg_0(0),
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => addr_reg(0)
    );
\addr_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => n_reg_0(0),
      I1 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I2 => in26(7),
      O => \addr_reg[7]_i_2_n_0\
    );
\addr_reg_conf[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      O => \addr_reg_conf[0]_i_1_n_0\
    );
\addr_reg_conf[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(10),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[10]_i_1_n_0\
    );
\addr_reg_conf[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(11),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[11]_i_1_n_0\
    );
\addr_reg_conf[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => in24(12),
      I1 => \FSM_onehot_current_state_reg_n_0_[2]\,
      O => \addr_reg_conf[12]_i_1_n_0\
    );
\addr_reg_conf[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(13),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[13]_i_1_n_0\
    );
\addr_reg_conf[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(14),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[14]_i_1_n_0\
    );
\addr_reg_conf[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => addr_reg_conf(0)
    );
\addr_reg_conf[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(15),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[15]_i_2_n_0\
    );
\addr_reg_conf[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => in24(1),
      O => \addr_reg_conf[1]_i_1_n_0\
    );
\addr_reg_conf[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => p_0_in(0),
      I2 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I3 => in24(2),
      O => \addr_reg_conf[2]_i_1_n_0\
    );
\addr_reg_conf[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => in24(3),
      O => \addr_reg_conf[3]_i_1_n_0\
    );
\addr_reg_conf[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => in24(4),
      O => \addr_reg_conf[4]_i_1_n_0\
    );
\addr_reg_conf[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => in24(5),
      O => \addr_reg_conf[5]_i_1_n_0\
    );
\addr_reg_conf[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFA8A8A8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I4 => in24(6),
      O => \addr_reg_conf[6]_i_1_n_0\
    );
\addr_reg_conf[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => in24(7),
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \addr_reg_conf[7]_i_1_n_0\
    );
\addr_reg_conf[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF808080"
    )
        port map (
      I0 => p_0_in(0),
      I1 => p_0_in(1),
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I4 => in24(8),
      O => \addr_reg_conf[8]_i_1_n_0\
    );
\addr_reg_conf[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F444"
    )
        port map (
      I0 => p_0_in(1),
      I1 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I3 => in24(9),
      O => \addr_reg_conf[9]_i_1_n_0\
    );
\addr_reg_conf_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      D => \addr_reg_conf[0]_i_1_n_0\,
      PRE => rst,
      Q => in24(1)
    );
\addr_reg_conf_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[10]_i_1_n_0\,
      Q => in24(11)
    );
\addr_reg_conf_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[11]_i_1_n_0\,
      Q => in24(12)
    );
\addr_reg_conf_reg[12]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      D => \addr_reg_conf[12]_i_1_n_0\,
      PRE => rst,
      Q => in24(13)
    );
\addr_reg_conf_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[13]_i_1_n_0\,
      Q => in24(14)
    );
\addr_reg_conf_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[14]_i_1_n_0\,
      Q => in24(15)
    );
\addr_reg_conf_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[15]_i_2_n_0\,
      Q => p_0_in_1
    );
\addr_reg_conf_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[1]_i_1_n_0\,
      Q => in24(2)
    );
\addr_reg_conf_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[2]_i_1_n_0\,
      Q => in24(3)
    );
\addr_reg_conf_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[3]_i_1_n_0\,
      Q => in24(4)
    );
\addr_reg_conf_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[4]_i_1_n_0\,
      Q => in24(5)
    );
\addr_reg_conf_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[5]_i_1_n_0\,
      Q => in24(6)
    );
\addr_reg_conf_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[6]_i_1_n_0\,
      Q => in24(7)
    );
\addr_reg_conf_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[7]_i_1_n_0\,
      Q => in24(8)
    );
\addr_reg_conf_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      CLR => rst,
      D => \addr_reg_conf[8]_i_1_n_0\,
      Q => in24(9)
    );
\addr_reg_conf_reg[9]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => addr_reg_conf(0),
      D => \addr_reg_conf[9]_i_1_n_0\,
      PRE => rst,
      Q => in24(10)
    );
\addr_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[0]_i_1_n_0\,
      Q => in26(1)
    );
\addr_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[1]_i_1_n_0\,
      Q => in26(2)
    );
\addr_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[2]_i_1_n_0\,
      Q => in26(3)
    );
\addr_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[3]_i_1_n_0\,
      Q => in26(4)
    );
\addr_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[4]_i_1_n_0\,
      Q => in26(5)
    );
\addr_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[5]_i_1_n_0\,
      Q => in26(6)
    );
\addr_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[6]_i_1_n_0\,
      Q => in26(7)
    );
\addr_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[7]_i_2_n_0\,
      Q => p_1_in
    );
\byte_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_reg(0),
      I1 => byte_cnt(0),
      O => \byte_cnt[0]_i_1_n_0\
    );
\byte_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => byte_cnt(1),
      I1 => byte_cnt(0),
      I2 => data_reg(0),
      O => \byte_cnt[1]_i_1_n_0\
    );
\byte_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6A00"
    )
        port map (
      I0 => byte_cnt(2),
      I1 => byte_cnt(0),
      I2 => byte_cnt(1),
      I3 => data_reg(0),
      O => \byte_cnt[2]_i_1_n_0\
    );
\byte_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF8000"
    )
        port map (
      I0 => \count_reg_n_0_[1]\,
      I1 => \count_reg_n_0_[0]\,
      I2 => \count_reg_n_0_[2]\,
      I3 => data_reg(0),
      I4 => n_reg_0(0),
      O => byte_cnt_2(0)
    );
\byte_cnt[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAA0000"
    )
        port map (
      I0 => byte_cnt(3),
      I1 => byte_cnt(2),
      I2 => byte_cnt(1),
      I3 => byte_cnt(0),
      I4 => data_reg(0),
      O => \byte_cnt[3]_i_2_n_0\
    );
\byte_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => byte_cnt_2(0),
      CLR => rst,
      D => \byte_cnt[0]_i_1_n_0\,
      Q => byte_cnt(0)
    );
\byte_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => byte_cnt_2(0),
      CLR => rst,
      D => \byte_cnt[1]_i_1_n_0\,
      Q => byte_cnt(1)
    );
\byte_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => byte_cnt_2(0),
      CLR => rst,
      D => \byte_cnt[2]_i_1_n_0\,
      Q => byte_cnt(2)
    );
\byte_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => byte_cnt_2(0),
      CLR => rst,
      D => \byte_cnt[3]_i_2_n_0\,
      Q => byte_cnt(3)
    );
byte_flag_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => data_reg(0),
      I1 => \count_reg_n_0_[2]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[1]\,
      O => byte_flag
    );
byte_flag_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => byte_flag,
      Q => byte_flag_reg_n_0
    );
conf_flag_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF80"
    )
        port map (
      I0 => p_0_in(0),
      I1 => p_0_in(1),
      I2 => conf_flag_i_2_n_0,
      I3 => \^conf_flag_reg_0\,
      O => conf_flag_i_1_n_0
    );
conf_flag_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => p_0_in(2),
      I2 => p_0_in(4),
      I3 => p_0_in(3),
      I4 => p_0_in(5),
      O => conf_flag_i_2_n_0
    );
conf_flag_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => conf_flag_i_1_n_0,
      Q => \^conf_flag_reg_0\
    );
\count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0001FEFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I2 => data_reg(0),
      I3 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I4 => \count_reg_n_0_[0]\,
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55545557AAA8AAA8"
    )
        port map (
      I0 => \count_reg_n_0_[0]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => data_reg(0),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I5 => \count_reg_n_0_[1]\,
      O => \count[1]_i_1_n_0\
    );
\count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"707F8080"
    )
        port map (
      I0 => \count_reg_n_0_[0]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count[2]_i_2_n_0\,
      I3 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I4 => \count_reg_n_0_[2]\,
      O => \count[2]_i_1_n_0\
    );
\count[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => data_reg(0),
      I1 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[7]\,
      O => \count[2]_i_2_n_0\
    );
\count_conf[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => p_0_in(2),
      O => \count_conf[0]_i_1_n_0\
    );
\count_conf[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0EE0"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      O => \count_conf[1]_i_1_n_0\
    );
\count_conf[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0EE0E0E0"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => p_0_in(4),
      I3 => p_0_in(3),
      I4 => p_0_in(2),
      O => \count_conf[2]_i_1_n_0\
    );
\count_conf[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => count_conf(0)
    );
\count_conf[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0EE0E0E0E0E0E0E0"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => p_0_in(5),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(3),
      O => \count_conf[3]_i_2_n_0\
    );
\count_conf_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[0]_i_1_n_0\,
      Q => p_0_in(2)
    );
\count_conf_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[1]_i_1_n_0\,
      Q => p_0_in(3)
    );
\count_conf_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[2]_i_1_n_0\,
      Q => p_0_in(4)
    );
\count_conf_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[3]_i_2_n_0\,
      Q => p_0_in(5)
    );
\count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[0]_i_1_n_0\,
      Q => \count_reg_n_0_[0]\
    );
\count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[1]_i_1_n_0\,
      Q => \count_reg_n_0_[1]\
    );
\count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[2]_i_1_n_0\,
      Q => \count_reg_n_0_[2]\
    );
cs_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \^frame_done\,
      I3 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[1]\,
      O => cs
    );
data_ready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => data_reg(0),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => byte_flag_reg_n_0,
      O => data_ready
    );
\data_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => MISO,
      Q => \^data1\(0)
    );
\data_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(0),
      Q => \^data1\(1)
    );
\data_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(1),
      Q => \^data1\(2)
    );
\data_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(2),
      Q => \^data1\(3)
    );
\data_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(3),
      Q => \^data1\(4)
    );
\data_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(4),
      Q => \^data1\(5)
    );
\data_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(5),
      Q => \^data1\(6)
    );
\data_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \^data1\(6),
      Q => \^data1\(7)
    );
\i__carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wait_cnt(11),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wait_cnt(9),
      I1 => wait_cnt(8),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => wait_cnt(11),
      I1 => wait_cnt(10),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wait_cnt(3),
      I1 => wait_cnt(2),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => wait_cnt(8),
      I1 => wait_cnt(9),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => wait_cnt(7),
      I1 => wait_cnt(6),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wait_cnt(5),
      I1 => wait_cnt(4),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => wait_cnt(2),
      I1 => wait_cnt(3),
      O => \i__carry_i_6_n_0\
    );
\init_step[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAA00AACF20CF20"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \^conf_flag_reg_0\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I3 => p_0_in(0),
      I4 => p_0_in(1),
      I5 => conf_flag_i_2_n_0,
      O => \init_step[0]_i_1_n_0\
    );
\init_step[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAAAA00CFEF2000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \^conf_flag_reg_0\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I3 => p_0_in(0),
      I4 => p_0_in(1),
      I5 => conf_flag_i_2_n_0,
      O => \init_step[1]_i_1_n_0\
    );
\init_step_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \init_step[0]_i_1_n_0\,
      Q => p_0_in(0)
    );
\init_step_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \init_step[1]_i_1_n_0\,
      Q => p_0_in(1)
    );
\n_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => n_reg_0(0),
      CLR => rst,
      D => nbytes(0),
      Q => n_reg(0)
    );
\n_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => n_reg_0(0),
      CLR => rst,
      D => nbytes(1),
      Q => n_reg(1)
    );
\n_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => n_reg_0(0),
      CLR => rst,
      D => nbytes(2),
      Q => n_reg(2)
    );
\n_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => n_reg_0(0),
      CLR => rst,
      D => nbytes(3),
      Q => n_reg(3)
    );
wait_cnt0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => wait_cnt0_carry_n_0,
      CO(2) => wait_cnt0_carry_n_1,
      CO(1) => wait_cnt0_carry_n_2,
      CO(0) => wait_cnt0_carry_n_3,
      CYINIT => wait_cnt(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in17(4 downto 1),
      S(3 downto 0) => wait_cnt(4 downto 1)
    );
\wait_cnt0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => wait_cnt0_carry_n_0,
      CO(3) => \wait_cnt0_carry__0_n_0\,
      CO(2) => \wait_cnt0_carry__0_n_1\,
      CO(1) => \wait_cnt0_carry__0_n_2\,
      CO(0) => \wait_cnt0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in17(8 downto 5),
      S(3 downto 0) => wait_cnt(8 downto 5)
    );
\wait_cnt0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wait_cnt0_carry__0_n_0\,
      CO(3 downto 2) => \NLW_wait_cnt0_carry__1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \wait_cnt0_carry__1_n_2\,
      CO(0) => \wait_cnt0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_wait_cnt0_carry__1_O_UNCONNECTED\(3),
      O(2 downto 0) => in17(11 downto 9),
      S(3) => '0',
      S(2 downto 0) => wait_cnt(11 downto 9)
    );
\wait_cnt0_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \wait_cnt0_inferred__0/i__carry_n_0\,
      CO(2) => \wait_cnt0_inferred__0/i__carry_n_1\,
      CO(1) => \wait_cnt0_inferred__0/i__carry_n_2\,
      CO(0) => \wait_cnt0_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__0_n_0\,
      DI(2 downto 1) => B"10",
      DI(0) => \i__carry_i_2__0_n_0\,
      O(3 downto 0) => \NLW_wait_cnt0_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3_n_0\,
      S(2) => \i__carry_i_4_n_0\,
      S(1) => \i__carry_i_5_n_0\,
      S(0) => \i__carry_i_6_n_0\
    );
\wait_cnt0_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \wait_cnt0_inferred__0/i__carry_n_0\,
      CO(3 downto 1) => \NLW_wait_cnt0_inferred__0/i__carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \wait_cnt0_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \i__carry_i_1_n_0\,
      O(3 downto 0) => \NLW_wait_cnt0_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \i__carry_i_2_n_0\
    );
\wait_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => wait_cnt(0),
      O => \wait_cnt[0]_i_1_n_0\
    );
\wait_cnt[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(10),
      O => \wait_cnt[10]_i_1_n_0\
    );
\wait_cnt[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => conf_flag_i_2_n_0,
      I1 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I3 => \wait_cnt0_inferred__0/i__carry__0_n_3\,
      O => wait_cnt_3(0)
    );
\wait_cnt[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(11),
      O => \wait_cnt[11]_i_2_n_0\
    );
\wait_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(1),
      O => \wait_cnt[1]_i_1_n_0\
    );
\wait_cnt[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(2),
      O => \wait_cnt[2]_i_1_n_0\
    );
\wait_cnt[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(3),
      O => \wait_cnt[3]_i_1_n_0\
    );
\wait_cnt[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(4),
      O => \wait_cnt[4]_i_1_n_0\
    );
\wait_cnt[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(5),
      O => \wait_cnt[5]_i_1_n_0\
    );
\wait_cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(6),
      O => \wait_cnt[6]_i_1_n_0\
    );
\wait_cnt[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(7),
      O => \wait_cnt[7]_i_1_n_0\
    );
\wait_cnt[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(8),
      O => \wait_cnt[8]_i_1_n_0\
    );
\wait_cnt[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => in17(9),
      O => \wait_cnt[9]_i_1_n_0\
    );
\wait_cnt_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[0]_i_1_n_0\,
      Q => wait_cnt(0)
    );
\wait_cnt_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[10]_i_1_n_0\,
      Q => wait_cnt(10)
    );
\wait_cnt_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[11]_i_2_n_0\,
      Q => wait_cnt(11)
    );
\wait_cnt_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[1]_i_1_n_0\,
      Q => wait_cnt(1)
    );
\wait_cnt_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[2]_i_1_n_0\,
      Q => wait_cnt(2)
    );
\wait_cnt_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[3]_i_1_n_0\,
      Q => wait_cnt(3)
    );
\wait_cnt_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[4]_i_1_n_0\,
      Q => wait_cnt(4)
    );
\wait_cnt_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[5]_i_1_n_0\,
      Q => wait_cnt(5)
    );
\wait_cnt_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[6]_i_1_n_0\,
      Q => wait_cnt(6)
    );
\wait_cnt_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[7]_i_1_n_0\,
      Q => wait_cnt(7)
    );
\wait_cnt_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[8]_i_1_n_0\,
      Q => wait_cnt(8)
    );
\wait_cnt_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => wait_cnt_3(0),
      CLR => rst,
      D => \wait_cnt[9]_i_1_n_0\,
      Q => wait_cnt(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_CTRL_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    en : in STD_LOGIC;
    addr1 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    nbytes : in STD_LOGIC_VECTOR ( 3 downto 0 );
    data1 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    data_ready : out STD_LOGIC;
    frame_done : out STD_LOGIC;
    conf_done : out STD_LOGIC;
    cs : out STD_LOGIC;
    SCLK : out STD_LOGIC;
    MOSI : out STD_LOGIC;
    MISO : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_CTRL_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_CTRL_0_0 : entity is "design_1_CTRL_0_0,CTRL,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_CTRL_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_CTRL_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of design_1_CTRL_0_0 : entity is "CTRL,Vivado 2026.1";
end design_1_CTRL_0_0;

architecture STRUCTURE of design_1_CTRL_0_0 is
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
U0: entity work.design_1_CTRL_0_0_CTRL
     port map (
      MISO => MISO,
      MOSI => MOSI,
      SCLK => SCLK,
      addr1(6 downto 0) => addr1(6 downto 0),
      clk => clk,
      conf_flag_reg_0 => conf_done,
      cs => cs,
      data1(7 downto 0) => data1(7 downto 0),
      data_ready => data_ready,
      en => en,
      frame_done => frame_done,
      nbytes(3 downto 0) => nbytes(3 downto 0),
      rst => rst
    );
end STRUCTURE;
