----------------------------------------------------------------------------------
-- Company: UFSJ
-- Engineer: Milene
-- 
-- Create Date:    15:48:12 04/22/2026 
-- Design Name: 
-- Module Name:    mux2 - Behavioral 
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2S is
	port(
		E : in std_logic_vector(0 to 1); 
		Sel : in std_logic;
		Saida : out std_logic
	);
end mux2S;

architecture Behavioral of mux2S is

begin
	Saida <= (not Sel and E(0)) or (Sel and E(1));

end Behavioral;

