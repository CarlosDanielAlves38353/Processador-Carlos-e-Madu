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
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux4S is
	port(
		E : in std_logic_vector(0 to 3); 
		Sel : in std_logic_vector(1 downto 0);
		Saida : out std_logic
	);
end mux4S;

architecture Behavioral of mux4S is
	component mux2S is
		port(
			E : in std_logic_vector(0 to 1); 
			Sel : in std_logic;
			Saida : out std_logic
		);
	end component;
	
	signal m1paraM3, m2paraM3 : std_logic;
begin
	M1 : mux2S port map (
		E(0) => E(0),
		E(1) => E(1),
		Sel => Sel(0),
		Saida => m1paraM3
	);

	M2 : mux2S port map (
		E => E(2 to 3),
		Sel => Sel(0),
		Saida => m2paraM3
	);

	M3 : mux2S port map (
		E(0) => m1paraM3,
		E(1) => m2paraM3,
		Sel => Sel(1),
		Saida => Saida
	);

end Behavioral;

