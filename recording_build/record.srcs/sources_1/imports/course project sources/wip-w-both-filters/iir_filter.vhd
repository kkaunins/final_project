library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.iir_coeffs_pkg.all;

-- 6-channel IIR low-pass: cascaded direct form I biquads, ONE multiplier shared
-- by all channels. Put it behind IMU_Sequencer (same clk and rst) and in front of
-- sample_mux. A new sample is detected when info_in(0) toggles. All outputs
-- (filtered words, timestamp, info) change on the same clock edge.
-- The raw sample is NOT passed through: take it directly from IMU_Sequencer.
-- Latency: 6 * N_SECTIONS * 6 + 2 clocks (about 0.3 ms at 250 kHz for order 4).
--
-- dbg_led (for the PYNQ-Z2 RGB LEDs, see the table in the README / chat):
--   dbg_led(0) stale   : no new sample from IMU_Sequencer for 200 ms
--   dbg_led(1) alive   : toggles every 52 filtered samples (about 0.5 s): blinking = filter works
--   dbg_led(2) init    : on once the first sample was received (filter state initialised)
--   dbg_led(3) clip    : sticky, an output was clipped to int16 (or internal saturation)
--   dbg_led(4) overrun : sticky, a new sample arrived while the filter was still busy
--   dbg_led(5) rst     : follows rst, on while the filter is held in reset
-- The sticky flags and the counters clear on rst. They do not change the filter result.
entity iir_filter is
    Generic ( CLK_HZ : natural := 250_000 );              -- frequency of clk, only sets the stale timeout
    Port (
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;                        -- active high
        sample_w0 : in  STD_LOGIC_VECTOR(31 downto 0);    -- gy & gx
        sample_w1 : in  STD_LOGIC_VECTOR(31 downto 0);    -- ax & gz
        sample_w2 : in  STD_LOGIC_VECTOR(31 downto 0);    -- az & ay
        ts_in     : in  STD_LOGIC_VECTOR(31 downto 0);
        info_in   : in  STD_LOGIC_VECTOR(31 downto 0);

        filt_w0   : out STD_LOGIC_VECTOR(31 downto 0);
        filt_w1   : out STD_LOGIC_VECTOR(31 downto 0);
        filt_w2   : out STD_LOGIC_VECTOR(31 downto 0);
        ts_out    : out STD_LOGIC_VECTOR(31 downto 0);
        info_out  : out STD_LOGIC_VECTOR(31 downto 0);
        dbg_led   : out STD_LOGIC_VECTOR(5 downto 0)
    );
end iir_filter;

architecture rtl of iir_filter is
    constant SIG_W    : natural := 25;   -- internal sample, 8 fraction bits
    constant SIG_FRAC : natural := 8;
    constant COEF_W   : natural := 18;
    constant ACC_W    : natural := 48;

    constant STALE_CYCLES  : natural := CLK_HZ / 5;     -- 200 ms
    constant BLINK_SAMPLES : natural := 52;

    subtype sig_t is signed(SIG_W-1 downto 0);
    type state_mem is array (0 to 6*N_SECTIONS-1) of sig_t;
    type state_type is (S_IDLE, S_LOAD, S_MAC, S_STORE, S_PUBLISH);

    signal state : state_type;
    signal x1, x2, y1, y2 : state_mem;
    signal cur      : sig_t;
    signal acc      : signed(ACC_W-1 downto 0);
    signal ch       : integer range 0 to 5;
    signal sec      : integer range 0 to N_SECTIONS-1;
    signal term     : integer range 0 to 4;
    signal first    : std_logic;
    signal last_flag: std_logic;
    signal in_reg   : std_logic_vector(95 downto 0);
    signal out_reg  : std_logic_vector(95 downto 0);
    signal ts_reg, info_reg : std_logic_vector(31 downto 0);

    -- debug
    signal stale_cnt  : natural range 0 to STALE_CYCLES;
    signal stale      : std_logic;
    signal blink_cnt  : natural range 0 to BLINK_SAMPLES-1;
    signal alive      : std_logic;
    signal clip       : std_logic;
    signal overrun    : std_logic;

    -- channel c of a 96-bit sample, scaled to the internal format
    function channel(v : std_logic_vector(95 downto 0); c : natural) return sig_t is
    begin
        return shift_left(resize(signed(v(16*c+15 downto 16*c)), SIG_W), SIG_FRAC);
    end function;
begin
    dbg_led <= rst & overrun & clip & (not first) & alive & stale;

    process(clk, rst)
        variable idx     : integer range 0 to 6*N_SECTIONS-1;
        variable operand : sig_t;
        variable rounded : signed(ACC_W-1 downto 0);
        variable y       : sig_t;
        variable o       : signed(SIG_W downto 0);
    begin
        if rst = '1' then
            state <= S_IDLE;
            first <= '1';
            last_flag <= '0';
            ch <= 0; sec <= 0; term <= 0;
            acc <= (others => '0');
            stale_cnt <= 0; stale <= '0';
            blink_cnt <= 0; alive <= '0';
            clip <= '0'; overrun <= '0';
            filt_w0 <= (others => '0'); filt_w1 <= (others => '0'); filt_w2 <= (others => '0');
            ts_out <= (others => '0');  info_out <= (others => '0');
        elsif rising_edge(clk) then
            idx := ch * N_SECTIONS + sec;

            -- debug: time since the last sample was taken over
            if state = S_IDLE and info_in(0) /= last_flag then
                stale_cnt <= 0;
                stale <= '0';
            elsif stale_cnt < STALE_CYCLES then
                stale_cnt <= stale_cnt + 1;
            else
                stale <= '1';
            end if;
            -- debug: a sample arrived while the previous one was still being filtered
            if state /= S_IDLE and info_in(0) /= last_flag then
                overrun <= '1';
            end if;

            case state is
                when S_IDLE =>
                    if info_in(0) /= last_flag then
                        last_flag <= info_in(0);
                        in_reg <= sample_w2 & sample_w1 & sample_w0;
                        ts_reg <= ts_in;
                        info_reg <= info_in;
                        state <= S_LOAD;
                    end if;

                when S_LOAD =>
                    -- first sample after reset: start in steady state (no gravity step)
                    if first = '1' then
                        for c in 0 to 5 loop
                            for s in 0 to N_SECTIONS-1 loop
                                x1(c*N_SECTIONS+s) <= channel(in_reg, c);
                                x2(c*N_SECTIONS+s) <= channel(in_reg, c);
                                y1(c*N_SECTIONS+s) <= channel(in_reg, c);
                                y2(c*N_SECTIONS+s) <= channel(in_reg, c);
                            end loop;
                        end loop;
                        first <= '0';
                    end if;
                    ch <= 0; sec <= 0; term <= 0;
                    cur <= channel(in_reg, 0);
                    acc <= (others => '0');
                    state <= S_MAC;

                when S_MAC =>
                    case term is
                        when 0 => operand := cur;
                        when 1 => operand := x1(idx);
                        when 2 => operand := x2(idx);
                        when 3 => operand := y1(idx);
                        when 4 => operand := y2(idx);
                    end case;
                    acc <= acc + resize(to_signed(COEFS(sec)(term), COEF_W) * operand, ACC_W);
                    if term = 4 then
                        term <= 0;
                        state <= S_STORE;
                    else
                        term <= term + 1;
                    end if;

                when S_STORE =>
                    -- round, then saturate to SIG_W bits
                    rounded := shift_right(acc + to_signed(2**(COEF_FRAC-1), ACC_W), COEF_FRAC);
                    if rounded > 2**(SIG_W-1) - 1 then
                        y := to_signed(2**(SIG_W-1) - 1, SIG_W);
                        clip <= '1';
                    elsif rounded < -(2**(SIG_W-1)) then
                        y := to_signed(-(2**(SIG_W-1)), SIG_W);
                        clip <= '1';
                    else
                        y := resize(rounded, SIG_W);
                    end if;

                    x2(idx) <= x1(idx);  x1(idx) <= cur;
                    y2(idx) <= y1(idx);  y1(idx) <= y;
                    acc <= (others => '0');

                    if sec /= N_SECTIONS-1 then
                        sec <= sec + 1;
                        cur <= y;
                        state <= S_MAC;
                    else
                        -- back to int16
                        o := shift_right(resize(y, SIG_W+1) + 2**(SIG_FRAC-1), SIG_FRAC);
                        if o > 32767 then
                            o := to_signed(32767, SIG_W+1);
                            clip <= '1';
                        elsif o < -32768 then
                            o := to_signed(-32768, SIG_W+1);
                            clip <= '1';
                        end if;
                        -- shift in from the top: after 6 channels gx is at [15:0]
                        out_reg <= std_logic_vector(o(15 downto 0)) & out_reg(95 downto 16);
                        sec <= 0;
                        if ch = 5 then
                            state <= S_PUBLISH;
                        else
                            ch <= ch + 1;
                            cur <= channel(in_reg, ch + 1);
                            state <= S_MAC;
                        end if;
                    end if;

                when S_PUBLISH =>
                    filt_w0 <= out_reg(31 downto 0);
                    filt_w1 <= out_reg(63 downto 32);
                    filt_w2 <= out_reg(95 downto 64);
                    ts_out <= ts_reg;
                    info_out <= info_reg;
                    -- debug: blink every BLINK_SAMPLES published samples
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
