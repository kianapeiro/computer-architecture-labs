--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   21:18:27 06/11/2024
-- Design Name:   
-- Module Name:   /home/msi/Desktop/BasicComputer/CU/CU_Test.vhd
-- Project Name:  CU
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: CU
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY CU_Test IS
END CU_Test;
 
ARCHITECTURE behavior OF CU_Test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT CU
    PORT(
         CLK : IN  std_logic;
         ROM_addr : IN  std_logic_vector(2 downto 0);
         RAM_addr : IN  std_logic_vector(2 downto 0);
         ALU_sel : IN  std_logic_vector(1 downto 0);
         REG_2_input : IN  std_logic_vector(7 downto 0);
         RESET : IN  std_logic;
         ROM_DATA : OUT  std_logic_vector(7 downto 0);
         REG1_DATA : OUT  std_logic_vector(7 downto 0);
         REG2_DATA : OUT  std_logic_vector(7 downto 0);
         ALU_OUTPUT_DATA : OUT  std_logic_vector(7 downto 0);
         RESULT_REG_DATA : OUT  std_logic_vector(7 downto 0);
         RAM_DATA : OUT  std_logic_vector(7 downto 0);
         REG_OUT : OUT  std_logic_vector(7 downto 0);
         PARITY_BIT : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal CLK : std_logic := '0';
   signal ROM_addr : std_logic_vector(2 downto 0) := (others => '0');
   signal RAM_addr : std_logic_vector(2 downto 0) := (others => '0');
   signal ALU_sel : std_logic_vector(1 downto 0) := (others => '0');
   signal REG_2_input : std_logic_vector(7 downto 0) := (others => '0');
   signal RESET : std_logic := '0';

 	--Outputs
   signal ROM_DATA : std_logic_vector(7 downto 0);
   signal REG1_DATA : std_logic_vector(7 downto 0);
   signal REG2_DATA : std_logic_vector(7 downto 0);
   signal ALU_OUTPUT_DATA : std_logic_vector(7 downto 0);
   signal RESULT_REG_DATA : std_logic_vector(7 downto 0);
   signal RAM_DATA : std_logic_vector(7 downto 0);
   signal REG_OUT : std_logic_vector(7 downto 0);
   signal PARITY_BIT : std_logic;

   -- Clock period definitions
   constant CLK_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: CU PORT MAP (
          CLK => CLK,
          ROM_addr => ROM_addr,
          RAM_addr => RAM_addr,
          ALU_sel => ALU_sel,
          REG_2_input => REG_2_input,
          RESET => RESET,
          ROM_DATA => ROM_DATA,
          REG1_DATA => REG1_DATA,
          REG2_DATA => REG2_DATA,
          ALU_OUTPUT_DATA => ALU_OUTPUT_DATA,
          RESULT_REG_DATA => RESULT_REG_DATA,
          RAM_DATA => RAM_DATA,
          REG_OUT => REG_OUT,
          PARITY_BIT => PARITY_BIT
        );

   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
	   ROM_addr <= "001";
		RAM_addr <= "100";
		REG_2_input <="00000010";
		ALU_sel <="00";
      wait for 20 ns;
		ALU_sel <="01";
		wait for 50 ns;
		ROM_addr <= "000";
		RAM_addr <= "110";
		REG_2_input <="00000010";
		ALU_sel <="00";
      wait for 50 ns;
		ALU_sel <="01";
      -- insert stimulus here 

      wait;
   end process;


END;
