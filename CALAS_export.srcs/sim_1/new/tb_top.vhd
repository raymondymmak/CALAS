library ieee;
use ieee.std_logic_1164.all;

entity tb_top is
-- Testbench has no external ports
end entity;

architecture sim of tb_top is
  signal sys_clock   : std_logic := '0';
  signal reset_rtl   : std_logic := '0';
  signal uart0_txd   : std_logic;
  signal uart0_rxd   : std_logic := '1'; -- Idle high
  signal gpio_o      : std_logic_vector(0 downto 0);
begin

  -- Generate 125 MHz system clock (8 ns period)
  sys_clock <= not sys_clock after 4 ns;

  -- Instantiate your Block Design wrapper (replace design_1_wrapper with your wrapper name)
  uut: entity work.design_1_wrapper
    port map (
      sys_clock      => sys_clock,
      reset_rtl      => reset_rtl,
      uart0_txd_o_0  => uart0_txd,
      uart0_rxd_i_0  => uart0_rxd,
      gpio_o_0       => gpio_o
    );

  -- Stimulus process
  stim_proc: process
  begin
    -- Hold reset high (button pressed on PYNQ-Z2) for 100 ns
    reset_rtl <= '1';
    wait for 100 ns;
    
    -- Release reset
    reset_rtl <= '0';
    
    -- Let simulation run for 5 ms to allow bootloader execution
    wait for 1 ms;
    
    report "Simulation Finished" severity failure;
  end process;

end architecture;