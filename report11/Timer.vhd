library ieee;
use ieee.std_logic_1164.all;

entity Timer is
	port (
		CLK : in std_logic;
		Tout : out std_logic_vector(4 downto 0)
	);
end Timer;

architecture beh of Timer is
type state_t is (t0, t1, t2, t3, t4);
signal present_time : state_t := t0;
signal next_time :state_t := t0;

begin
CMB : process(present_time)
	begin
		case present_time is
				when t0 =>
					next_time <= t1;
				when t1 =>
					next_time <= t2;
				when t2 => 
					next_time <= t3;
				when t3 =>
					next_time <= t4;
				when t4 =>
					next_time <= t0;
				when others =>
					next_time <= t0;
			end case;
	end process;
REG: process(CLK) 
	begin
		if rising_edge(CLK) then
			present_time <= next_time;
		end if;
	end process;
Tout <= "00001" when present_time = t0 else "00010" when present_time = t1 else "00100" when present_time = t2 else "01000" when present_time = t3 else "10000" when present_time = t4;
end beh;
				
				