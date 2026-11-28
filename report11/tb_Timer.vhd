LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_Timer IS
END tb_Timer;
 
ARCHITECTURE behavior OF tb_Timer IS 

   --Inputs
   signal CLK : std_logic;


 	--Outputs
   signal Tout : std_logic_vector(4 downto 0);


   -- Clock period definitions
   constant CLK_period : time := 20 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.Timer PORT MAP (
          CLK => CLK,
          Tout => Tout
        );

   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
 end process;
end behavior;
 
