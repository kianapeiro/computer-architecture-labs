----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:22:07 04/30/2024 
-- Design Name: 
-- Module Name:    RA - Behavioral 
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

entity RA is
	port (
		A : in std_logic_vector(3 downto 0);
		B : in std_logic_vector(3 downto 0);
		S : out std_logic_vector(3 downto 0);
		Cout : out std_logic
	);
end RA;

architecture Behavioral of RA is

signal c1, c2 ,c3 : std_logic;

component FA is
	port (
		A : in std_logic;
		B : in std_logic;
		Cin : in std_logic;
		S : out std_logic;
		Cout : out std_logic
	);
end component;

begin
	full_adder_instance0 : FA port map (A=>A(0),B=>B(0),Cin=>'0',S=>S(0),Cout=>c1);
	full_adder_instance1 : FA port map (A=>A(1),B=>B(1),Cin=>c1,S=>S(1),Cout=>c2);
	full_adder_instance2 : FA port map (A=>A(2),B=>B(2),Cin=>c2,S=>S(2),Cout=>c3);
	full_adder_instance3 : FA port map (A=>A(3),B=>B(3),Cin=>c3,S=>S(3),Cout=>Cout);
end Behavioral;

	 
