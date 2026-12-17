library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

-- Replays tb_input.txt through iir_filter or fir_filter (generic SEL_IIR) and compares every output
-- bit-exactly with the model output (tb_iir_expected.txt / tb_fir_expected.txt).
-- Also reports the latency in clocks from the input toggle to the published output.
entity tb_filter_replay is
    Generic ( SEL_IIR : boolean := true );
end tb_filter_replay;

architecture sim of tb_filter_replay is
    signal clk  : std_logic := '0';
    signal rst  : std_logic := '1';
    signal done : boolean := false;
    signal w0, w1, w2, ts, info : std_logic_vector(31 downto 0) := (others => '0');
    signal f0, f1, f2, ts_o, info_o : std_logic_vector(31 downto 0);
    signal dbg : std_logic_vector(5 downto 0);
begin
    clk <= not clk after 5 ns when not done else '0';

    g_iir : if SEL_IIR generate
        dut : entity work.iir_filter port map (clk => clk, rst => rst,
            sample_w0 => w0, sample_w1 => w1, sample_w2 => w2, ts_in => ts, info_in => info,
            filt_w0 => f0, filt_w1 => f1, filt_w2 => f2, ts_out => ts_o, info_out => info_o, dbg_led => dbg);
    end generate;
    g_fir : if not SEL_IIR generate
        dut : entity work.fir_filter port map (clk => clk, rst => rst,
            sample_w0 => w0, sample_w1 => w1, sample_w2 => w2, ts_in => ts, info_in => info,
            filt_w0 => f0, filt_w1 => f1, filt_w2 => f2, ts_out => ts_o, info_out => info_o, dbg_led => dbg);
    end generate;

    process
        file fin : text open read_mode is "tb_input.txt";
        file fexp : text;
        variable lin, lexp : line;
        type int6 is array (0 to 5) of integer;
        variable x, e : int6;
        variable f : std_logic_vector(95 downto 0);
        variable n, errors, clocks, lat_min, lat_max : natural := 0;
        variable flag : std_logic := '0';
        function pack(hi, lo : integer) return std_logic_vector is
        begin
            return std_logic_vector(to_signed(hi, 16)) & std_logic_vector(to_signed(lo, 16));
        end function;
    begin
        if SEL_IIR then file_open(fexp, "tb_iir_expected.txt", read_mode);
        else            file_open(fexp, "tb_fir_expected.txt", read_mode); end if;
        lat_min := natural'high;
        wait for 40 ns;
        wait until falling_edge(clk);
        rst <= '0';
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
            info <= std_logic_vector(to_unsigned(n mod 65536, 16)) & x"000" & "001" & flag;
            clocks := 0;
            loop
                wait until rising_edge(clk);
                clocks := clocks + 1;
                exit when ts_o = std_logic_vector(to_unsigned(n, 32)) and info_o(0) = flag;
                assert clocks < 1000 report "timeout: no output" severity failure;
            end loop;
            if clocks < lat_min then lat_min := clocks; end if;
            if clocks > lat_max then lat_max := clocks; end if;
            wait until falling_edge(clk);
            f := f2 & f1 & f0;
            for i in 0 to 5 loop
                if to_integer(signed(f(16*i+15 downto 16*i))) /= e(i) then
                    errors := errors + 1;
                    if errors <= 5 then
                        report "mismatch sample " & integer'image(n) & " ch " & integer'image(i) & ": got "
                            & integer'image(to_integer(signed(f(16*i+15 downto 16*i)))) & " expected " & integer'image(e(i));
                    end if;
                end if;
            end loop;
            n := n + 1;
        end loop;
        report "samples: " & integer'image(n) & ", channel mismatches: " & integer'image(errors)
             & ", latency clocks min/max: " & integer'image(lat_min) & "/" & integer'image(lat_max)
             & ", clip flag: " & std_logic'image(dbg(3)) & ", overrun flag: " & std_logic'image(dbg(4));
        assert errors = 0 report "TEST FAILED" severity failure;
        report "TEST PASSED";
        done <= true;
        wait;
    end process;
end sim;

-- Top levels for the two runs (avoids passing generics on the command line).
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_iir_replay is end tb_iir_replay;
architecture top of tb_iir_replay is begin
    u : entity work.tb_filter_replay generic map (SEL_IIR => true);
end top;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_fir_replay is end tb_fir_replay;
architecture top of tb_fir_replay is begin
    u : entity work.tb_filter_replay generic map (SEL_IIR => false);
end top;
