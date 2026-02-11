library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity generic_counter_testbench is
--  Port ( );
end generic_counter_testbench;

architecture Behavioral of generic_counter_testbench is
  signal clk, incr: std_logic := '0';
  signal resn : std_logic  := '1';
  signal max: std_logic;
  signal max_num: std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(200, 16));
begin
    uut : entity work.generic_counter ( Behavioral )
        generic map(N => 16)
        port map (clk => clk, resn => resn, incr => incr, max_num => max_num, max => max);
        
    clk <= not clk after 5 ns;
    resn <= '0' after 20 ns;
    incr <= '1' after 20 ns;
end Behavioral;