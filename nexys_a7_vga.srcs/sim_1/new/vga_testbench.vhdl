library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity vga_testbench is
end vga_testbench;

architecture Behavioral of vga_testbench is
    signal clk, resn : std_logic := '0';
    signal BRAM_PORT_dout : std_logic_vector(31 downto 0) := (others => '0');
begin
    uut: entity work.vga_test_wrapper (STRUCTURE)
        port map(sys_clock => clk, reset => resn);
        
    clk <= not clk after 5 ns;
    resn <= '1' after 20 ns;
end Behavioral;
