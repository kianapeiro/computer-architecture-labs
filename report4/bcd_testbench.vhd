--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   19:08:19 04/09/2024
-- Design Name:   
-- Module Name:   D:/BitaKiana/lab4/bcd_testbench.vhd
-- Project Name:  lab4
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: BCD_eight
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
 
ENTITY bcd_testbench IS
END bcd_testbench;
 
ARCHITECTURE behavior OF bcd_testbench IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT BCD_eight
    PORT(
         A : IN  std_logic_vector(3 downto 0);
         A2 : IN  std_logic_vector(3 downto 0);
         B : IN  std_logic_vector(3 downto 0);
         B2 : IN  std_logic_vector(3 downto 0);
         Cin : IN  std_logic;
         S : OUT  std_logic_vector(3 downto 0);
         S1 : OUT  std_logic_vector(3 downto 0);
         Cout : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal A : std_logic_vector(3 downto 0) := (others => '0');
   signal A2 : std_logic_vector(3 downto 0) := (others => '0');
   signal B : std_logic_vector(3 downto 0) := (others => '0');
   signal B2 : std_logic_vector(3 downto 0) := (others => '0');
   signal Cin : std_logic := '0';

 	--Outputs
   signal S : std_logic_vector(3 downto 0);
   signal S1 : std_logic_vector(3 downto 0);
   signal Cout : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: BCD_eight PORT MAP (
          A => A,
          A2 => A2,
          B => B,
          B2 => B2,
          Cin => Cin,
          S => S,
          S1 => S1,
          Cout => Cout
        );

   -- Clock process definitions
  

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      wait for 100 ns;	
       -- hold reset state for 100 ns.
		A <= "0001","0010" after 50 ns;
		A2 <= "1001","0100" after 50 ns;
		B <= "0111","1000" after 50 ns;
  		B2 <= "0110","0011" after 50 ns;
		wait for 100 ns;
		A <= "0001","0100" after 50 ns;
		A2 <= "1001","0101" after 50 ns;
		B <= "0111","1001" after 50 ns;
  		B2 <= "0110","0111" after 50 ns;

      -- insert stimulus here 

      wait;
   end process;

END;
