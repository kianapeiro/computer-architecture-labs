----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:36:18 04/30/2024 
-- Design Name: 
-- Module Name:    OM - Behavioral 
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

entity OM is
	port (
		A : in std_logic_vector(3 downto 0);
		B : in std_logic_Vector(3 downto 0);
		P : out std_logic_Vector(7 downto 0)
	);
end OM;

architecture Behavioral of OM is

signal D : std_logic_vector(15 downto 1);
signal carry : std_logic_vector(12 downto 1);
signal sum : std_logic_Vector(8 downto 1);

COMPONENT FA
	PORT(
		A : IN std_logic;
		B : IN std_logic;
		Cin : IN std_logic;          
		S : OUT std_logic;
		Cout : OUT std_logic
		);
END COMPONENT;

COMPONENT HA
	PORT(
		A : IN std_logic;
		B : IN std_logic;          
		S : OUT std_logic;
		C : OUT std_logic
		);
END COMPONENT;
	
begin

	P(0)<=A(0)and B(0);
	D(1)<=A(0)and B(1);
	D(2)<=A(1)and B(0);
	D(3)<=A(0)and B(2);
	D(4)<=A(1)and B(1);
	D(5)<=A(0)and B(3);
	D(6)<=A(1)and B(2);
	D(7)<=A(1)and B(3);
	D(8)<=A(2)and B(0);
	D(9)<=A(2)and B(1);
	D(10)<=A(2)and B(2);
	D(11)<=A(2)and B(3);
	D(12)<=A(3)and B(0);
	D(13)<=A(3)and B(1);
	D(14)<=A(3)and B(2);
	D(15)<=A(3)and B(3);

	instance_H_A1 : HA port map (A=>D(1),B=>D(1),S=>P(1),C=>carry(1));
	instance_H_A2 : HA port map (A=>D(7),B=>carry(3),S=>sum(4),C=>carry(4));
	instance_H_A3 : HA port map (A=>D(8),B=>sum(2),S=>P(2),C=>carry(5));
	instance_H_A4 : HA port map (A=>D(12),B=>sum(6),S=>P(3),C=>carry(9));
	
	instance_F_A1 : FA port map (A=>D(3),B=>D(4),Cin=>carry(1),S=>sum(2),Cout=>carry(2));
	instance_F_A2 : FA port map (A=>D(5),B=>D(6),Cin=>carry(2),S=>sum(3),Cout=>carry(3));
	instance_F_A3 : FA port map (A=>D(9),B=>sum(3),Cin=>carry(5),S=>sum(6),Cout=>carry(6));
	instance_F_A4 : FA port map (A=>D(10),B=>sum(4),Cin=>carry(6),S=>sum(7),Cout=>carry(7));
	instance_F_A5 : FA port map (A=>D(11),B=>carry(4),Cin=>carry(7),S=>sum(8),Cout=>carry(8));
	instance_F_A6 : FA port map (A=>D(13),B=>sum(7),Cin=>carry(9),S=>P(4),Cout=>carry(10));
	instance_F_A7 : FA port map (A=>D(14),B=>sum(8),Cin=>carry(10),S=>P(5),Cout=>carry(11));
	instance_F_A8 : FA port map (A=>D(15),B=>carry(8),Cin=>carry(11),S=>P(6),Cout=>P(7));
	
	
end Behavioral;

