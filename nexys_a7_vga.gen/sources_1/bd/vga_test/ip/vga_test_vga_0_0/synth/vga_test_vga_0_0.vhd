-- (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:module_ref:vga:1.0
-- IP Revision: 1

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY vga_test_vga_0_0 IS
  PORT (
    VGA_R : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    VGA_G : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    VGA_B : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    VGA_HS : OUT STD_LOGIC;
    VGA_VS : OUT STD_LOGIC;
    BRAM_PORT_addr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    BRAM_PORT_din : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    BRAM_PORT_dout : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    BRAM_PORT_clk : OUT STD_LOGIC;
    BRAM_PORT_en : OUT STD_LOGIC;
    BRAM_PORT_rst : OUT STD_LOGIC;
    BRAM_PORT_we : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    clk : IN STD_LOGIC;
    resn : IN STD_LOGIC
  );
END vga_test_vga_0_0;

ARCHITECTURE vga_test_vga_0_0_arch OF vga_test_vga_0_0 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF vga_test_vga_0_0_arch: ARCHITECTURE IS "yes";
  COMPONENT vga IS
    GENERIC (
      ScreenX : INTEGER;
      ScreenY : INTEGER
    );
    PORT (
      VGA_R : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      VGA_G : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      VGA_B : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      VGA_HS : OUT STD_LOGIC;
      VGA_VS : OUT STD_LOGIC;
      BRAM_PORT_addr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      BRAM_PORT_din : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      BRAM_PORT_dout : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      BRAM_PORT_clk : OUT STD_LOGIC;
      BRAM_PORT_en : OUT STD_LOGIC;
      BRAM_PORT_rst : OUT STD_LOGIC;
      BRAM_PORT_we : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      clk : IN STD_LOGIC;
      resn : IN STD_LOGIC
    );
  END COMPONENT vga;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF vga_test_vga_0_0_arch: ARCHITECTURE IS "vga,Vivado 2025.1";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF vga_test_vga_0_0_arch : ARCHITECTURE IS "vga_test_vga_0_0,vga,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF vga_test_vga_0_0_arch: ARCHITECTURE IS "vga_test_vga_0_0,vga,{x_ipProduct=Vivado 2025.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=vga,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,ScreenX=800,ScreenY=525}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF vga_test_vga_0_0_arch: ARCHITECTURE IS "module_ref";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_MODE : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_INFO OF BRAM_PORT_clk: SIGNAL IS "xilinx.com:signal:clock:1.0 BRAM_PORT_clk CLK";
  ATTRIBUTE X_INTERFACE_MODE OF BRAM_PORT_clk: SIGNAL IS "master BRAM_PORT_clk";
  ATTRIBUTE X_INTERFACE_PARAMETER OF BRAM_PORT_clk: SIGNAL IS "XIL_INTERFACENAME BRAM_PORT_clk, ASSOCIATED_RESET BRAM_PORT_rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN vga_test_vga_0_0_BRAM_PORT_clk, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF BRAM_PORT_rst: SIGNAL IS "xilinx.com:signal:reset:1.0 BRAM_PORT_rst RST";
  ATTRIBUTE X_INTERFACE_MODE OF BRAM_PORT_rst: SIGNAL IS "master BRAM_PORT_rst";
  ATTRIBUTE X_INTERFACE_PARAMETER OF BRAM_PORT_rst: SIGNAL IS "XIL_INTERFACENAME BRAM_PORT_rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF clk: SIGNAL IS "xilinx.com:signal:clock:1.0 clk CLK";
  ATTRIBUTE X_INTERFACE_MODE OF clk: SIGNAL IS "slave clk";
  ATTRIBUTE X_INTERFACE_PARAMETER OF clk: SIGNAL IS "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_clk_out1, INSERT_VIP 0";
BEGIN
  U0 : vga
    GENERIC MAP (
      ScreenX => 800,
      ScreenY => 525
    )
    PORT MAP (
      VGA_R => VGA_R,
      VGA_G => VGA_G,
      VGA_B => VGA_B,
      VGA_HS => VGA_HS,
      VGA_VS => VGA_VS,
      BRAM_PORT_addr => BRAM_PORT_addr,
      BRAM_PORT_din => BRAM_PORT_din,
      BRAM_PORT_dout => BRAM_PORT_dout,
      BRAM_PORT_clk => BRAM_PORT_clk,
      BRAM_PORT_en => BRAM_PORT_en,
      BRAM_PORT_rst => BRAM_PORT_rst,
      BRAM_PORT_we => BRAM_PORT_we,
      clk => clk,
      resn => resn
    );
END vga_test_vga_0_0_arch;
