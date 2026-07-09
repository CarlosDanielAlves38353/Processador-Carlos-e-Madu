----------------------------------------------------------------------------------
-- Company: UFSJ
-- Engineer: Carlos e Madu
-- 
-- Create Date:    15:35:17 05/27/2026 
-- Design Name: 
-- Module Name:    ULA - Behavioral 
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
-- A-B=A+(-B) -B=INVERTER BITS + 1
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity ULA is
Port(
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
end ULA;



architecture Behavioral of ULA is 
	component mux2S is
		port(
			E : in std_logic_vector(0 to 1); 
			Sel : in std_logic;
			Saida : out std_logic
		);	
	end component;
	
	component mux4S is 
		port(
			E : in std_logic_vector(0 to 3); 
			Sel : in std_logic_vector(1 downto 0);
			Saida : out std_logic
		);
	end component;
	
	component Somador is
		port(
			E0, E1, VemUm : in std_logic;
			VaiUm, Soma : out std_logic
		);
	end component;
	
			signal Abarrado      : std_logic;
			signal Bbarrado      : std_logic;

			signal AparaOp       : std_logic;
			signal BparaOp       : std_logic;

			signal AndResultado  : std_logic;
			signal OrResultado   : std_logic;
			signal SomaResultado : std_logic;

			signal CarrySoma     : std_logic;

	
	begin	
	Abarrado <= not A;
Bbarrado <= not B;

 AndResultado<= AparaOP AND BparaOP;
 OrResultado<=AparaOP OR BparaOP;
 
M1 : mux2S
port map(
    E(0) => A,
    E(1) => Abarrado,
    Sel  => Ainverte,
    Saida => AparaOp
);

M2 : mux2S
port map(
    E(0) => B,
    E(1) => Bbarrado,
    Sel  => Binverte,
    Saida => BparaOp
);



Soma : Somador
port map(
    E0     => AparaOp,
    E1     => BparaOp,
    VemUm  => CarryIn,
    VaiUm  => CarrySoma,
    Soma   => SomaResultado
);


Set <= SomaResultado;
CarryOut <= CarrySoma;

M3 : mux4S
port map(
    E(0) => AndResultado,
    E(1) => OrResultado,
    E(2) => SomaResultado,
    E(3) => Less,
    Sel   => OP,
    Saida => Resultado
);

end Behavioral;

