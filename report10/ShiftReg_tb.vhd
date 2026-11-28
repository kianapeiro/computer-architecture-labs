--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   18:42:09 05/14/2024
-- Design Name:   
-- Module Name:   C:/Users/Admin/Desktop/register/hw10/tb_shiftreg.vhd
-- Project Name:  HW10
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: ShiftReg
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
 
ENTITY ShiftReg_tb IS
END ShiftReg_tb;
 
ARCHITECTURE behavior OF ShiftReg_tb IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT ShiftReg
    PORT(
         input_data : IN  std_logic_vector(3 downto 0);
         shift_dir : IN  std_logic_vector(1 downto 0);
         load : IN  std_logic;
         reset : IN  std_logic;
         clk : IN  std_logic;
         output_reg : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    
   --Inputs
   signal input_data : std_logic_vector(3 downto 0) := (others => '0');
   signal shift_dir : std_logic_vector(1 downto 0) := (others => '0');
   signal load : std_logic := '0';
   signal reset : std_logic := '0';
   signal clk : std_logic := '0';

 	--Outputs
   signal output_reg : std_logic_vector(3 downto 0);

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: ShiftReg PORT MAP (
          input_data => input_data,
          shift_dir => shift_dir,
          load => load,
          reset => reset,
          clk => clk,
          output_reg => output_reg
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
		reset <= '1';
      wait for 100 ns;	
		reset <= '0';
		load <= '1';
		input_data <= "1101";
      wait for clk_period;
		load <= '0';
		shift_dir <= "00";
      wait for clk_period;
		shift_dir <= "01";
      wait for clk_period;
		shift_dir <= "10";
      wait for clk_period;
		shift_dir <= "11";
      wait for clk_period;

      -- insert stimulus here 

      wait;
   end process;

END;
