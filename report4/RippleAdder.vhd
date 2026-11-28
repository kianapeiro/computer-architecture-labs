----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:50:50 04/09/2024 
-- Design Name: 
-- Module Name:    RippleAdder - Behavioral 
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

entity RippleAdder is
    Port ( A : in  STD_LOGIC_vector(3 downto 0);
           B : in  STD_LOGIC_vector(3 downto 0);
           Cin : in  STD_LOGIC;
           S : out  STD_LOGIC_vector(3 downto 0);
           Cout : out  STD_LOGIC);
end RippleAdder;

architecture Behavioral of RippleAdder is
signal c1,c2,c3 : std_logic;

	COMPONENT full_adder
	PORT(
		A : IN std_logic;
		B : IN std_logic;
		Cin : IN std_logic;          
		S : OUT std_logic;
		Cout : OUT std_logic
		);
	END COMPONENT;
	
begin
	FL0 : full_adder port map (A=>A(0), B=>B(0), Cin=>Cin, S=>S(0), Cout=>c1);
   FL1 : full_adder port map (A=>A(1), B=>B(1), Cin=>c1, S=>S(1), Cout=>c2);
	FL2 : full_adder port map (A=>A(2), B=>B(2), Cin=>c2, S=>S(2), Cout=>c3);
	FL3 : full_adder port map (A=>A(3), B=>B(3), Cin=>c3, S=>S(3), Cout=>Cout);
end Behavioral;

