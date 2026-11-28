----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:32:41 05/14/2024 
-- Design Name: 
-- Module Name:    Shift_register - Behavioral 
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

entity Shift_register is port (
	parallel_in : in std_logic_vector(3 downto 0);
	lr : in std_logic_vector(1 downto 0);
	load : in std_logic;
	reset : in std_logic;
	clk : in std_logic ;
	reg_out : out std_logic_vector(3 downto 0)
	);
end Shift_register;

architecture Behavioral of Shift_register is
signal shift_reg : std_logic_vector(3 downto 0);
signal clock : std_logic ;
	COMPONENT freq_divider
	PORT(
		clk_in : IN std_logic;          
		clk_out : OUT std_logic
		);
	END COMPONENT;
begin
	Inst_freq_divider: freq_divider PORT MAP(
		clk_in => clk ,
		clk_out => clock
	);

process(clock)
	begin
	if rising_edge(clock) then
		if (load = '1') then
			shift_reg <= parallel_in ;
		else 
			
			case lr is
					
				when "01" =>
					shift_reg <= '0' & shift_reg(3 downto 1) ;
				when "10" =>
					shift_reg <= shift_reg(3) & shift_reg(3 downto 1);
				when "11" =>
					shift_reg <= shift_reg(2 downto 0) & '0' ;
				when others =>
					shift_reg <= shift_reg ;
			end case ;
			if(reset = '1') then
				shift_reg <= "0000";
			end if;
		end if;
	
	end if ;
end process ;
reg_out <= shift_reg ; 

end Behavioral;

