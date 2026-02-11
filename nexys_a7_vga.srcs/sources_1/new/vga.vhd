library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga is
    Generic ( ScreenX : integer := 800;
              ScreenY : integer := 525);
    Port ( VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
           VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
           VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
           VGA_HS : out STD_LOGIC;
           VGA_VS : out STD_LOGIC;
           BRAM_PORT_addr: out STD_LOGIC_VECTOR(31 downto 0);
           BRAM_PORT_din: out STD_LOGIC_VECTOR(31 downto 0);
           BRAM_PORT_dout: in STD_LOGIC_VECTOR(31 downto 0);
           BRAM_PORT_clk: out STD_LOGIC;
           BRAM_PORT_en: out STD_LOGIC;
           BRAM_PORT_rst: out STD_LOGIC;
           BRAM_PORT_we: out STD_LOGIC_VECTOR(3 downto 0);

           
           clk, resn : in STD_LOGIC);
end vga;

architecture Behavioral of vga is
    signal h_max : std_logic;
    signal h_out : std_logic_vector(15 downto 0);
    signal v_out : std_logic_vector(15 downto 0);
    signal h_video_en: std_logic;
    signal v_video_en: std_logic;
    signal video_en: std_logic;
    signal res: std_logic;
begin
    res <= not resn;
    h_counter : entity work.generic_counter ( Behavioral )
        generic map(N => 16)
        port map(clk => clk, resn => res, incr => '1', 
                 max_num => std_logic_vector(to_unsigned(ScreenX - 1, 16)), max => h_max, dout => h_out);

    v_counter : entity work.generic_counter ( Behavioral )
        generic map(N => 16)
        port map(clk => clk, resn => res, incr => h_max, 
                 max_num => std_logic_vector(to_unsigned(ScreenY - 1, 16)), dout => v_out);
    
    h_video_en <= '1' when unsigned(h_out) < 640 else '0';
    v_video_en <= '1' when unsigned(v_out) < 480 else '0';
    video_en <= h_video_en and v_video_en;
    
    VGA_HS <= '1' when (unsigned(h_out) < 656) or (unsigned(h_out) > 751) else '0';       
    VGA_VS <= '1' when (unsigned(v_out) < 490) or (unsigned(v_out) > 490) else '0';
    
    VGA_R <= h_out(4 downto 1) when video_en = '1' else (others => '0');
    VGA_G <= h_out(8 downto 5) when video_en = '1' else (others => '0');
    VGA_B <= v_out(9 downto 6) when video_en = '1' else (others => '0');

end Behavioral;
