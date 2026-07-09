----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Madu e Carlos
-- 
-- Create Date:    16:25:15 05/06/2026 
-- Design Name: 
-- Module Name:    somador4bits - Behavioral 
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

--
--entity Multiplexador4 is
--
--port(
--		E: in std_logic_vector(0 to 3);
--		Sel : in std_logic_vector(1 downto 0);
--		Saida : out std_logic
--	);
--end Multiplexador4;
--
--architecture Behavioral of Multiplexador4 is
--
--
--component Multiplexador2 is
--	port(
--		E: in std_logic_vector(0 to 1);
--		Sel : in std_logic;
--		Saida : out std_logic
--	);
--end component;
--
--signal m1param3,m2param3: std_logic;
--
--
--begin
--
--	M1 : Multiplexador2 port map (
--	E(0)=> E(0),
--	E(1)=> E(1),
--	Sel=> Sel(0),
--	Saida=> m1param3
--	);
--	
--	M2 : Multiplexador2 port map (
--	E(0)=> E(2) ,
--	E(1)=> E(3),
--	Sel=> Sel(0),
--	Saida=> m2param3
--	);
--	
--	M3 : Multiplexador2 port map (
--	E(0)=> m1param3 ,
--	E(1)=> m2param3,
--	Sel=> Sel(1),
--	Saida=> Saida
--	);
--	
--end Behavioral;



library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity somador4bits is
 port(
		A: in std_logic_vector(0 to 3);
		B: in std_logic_vector(0 to 3);
		Saida: out std_logic_vector (0 to 3)
		);
	
	
end somador4bits;

architecture Behavioral of somador4bits is


component Somador is
	port(
		E0, E1, VemUm : in std_logic;
		VaiUm, Soma : out std_logic
		);
	
end component;

signal vai1pra2, vai2pra3, vai3pra4 : std_logic;

begin

S1 : Somador port map(
E0 => A(0),
E1 => B(0),
VemUm=>  '0',
VaiUm => vai1pra2, 
Soma => Saida(0)
);


S2 : Somador port map(
E0 => A(1),
E1 => B(1),
VemUm=>  vai1pra2,
VaiUm => vai2pra3, 
Soma => Saida(1)
);


S3 : Somador port map(
E0 => A(2),
E1 => B(2),
VemUm=>  vai2pra3,
VaiUm => vai3pra4, 
Soma => Saida(2)
);


S4 : Somador port map(
E0 => A(3),
E1 => B(3),
VemUm=>  vai3pra4, 
Soma => Saida(3)
);


end Behavioral;

