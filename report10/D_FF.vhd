----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:41:01 05/14/2024 
-- Design Name: 
-- Module Name:    D_FF - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

entity D_FF is
    Port ( D : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           Q : out  STD_LOGIC;
           Q_not : out  STD_LOGIC);
end D_FF;

architecture beh of D_FF is

signal TMP: std_logic;

begin
	
	process(CLK)
		begin
				
		if (CLK = '1' and CLK'EVENT) then
			TMP <= D;
		end if;
	end process;
	Q <= TMP;
	Q_not <= not TMP;

end beh;

