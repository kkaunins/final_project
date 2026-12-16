library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Self-checking testbench for sample_mux. Prints TEST PASSED or stops with an assertion.
entity tb_sample_mux is
end tb_sample_mux;

architecture sim of tb_sample_mux is
    signal clk  : std_logic := '0';
    signal rst  : std_logic := '1';
    signal done : boolean := false;
    signal sel  : std_logic_vector(1 downto 0) := "00";

    signal s0_w0, s0_w1, s0_w2, s0_ts, s0_info : std_logic_vector(31 downto 0) := (others => '0');
    signal s1_w0, s1_w1, s1_w2, s1_ts, s1_info : std_logic_vector(31 downto 0) := (others => '0');
    signal s2_w0, s2_w1, s2_w2, s2_ts, s2_info : std_logic_vector(31 downto 0) := (others => '0');
    signal o_w0, o_w1, o_w2, o_ts, o_info : std_logic_vector(31 downto 0);
    signal o_valid : std_logic;
    signal n_valid : natural := 0;

    -- one source publishes a sample: words = base+0..2, timestamp = seq*100, info = seq & flag
    procedure publish(signal w0, w1, w2, ts, info : out std_logic_vector(31 downto 0);
                      constant base : in natural; constant seq : in natural;
                      constant flag : in std_logic) is
    begin
        w0 <= std_logic_vector(to_unsigned(base, 32));
        w1 <= std_logic_vector(to_unsigned(base + 1, 32));
        w2 <= std_logic_vector(to_unsigned(base + 2, 32));
        ts <= std_logic_vector(to_unsigned(seq * 100, 32));
        info <= std_logic_vector(to_unsigned(seq, 16)) & x"000" & "00" & '1' & flag;
    end procedure;
begin
    clk <= not clk after 5 ns when not done else '0';

    dut : entity work.sample_mux
        generic map (HOLD_CLKS => 6)
        port map (clk => clk, rst => rst, sel => sel,
                  s0_w0 => s0_w0, s0_w1 => s0_w1, s0_w2 => s0_w2, s0_ts => s0_ts, s0_info => s0_info,
                  s1_w0 => s1_w0, s1_w1 => s1_w1, s1_w2 => s1_w2, s1_ts => s1_ts, s1_info => s1_info,
                  s2_w0 => s2_w0, s2_w1 => s2_w1, s2_w2 => s2_w2, s2_ts => s2_ts, s2_info => s2_info,
                  out_w0 => o_w0, out_w1 => o_w1, out_w2 => o_w2, out_ts => o_ts,
                  out_info => o_info, out_valid => o_valid);

    process(clk)
    begin
        if rising_edge(clk) and o_valid = '1' then
            n_valid <= n_valid + 1;
        end if;
    end process;

    process
        procedure ticks(n : natural) is
        begin
            for i in 1 to n loop
                wait until falling_edge(clk);
            end loop;
        end procedure;
        variable seen : natural;
        variable last_toggle : std_logic;
    begin
        ticks(4);
        rst <= '0';
        ticks(4);

        -- 1. raw selected (default): a raw sample passes, tagged 00
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1000, 1, '1');
        ticks(4);
        assert n_valid = 1 report "1: raw sample did not produce one valid pulse" severity failure;
        assert o_w0 = std_logic_vector(to_unsigned(1000, 32)) and o_w2 = std_logic_vector(to_unsigned(1002, 32))
            report "1: wrong raw words" severity failure;
        assert o_ts = std_logic_vector(to_unsigned(100, 32)) report "1: wrong timestamp" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(1, 16)) report "1: wrong seq" severity failure;
        assert o_info(3 downto 2) = "00" report "1: wrong tag" severity failure;
        assert o_info(1) = '1' report "1: who_ok lost" severity failure;
        assert o_info(0) = '1' report "1: toggle bit should be 1 after the first sample" severity failure;
        last_toggle := o_info(0);

        -- 2. data on the unselected IIR source is ignored (its flag stays 0, raw flag is 1,
        --    so without re-synchronisation the later switch would create a phantom sample)
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2000, 1, '0');
        ticks(4);
        assert n_valid = 1 report "2: unselected source produced a sample" severity failure;
        assert o_w0 = std_logic_vector(to_unsigned(1000, 32)) report "2: output changed" severity failure;

        -- 3. switch to IIR: its flag (0) differs from the last seen flag (1), but that must NOT count as new
        sel <= "01";
        ticks(8);
        assert n_valid = 1 report "3: switching produced a phantom sample" severity failure;
        assert o_w0 = std_logic_vector(to_unsigned(1000, 32)) report "3: output changed by switching" severity failure;

        -- 4. new IIR sample passes, tagged 01, toggle flips
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2100, 2, '1');
        ticks(4);
        assert n_valid = 2 report "4: IIR sample did not pass" severity failure;
        assert o_w1 = std_logic_vector(to_unsigned(2101, 32)) report "4: wrong IIR words" severity failure;
        assert o_info(3 downto 2) = "01" report "4: wrong tag (IIR)" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(2, 16)) report "4: wrong seq" severity failure;
        assert o_info(0) /= last_toggle report "4: toggle did not flip" severity failure;
        last_toggle := o_info(0);

        -- 5. raw moves on while IIR is selected: ignored
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1100, 2, '0');
        ticks(4);
        assert n_valid = 2 report "5: raw sample leaked through while IIR selected" severity failure;

        -- 6. switch to FIR (flag 0, same as last_flag logic): no phantom, then a FIR sample passes
        sel <= "10";
        ticks(8);
        assert n_valid = 2 report "6: switching to FIR produced a phantom sample" severity failure;
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3000, 3, '1');
        ticks(4);
        assert n_valid = 3 report "6: FIR sample did not pass" severity failure;
        assert o_info(3 downto 2) = "10" report "6: wrong tag (FIR)" severity failure;
        assert o_w2 = std_logic_vector(to_unsigned(3002, 32)) report "6: wrong FIR words" severity failure;
        assert o_info(0) /= last_toggle report "6: toggle did not flip" severity failure;

        -- 7. a one-clock glitch on sel must be ignored; a FIR sample that arrives right at the glitch
        --    must still pass, and an IIR sample arriving then must not
        wait until falling_edge(clk);
        sel <= "01";
        wait until falling_edge(clk);
        sel <= "10";
        wait until falling_edge(clk);          -- the glitch now reaches the synchroniser output
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3100, 4, '0');
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2200, 4, '0');
        ticks(8);
        assert n_valid = 4 report "7: FIR sample lost or IIR sample leaked during sel glitch" severity failure;
        assert o_info(3 downto 2) = "10" report "7: wrong tag after glitch" severity failure;
        assert o_w0 = std_logic_vector(to_unsigned(3100, 32)) report "7: wrong words after glitch" severity failure;

        -- 8. record mode (sel = 11): raw, IIR and FIR of ONE sample, one after the other
        sel <= "11";
        ticks(8);
        assert n_valid = 4 report "8: phantom sample on switch to 11" severity failure;

        -- 8a. raw sample 5 alone is not enough, the group waits for both filters
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1200, 5, '1');
        ticks(10);
        assert n_valid = 4 report "8a: output before the filters published" severity failure;
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2300, 5, '1');
        ticks(10);
        assert n_valid = 4 report "8a: output with only the IIR ready" severity failure;
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3300, 5, '1');
        ticks(3);
        assert n_valid = 5 report "8a: raw part of the group missing" severity failure;
        assert o_info(3 downto 2) = "00" and o_w0 = std_logic_vector(to_unsigned(1200, 32))
            report "8a: first output must be raw" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(5, 16)) and o_ts = std_logic_vector(to_unsigned(500, 32))
            report "8a: raw seq/ts" severity failure;
        last_toggle := o_info(0);
        ticks(6);
        assert n_valid = 6 report "8a: IIR part missing" severity failure;
        assert o_info(3 downto 2) = "01" and o_w0 = std_logic_vector(to_unsigned(2300, 32))
            report "8a: second output must be IIR" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(5, 16)) and o_ts = std_logic_vector(to_unsigned(500, 32))
            report "8a: IIR seq/ts" severity failure;
        assert o_info(0) /= last_toggle report "8a: toggle did not flip (IIR)" severity failure;
        last_toggle := o_info(0);
        ticks(6);
        assert n_valid = 7 report "8a: FIR part missing" severity failure;
        assert o_info(3 downto 2) = "10" and o_w0 = std_logic_vector(to_unsigned(3300, 32))
            report "8a: third output must be FIR" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(5, 16)) and o_ts = std_logic_vector(to_unsigned(500, 32))
            report "8a: FIR seq/ts" severity failure;
        assert o_info(0) /= last_toggle report "8a: toggle did not flip (FIR)" severity failure;
        ticks(30);
        assert n_valid = 7 report "8a: extra outputs after the group" severity failure;

        -- 8b. a newer raw sample (7) arrives while the filters are still on sample 6:
        --     sample 6 is dropped, exactly one full group (for 7) comes out
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1300, 6, '0');
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2400, 6, '0');
        ticks(10);
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1400, 7, '1');
        ticks(10);
        assert n_valid = 7 report "8b: output while a filter is still on an older sample" severity failure;
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2500, 7, '1');
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3500, 7, '1');
        ticks(40);
        assert n_valid = 10 report "8b: expected exactly 3 outputs for sample 7" severity failure;
        assert o_info(3 downto 2) = "10" and o_info(31 downto 16) = std_logic_vector(to_unsigned(7, 16))
            report "8b: last output must be FIR of sample 7" severity failure;

        -- 8c. a newer raw sample in the middle of a group abandons it
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1500, 8, '0');
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2600, 8, '0');
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3600, 8, '0');
        ticks(4);
        assert n_valid = 11 report "8c: raw of sample 8 missing" severity failure;
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1600, 9, '1');
        ticks(3);
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2700, 9, '1');
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3700, 9, '1');
        ticks(40);
        assert n_valid = 14 report "8c: expected raw 8 (partial) + full group 9" severity failure;
        assert o_info(3 downto 2) = "10" and o_info(31 downto 16) = std_logic_vector(to_unsigned(9, 16))
            and o_w0 = std_logic_vector(to_unsigned(3700, 32)) report "8c: last output must be FIR of sample 9" severity failure;

        -- 8d. a filter that is two samples behind has the SAME flag as the raw sample;
        --     only the sequence number tells them apart, so nothing may come out until it catches up
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1700, 10, '0');
        ticks(3);
        publish(s0_w0, s0_w1, s0_w2, s0_ts, s0_info, 1800, 11, '1');
        publish(s1_w0, s1_w1, s1_w2, s1_ts, s1_info, 2900, 11, '1');
        ticks(20);
        assert n_valid = 14 report "8d: output although the FIR is still on sample 9" severity failure;
        publish(s2_w0, s2_w1, s2_w2, s2_ts, s2_info, 3900, 11, '1');
        ticks(40);
        assert n_valid = 17 report "8d: expected the group for sample 11" severity failure;
        assert o_info(31 downto 16) = std_logic_vector(to_unsigned(11, 16)) and o_w0 = std_logic_vector(to_unsigned(3900, 32))
            report "8d: wrong last output" severity failure;

        -- 9. outputs stay stable between samples and valid is only a 1-clock pulse
        seen := n_valid;
        ticks(50);
        assert n_valid = seen and o_valid = '0' report "9: valid not a single pulse" severity failure;
        assert o_w0 = std_logic_vector(to_unsigned(3900, 32)) report "9: output not held" severity failure;

        -- 10. reset clears everything
        rst <= '1';
        ticks(3);
        assert o_w0 = x"00000000" and o_info = x"00000000" and o_valid = '0' report "10: reset did not clear" severity failure;
        rst <= '0';
        ticks(6);
        assert o_info = x"00000000" report "10: spurious output after reset" severity failure;

        report "TEST PASSED";
        done <= true;
        wait;
    end process;
end sim;
