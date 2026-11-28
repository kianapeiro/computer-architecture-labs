library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

entity D_FF is
	port (
		D : in std_logic;
		Q : out std_logic;
		CLK : in std_logic;
		LOAD : in std_logic
	);
end D_FF;

architecture beh of D_FF is
begin 
	process (CLK)
	begin
		if rising_edge(clk) and LOAD ='1' then
			Q <= D;
		end if;
	end process;
end beh;
