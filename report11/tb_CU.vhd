LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_CU IS
END tb_CU;
 
ARCHITECTURE behavior OF tb_CU IS 

   --Inputs
   signal address : std_logic_vector(3 downto 0);
   signal input : std_logic_vector(7 downto 0);
   signal sel_ALU : std_logic_Vector(1 downto 0);
   signal CLK : std_logic;


 	--Outputs
   signal output1 : std_logic_vector(7 downto 0);
 signal output2 : std_logic_vector(7 downto 0);
 signal output3 : std_logic_vector(7 downto 0);


   -- Clock period definitions
   constant CLK_period : time := 20 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.CU PORT MAP (
          address => address,
          input => input,
          sel_ALU => sel_ALU,
          CLK => CLK,
	  output1 => output1,
	  output2 => output2,
	  output3 => output3
        );

   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 20 ns.
		--D_in <= '1', '0' after 35 ns, '0' after 55 ns, '1' after 75 ns, '0' after 95 ns;
		address <= "0000";
		input <="00010000";
		sel_ALU <="00";
      wait;
   end process;

END;
