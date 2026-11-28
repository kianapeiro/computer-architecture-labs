library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
entity ROM is 
	port (
		address : in std_logic_vector(3 downto 0);
		data_out : out std_logic_vector(7 downto 0)
	);
end ROM;

architecture beh of ROM is
type memory is array(0 to 15) of std_logic_vector(7 downto 0);
signal rom: memory:=("00110000","11001100","10011011","10101010",
		     "11101110","01010101","11111111","11111110",
		     "11111100","11111000","00000000","00001111",
		     "11111101","10111111","01111111","00111111");
begin
	data_out<=rom(conv_integer(address(3 downto 0)));
end beh;