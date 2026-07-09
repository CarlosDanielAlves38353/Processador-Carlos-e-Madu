----------------------------------------------------------------------------------
-- Company: UFSJ
-- Engineer: Carlos e Madu
-- 
-- Create Date:    16:40:28 04/22/2026 
-- Design Name: 	Somador Completo	
-- Module Name:    Somador - Behavioral 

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

entity Somador is
	port(
	--E0=A
	--E1=B
		E0, E1, VemUm : in std_logic;
		VaiUm, Soma : out std_logic
		);
end Somador;

architecture Behavioral of Somador is

begin

	VaiUm <= (E1 and VemUm) or (E0 and VemUm) or (E0 and E1);
	Soma <= (not E0 and not E1 and VemUm) or (not E0 and E1 and not VemUm) or (E0 and not E1 and not VemUm) or (E0 and E1 and VemUm);
	

end Behavioral;

