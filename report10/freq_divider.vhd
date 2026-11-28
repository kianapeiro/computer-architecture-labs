----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:18:16 05/14/2024 
-- Design Name: 
-- Module Name:    freq_divider - Behavioral 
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
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity freq_divider is
    Port ( clk_in : in  STD_LOGIC;
           clk_out : buffer  STD_LOGIC);
end freq_divider;

architecture Behavioral of freq_divider is
signal counter : integer;
begin
process(clk_in)

	begin
		if rising_edge (clk_in) then

			if (counter = 40000000 -1 ) then
				counter <= 0 ;
				clk_out <= not(clk_out);
			else
				counter <= counter + 1 ;
			end if ;
			
		end if;
end process ;
end Behavioral;

