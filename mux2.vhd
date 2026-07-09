----------------------------------------------------------------------------------
-- Company: UFSJ
-- Engineer: Milene
-- 
-- Create Date:    15:48:12 04/22/2026 
-- Design Name: 
-- Module Name:    mux2 - Behavioral 
----------------------------------------------------------------------------------
library IEEE;
library work;
use IEEE.STD_LOGIC_1164.ALL;
use work.tipo.all;

entity mux2 is
	port(
		E : in tipo_vetor_de_palavras(1 downto 0); 
		Sel : in std_logic;
		Saida : out tipo_palavra
	);
end mux2;

architecture Behavioral of mux2 is

begin
	Saida <= E(0) when Sel = '0' else E(1);

end Behavioral;

