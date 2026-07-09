----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:02:34 05/06/2026 
-- Design Name: 
-- Module Name:    mux4 - Behavioral 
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
library work;
use IEEE.STD_LOGIC_1164.ALL;
use work.tipo.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux4 is
	port(
		E : in tipo_vetor_de_palavras(3 downto 0); 
		Sel : in std_logic_vector(1 downto 0);
		Saida : out tipo_palavra
	);
end mux4;

architecture Behavioral of mux4 is
	component mux2 is
		port(
			E : in tipo_vetor_de_palavras(1 downto 0); 
			Sel : in std_logic;
			Saida : out tipo_palavra
		);
	end component;
	
	signal m1paraM3, m2paraM3 : tipo_palavra;
begin
	M1 : mux2 port map (
		E(0) => E(0),
		E(1) => E(1),
		Sel => Sel(0),
		Saida => m1paraM3
	);

	M2 : mux2 port map (
		E(0) => E(2),
		E(1) => E(3),
		Sel => Sel(0),
		Saida => m2paraM3
	);

	M3 : mux2 port map (
		E(0) => m1paraM3,
		E(1) => m2paraM3,
		Sel => Sel(1),
		Saida => Saida
	);

end Behavioral;

