----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:48:32 05/28/2024 
-- Design Name: 
-- Module Name:    REG - Behavioral 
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

entity REG is
	generic ( size : integer:=8);
	port (
		D : in std_logic_vector (size-1 downto 0);
		Q : out std_logic_vector (size-1 downto 0);
		LOAD : in std_logic;
		CLK : in std_logic
	);
end REG;

architecture Behavioral of REG is

begin
	nbit_register : for i in 0 to size-1 generate
	flip_flop: entity work.D_FF
		port map(D=>D(i),Q=>Q(i),LOAD=>LOAD,CLK=>CLK);
	end generate;

end Behavioral;

