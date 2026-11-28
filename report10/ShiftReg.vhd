----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:40:32 05/14/2024 
-- Design Name: 
-- Module Name:    ShiftReg - Behavioral 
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ShiftReg is
    Port (
        input_data : in  std_logic_vector(3 downto 0);  -- 4-bit parallel input
        shift_dir  : in  std_logic_vector(1 downto 0);  -- Left/Right shift control
        load       : in  std_logic;                     -- Load control
        reset      : in  std_logic;                     -- Reset control
        clk        : in  std_logic;                     -- Clock input
        output_reg : out std_logic_vector(3 downto 0)   -- 4-bit output
    );
end ShiftReg;

architecture Behavioral of ShiftReg is

    signal reg : std_logic_vector(3 downto 0);
    signal clock : std_logic ;
    
    COMPONENT freq_divider
	PORT(
		clk_in : IN std_logic;          
		clk_out : OUT std_logic
		);
    END COMPONENT;

begin
    Inst_freq_divider: freq_divider PORT MAP(
		clk_in => clk ,
		clk_out => clock
    );

process(clk, reset)

    begin
        if reset = '1' then
            reg <= (others => '0');  -- Reset all bits to 0

        elsif rising_edge(clk) then

            case shift_dir is
                when "00" => reg <= reg;                        -- No shift
                when "01" => reg <= '0' & reg(3 downto 1);      -- Right shift
		when "10" => reg <= reg(3) & reg(3 downto 1);
                when "11" => reg <= reg(2 downto 0) & '0';      -- Left shift
                when others => reg <= reg(0) & reg(3 downto 1); -- Rotate right
            end case;

            if load = '1' then
                reg <= input_data;  -- Load parallel input data
            end if;

        end if;
    end process;

    output_reg <= reg;

end Behavioral;

