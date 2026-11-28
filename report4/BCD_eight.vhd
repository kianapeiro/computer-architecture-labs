----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:55:35 04/09/2024 
-- Design Name: 
-- Module Name:    BCD_eight - Behavioral 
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

entity BCD_eight is
    Port ( A : in  STD_LOGIC_vector(3 downto 0);
	        A2 : in  STD_LOGIC_vector(3 downto 0);
           B : in  STD_LOGIC_vector(3 downto 0);
			  B2 : in  STD_LOGIC_vector(3 downto 0);
           Cin : in  STD_LOGIC;
           S : out  STD_LOGIC_vector(3 downto 0);
			  S1 : out  STD_LOGIC_vector(3 downto 0);
           Cout : out  STD_LOGIC);
end BCD_eight;

architecture Behavioral of BCD_eight is
signal sum : std_logic_vector(3 downto 0);
signal carry : std_logic;
COMPONENT BCD_adder
	PORT(
		A : IN std_logic_vector(3 downto 0);
		B : IN std_logic_vector(3 downto 0);
		Cin : IN std_logic;          
		S : OUT std_logic_vector(3 downto 0);
		Cout : OUT std_logic
		);
	END COMPONENT;
begin
  bcd0 : BCD_adder port map( A=>A,B=>B,Cin=>Cin,S=>S,Cout=>carry);
  bcd1 : BCD_adder port map( A=>A2,B=>B2,Cin=>carry,S=>S1,Cout=>Cout);

end Behavioral;

