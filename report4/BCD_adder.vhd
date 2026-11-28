----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:57:46 04/09/2024 
-- Design Name: 
-- Module Name:    BCD_adder - Behavioral 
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

entity BCD_adder is
    Port ( A : in  STD_LOGIC_vector(3 downto 0);
           B : in  STD_LOGIC_vector(3 downto 0);
           Cin : in  STD_LOGIC;
           S : out  STD_LOGIC_vector(3 downto 0);
           Cout : out  STD_LOGIC);
end BCD_adder;

architecture Behavioral of BCD_adder is 
COMPONENT RippleAdder
	PORT(
		A : IN std_logic_vector(3 downto 0);
		B : IN std_logic_vector(3 downto 0);
		Cin : IN std_logic;          
		S : OUT std_logic_vector(3 downto 0);
		Cout : OUT std_logic
		);
END COMPONENT;
signal sw : STD_LOGIC_vector(3 downto 0);
signal nin : STD_LOGIC_vector(3 downto 0);
signal c, w1,w2,tempout,n : std_logic ; 
begin
   R0 : RippleAdder port map(A=>A,B=>B,Cin=>Cin,S=>sw,Cout=>c);
	w1 <= sw(3) and sw(2);
	w2 <= sw(3) and sw(1);
	tempout <= w1 or w2 or c;
	nin(0) <= '0';
	nin(1) <= tempout;
	nin(2) <= tempout;
	nin(3) <= '0';
	R1 : RippleAdder port map(A=>nin,B=>sw,Cin=>'0',S=>S,Cout=>n);
	Cout <= tempout;

end Behavioral;

