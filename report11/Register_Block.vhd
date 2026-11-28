library ieee;
use ieee.std_logic_1164.all;

entity Register_Block is
	generic ( size : integer:=8);
	port (
		D : in std_logic_vector (size-1 downto 0);
		Q : out std_logic_vector (size-1 downto 0);
		LOAD : in std_logic;
		CLK : in std_logic
	);
end Register_Block;

architecture beh of Register_Block is
begin
	
		nbit_register : for i in 0 to size-1 generate
			flip_flop: entity work.D_FF
				port map(D=>D(i),Q=>Q(i),LOAD=>LOAD,CLK=>CLK);
		end generate;
	
end beh;