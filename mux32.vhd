----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:43:12 05/20/2026 
-- Design Name: 
-- Module Name:    mux32 - Behavioral 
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
use work.tipo.all;

entity mux32 is
	port(
		E : in  tipo_vetor_de_palavras(31 downto 0);
		Sel : in std_logic_vector(4 downto 0);
		Saida   : out tipo_palavra
	);
end mux32;

architecture Behavioral of mux32 is
	component mux4 is
		port(
			E : in tipo_vetor_de_palavras(3 downto 0); 
			Sel : in std_logic_vector(1 downto 0);
			Saida : out tipo_palavra
		);
	end component;

	component mux2 is
		port(
			E : in tipo_vetor_de_palavras(1 downto 0); 
			Sel : in std_logic;
			Saida : out tipo_palavra
		);
	end component;
	signal primeira_para_segunda : tipo_vetor_de_palavras(7 downto 0);
	signal segunda_para_terceira : tipo_vetor_de_palavras(3 downto 0);
begin

	primeira_camada : for i in 0 to 7 generate
begin
    mux_primeira_camada : mux4 port map (
        E     => E(4*i+3 downto 4*i),
        Sel   => Sel(1 downto 0),
        Saida => primeira_para_segunda(i)
    );
end generate;

	segunda_camada : for i in 0 to 3 generate
	begin
		mux_segunda_camada : mux2 port map (
			E => primeira_para_segunda(2*i+1 downto 2*i),
			Sel => Sel(2),
			Saida => segunda_para_terceira(i)
		);
	end generate;
	
	mux_terceira_camada : mux4 port map (
		E => segunda_para_terceira,
		Sel => Sel(4 downto 3),
		Saida => Saida
	);
end Behavioral;

