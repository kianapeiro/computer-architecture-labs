library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_signed.all;

entity CU is
	port (
		address : in std_logic_vector(3 downto 0);
		input : in std_logic_vector(7 downto 0);
		sel_ALU : in std_logic_Vector(1 downto 0);
		CLK : in std_logic;
		output1 : out std_logic_vector(7 downto 0);
		output2 : out std_logic_vector(7 downto 0);
		output3 : out std_logic_vector(7 downto 0)
		
	);
end CU;

architecture beh of CU is
signal ROM_OUT : std_logic_vector(7 downto 0);
signal REG_OUT1: std_logic_vector(7 downto 0);
signal REG_OUT2: std_logic_vector(7 downto 0);
signal ALU_OUT: std_logic_vector(7 downto 0);
signal RAM_OUT: std_logic_vector(7 downto 0);
signal REG_OUT3: std_logic_Vector(7 downto 0);
signal reset : std_logic;
signal T : std_logic_vector(4 downto 0);
component ALU is
	port (
		A : in std_logic_vector(7 downto 0);
		B : in std_logic_vector(7 downto 0);
		sel : in std_logic_vector(1 downto 0);
		O : out std_logic_vector (7 downto 0)
	);
end component;
component Register_Block is
	port (
		D : in std_logic_Vector(7 downto 0);
		Q : out std_logic_vector(7 downto 0);
		LOAD : in std_logic;
		CLK : in std_logic
	);
end component;
component ROM is
	port (
		address : in std_logic_vector(3 downto 0);
		data_out : out std_logic_vector(7 downto 0)
	);
end component;	
component RAM128x8 is
	port(
		clk: in std_logic;
		arst: in std_logic;
		wr: in std_logic;
		rd: in std_logic;
		address: in std_logic_vector(6 downto 0);
		data_in: in std_logic_vector(7 downto 0);
		data_out: out std_logic_vector(7 downto 0)
	);
end component;
component Timer is
	port (
		CLK : in std_logic;
		Tout : out std_logic_vector(4 downto 0)
	);
end component;
begin
	instanceTimer : Timer port map (CLK=>CLK,Tout=>T);
	instanceROM : ROM port map (address=>address,data_out=>ROM_OUT);
	instanceREG1 : Register_Block port map (D=>ROM_OUT,Q=>REG_OUT1,LOAD=>T(0),CLK=>CLK);
	instanceREG2 : Register_Block port map (D=>input,Q=>REG_OUT2,LOAD=>T(0),CLK=>CLK);
	output1 <= REG_OUT1;
	output2 <= REG_OUT2;
	instanceALU : ALU port map (A=>REG_OUT1,B=>REG_OUT2,sel=>sel_ALU,O=>ALU_OUT);
	instanceREG3 : Register_Block port map (D=>ALU_OUT,Q=>REG_OUT3,LOAD=>T(1),CLK=>CLK);
	instanceRAM : RAM128x8 port map (clk=>CLK,arst=>'0',wr=>T(2),rd=>T(3),address=>"0000001",data_in=>REG_OUT3,data_out=>RAM_OUT);
	instanceREG4 : Register_Block port map (D=>RAM_OUT,Q=>output3,Load=>T(4),CLK=>CLK);
	--reset <= T(3) xnor T(2);
	--output3 <= RAM_OUT;
end beh;

