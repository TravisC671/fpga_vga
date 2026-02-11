library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity generic_counter is
    Generic ( N : integer := 8);
    Port ( clk : in STD_LOGIC;
           resn : in STD_LOGIC;
           incr : in STD_LOGIC;
           max_num : in std_logic_vector(N-1 downto 0);
           max : out STD_LOGIC;
           dout : out std_logic_vector(N-1 downto 0)
           );
end generic_counter;

architecture Behavioral of generic_counter is
    signal q_i, next_q_i: std_logic_vector(N-1 downto 0);
begin
    q_i <= next_q_i when rising_edge(clk);
    
    next_q_i <= (others => '0') when resn = '1' else 
                (others => '0') when q_i = max_num and incr = '1' else
                std_logic_vector(unsigned(q_i) + 1) when incr = '1' else q_i;
    
    max <= '1' when q_i = max_num and incr = '1' else '0';
    
    dout <= q_i;
end Behavioral;