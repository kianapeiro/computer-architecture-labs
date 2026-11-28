----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:42:15 05/14/2024 
-- Design Name: 
-- Module Name:    MUX - Behavioral 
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
library ieee;
use ieee.std_logic_1164.all;

entity MUX is
	port (
		A : in std_logic;
		B : in std_logic;
		S : in std_logic;
		M : out std_logic
	);
end MUX;

architecture beh of MUX is
signal a1, a2 : std_logic;
signal not_S : std_logic;
begin
	not_S <= not S;
	a1 <= not_S and A;
	a2 <= S and B;
	M <= a1 or a2;
end beh;
