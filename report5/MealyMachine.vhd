----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:17:09 04/15/2024 
-- Design Name: 
-- Module Name:    MealyMachine - Behavioral 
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

entity MealyMachine is
    Port ( input : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           output : out  STD_LOGIC);
end MealyMachine;

architecture Behavioral of MealyMachine is
  type state_t is(S0,S1,S2);
  Signal state : state_t :=S0;
  Signal next_state : state_t :=S0;
begin
   
   CMB : process(state,input)
	 begin
   case state is
	    when S0 =>
		    if(input='1')then
			   next_state <= S2;
				output <= '0';
		    else
			    next_state <= state;
				 output <= '0';
			 end if;
	    when S1 =>
		    if(input='1')then
			   next_state <= S2;
				output <= '0';
		    else
			   next_state <= S0;
				output <= '0';
			 end if;
		 when S2 =>
		    if(input='1')then
			   next_state <= state;
				output <= '1';
		    else
			    next_state <= S0;
				 output <= '1';
			 end if;
	  end case;
	 end process;
	REG:process(CLK)
	     begin 
		    if(CLK'event and CLk='1')then
			    state <= next_state;
			 end if;
	 end process;

end Behavioral;

