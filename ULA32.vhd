----------------------------------------------------------------------------------
-- Company: UFSJ
-- Engineer: Madu e Carlos
-- 
-- Create Date:    10:14:28 06/03/2026 
-- Design Name: 
-- Module Name:    ULA32 - Behavioral 
-- Project Name: ULA - 32Bits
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



entity ULA32 is
	port(
	E1 : in std_logic_vector(31 downto 0);
    E2 : in std_logic_vector(31 downto 0);

    Ainverte32 : in std_logic;
    Binverte32 : in std_logic;

    OP32 : in std_logic_vector(1 downto 0);

    Resultado32 : out std_logic_vector(31 downto 0);
    Zero : out std_logic
	);

end ULA32;

architecture Behavioral of ULA32 is
	component ULA is
		port(
            A : in STD_LOGIC;
            B : in STD_LOGIC;
            Ainverte : in STD_LOGIC;
            Binverte :in STD_LOGIC;
            OP : in STD_LOGIC_VECTOR (1 downto 0);
            CarryIn : in STD_LOGIC; 
            Less: in STD_LOGIC;
            
            
            Resultado: out STD_LOGIC;
            Set: out STD_LOGIC;
            CarryOut: out STD_LOGIC
		);
	end component;
	
	
	signal Carry : std_logic_vector(32 downto 0);
	signal setSignal : std_logic;
	signal s_resultado : std_logic_vector(31 downto 0);
	
begin
		
	Carry(0) <= Binverte32;
	
	-- ULA0
	ULA0 : ULA port map(
		OP => OP32,
		A => E1(0),
		B => E2(0),
		Ainverte => Ainverte32,
		Binverte => Binverte32,
		Less => setSignal,
		CarryIn => Carry(0),
		CarryOut => Carry(1),
		set => open,  
		Resultado => s_resultado(0)
	);
	
	-- ULAS
	GenULA32 : for i in 1 to 30 generate
	
	begin 
		ULAi : ULA port map(
			OP => OP32,
			A => E1(i),
			B => E2(i),
			Ainverte => Ainverte32,
			Binverte => Binverte32,
			Less => '0',
			CarryIn => Carry(i),
			CarryOut => Carry(i+1),
			Set => open,
			Resultado => s_resultado(i)
			
		);
	
	end generate;
	
	
	--ULA32
	ULA31 : ULA port map(
		OP => OP32,
		A => E1(31),
		B => E2(31),
		Ainverte => Ainverte32,
		Binverte => Binverte32,
		Less => '0',
		CarryIn => Carry(31),
		CarryOut => Carry(32),
		set => setSignal,
		Resultado => s_resultado(31)
	);

Resultado32 <= s_resultado;
	-- Resultado das ULA
	Zero <= '1' when s_resultado=x"00000000"
	else '0';




end Behavioral;