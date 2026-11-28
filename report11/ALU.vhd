library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_signed.all;

entity ALU is
	generic ( size : integer:=8);
	port (
		A : in std_logic_vector ( size-1 downto 0);
		B : in std_logic_vector ( size-1 downto 0);
		sel : in std_logic_vector (1 downto 0);
		O : out std_logic_vector ( size-1 downto 0)
	);
end ALU;

architecture beh of ALU is
	signal int_out : signed ( size-1 downto 0);
	begin
 	int_out <=	signed(A + B) when sel ="00" else	
			signed(A - B) when sel ="01" else
			signed(A and B) when sel ="10" else
			signed(A or B) when sel ="11" else
			Signed(A);
	O <= std_logic_vector(int_out);
end beh;