----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:24:18 04/30/2024 
-- Design Name: 
-- Module Name:    Array_M - Behavioral 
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

entity Array_M is
	port (
		A : in std_logic_vector(3 downto 0);
		B : in std_logic_vector(3 downto 0);
		P : out std_logic_Vector(7 downto 0)
	);
end Array_M;

architecture Behavioral of Array_M is

component RA is
port (
		A : in std_logic_vector(3 downto 0);
		B : in std_logic_vector(3 downto 0);
		S : out std_logic_vector(3 downto 0);
		Cout : out std_logic
	);
end component;

signal D : std_logic_Vector(16 downto 1);
signal s0 : std_logic_Vector(3 downto 0);
signal s1 : std_logic_Vector(3 downto 0);
signal s2 : std_logic_Vector(3 downto 0);
signal c0:std_logic;
signal c1:std_logic;
signal c2:std_logic;
signal inputA1,inputB1,inputA2,inputB2,inputA3,inputB3 : std_logic_vector(3 downto 0);

begin

	P(0)<=A(0)and B(0);
	D(1)<=A(0)and B(0);
	D(2)<=A(1)and B(0);
	D(3)<=A(2)and B(0);
	D(4)<=A(3)and B(0);
	D(5)<=A(0)and B(1);
	D(6)<=A(1)and B(1);
	D(7)<=A(2)and B(1);
	D(8)<=A(3)and B(1);
	D(9)<=A(0)and B(2);
	D(10)<=A(1)and B(2);
	D(11)<=A(2)and B(2);
	D(12)<=A(3)and B(2);
	D(13)<=A(0)and B(3);
	D(14)<=A(1)and B(3);
	D(15)<=A(2)and B(3);
	D(16)<=A(3)and B(3);
	
	inputA1(0)<=D(2);
	inputA1(1)<=D(3);
	inputA1(2)<=D(4);
	inputA1(3)<='0';
	
	inputB1(0)<=D(5);
	inputB1(1)<=D(6);
	inputB1(2)<=D(7);
	inputB1(3)<=D(8);
	
	instance_RA1 : RA port map (A=>inputA1,B=>inputB1,S=>s0,Cout=>c0);
	P(1) <= s0(0);

	inputA2(0)<=s0(1);
	inputA2(1)<=s0(2);
	inputA2(2)<=s0(3);
	inputA2(3)<=c0;
	
	inputB2(0)<=D(9);
	inputB2(1)<=D(10);
	inputB2(2)<=D(11);
	inputB2(3)<=D(12);
	
	instance_RA2 : RA port map (A=>inputA2,B=>inputB2,S=>s1,Cout=>c1);
	P(2) <=s1(0);

	inputA3(0)<=s1(1);
	inputA3(1)<=s1(2);
	inputA3(2)<=s1(3);
	inputA3(3)<=c1;
	
	inputB3(0)<=D(13);
	inputB3(1)<=D(14);
	inputB3(2)<=D(15);
	inputB3(3)<=D(16);
	
	instance_RA3 : RA port map (A=>inputA3,B=>inputB3,S=>s2,Cout=>c2);
	P(3) <=s2(0);
	P(4) <=s2(1);
	P(5) <=s2(2);
	P(6) <=s2(3);
	P(7) <=c2;


end Behavioral;


