library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Chooses which sample stream continues down the PL pipeline (normalisation, window, NN).
--
--   sel = "00"  raw   (straight from IMU_Sequencer)
--   sel = "01"  IIR   (iir_filter)
--   sel = "10"  FIR   (classmate's filter)
--   sel = "11"  RECORD mode: all three streams of the SAME sample, one after the other
--
-- Record mode (sel = "11") is for collecting the dataset with the three streams side by side.
-- For every new raw sample the mux waits until both filters have published that same sample
-- (same sequence number and flag), then emits three outputs, each with its own out_valid pulse
-- and each held for HOLD_CLKS clocks so the PS can read it:  raw (tag 00), IIR (01), FIR (10).
-- All three carry that sample's own sequence number, and the same timestamp, so the PS can
-- pair them. If a newer raw sample arrives before the three are out (a filter is too slow or
-- stopped), the group is abandoned and the mux restarts on the newer sample; the PS must treat
-- a group that does not contain all three tags as incomplete.
--
-- Every source is a bundle of five 32-bit words that all change on the same clock edge:
--   w0 = gy & gx, w1 = ax & gz, w2 = az & ay, ts = timestamp, info = seq[31:16] .. who_ok[1] flag[0]
-- where flag (bit 0) toggles once per new sample.
--
-- Output: the bundle of the selected source, held in registers until the next sample of that
-- source arrives (so the words are always one consistent sample), and out_valid = 1 clock pulse
-- for every new sample.
--   out_info(31:4) = source info(31:4)       (sequence number)
--   out_info(3:2)  = the stream that produced THIS output (00 raw, 01 IIR, 10 FIR)
--   out_info(1)    = source info(1)          (who_ok)
--   out_info(0)    = toggles for every output sample (use it like cpu_flag)
--
-- sel comes from an AXI GPIO (another clock domain). It goes through a 2 flip-flop synchroniser
-- and is only accepted after it has been stable for two clocks, so a bit skew or glitch cannot
-- select a wrong source. When the selection changes the mux re-synchronises on the new source's
-- current flag, so switching never produces a phantom sample.
-- A change of selection also abandons any record-mode group in progress.
-- After reset the current flag of the raw source is taken as "already seen", so a source that is
-- not reset in exactly the same cycle cannot create a phantom sample.
-- Use the same clk and rst (active high) as IMU_Sequencer and the filters.
entity sample_mux is
    Generic ( HOLD_CLKS : positive := 48 );   -- record mode: clocks each of the 3 outputs is held
    Port (
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;
        sel       : in  STD_LOGIC_VECTOR(1 downto 0);

        s0_w0, s0_w1, s0_w2, s0_ts, s0_info : in STD_LOGIC_VECTOR(31 downto 0);  -- raw
        s1_w0, s1_w1, s1_w2, s1_ts, s1_info : in STD_LOGIC_VECTOR(31 downto 0);  -- IIR
        s2_w0, s2_w1, s2_w2, s2_ts, s2_info : in STD_LOGIC_VECTOR(31 downto 0);  -- FIR

        out_w0, out_w1, out_w2, out_ts, out_info : out STD_LOGIC_VECTOR(31 downto 0);
        out_valid : out STD_LOGIC
    );
end sample_mux;

architecture rtl of sample_mux is
    signal sync1, sync2, sync_prev : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');
    attribute ASYNC_REG : string;
    attribute ASYNC_REG of sync1 : signal is "TRUE";
    attribute ASYNC_REG of sync2 : signal is "TRUE";

    signal sel_act  : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal last_flag: STD_LOGIC := '0';
    signal toggle   : STD_LOGIC := '0';
    signal armed    : STD_LOGIC := '0';               -- '0' for the first clock after reset
    signal rec_st   : natural range 0 to 3 := 0;      -- record mode: 0 wait raw, 1 wait filters, 2 hold raw, 3 hold IIR
    signal cnt      : natural range 0 to HOLD_CLKS-1 := 0;

    signal w0_s, w1_s, w2_s, ts_s, info_s : STD_LOGIC_VECTOR(31 downto 0);

    function flag_of(s : STD_LOGIC_VECTOR(1 downto 0); a, b, c : STD_LOGIC) return STD_LOGIC is
    begin
        case s is
            when "01"   => return b;
            when "10"   => return c;
            when others => return a;
        end case;
    end function;
begin
    with sel_act select w0_s   <= s1_w0   when "01", s2_w0   when "10", s0_w0   when others;
    with sel_act select w1_s   <= s1_w1   when "01", s2_w1   when "10", s0_w1   when others;
    with sel_act select w2_s   <= s1_w2   when "01", s2_w2   when "10", s0_w2   when others;
    with sel_act select ts_s   <= s1_ts   when "01", s2_ts   when "10", s0_ts   when others;
    with sel_act select info_s <= s1_info when "01", s2_info when "10", s0_info when others;

    process(clk, rst)
    begin
        if rst = '1' then
            sync1 <= (others => '0');
            sync2 <= (others => '0');
            sync_prev <= (others => '0');
            sel_act <= "00";
            last_flag <= '0';
            toggle <= '0';
            armed <= '0';
            rec_st <= 0;
            cnt <= 0;
            out_w0 <= (others => '0');  out_w1 <= (others => '0');  out_w2 <= (others => '0');
            out_ts <= (others => '0');  out_info <= (others => '0');
            out_valid <= '0';
        elsif rising_edge(clk) then
            sync1 <= sel;
            sync2 <= sync1;
            sync_prev <= sync2;
            out_valid <= '0';

            if armed = '0' then
                -- first clock after reset: whatever the raw flag is now counts as "already seen"
                armed <= '1';
                last_flag <= s0_info(0);
            elsif sync2 = sync_prev and sync2 /= sel_act then
                -- new selection, stable for two clocks: adopt it and take its current flag
                -- as "already seen", so no sample is produced by the switch itself
                sel_act <= sync2;
                last_flag <= flag_of(sync2, s0_info(0), s1_info(0), s2_info(0));
                rec_st <= 0;
            elsif sel_act = "11" then
                -- record mode: raw, IIR and FIR of one sample, one after the other
                case rec_st is
                    when 0 =>
                        if s0_info(0) /= last_flag then
                            last_flag <= s0_info(0);
                            rec_st <= 1;
                        end if;
                    when 1 =>
                        if s0_info(0) /= last_flag then
                            rec_st <= 0;                      -- newer sample: start over on it
                        elsif s1_info(0) = last_flag and s2_info(0) = last_flag
                              and s1_info(31 downto 16) = s0_info(31 downto 16)
                              and s2_info(31 downto 16) = s0_info(31 downto 16) then
                            toggle <= not toggle;
                            out_w0 <= s0_w0;  out_w1 <= s0_w1;  out_w2 <= s0_w2;  out_ts <= s0_ts;
                            out_info <= s0_info(31 downto 4) & "00" & s0_info(1) & (not toggle);
                            out_valid <= '1';
                            cnt <= 0;
                            rec_st <= 2;
                        end if;
                    when 2 =>
                        if s0_info(0) /= last_flag then
                            rec_st <= 0;
                        elsif cnt = HOLD_CLKS-1 then
                            toggle <= not toggle;
                            out_w0 <= s1_w0;  out_w1 <= s1_w1;  out_w2 <= s1_w2;  out_ts <= s1_ts;
                            out_info <= s1_info(31 downto 4) & "01" & s1_info(1) & (not toggle);
                            out_valid <= '1';
                            cnt <= 0;
                            rec_st <= 3;
                        else
                            cnt <= cnt + 1;
                        end if;
                    when 3 =>
                        if s0_info(0) /= last_flag then
                            rec_st <= 0;
                        elsif cnt = HOLD_CLKS-1 then
                            toggle <= not toggle;
                            out_w0 <= s2_w0;  out_w1 <= s2_w1;  out_w2 <= s2_w2;  out_ts <= s2_ts;
                            out_info <= s2_info(31 downto 4) & "10" & s2_info(1) & (not toggle);
                            out_valid <= '1';
                            cnt <= 0;
                            rec_st <= 0;
                        else
                            cnt <= cnt + 1;
                        end if;
                end case;
            elsif info_s(0) /= last_flag then
                -- new sample from the selected source
                last_flag <= info_s(0);
                toggle <= not toggle;
                out_w0 <= w0_s;  out_w1 <= w1_s;  out_w2 <= w2_s;
                out_ts <= ts_s;
                out_info <= info_s(31 downto 4) & sel_act & info_s(1) & (not toggle);
                out_valid <= '1';
            end if;
        end if;
    end process;
end rtl;
