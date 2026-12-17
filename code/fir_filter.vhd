library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.fir_coeffs_pkg.all;

-- Six-channel FIR for the IMU_Sequencer -> AXI GPIO connection.
-- Same ports, word packing and LED meanings as iir_filter.vhd.
-- Compile fir_coeffs_pkg.vhd first. Use the same clk and rst as IMU_Sequencer.
--
-- The sequencer holds each sample and toggles info_in(0) for the next one.
-- One accepted toggle advances all six histories once. A single MAC processes
-- the channels in order: gx, gy, gz, ax, ay, az. Tap 0 is the newest sample.
--
-- From capture to publication: 1 LOAD + 6*(N_TAPS MAC + 1 STORE) + 1 PUBLISH.
-- For 15 taps this is 98 clocks (392 us at 250 kHz). The linear-phase filter
-- also has a group delay of 7 IMU sample intervals. The timestamp is passed
-- through unchanged, so the raw and filtered words retain the same sample index.

entity fir_filter is
    Generic ( CLK_HZ : natural := 250_000 );  -- only sets the stale timeout
    Port (
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;                        -- active high
        sample_w0 : in  STD_LOGIC_VECTOR(31 downto 0);    -- gy & gx
        sample_w1 : in  STD_LOGIC_VECTOR(31 downto 0);    -- ax & gz
        sample_w2 : in  STD_LOGIC_VECTOR(31 downto 0);    -- az & ay
        ts_in     : in  STD_LOGIC_VECTOR(31 downto 0);
        info_in   : in  STD_LOGIC_VECTOR(31 downto 0);

        raw_w0    : out STD_LOGIC_VECTOR(31 downto 0);
        raw_w1    : out STD_LOGIC_VECTOR(31 downto 0);
        raw_w2    : out STD_LOGIC_VECTOR(31 downto 0);
        filt_w0   : out STD_LOGIC_VECTOR(31 downto 0);
        filt_w1   : out STD_LOGIC_VECTOR(31 downto 0);
        filt_w2   : out STD_LOGIC_VECTOR(31 downto 0);
        ts_out    : out STD_LOGIC_VECTOR(31 downto 0);
        info_out  : out STD_LOGIC_VECTOR(31 downto 0);
        dbg_led   : out STD_LOGIC_VECTOR(5 downto 0)
    );
end fir_filter;

architecture rtl of fir_filter is
    constant STALE_CYCLES  : natural  := CLK_HZ / 5;  -- 200 ms
    constant BLINK_SAMPLES : positive := 52;

    subtype sample_t is signed(15 downto 0);
    subtype acc_t is signed(ACC_W-1 downto 0);
    constant ROUND_BIAS : acc_t := to_signed(2**(COEF_FRAC-1), ACC_W);

    -- One row per channel. The package supplies N_TAPS, COEFS and bit widths.
    type delay_array is array (0 to 5, 0 to N_TAPS-1) of sample_t;
    type state_type is (S_IDLE, S_LOAD, S_MAC, S_STORE, S_PUBLISH);

    signal state      : state_type;
    signal delay_line : delay_array;
    signal acc        : acc_t;
    signal ch         : integer range 0 to 5;
    signal tap        : integer range 0 to N_TAPS-1;
    signal first      : std_logic;
    signal last_flag  : std_logic;
    signal in_reg     : std_logic_vector(95 downto 0);
    signal out_reg    : std_logic_vector(95 downto 0);
    signal ts_reg, info_reg : std_logic_vector(31 downto 0);

    signal stale_cnt : natural range 0 to STALE_CYCLES;
    signal blink_cnt : natural range 0 to BLINK_SAMPLES-1;
    signal stale, alive, clip, overrun : std_logic;
begin
    -- Bits 5..0: reset, overrun, clipping, initialised, heartbeat, stale.
    -- Clipping and overrun remain asserted until reset.
    dbg_led <= rst & overrun & clip & (not first) & alive & stale;

    process(clk, rst)
        variable x, y    : sample_t;
        variable product : signed(16 + COEF_W - 1 downto 0);
        variable rounded : acc_t;
    begin
        if rst = '1' then
            state <= S_IDLE;
            first <= '1';
            last_flag <= '0';
            ch <= 0;
            tap <= 0;
            acc <= (others => '0');
            in_reg <= (others => '0');
            out_reg <= (others => '0');
            ts_reg <= (others => '0');
            info_reg <= (others => '0');

            stale_cnt <= 0;
            blink_cnt <= 0;
            stale <= '0';
            alive <= '0';
            clip <= '0';
            overrun <= '0';

            raw_w0 <= (others => '0');
            raw_w1 <= (others => '0');
            raw_w2 <= (others => '0');
            filt_w0 <= (others => '0');
            filt_w1 <= (others => '0');
            filt_w2 <= (others => '0');
            ts_out <= (others => '0');
            info_out <= (others => '0');
            -- The first S_LOAD fills every delay register before any MAC reads it.

        elsif rising_edge(clk) then
            if state = S_IDLE and info_in(0) /= last_flag then
                stale_cnt <= 0;
                stale <= '0';
            elsif stale_cnt < STALE_CYCLES then
                stale_cnt <= stale_cnt + 1;
            else
                stale <= '1';
            end if;

            if state /= S_IDLE and info_in(0) /= last_flag then
                overrun <= '1';
            end if;

            case state is
                when S_IDLE =>
                    -- Capture data and metadata together, on either toggle edge.
                    if info_in(0) /= last_flag then
                        last_flag <= info_in(0);
                        in_reg <= sample_w2 & sample_w1 & sample_w0;
                        ts_reg <= ts_in;
                        info_reg <= info_in;
                        state <= S_LOAD;
                    end if;

                when S_LOAD =>
                    -- These loops describe parallel register updates on one edge.
                    -- Repeat the first sample across all taps, as in fir_fixed().
                    for c in 0 to 5 loop
                        x := signed(in_reg(16*c+15 downto 16*c));
                        delay_line(c, 0) <= x;
                        for k in 1 to N_TAPS-1 loop
                            if first = '1' then
                                delay_line(c, k) <= x;
                            else
                                delay_line(c, k) <= delay_line(c, k-1);
                            end if;
                        end loop;
                    end loop;
                    first <= '0';
                    ch <= 0;
                    tap <= 0;
                    acc <= (others => '0');
                    state <= S_MAC;

                when S_MAC =>
                    -- One signed multiplication per clock. ACC_W was calculated
                    -- from the sum of absolute coefficients plus the rounding bias.
                    product := delay_line(ch, tap) * to_signed(COEFS(tap), COEF_W);
                    acc <= acc + resize(product, ACC_W);
                    if tap = N_TAPS-1 then
                        tap <= 0;
                        state <= S_STORE;
                    else
                        tap <= tap + 1;
                    end if;

                when S_STORE =>
                    -- The last MAC is now in acc. Match the Python arithmetic:
                    -- add half an LSB, shift right with sign extension, then clip.
                    rounded := shift_right(acc + ROUND_BIAS, COEF_FRAC);
                    if rounded > 32767 then
                        y := to_signed(32767, 16);
                        clip <= '1';
                    elsif rounded < -32768 then
                        y := to_signed(-32768, 16);
                        clip <= '1';
                    else
                        y := resize(rounded, 16);
                    end if;

                    -- After six stores, gx is in bits 15..0 and az in bits 95..80.
                    out_reg <= std_logic_vector(y) & out_reg(95 downto 16);
                    acc <= (others => '0');
                    if ch = 5 then
                        state <= S_PUBLISH;
                    else
                        ch <= ch + 1;
                        state <= S_MAC;
                    end if;

                when S_PUBLISH =>
                    -- The new flag becomes visible only with the complete result.
                    raw_w0 <= in_reg(31 downto 0);
                    raw_w1 <= in_reg(63 downto 32);
                    raw_w2 <= in_reg(95 downto 64);
                    filt_w0 <= out_reg(31 downto 0);
                    filt_w1 <= out_reg(63 downto 32);
                    filt_w2 <= out_reg(95 downto 64);
                    ts_out <= ts_reg;
                    info_out <= info_reg;
                    if blink_cnt = BLINK_SAMPLES-1 then
                        blink_cnt <= 0;
                        alive <= not alive;
                    else
                        blink_cnt <= blink_cnt + 1;
                    end if;
                    state <= S_IDLE;
            end case;
        end if;
    end process;
end rtl;
