library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

-- 1. Replays tb_input.txt and compares every output with tb_expected.txt (bit exact).
-- 2. Checks the debug flags: init, alive, clip, stale, overrun and rst.
-- The DUT is given CLK_HZ = 1000 so that the 200 ms "stale" timeout is only 200 clocks.
entity tb_iir_filter is
end tb_iir_filter;

architecture sim of tb_iir_filter is
    signal clk  : std_logic := '0';
    signal rst  : std_logic := '1';
    signal done : boolean := false;
    signal w0, w1, w2, ts, info : std_logic_vector(31 downto 0) := (others => '0');
    signal f0, f1, f2, ts_o, info_o : std_logic_vector(31 downto 0);
    signal dbg : std_logic_vector(5 downto 0);
    signal alive_edges : natural := 0;
begin
    clk <= not clk after 5 ns when not done else '0';

    dut : entity work.iir_filter
        generic map (CLK_HZ => 1000)
        port map (clk => clk, rst => rst,
                  sample_w0 => w0, sample_w1 => w1, sample_w2 => w2, ts_in => ts, info_in => info,
                  filt_w0 => f0, filt_w1 => f1, filt_w2 => f2, ts_out => ts_o, info_out => info_o,
                  dbg_led => dbg);

    -- count the toggles of the "alive" LED while the filter is not in reset
    process(dbg)
    begin
        if rst = '0' and dbg(1)'event then
            alive_edges <= alive_edges + 1;
        end if;
    end process;

    process
        file fin  : text open read_mode is "tb_input.txt";
        file fexp : text open read_mode is "tb_expected.txt";
        variable lin, lexp : line;
        type int6 is array (0 to 5) of integer;
        variable x, e : int6;
        variable f : std_logic_vector(95 downto 0);
        variable n, errors : natural := 0;
        variable flag : std_logic := '0';
        variable expect_clip : boolean := false;
        function pack(hi, lo : integer) return std_logic_vector is
        begin
            return std_logic_vector(to_signed(hi, 16)) & std_logic_vector(to_signed(lo, 16));
        end function;
    begin
        wait for 40 ns;
        wait until falling_edge(clk);
        rst <= '0';

        ------------------------------------------------------------------
        -- 1. bit-exact comparison
        ------------------------------------------------------------------
        while not endfile(fin) loop
            readline(fin, lin);
            readline(fexp, lexp);
            for i in 0 to 5 loop
                read(lin, x(i));
                read(lexp, e(i));
            end loop;
            flag := not flag;
            wait until falling_edge(clk);
            w0 <= pack(x(1), x(0));
            w1 <= pack(x(3), x(2));
            w2 <= pack(x(5), x(4));
            ts <= std_logic_vector(to_unsigned(n, 32));
            info <= (31 downto 1 => '0') & flag;
            wait until ts_o = std_logic_vector(to_unsigned(n, 32)) and info_o(0) = flag
                for 10 us;
            wait until falling_edge(clk);
            assert ts_o = std_logic_vector(to_unsigned(n, 32)) and info_o(0) = flag
                report "timeout: no output" severity failure;
            f := f2 & f1 & f0;
            for i in 0 to 5 loop
                if to_integer(signed(f(16*i+15 downto 16*i))) /= e(i) then
                    errors := errors + 1;
                end if;
                if e(i) = 32767 or e(i) = -32768 then
                    expect_clip := true;
                end if;
            end loop;
            n := n + 1;
        end loop;
        report "samples: " & integer'image(n) & ", mismatches: " & integer'image(errors);
        assert errors = 0 report "TEST FAILED" severity failure;

        ------------------------------------------------------------------
        -- 2. debug flags
        ------------------------------------------------------------------
        assert dbg(5) = '0' report "rst flag on while running" severity failure;
        assert dbg(2) = '1' report "init flag not set" severity failure;
        assert dbg(0) = '0' report "stale flag set while samples arrive" severity failure;
        assert dbg(4) = '0' report "overrun flag set during normal replay" severity failure;
        assert (dbg(3) = '1') = expect_clip
            report "clip flag does not match the expected data (clipped values: "
                   & boolean'image(expect_clip) & ")" severity failure;
        assert alive_edges >= n / 52 - 1 and alive_edges >= 1
            report "alive flag did not blink (edges: " & integer'image(alive_edges) & ")"
            severity failure;
        report "alive toggled " & integer'image(alive_edges) & " times, clip = " & std_logic'image(dbg(3));

        -- no new sample for more than 200 clocks -> stale
        wait for 3 us;
        assert dbg(0) = '1' report "stale flag not set without samples" severity failure;

        -- a new sample clears stale; a second one while still busy sets overrun
        flag := not flag;
        wait until falling_edge(clk);
        info <= (31 downto 1 => '0') & flag;
        wait for 100 ns;
        assert dbg(0) = '0' report "stale flag not cleared by new sample" severity failure;
        assert dbg(4) = '0' report "overrun set too early" severity failure;
        flag := not flag;
        info <= (31 downto 1 => '0') & flag;
        wait for 100 ns;
        assert dbg(4) = '1' report "overrun flag not set" severity failure;
        wait for 5 us;
        assert dbg(4) = '1' report "overrun flag is not sticky" severity failure;

        -- reset: flags drop, rst follows, filter starts again from scratch
        info <= (others => '0');
        flag := '0';
        wait until falling_edge(clk);
        rst <= '1';
        wait for 20 ns;
        assert dbg(5) = '1' report "rst flag does not follow rst" severity failure;
        assert dbg(4) = '0' and dbg(3) = '0' and dbg(2) = '0' and dbg(1) = '0' and dbg(0) = '0'
            report "flags not cleared by reset" severity failure;
        wait until falling_edge(clk);
        rst <= '0';
        wait for 100 ns;
        assert dbg(5) = '0' report "rst flag stuck" severity failure;
        assert dbg(2) = '0' report "init flag set without a sample after reset" severity failure;

        report "TEST PASSED";
        done <= true;
        wait;
    end process;
end sim;
