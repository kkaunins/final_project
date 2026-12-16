library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Drives CTRL:  wait for config -> WHO_AM_I check -> poll STATUS_REG until
-- XLDA and GDA are both set -> one 12-byte burst read -> publish the sample.
-- Must run on the same clk as CTRL.
entity IMU_Sequencer is
    Port (
        clk         : in  STD_LOGIC;
        rst         : in  STD_LOGIC;
        data_ready  : in  STD_LOGIC;                      -- from CTRL, per byte
        data1       : in  STD_LOGIC_VECTOR(7 downto 0);   -- from CTRL
        frame_done  : in  STD_LOGIC;                      -- from CTRL
        conf_done   : in  STD_LOGIC;                      -- from CTRL

        en_out      : out STD_LOGIC;
        addr_out    : out STD_LOGIC_VECTOR(7 downto 0);
        nbytes_out  : out STD_LOGIC_VECTOR(3 downto 0);

        sample_w0   : out STD_LOGIC_VECTOR(31 downto 0);  -- bytes 0..3  : gx, gy   (int16 little endian)
        sample_w1   : out STD_LOGIC_VECTOR(31 downto 0);  -- bytes 4..7  : gz, ax
        sample_w2   : out STD_LOGIC_VECTOR(31 downto 0);  -- bytes 8..11 : ay, az
        timestamp   : out STD_LOGIC_VECTOR(31 downto 0);  -- clk ticks, free running
        info        : out STD_LOGIC_VECTOR(31 downto 0);  -- [31:16] seq, [1] who_ok, [0] cpu_flag
        cpu_flag    : out STD_LOGIC;                      -- toggles on every new sample
        led         : out STD_LOGIC_VECTOR(3 downto 0)    -- 0 clk alive, 1 IMU configured, 2 WHO_AM_I ok, 3 samples flowing
    );
end IMU_Sequencer;

architecture Behavioral of IMU_Sequencer is
    constant REG_WHO_AM_I  : std_logic_vector(7 downto 0) := x"0F";
    constant REG_STATUS    : std_logic_vector(7 downto 0) := x"1E";
    constant REG_OUTX_L_G  : std_logic_vector(7 downto 0) := x"22";  -- 12 bytes: G xyz, XL xyz

    type state_type is (S_CONFIG, S_WHO, S_STATUS, S_DATA);
    signal state : state_type := S_CONFIG;

    signal timer    : unsigned(31 downto 0) := (others => '0');
    signal ts_hold  : unsigned(31 downto 0) := (others => '0');
    signal seq_i    : unsigned(15 downto 0) := (others => '0');
    signal sample_reg : std_logic_vector(95 downto 0) := (others => '0');
    signal buf      : std_logic_vector(95 downto 0) := (others => '0');
    signal new_flag : std_logic := '0';
    signal flag_reg : std_logic := '0';
    signal who_ok   : std_logic := '0';
    signal smp_cnt  : integer range 0 to 51 := 0;   -- 52 samples = 0.5 s at 104 Hz
    signal blink    : std_logic := '0';
begin
    cpu_flag <= flag_reg;
    sample_w0 <= sample_reg(31 downto 0);
    sample_w1 <= sample_reg(63 downto 32);
    sample_w2 <= sample_reg(95 downto 64);
    led(0) <= timer(17);          -- ~0.5 s half-period at 250 kHz: proves the clock and FPGA are alive
    led(1) <= conf_done;          -- IMU configuration finished
    led(2) <= who_ok;             -- WHO_AM_I returned 0x6C (SPI link works)
    led(3) <= blink;              -- toggles every 52 samples: ~1 Hz blink while data flows
    info <= std_logic_vector(seq_i) & x"000" & "00" & who_ok & flag_reg;

    process(clk, rst)
    begin
        if rst = '1' then
            state <= S_CONFIG;
            timer <= (others => '0');
            ts_hold <= (others => '0');
            seq_i <= (others => '0');
            buf <= (others => '0');
            sample_reg <= (others => '0');
            timestamp <= (others => '0');
            new_flag <= '0';
            flag_reg <= '0';
            who_ok <= '0';
            smp_cnt <= 0;
            blink <= '0';
            en_out <= '0';
            addr_out <= REG_WHO_AM_I;       -- first frame after config = WHO_AM_I
            nbytes_out <= x"1";
        elsif rising_edge(clk) then
            en_out <= '1';
            timer <= timer + 1;

            case state is
                when S_CONFIG =>
                    if conf_done = '1' then
                        state <= S_WHO;
                    end if;

                when S_WHO =>
                    if data_ready = '1' then
                        if data1 = x"6C" then who_ok <= '1'; else who_ok <= '0'; end if;
                    end if;
                    if frame_done = '1' then
                        addr_out <= REG_STATUS;
                        nbytes_out <= x"1";
                        state <= S_STATUS;
                    end if;

                when S_STATUS =>
                    if data_ready = '1' then
                        if data1(1 downto 0) = "11" then      -- GDA and XLDA both set
                            new_flag <= '1';
                            ts_hold <= timer;                  -- time the sample was seen
                        end if;
                    end if;
                    if frame_done = '1' and new_flag = '1' then
                        new_flag <= '0';
                        addr_out <= REG_OUTX_L_G;
                        nbytes_out <= x"C";
                        state <= S_DATA;
                    end if;

                when S_DATA =>
                    if data_ready = '1' then
                        buf <= data1 & buf(95 downto 8);       -- after 12 shifts, byte 0 is at [7:0]
                    end if;
                    if frame_done = '1' then
                        sample_reg <= buf;
                        timestamp <= std_logic_vector(ts_hold);
                        seq_i <= seq_i + 1;
                        flag_reg <= not flag_reg;
                        if smp_cnt = 51 then
                            smp_cnt <= 0;
                            blink <= not blink;
                        else
                            smp_cnt <= smp_cnt + 1;
                        end if;
                        addr_out <= REG_STATUS;
                        nbytes_out <= x"1";
                        state <= S_STATUS;
                    end if;
            end case;
        end if;
    end process;
end Behavioral;
