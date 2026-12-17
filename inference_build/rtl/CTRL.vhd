library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- SPI master for the LSM6DSO32. Same FSM as before, with these changes:
--   * config table (reset, BDU+IF_INC, accel, gyro) with a 10 ms wait before each write
--   * burst read: nbytes bytes per frame, CS stays low, address auto-increments
--   * data_ready now pulses once PER BYTE, frame_done pulses once per frame (s6)
--   * conf_done goes high when the IMU is configured
entity CTRL is
    Generic ( CLK_HZ : natural := 250_000 );   -- frequency of clk (= SCLK frequency, see output process)
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           en : in STD_LOGIC;
           addr1 : in STD_LOGIC_VECTOR (7 downto 0);
           nbytes : in STD_LOGIC_VECTOR (3 downto 0);   -- bytes to read in this frame (1..15)

           data1 : out STD_LOGIC_VECTOR (7 downto 0);
           data_ready : out STD_LOGIC;                  -- 1 clk pulse per received byte, data1 valid
           frame_done : out STD_LOGIC;                  -- 1 clk pulse when a read frame has finished
           conf_done : out STD_LOGIC;                   -- '1' once the IMU configuration is written
           cs : out STD_LOGIC;
           SCLK : out STD_LOGIC;
           MOSI : out STD_LOGIC;
           MISO : in STD_LOGIC);
end CTRL;

architecture fsm_ctrl of CTRL is

   -- Config words: R/W bit (0 = write) & 7-bit address & 8-bit value
   constant N_CONF : integer := 4;
   type conf_array is array (0 to N_CONF-1) of std_logic_vector(15 downto 0);
   constant CONF_TABLE : conf_array := (
      x"1201",  -- CTRL3_C : SW_RESET
      x"1244",  -- CTRL3_C : BDU=1, IF_INC=1
      x"1040",  -- CTRL1_XL: ODR 104 Hz, +-4 g
      x"1144"   -- CTRL2_G : ODR 104 Hz, +-500 dps
   );
   constant WAIT_CYCLES : integer := CLK_HZ / 100;      -- 10 ms

   signal addr_reg, data_reg : std_logic_vector(7 downto 0);
   signal addr_reg_conf : std_logic_vector(15 downto 0) := x"1201";
   signal init_step : integer range 0 to N_CONF-1 := 0;

   signal count : unsigned(2 downto 0);
   signal count_conf : unsigned(3 downto 0);
   signal wait_cnt : integer range 0 to WAIT_CYCLES := 0;
   signal conf_flag: std_logic := '0';

   signal n_reg : unsigned(3 downto 0);        -- latched nbytes
   signal byte_cnt : unsigned(3 downto 0);     -- bytes already received in this frame
   signal byte_flag : std_logic := '0';        -- 1-cycle pulse after each completed byte

   TYPE STATE_TYPE IS (
      s0, s1, s2, s3, s4, s5, s6,
      s_conf_w, s_conf_1, s_conf_2, s_conf_3
   );

   SIGNAL current_state : STATE_TYPE ;
   SIGNAL next_state : STATE_TYPE ;

begin

   ----------------------------------------------------------------------------
   -- 1. Synchronous Process (Registers and Flags)
   ----------------------------------------------------------------------------
   clocked : PROCESS(clk, rst)
   BEGIN
      IF (rst = '1') THEN
         current_state <= s0;
         count <= (others=>'0');
         count_conf <= (others=>'0');
         addr_reg <= (others=>'0');
         data_reg <= (others=>'0');
         conf_flag <= '0';
         addr_reg_conf <= x"1201";
         init_step <= 0;
         wait_cnt <= 0;
         n_reg <= (others=>'0');
         byte_cnt <= (others=>'0');
         byte_flag <= '0';

      ELSIF rising_edge(clk) THEN
         current_state <= next_state;

         count <= count;
         count_conf <= count_conf;
         addr_reg <= addr_reg;
         data_reg <= data_reg;
         addr_reg_conf <= addr_reg_conf;
         conf_flag <= conf_flag;
         init_step <= init_step;
         wait_cnt <= wait_cnt;
         n_reg <= n_reg;
         byte_cnt <= byte_cnt;
         byte_flag <= '0';                      -- default: pulse lasts one cycle

         CASE current_state IS
         WHEN s0 =>
            count <= (others=>'0');
            count_conf <= (others=>'0');
            wait_cnt <= 0;
            addr_reg <= (others=>'1');
            -- init_step is only cleared before the first config pass
            IF conf_flag = '0' THEN
               init_step <= 0;
            END IF;

         WHEN s1 =>
            addr_reg <= '1' & addr1(6 downto 0);
            n_reg <= unsigned(nbytes);
            byte_cnt <= (others=>'0');

         WHEN s2 =>
            addr_reg <= addr_reg(6 downto 0) & '0';
            count <= count + 1;

         WHEN s3 =>
             count <= count + 1;

         WHEN s4 =>                             -- stays here for all nbytes bytes
            data_reg <= data_reg(6 downto 0) & MISO ;
            count <= count + 1;
            IF count = 7 THEN                   -- last bit of this byte shifted in
               byte_cnt <= byte_cnt + 1;
               byte_flag <= '1';
            END IF;

         WHEN s_conf_w =>
            IF wait_cnt < WAIT_CYCLES THEN
               wait_cnt <= wait_cnt + 1;
            END IF;

         WHEN s_conf_1 =>
            count_conf <= (others=>'0');
            addr_reg_conf <= CONF_TABLE(init_step);

         WHEN s_conf_2 =>
            addr_reg_conf <= addr_reg_conf(14 downto 0) & '0';
            count_conf <= count_conf + 1;

         WHEN s_conf_3 =>
             count_conf <= count_conf + 1;
             IF (count_conf = 14) THEN
                 wait_cnt <= 0;
                 IF init_step = N_CONF-1 THEN
                     conf_flag <= '1';
                 ELSE
                     init_step <= init_step + 1;
                 END IF;
             END IF;

         WHEN OTHERS =>
            NULL;
         END CASE;
      END IF;
   END PROCESS clocked;

   ----------------------------------------------------------------------------
   -- 2. Next State Logic (Combinational)
   ----------------------------------------------------------------------------
   nextstate : PROCESS (current_state, en, conf_flag, count, count_conf, init_step,
                        wait_cnt, byte_cnt, n_reg)
   BEGIN
      CASE current_state IS
      WHEN s0 =>
         IF (en = '0') THEN
            next_state <= s0;
         ELSIF (conf_flag = '0') THEN
            next_state <= s_conf_w;
         ELSE
            next_state <= s1;
         END IF;

      WHEN s1 =>
            next_state <= s2;

      WHEN s2 =>
         IF (count = 7) THEN
            next_state <= s3;
         ELSE
            next_state <= s2;
         END IF;

      WHEN s3 =>
         IF (count = 7) THEN
            next_state <= s4;
         ELSE
            next_state <= s3;
         END IF;

      WHEN s4 =>
         IF (count = 7 AND (byte_cnt + 1) = n_reg) THEN   -- last bit of last byte
            next_state <= s5;
         ELSE
            next_state <= s4;
         END IF;

      WHEN s5 =>
            next_state <= s6;

      WHEN s6 =>
            next_state <= s0;

      WHEN s_conf_w =>
         IF (wait_cnt = WAIT_CYCLES) THEN
            next_state <= s_conf_1;
         ELSE
            next_state <= s_conf_w;
         END IF;

      WHEN s_conf_1 =>
            next_state <= s_conf_2;

      WHEN s_conf_2 =>
         IF (count_conf = 15) THEN
            next_state <= s_conf_3;
         ELSE
            next_state <= s_conf_2;
         END IF;

      WHEN s_conf_3 =>
         IF (count_conf = 14) THEN
             IF init_step = N_CONF-1 THEN
                 next_state <= s0;
             ELSE
                 next_state <= s_conf_w;
             END IF;
         ELSE
            next_state <= s_conf_3;
         END IF;

      WHEN OTHERS =>
         next_state <= s0;
      END CASE;
   END PROCESS nextstate;

   ----------------------------------------------------------------------------
   -- 3. Output Logic (unchanged scheme: SCLK = not clk while shifting)
   ----------------------------------------------------------------------------
   output : PROCESS (current_state, clk, addr_reg, data_reg, addr_reg_conf, byte_flag, conf_flag)
   BEGIN
      cs <= '1';
      MOSI <= '0';
      SCLK <= '0';
      data1 <= data_reg;
      data_ready <= '0';
      frame_done <= '0';
      conf_done <= conf_flag;

      CASE current_state IS
      WHEN s0 =>
         NULL;

      WHEN s1 =>
         cs <= '0';

      WHEN s2 =>
         cs <= '0';
         MOSI <= addr_reg(7);
         SCLK <= not clk;

      WHEN s3 =>
         cs <= '0';
         SCLK <= '1';

      WHEN s4 =>
         cs <= '0';
         SCLK <= not clk;
         data_ready <= byte_flag;     -- strobe for bytes 1..n-1 (byte n is strobed in s5)

      WHEN s5 =>
         SCLK <= '1';
         data_ready <= byte_flag;     -- strobe for the last byte

       WHEN s6 =>
         SCLK <= '1';
         frame_done <= '1';

       WHEN s_conf_w =>
         NULL;

       WHEN s_conf_1 =>
         cs <= '0';

       WHEN s_conf_2 =>
         cs <= '0';
         MOSI <= addr_reg_conf(15);
         SCLK <= not clk;

       WHEN s_conf_3 =>
         SCLK <= '0';

      WHEN OTHERS =>
         NULL;
      END CASE;
   END PROCESS output;

end fsm_ctrl;
