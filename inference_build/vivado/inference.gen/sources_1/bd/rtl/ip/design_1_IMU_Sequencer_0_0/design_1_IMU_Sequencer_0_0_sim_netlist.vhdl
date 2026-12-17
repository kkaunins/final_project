-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Thu Dec 17 13:16:38 2026
-- Host        : DESKTOP-BTRCADA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/aless/FPGAs/course_project/inference_build/vivado/inference.gen/sources_1/bd/rtl/ip/design_1_IMU_Sequencer_0_0/design_1_IMU_Sequencer_0_0_sim_netlist.vhdl
-- Design      : design_1_IMU_Sequencer_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_IMU_Sequencer_0_0_IMU_Sequencer is
  port (
    info : out STD_LOGIC_VECTOR ( 17 downto 0 );
    en_out : out STD_LOGIC;
    addr_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 95 downto 0 );
    led : out STD_LOGIC_VECTOR ( 1 downto 0 );
    timestamp : out STD_LOGIC_VECTOR ( 31 downto 0 );
    data_ready : in STD_LOGIC;
    frame_done : in STD_LOGIC;
    conf_done : in STD_LOGIC;
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    data1 : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_IMU_Sequencer_0_0_IMU_Sequencer : entity is "IMU_Sequencer";
end design_1_IMU_Sequencer_0_0_IMU_Sequencer;

architecture STRUCTURE of design_1_IMU_Sequencer_0_0_IMU_Sequencer is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_out[5]_i_1_n_0\ : STD_LOGIC;
  signal \addr_out[5]_i_2_n_0\ : STD_LOGIC;
  signal blink_i_1_n_0 : STD_LOGIC;
  signal blink_i_2_n_0 : STD_LOGIC;
  signal buf : STD_LOGIC_VECTOR ( 95 downto 0 );
  signal \buf[95]_i_1_n_0\ : STD_LOGIC;
  signal flag_reg_i_1_n_0 : STD_LOGIC;
  signal \^info\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \^led\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal new_flag2_out : STD_LOGIC;
  signal new_flag_i_1_n_0 : STD_LOGIC;
  signal new_flag_reg_n_0 : STD_LOGIC;
  signal sample_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \seq_i[3]_i_2_n_0\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \seq_i_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \seq_i_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \seq_i_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \seq_i_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal smp_cnt : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \smp_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal smp_cnt_1 : STD_LOGIC_VECTOR ( 5 downto 1 );
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \timer[0]_i_2_n_0\ : STD_LOGIC;
  signal timer_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \timer_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[17]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \timer_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal ts_hold : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ts_hold_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal who_ok_i_1_n_0 : STD_LOGIC;
  signal who_ok_i_2_n_0 : STD_LOGIC;
  signal who_ok_i_3_n_0 : STD_LOGIC;
  signal \NLW_seq_i_reg[15]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_timer_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "s_config:00,s_who:01,s_status:10,s_data:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "s_config:00,s_who:01,s_status:10,s_data:11";
  attribute SOFT_HLUTNM of new_flag_i_2 : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \seq_i_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \seq_i_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \seq_i_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \seq_i_reg[7]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \smp_cnt[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \smp_cnt[3]_i_1\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD of \timer_reg[0]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[17]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of who_ok_i_2 : label is "soft_lutpair1";
begin
  info(17 downto 0) <= \^info\(17 downto 0);
  led(1 downto 0) <= \^led\(1 downto 0);
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F0FB380"
    )
        port map (
      I0 => new_flag_reg_n_0,
      I1 => state(1),
      I2 => frame_done,
      I3 => conf_done,
      I4 => state(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EC"
    )
        port map (
      I0 => frame_done,
      I1 => state(1),
      I2 => state(0),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => state(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => state(1)
    );
\addr_out[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EA00"
    )
        port map (
      I0 => state(0),
      I1 => state(1),
      I2 => new_flag_reg_n_0,
      I3 => frame_done,
      O => \addr_out[5]_i_1_n_0\
    );
\addr_out[5]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state(0),
      O => \addr_out[5]_i_2_n_0\
    );
\addr_out_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => \addr_out[5]_i_1_n_0\,
      D => '0',
      PRE => rst,
      Q => addr_out(0)
    );
\addr_out_reg[2]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => \addr_out[5]_i_1_n_0\,
      D => state(0),
      PRE => rst,
      Q => addr_out(1)
    );
\addr_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addr_out[5]_i_1_n_0\,
      CLR => rst,
      D => state(0),
      Q => addr_out(2)
    );
\addr_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addr_out[5]_i_1_n_0\,
      CLR => rst,
      D => \addr_out[5]_i_2_n_0\,
      Q => addr_out(3)
    );
blink_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => blink_i_2_n_0,
      I1 => frame_done,
      I2 => state(0),
      I3 => state(1),
      I4 => \^led\(1),
      O => blink_i_1_n_0
    );
blink_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400000000000000"
    )
        port map (
      I0 => smp_cnt(3),
      I1 => smp_cnt(4),
      I2 => smp_cnt(2),
      I3 => smp_cnt(5),
      I4 => smp_cnt(0),
      I5 => smp_cnt(1),
      O => blink_i_2_n_0
    );
blink_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => blink_i_1_n_0,
      Q => \^led\(1)
    );
\buf[95]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => data_ready,
      O => \buf[95]_i_1_n_0\
    );
\buf_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(8),
      Q => buf(0)
    );
\buf_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(18),
      Q => buf(10)
    );
\buf_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(19),
      Q => buf(11)
    );
\buf_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(20),
      Q => buf(12)
    );
\buf_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(21),
      Q => buf(13)
    );
\buf_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(22),
      Q => buf(14)
    );
\buf_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(23),
      Q => buf(15)
    );
\buf_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(24),
      Q => buf(16)
    );
\buf_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(25),
      Q => buf(17)
    );
\buf_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(26),
      Q => buf(18)
    );
\buf_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(27),
      Q => buf(19)
    );
\buf_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(9),
      Q => buf(1)
    );
\buf_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(28),
      Q => buf(20)
    );
\buf_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(29),
      Q => buf(21)
    );
\buf_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(30),
      Q => buf(22)
    );
\buf_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(31),
      Q => buf(23)
    );
\buf_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(32),
      Q => buf(24)
    );
\buf_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(33),
      Q => buf(25)
    );
\buf_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(34),
      Q => buf(26)
    );
\buf_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(35),
      Q => buf(27)
    );
\buf_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(36),
      Q => buf(28)
    );
\buf_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(37),
      Q => buf(29)
    );
\buf_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(10),
      Q => buf(2)
    );
\buf_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(38),
      Q => buf(30)
    );
\buf_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(39),
      Q => buf(31)
    );
\buf_reg[32]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(40),
      Q => buf(32)
    );
\buf_reg[33]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(41),
      Q => buf(33)
    );
\buf_reg[34]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(42),
      Q => buf(34)
    );
\buf_reg[35]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(43),
      Q => buf(35)
    );
\buf_reg[36]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(44),
      Q => buf(36)
    );
\buf_reg[37]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(45),
      Q => buf(37)
    );
\buf_reg[38]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(46),
      Q => buf(38)
    );
\buf_reg[39]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(47),
      Q => buf(39)
    );
\buf_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(11),
      Q => buf(3)
    );
\buf_reg[40]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(48),
      Q => buf(40)
    );
\buf_reg[41]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(49),
      Q => buf(41)
    );
\buf_reg[42]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(50),
      Q => buf(42)
    );
\buf_reg[43]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(51),
      Q => buf(43)
    );
\buf_reg[44]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(52),
      Q => buf(44)
    );
\buf_reg[45]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(53),
      Q => buf(45)
    );
\buf_reg[46]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(54),
      Q => buf(46)
    );
\buf_reg[47]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(55),
      Q => buf(47)
    );
\buf_reg[48]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(56),
      Q => buf(48)
    );
\buf_reg[49]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(57),
      Q => buf(49)
    );
\buf_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(12),
      Q => buf(4)
    );
\buf_reg[50]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(58),
      Q => buf(50)
    );
\buf_reg[51]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(59),
      Q => buf(51)
    );
\buf_reg[52]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(60),
      Q => buf(52)
    );
\buf_reg[53]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(61),
      Q => buf(53)
    );
\buf_reg[54]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(62),
      Q => buf(54)
    );
\buf_reg[55]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(63),
      Q => buf(55)
    );
\buf_reg[56]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(64),
      Q => buf(56)
    );
\buf_reg[57]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(65),
      Q => buf(57)
    );
\buf_reg[58]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(66),
      Q => buf(58)
    );
\buf_reg[59]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(67),
      Q => buf(59)
    );
\buf_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(13),
      Q => buf(5)
    );
\buf_reg[60]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(68),
      Q => buf(60)
    );
\buf_reg[61]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(69),
      Q => buf(61)
    );
\buf_reg[62]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(70),
      Q => buf(62)
    );
\buf_reg[63]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(71),
      Q => buf(63)
    );
\buf_reg[64]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(72),
      Q => buf(64)
    );
\buf_reg[65]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(73),
      Q => buf(65)
    );
\buf_reg[66]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(74),
      Q => buf(66)
    );
\buf_reg[67]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(75),
      Q => buf(67)
    );
\buf_reg[68]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(76),
      Q => buf(68)
    );
\buf_reg[69]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(77),
      Q => buf(69)
    );
\buf_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(14),
      Q => buf(6)
    );
\buf_reg[70]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(78),
      Q => buf(70)
    );
\buf_reg[71]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(79),
      Q => buf(71)
    );
\buf_reg[72]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(80),
      Q => buf(72)
    );
\buf_reg[73]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(81),
      Q => buf(73)
    );
\buf_reg[74]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(82),
      Q => buf(74)
    );
\buf_reg[75]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(83),
      Q => buf(75)
    );
\buf_reg[76]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(84),
      Q => buf(76)
    );
\buf_reg[77]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(85),
      Q => buf(77)
    );
\buf_reg[78]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(86),
      Q => buf(78)
    );
\buf_reg[79]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(87),
      Q => buf(79)
    );
\buf_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(15),
      Q => buf(7)
    );
\buf_reg[80]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(88),
      Q => buf(80)
    );
\buf_reg[81]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(89),
      Q => buf(81)
    );
\buf_reg[82]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(90),
      Q => buf(82)
    );
\buf_reg[83]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(91),
      Q => buf(83)
    );
\buf_reg[84]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(92),
      Q => buf(84)
    );
\buf_reg[85]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(93),
      Q => buf(85)
    );
\buf_reg[86]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(94),
      Q => buf(86)
    );
\buf_reg[87]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(95),
      Q => buf(87)
    );
\buf_reg[88]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(0),
      Q => buf(88)
    );
\buf_reg[89]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(1),
      Q => buf(89)
    );
\buf_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(16),
      Q => buf(8)
    );
\buf_reg[90]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(2),
      Q => buf(90)
    );
\buf_reg[91]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(3),
      Q => buf(91)
    );
\buf_reg[92]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(4),
      Q => buf(92)
    );
\buf_reg[93]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(5),
      Q => buf(93)
    );
\buf_reg[94]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(6),
      Q => buf(94)
    );
\buf_reg[95]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => data1(7),
      Q => buf(95)
    );
\buf_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \buf[95]_i_1_n_0\,
      CLR => rst,
      D => buf(17),
      Q => buf(9)
    );
en_out_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => '1',
      Q => en_out
    );
flag_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => frame_done,
      I3 => \^info\(0),
      O => flag_reg_i_1_n_0
    );
flag_reg_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => flag_reg_i_1_n_0,
      Q => \^info\(0)
    );
new_flag_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C2E2C0F0F0F0F0F0"
    )
        port map (
      I0 => data_ready,
      I1 => state(0),
      I2 => new_flag_reg_n_0,
      I3 => frame_done,
      I4 => new_flag2_out,
      I5 => state(1),
      O => new_flag_i_1_n_0
    );
new_flag_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => data_ready,
      I1 => data1(1),
      I2 => data1(0),
      O => new_flag2_out
    );
new_flag_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => new_flag_i_1_n_0,
      Q => new_flag_reg_n_0
    );
\sample_reg[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => frame_done,
      O => sample_reg(0)
    );
\sample_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(0),
      Q => Q(0)
    );
\sample_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(10),
      Q => Q(10)
    );
\sample_reg_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(11),
      Q => Q(11)
    );
\sample_reg_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(12),
      Q => Q(12)
    );
\sample_reg_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(13),
      Q => Q(13)
    );
\sample_reg_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(14),
      Q => Q(14)
    );
\sample_reg_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(15),
      Q => Q(15)
    );
\sample_reg_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(16),
      Q => Q(16)
    );
\sample_reg_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(17),
      Q => Q(17)
    );
\sample_reg_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(18),
      Q => Q(18)
    );
\sample_reg_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(19),
      Q => Q(19)
    );
\sample_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(1),
      Q => Q(1)
    );
\sample_reg_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(20),
      Q => Q(20)
    );
\sample_reg_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(21),
      Q => Q(21)
    );
\sample_reg_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(22),
      Q => Q(22)
    );
\sample_reg_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(23),
      Q => Q(23)
    );
\sample_reg_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(24),
      Q => Q(24)
    );
\sample_reg_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(25),
      Q => Q(25)
    );
\sample_reg_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(26),
      Q => Q(26)
    );
\sample_reg_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(27),
      Q => Q(27)
    );
\sample_reg_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(28),
      Q => Q(28)
    );
\sample_reg_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(29),
      Q => Q(29)
    );
\sample_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(2),
      Q => Q(2)
    );
\sample_reg_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(30),
      Q => Q(30)
    );
\sample_reg_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(31),
      Q => Q(31)
    );
\sample_reg_reg[32]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(32),
      Q => Q(32)
    );
\sample_reg_reg[33]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(33),
      Q => Q(33)
    );
\sample_reg_reg[34]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(34),
      Q => Q(34)
    );
\sample_reg_reg[35]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(35),
      Q => Q(35)
    );
\sample_reg_reg[36]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(36),
      Q => Q(36)
    );
\sample_reg_reg[37]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(37),
      Q => Q(37)
    );
\sample_reg_reg[38]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(38),
      Q => Q(38)
    );
\sample_reg_reg[39]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(39),
      Q => Q(39)
    );
\sample_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(3),
      Q => Q(3)
    );
\sample_reg_reg[40]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(40),
      Q => Q(40)
    );
\sample_reg_reg[41]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(41),
      Q => Q(41)
    );
\sample_reg_reg[42]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(42),
      Q => Q(42)
    );
\sample_reg_reg[43]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(43),
      Q => Q(43)
    );
\sample_reg_reg[44]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(44),
      Q => Q(44)
    );
\sample_reg_reg[45]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(45),
      Q => Q(45)
    );
\sample_reg_reg[46]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(46),
      Q => Q(46)
    );
\sample_reg_reg[47]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(47),
      Q => Q(47)
    );
\sample_reg_reg[48]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(48),
      Q => Q(48)
    );
\sample_reg_reg[49]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(49),
      Q => Q(49)
    );
\sample_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(4),
      Q => Q(4)
    );
\sample_reg_reg[50]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(50),
      Q => Q(50)
    );
\sample_reg_reg[51]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(51),
      Q => Q(51)
    );
\sample_reg_reg[52]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(52),
      Q => Q(52)
    );
\sample_reg_reg[53]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(53),
      Q => Q(53)
    );
\sample_reg_reg[54]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(54),
      Q => Q(54)
    );
\sample_reg_reg[55]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(55),
      Q => Q(55)
    );
\sample_reg_reg[56]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(56),
      Q => Q(56)
    );
\sample_reg_reg[57]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(57),
      Q => Q(57)
    );
\sample_reg_reg[58]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(58),
      Q => Q(58)
    );
\sample_reg_reg[59]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(59),
      Q => Q(59)
    );
\sample_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(5),
      Q => Q(5)
    );
\sample_reg_reg[60]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(60),
      Q => Q(60)
    );
\sample_reg_reg[61]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(61),
      Q => Q(61)
    );
\sample_reg_reg[62]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(62),
      Q => Q(62)
    );
\sample_reg_reg[63]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(63),
      Q => Q(63)
    );
\sample_reg_reg[64]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(64),
      Q => Q(64)
    );
\sample_reg_reg[65]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(65),
      Q => Q(65)
    );
\sample_reg_reg[66]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(66),
      Q => Q(66)
    );
\sample_reg_reg[67]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(67),
      Q => Q(67)
    );
\sample_reg_reg[68]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(68),
      Q => Q(68)
    );
\sample_reg_reg[69]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(69),
      Q => Q(69)
    );
\sample_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(6),
      Q => Q(6)
    );
\sample_reg_reg[70]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(70),
      Q => Q(70)
    );
\sample_reg_reg[71]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(71),
      Q => Q(71)
    );
\sample_reg_reg[72]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(72),
      Q => Q(72)
    );
\sample_reg_reg[73]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(73),
      Q => Q(73)
    );
\sample_reg_reg[74]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(74),
      Q => Q(74)
    );
\sample_reg_reg[75]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(75),
      Q => Q(75)
    );
\sample_reg_reg[76]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(76),
      Q => Q(76)
    );
\sample_reg_reg[77]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(77),
      Q => Q(77)
    );
\sample_reg_reg[78]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(78),
      Q => Q(78)
    );
\sample_reg_reg[79]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(79),
      Q => Q(79)
    );
\sample_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(7),
      Q => Q(7)
    );
\sample_reg_reg[80]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(80),
      Q => Q(80)
    );
\sample_reg_reg[81]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(81),
      Q => Q(81)
    );
\sample_reg_reg[82]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(82),
      Q => Q(82)
    );
\sample_reg_reg[83]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(83),
      Q => Q(83)
    );
\sample_reg_reg[84]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(84),
      Q => Q(84)
    );
\sample_reg_reg[85]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(85),
      Q => Q(85)
    );
\sample_reg_reg[86]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(86),
      Q => Q(86)
    );
\sample_reg_reg[87]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(87),
      Q => Q(87)
    );
\sample_reg_reg[88]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(88),
      Q => Q(88)
    );
\sample_reg_reg[89]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(89),
      Q => Q(89)
    );
\sample_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(8),
      Q => Q(8)
    );
\sample_reg_reg[90]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(90),
      Q => Q(90)
    );
\sample_reg_reg[91]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(91),
      Q => Q(91)
    );
\sample_reg_reg[92]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(92),
      Q => Q(92)
    );
\sample_reg_reg[93]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(93),
      Q => Q(93)
    );
\sample_reg_reg[94]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(94),
      Q => Q(94)
    );
\sample_reg_reg[95]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(95),
      Q => Q(95)
    );
\sample_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => buf(9),
      Q => Q(9)
    );
\seq_i[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^info\(2),
      O => \seq_i[3]_i_2_n_0\
    );
\seq_i_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[3]_i_1_n_7\,
      Q => \^info\(2)
    );
\seq_i_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[11]_i_1_n_5\,
      Q => \^info\(12)
    );
\seq_i_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[11]_i_1_n_4\,
      Q => \^info\(13)
    );
\seq_i_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \seq_i_reg[7]_i_1_n_0\,
      CO(3) => \seq_i_reg[11]_i_1_n_0\,
      CO(2) => \seq_i_reg[11]_i_1_n_1\,
      CO(1) => \seq_i_reg[11]_i_1_n_2\,
      CO(0) => \seq_i_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \seq_i_reg[11]_i_1_n_4\,
      O(2) => \seq_i_reg[11]_i_1_n_5\,
      O(1) => \seq_i_reg[11]_i_1_n_6\,
      O(0) => \seq_i_reg[11]_i_1_n_7\,
      S(3 downto 0) => \^info\(13 downto 10)
    );
\seq_i_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[15]_i_1_n_7\,
      Q => \^info\(14)
    );
\seq_i_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[15]_i_1_n_6\,
      Q => \^info\(15)
    );
\seq_i_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[15]_i_1_n_5\,
      Q => \^info\(16)
    );
\seq_i_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[15]_i_1_n_4\,
      Q => \^info\(17)
    );
\seq_i_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \seq_i_reg[11]_i_1_n_0\,
      CO(3) => \NLW_seq_i_reg[15]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \seq_i_reg[15]_i_1_n_1\,
      CO(1) => \seq_i_reg[15]_i_1_n_2\,
      CO(0) => \seq_i_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \seq_i_reg[15]_i_1_n_4\,
      O(2) => \seq_i_reg[15]_i_1_n_5\,
      O(1) => \seq_i_reg[15]_i_1_n_6\,
      O(0) => \seq_i_reg[15]_i_1_n_7\,
      S(3 downto 0) => \^info\(17 downto 14)
    );
\seq_i_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[3]_i_1_n_6\,
      Q => \^info\(3)
    );
\seq_i_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[3]_i_1_n_5\,
      Q => \^info\(4)
    );
\seq_i_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[3]_i_1_n_4\,
      Q => \^info\(5)
    );
\seq_i_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \seq_i_reg[3]_i_1_n_0\,
      CO(2) => \seq_i_reg[3]_i_1_n_1\,
      CO(1) => \seq_i_reg[3]_i_1_n_2\,
      CO(0) => \seq_i_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \seq_i_reg[3]_i_1_n_4\,
      O(2) => \seq_i_reg[3]_i_1_n_5\,
      O(1) => \seq_i_reg[3]_i_1_n_6\,
      O(0) => \seq_i_reg[3]_i_1_n_7\,
      S(3 downto 1) => \^info\(5 downto 3),
      S(0) => \seq_i[3]_i_2_n_0\
    );
\seq_i_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[7]_i_1_n_7\,
      Q => \^info\(6)
    );
\seq_i_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[7]_i_1_n_6\,
      Q => \^info\(7)
    );
\seq_i_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[7]_i_1_n_5\,
      Q => \^info\(8)
    );
\seq_i_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[7]_i_1_n_4\,
      Q => \^info\(9)
    );
\seq_i_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \seq_i_reg[3]_i_1_n_0\,
      CO(3) => \seq_i_reg[7]_i_1_n_0\,
      CO(2) => \seq_i_reg[7]_i_1_n_1\,
      CO(1) => \seq_i_reg[7]_i_1_n_2\,
      CO(0) => \seq_i_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \seq_i_reg[7]_i_1_n_4\,
      O(2) => \seq_i_reg[7]_i_1_n_5\,
      O(1) => \seq_i_reg[7]_i_1_n_6\,
      O(0) => \seq_i_reg[7]_i_1_n_7\,
      S(3 downto 0) => \^info\(9 downto 6)
    );
\seq_i_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[11]_i_1_n_7\,
      Q => \^info\(10)
    );
\seq_i_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \seq_i_reg[11]_i_1_n_6\,
      Q => \^info\(11)
    );
\smp_cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => smp_cnt(0),
      O => \smp_cnt[0]_i_1_n_0\
    );
\smp_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => smp_cnt(0),
      I1 => smp_cnt(1),
      O => smp_cnt_1(1)
    );
\smp_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7870787878787878"
    )
        port map (
      I0 => smp_cnt(0),
      I1 => smp_cnt(1),
      I2 => smp_cnt(2),
      I3 => smp_cnt(3),
      I4 => smp_cnt(4),
      I5 => smp_cnt(5),
      O => smp_cnt_1(2)
    );
\smp_cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => smp_cnt(0),
      I1 => smp_cnt(1),
      I2 => smp_cnt(2),
      I3 => smp_cnt(3),
      O => smp_cnt_1(3)
    );
\smp_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FF780007FFF8000"
    )
        port map (
      I0 => smp_cnt(0),
      I1 => smp_cnt(1),
      I2 => smp_cnt(2),
      I3 => smp_cnt(3),
      I4 => smp_cnt(4),
      I5 => smp_cnt(5),
      O => smp_cnt_1(4)
    );
\smp_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FF7FFFF80000000"
    )
        port map (
      I0 => smp_cnt(0),
      I1 => smp_cnt(1),
      I2 => smp_cnt(2),
      I3 => smp_cnt(3),
      I4 => smp_cnt(4),
      I5 => smp_cnt(5),
      O => smp_cnt_1(5)
    );
\smp_cnt_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => \smp_cnt[0]_i_1_n_0\,
      Q => smp_cnt(0)
    );
\smp_cnt_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => smp_cnt_1(1),
      Q => smp_cnt(1)
    );
\smp_cnt_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => smp_cnt_1(2),
      Q => smp_cnt(2)
    );
\smp_cnt_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => smp_cnt_1(3),
      Q => smp_cnt(3)
    );
\smp_cnt_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => smp_cnt_1(4),
      Q => smp_cnt(4)
    );
\smp_cnt_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => smp_cnt_1(5),
      Q => smp_cnt(5)
    );
\timer[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer_reg(0),
      O => \timer[0]_i_2_n_0\
    );
\timer_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[0]_i_1_n_7\,
      Q => timer_reg(0)
    );
\timer_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \timer_reg[0]_i_1_n_0\,
      CO(2) => \timer_reg[0]_i_1_n_1\,
      CO(1) => \timer_reg[0]_i_1_n_2\,
      CO(0) => \timer_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \timer_reg[0]_i_1_n_4\,
      O(2) => \timer_reg[0]_i_1_n_5\,
      O(1) => \timer_reg[0]_i_1_n_6\,
      O(0) => \timer_reg[0]_i_1_n_7\,
      S(3 downto 1) => timer_reg(3 downto 1),
      S(0) => \timer[0]_i_2_n_0\
    );
\timer_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[8]_i_1_n_5\,
      Q => timer_reg(10)
    );
\timer_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[8]_i_1_n_4\,
      Q => timer_reg(11)
    );
\timer_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[12]_i_1_n_7\,
      Q => timer_reg(12)
    );
\timer_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[8]_i_1_n_0\,
      CO(3) => \timer_reg[12]_i_1_n_0\,
      CO(2) => \timer_reg[12]_i_1_n_1\,
      CO(1) => \timer_reg[12]_i_1_n_2\,
      CO(0) => \timer_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[12]_i_1_n_4\,
      O(2) => \timer_reg[12]_i_1_n_5\,
      O(1) => \timer_reg[12]_i_1_n_6\,
      O(0) => \timer_reg[12]_i_1_n_7\,
      S(3 downto 0) => timer_reg(15 downto 12)
    );
\timer_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[12]_i_1_n_6\,
      Q => timer_reg(13)
    );
\timer_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[12]_i_1_n_5\,
      Q => timer_reg(14)
    );
\timer_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[12]_i_1_n_4\,
      Q => timer_reg(15)
    );
\timer_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[17]_i_1_n_7\,
      Q => timer_reg(16)
    );
\timer_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[17]_i_1_n_6\,
      Q => \^led\(0)
    );
\timer_reg[17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[12]_i_1_n_0\,
      CO(3) => \timer_reg[17]_i_1_n_0\,
      CO(2) => \timer_reg[17]_i_1_n_1\,
      CO(1) => \timer_reg[17]_i_1_n_2\,
      CO(0) => \timer_reg[17]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[17]_i_1_n_4\,
      O(2) => \timer_reg[17]_i_1_n_5\,
      O(1) => \timer_reg[17]_i_1_n_6\,
      O(0) => \timer_reg[17]_i_1_n_7\,
      S(3 downto 2) => timer_reg(19 downto 18),
      S(1) => \^led\(0),
      S(0) => timer_reg(16)
    );
\timer_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[17]_i_1_n_5\,
      Q => timer_reg(18)
    );
\timer_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[17]_i_1_n_4\,
      Q => timer_reg(19)
    );
\timer_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[0]_i_1_n_6\,
      Q => timer_reg(1)
    );
\timer_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[20]_i_1_n_7\,
      Q => timer_reg(20)
    );
\timer_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[17]_i_1_n_0\,
      CO(3) => \timer_reg[20]_i_1_n_0\,
      CO(2) => \timer_reg[20]_i_1_n_1\,
      CO(1) => \timer_reg[20]_i_1_n_2\,
      CO(0) => \timer_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[20]_i_1_n_4\,
      O(2) => \timer_reg[20]_i_1_n_5\,
      O(1) => \timer_reg[20]_i_1_n_6\,
      O(0) => \timer_reg[20]_i_1_n_7\,
      S(3 downto 0) => timer_reg(23 downto 20)
    );
\timer_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[20]_i_1_n_6\,
      Q => timer_reg(21)
    );
\timer_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[20]_i_1_n_5\,
      Q => timer_reg(22)
    );
\timer_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[20]_i_1_n_4\,
      Q => timer_reg(23)
    );
\timer_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[24]_i_1_n_7\,
      Q => timer_reg(24)
    );
\timer_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[20]_i_1_n_0\,
      CO(3) => \timer_reg[24]_i_1_n_0\,
      CO(2) => \timer_reg[24]_i_1_n_1\,
      CO(1) => \timer_reg[24]_i_1_n_2\,
      CO(0) => \timer_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[24]_i_1_n_4\,
      O(2) => \timer_reg[24]_i_1_n_5\,
      O(1) => \timer_reg[24]_i_1_n_6\,
      O(0) => \timer_reg[24]_i_1_n_7\,
      S(3 downto 0) => timer_reg(27 downto 24)
    );
\timer_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[24]_i_1_n_6\,
      Q => timer_reg(25)
    );
\timer_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[24]_i_1_n_5\,
      Q => timer_reg(26)
    );
\timer_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[24]_i_1_n_4\,
      Q => timer_reg(27)
    );
\timer_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[28]_i_1_n_7\,
      Q => timer_reg(28)
    );
\timer_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[24]_i_1_n_0\,
      CO(3) => \NLW_timer_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \timer_reg[28]_i_1_n_1\,
      CO(1) => \timer_reg[28]_i_1_n_2\,
      CO(0) => \timer_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[28]_i_1_n_4\,
      O(2) => \timer_reg[28]_i_1_n_5\,
      O(1) => \timer_reg[28]_i_1_n_6\,
      O(0) => \timer_reg[28]_i_1_n_7\,
      S(3 downto 0) => timer_reg(31 downto 28)
    );
\timer_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[28]_i_1_n_6\,
      Q => timer_reg(29)
    );
\timer_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[0]_i_1_n_5\,
      Q => timer_reg(2)
    );
\timer_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[28]_i_1_n_5\,
      Q => timer_reg(30)
    );
\timer_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[28]_i_1_n_4\,
      Q => timer_reg(31)
    );
\timer_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[0]_i_1_n_4\,
      Q => timer_reg(3)
    );
\timer_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[4]_i_1_n_7\,
      Q => timer_reg(4)
    );
\timer_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[0]_i_1_n_0\,
      CO(3) => \timer_reg[4]_i_1_n_0\,
      CO(2) => \timer_reg[4]_i_1_n_1\,
      CO(1) => \timer_reg[4]_i_1_n_2\,
      CO(0) => \timer_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[4]_i_1_n_4\,
      O(2) => \timer_reg[4]_i_1_n_5\,
      O(1) => \timer_reg[4]_i_1_n_6\,
      O(0) => \timer_reg[4]_i_1_n_7\,
      S(3 downto 0) => timer_reg(7 downto 4)
    );
\timer_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[4]_i_1_n_6\,
      Q => timer_reg(5)
    );
\timer_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[4]_i_1_n_5\,
      Q => timer_reg(6)
    );
\timer_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[4]_i_1_n_4\,
      Q => timer_reg(7)
    );
\timer_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[8]_i_1_n_7\,
      Q => timer_reg(8)
    );
\timer_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_reg[4]_i_1_n_0\,
      CO(3) => \timer_reg[8]_i_1_n_0\,
      CO(2) => \timer_reg[8]_i_1_n_1\,
      CO(1) => \timer_reg[8]_i_1_n_2\,
      CO(0) => \timer_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timer_reg[8]_i_1_n_4\,
      O(2) => \timer_reg[8]_i_1_n_5\,
      O(1) => \timer_reg[8]_i_1_n_6\,
      O(0) => \timer_reg[8]_i_1_n_7\,
      S(3 downto 0) => timer_reg(11 downto 8)
    );
\timer_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \timer_reg[8]_i_1_n_6\,
      Q => timer_reg(9)
    );
\timestamp_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(0),
      Q => timestamp(0)
    );
\timestamp_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(10),
      Q => timestamp(10)
    );
\timestamp_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(11),
      Q => timestamp(11)
    );
\timestamp_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(12),
      Q => timestamp(12)
    );
\timestamp_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(13),
      Q => timestamp(13)
    );
\timestamp_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(14),
      Q => timestamp(14)
    );
\timestamp_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(15),
      Q => timestamp(15)
    );
\timestamp_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(16),
      Q => timestamp(16)
    );
\timestamp_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(17),
      Q => timestamp(17)
    );
\timestamp_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(18),
      Q => timestamp(18)
    );
\timestamp_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(19),
      Q => timestamp(19)
    );
\timestamp_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(1),
      Q => timestamp(1)
    );
\timestamp_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(20),
      Q => timestamp(20)
    );
\timestamp_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(21),
      Q => timestamp(21)
    );
\timestamp_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(22),
      Q => timestamp(22)
    );
\timestamp_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(23),
      Q => timestamp(23)
    );
\timestamp_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(24),
      Q => timestamp(24)
    );
\timestamp_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(25),
      Q => timestamp(25)
    );
\timestamp_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(26),
      Q => timestamp(26)
    );
\timestamp_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(27),
      Q => timestamp(27)
    );
\timestamp_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(28),
      Q => timestamp(28)
    );
\timestamp_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(29),
      Q => timestamp(29)
    );
\timestamp_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(2),
      Q => timestamp(2)
    );
\timestamp_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(30),
      Q => timestamp(30)
    );
\timestamp_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(31),
      Q => timestamp(31)
    );
\timestamp_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(3),
      Q => timestamp(3)
    );
\timestamp_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(4),
      Q => timestamp(4)
    );
\timestamp_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(5),
      Q => timestamp(5)
    );
\timestamp_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(6),
      Q => timestamp(6)
    );
\timestamp_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(7),
      Q => timestamp(7)
    );
\timestamp_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(8),
      Q => timestamp(8)
    );
\timestamp_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_reg(0),
      CLR => rst,
      D => ts_hold(9),
      Q => timestamp(9)
    );
\ts_hold[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => state(0),
      I1 => data_ready,
      I2 => data1(1),
      I3 => data1(0),
      I4 => state(1),
      O => ts_hold_0(0)
    );
\ts_hold_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(0),
      Q => ts_hold(0)
    );
\ts_hold_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(10),
      Q => ts_hold(10)
    );
\ts_hold_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(11),
      Q => ts_hold(11)
    );
\ts_hold_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(12),
      Q => ts_hold(12)
    );
\ts_hold_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(13),
      Q => ts_hold(13)
    );
\ts_hold_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(14),
      Q => ts_hold(14)
    );
\ts_hold_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(15),
      Q => ts_hold(15)
    );
\ts_hold_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(16),
      Q => ts_hold(16)
    );
\ts_hold_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => \^led\(0),
      Q => ts_hold(17)
    );
\ts_hold_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(18),
      Q => ts_hold(18)
    );
\ts_hold_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(19),
      Q => ts_hold(19)
    );
\ts_hold_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(1),
      Q => ts_hold(1)
    );
\ts_hold_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(20),
      Q => ts_hold(20)
    );
\ts_hold_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(21),
      Q => ts_hold(21)
    );
\ts_hold_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(22),
      Q => ts_hold(22)
    );
\ts_hold_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(23),
      Q => ts_hold(23)
    );
\ts_hold_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(24),
      Q => ts_hold(24)
    );
\ts_hold_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(25),
      Q => ts_hold(25)
    );
\ts_hold_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(26),
      Q => ts_hold(26)
    );
\ts_hold_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(27),
      Q => ts_hold(27)
    );
\ts_hold_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(28),
      Q => ts_hold(28)
    );
\ts_hold_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(29),
      Q => ts_hold(29)
    );
\ts_hold_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(2),
      Q => ts_hold(2)
    );
\ts_hold_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(30),
      Q => ts_hold(30)
    );
\ts_hold_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(31),
      Q => ts_hold(31)
    );
\ts_hold_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(3),
      Q => ts_hold(3)
    );
\ts_hold_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(4),
      Q => ts_hold(4)
    );
\ts_hold_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(5),
      Q => ts_hold(5)
    );
\ts_hold_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(6),
      Q => ts_hold(6)
    );
\ts_hold_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(7),
      Q => ts_hold(7)
    );
\ts_hold_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(8),
      Q => ts_hold(8)
    );
\ts_hold_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => ts_hold_0(0),
      CLR => rst,
      D => timer_reg(9),
      Q => ts_hold(9)
    );
who_ok_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F1FFFFFF01000000"
    )
        port map (
      I0 => who_ok_i_2_n_0,
      I1 => who_ok_i_3_n_0,
      I2 => state(1),
      I3 => state(0),
      I4 => data_ready,
      I5 => \^info\(1),
      O => who_ok_i_1_n_0
    );
who_ok_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => data1(7),
      I1 => data1(1),
      I2 => data1(4),
      I3 => data1(0),
      O => who_ok_i_2_n_0
    );
who_ok_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => data1(2),
      I1 => data1(6),
      I2 => data1(5),
      I3 => data1(3),
      O => who_ok_i_3_n_0
    );
who_ok_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => who_ok_i_1_n_0,
      Q => \^info\(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_IMU_Sequencer_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_IMU_Sequencer_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_IMU_Sequencer_0_0 : entity is "design_1_IMU_Sequencer_0_0,IMU_Sequencer,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_IMU_Sequencer_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_IMU_Sequencer_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of design_1_IMU_Sequencer_0_0 : entity is "IMU_Sequencer,Vivado 2026.1";
end design_1_IMU_Sequencer_0_0;

architecture STRUCTURE of design_1_IMU_Sequencer_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^addr_out\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^conf_done\ : STD_LOGIC;
  signal \^cpu_flag\ : STD_LOGIC;
  signal \^info\ : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal \^led\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^nbytes_out\ : STD_LOGIC_VECTOR ( 3 to 3 );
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
  \^conf_done\ <= conf_done;
  addr_out(7) <= \<const0>\;
  addr_out(6) <= \<const0>\;
  addr_out(5) <= \^nbytes_out\(3);
  addr_out(4 downto 3) <= \^addr_out\(4 downto 3);
  addr_out(2) <= \^addr_out\(3);
  addr_out(1) <= \<const1>\;
  addr_out(0) <= \^addr_out\(0);
  cpu_flag <= \^cpu_flag\;
  info(31 downto 16) <= \^info\(31 downto 16);
  info(15) <= \<const0>\;
  info(14) <= \<const0>\;
  info(13) <= \<const0>\;
  info(12) <= \<const0>\;
  info(11) <= \<const0>\;
  info(10) <= \<const0>\;
  info(9) <= \<const0>\;
  info(8) <= \<const0>\;
  info(7) <= \<const0>\;
  info(6) <= \<const0>\;
  info(5) <= \<const0>\;
  info(4) <= \<const0>\;
  info(3) <= \<const0>\;
  info(2) <= \<const0>\;
  info(1) <= \^led\(2);
  info(0) <= \^cpu_flag\;
  led(3 downto 2) <= \^led\(3 downto 2);
  led(1) <= \^conf_done\;
  led(0) <= \^led\(0);
  nbytes_out(3) <= \^nbytes_out\(3);
  nbytes_out(2) <= \^nbytes_out\(3);
  nbytes_out(1) <= \<const0>\;
  nbytes_out(0) <= \^addr_out\(3);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_IMU_Sequencer_0_0_IMU_Sequencer
     port map (
      Q(95 downto 64) => sample_w2(31 downto 0),
      Q(63 downto 32) => sample_w1(31 downto 0),
      Q(31 downto 0) => sample_w0(31 downto 0),
      addr_out(3) => \^nbytes_out\(3),
      addr_out(2 downto 1) => \^addr_out\(4 downto 3),
      addr_out(0) => \^addr_out\(0),
      clk => clk,
      conf_done => \^conf_done\,
      data1(7 downto 0) => data1(7 downto 0),
      data_ready => data_ready,
      en_out => en_out,
      frame_done => frame_done,
      info(17 downto 2) => \^info\(31 downto 16),
      info(1) => \^led\(2),
      info(0) => \^cpu_flag\,
      led(1) => \^led\(3),
      led(0) => \^led\(0),
      rst => rst,
      timestamp(31 downto 0) => timestamp(31 downto 0)
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
