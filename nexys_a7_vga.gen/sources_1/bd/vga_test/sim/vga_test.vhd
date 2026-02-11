--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
--Date        : Tue Feb 10 23:42:51 2026
--Host        : TravisPC running 64-bit major release  (build 9200)
--Command     : generate_target vga_test.bd
--Design      : vga_test
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity vga_test is
  port (
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_HS : out STD_LOGIC;
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_VS : out STD_LOGIC;
    reset : in STD_LOGIC;
    sys_clock : in STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of vga_test : entity is "vga_test,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=vga_test,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_board_cnt=8,da_clkrst_cnt=1,synth_mode=None}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of vga_test : entity is "vga_test.hwdef";
end vga_test;

architecture STRUCTURE of vga_test is
  component vga_test_vga_0_0 is
  port (
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_HS : out STD_LOGIC;
    VGA_VS : out STD_LOGIC;
    BRAM_PORT_addr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    BRAM_PORT_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    BRAM_PORT_dout : in STD_LOGIC_VECTOR ( 31 downto 0 );
    BRAM_PORT_clk : out STD_LOGIC;
    BRAM_PORT_en : out STD_LOGIC;
    BRAM_PORT_rst : out STD_LOGIC;
    BRAM_PORT_we : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    resn : in STD_LOGIC
  );
  end component vga_test_vga_0_0;
  component vga_test_clk_wiz_0 is
  port (
    resetn : in STD_LOGIC;
    clk_in1 : in STD_LOGIC;
    clk_out1 : out STD_LOGIC;
    locked : out STD_LOGIC
  );
  end component vga_test_clk_wiz_0;
  signal clk_wiz_clk_out1 : STD_LOGIC;
  signal ilconstant_0_dout : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_clk_wiz_locked_UNCONNECTED : STD_LOGIC;
  signal NLW_vga_0_BRAM_PORT_clk_UNCONNECTED : STD_LOGIC;
  signal NLW_vga_0_BRAM_PORT_en_UNCONNECTED : STD_LOGIC;
  signal NLW_vga_0_BRAM_PORT_rst_UNCONNECTED : STD_LOGIC;
  signal NLW_vga_0_BRAM_PORT_addr_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_vga_0_BRAM_PORT_din_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_vga_0_BRAM_PORT_we_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 RST.RESET RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME RST.RESET, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of sys_clock : signal is "xilinx.com:signal:clock:1.0 CLK.SYS_CLOCK CLK";
  attribute X_INTERFACE_PARAMETER of sys_clock : signal is "XIL_INTERFACENAME CLK.SYS_CLOCK, CLK_DOMAIN vga_test_sys_clock, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
begin
clk_wiz: component vga_test_clk_wiz_0
     port map (
      clk_in1 => sys_clock,
      clk_out1 => clk_wiz_clk_out1,
      locked => NLW_clk_wiz_locked_UNCONNECTED,
      resetn => reset
    );
  ilconstant_0_dout <= X"00000000";
vga_0: component vga_test_vga_0_0
     port map (
      BRAM_PORT_addr(31 downto 0) => NLW_vga_0_BRAM_PORT_addr_UNCONNECTED(31 downto 0),
      BRAM_PORT_clk => NLW_vga_0_BRAM_PORT_clk_UNCONNECTED,
      BRAM_PORT_din(31 downto 0) => NLW_vga_0_BRAM_PORT_din_UNCONNECTED(31 downto 0),
      BRAM_PORT_dout(31 downto 0) => ilconstant_0_dout(31 downto 0),
      BRAM_PORT_en => NLW_vga_0_BRAM_PORT_en_UNCONNECTED,
      BRAM_PORT_rst => NLW_vga_0_BRAM_PORT_rst_UNCONNECTED,
      BRAM_PORT_we(3 downto 0) => NLW_vga_0_BRAM_PORT_we_UNCONNECTED(3 downto 0),
      VGA_B(3 downto 0) => VGA_B(3 downto 0),
      VGA_G(3 downto 0) => VGA_G(3 downto 0),
      VGA_HS => VGA_HS,
      VGA_R(3 downto 0) => VGA_R(3 downto 0),
      VGA_VS => VGA_VS,
      clk => clk_wiz_clk_out1,
      resn => reset
    );
end STRUCTURE;
