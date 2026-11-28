LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;
 
ENTITY tb_ALU IS
END tb_ALU;
 
ARCHITECTURE behavior OF tb_ALU IS 

   --Inputs
   signal A : std_logic_vector(7 downto 0) := "00001000";
   signal B : std_logic_vector(7 downto 0) := "00000010";
   signal sel : std_logic_vector(1 downto 0) := "00";
   --Outputs
   signal O : std_logic_vector(7 downto 0);
  
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.ALU PORT MAP (
          A => A,
	  B => B,
	  sel => sel,
          O => O
        );

   -- Stimulus process
   CMB: process
   begin		
	sel <= "00", "01" after 20 ns, "10" after 40 ns,"11" after 60 ns;
      wait;
   end process;

END;
