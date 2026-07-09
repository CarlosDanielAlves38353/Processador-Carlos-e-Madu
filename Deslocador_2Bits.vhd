----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:17:19 06/25/2026 
-- Design Name: 
-- Module Name:    Deslocador_2Bits - Behavioral 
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


entity Deslocador_2Bits is
	Port(
		E : in std_logic_vector(31 downto 0);
		
		S : out std_logic_vector(31 downto 0)
	
	);

end Deslocador_2Bits;

architecture Behavioral of Deslocador_2Bits is
	begin

	--0010 -> 1000
	Gen_shift : for i in 2 to 31 generate
		begin
			S(i) <= E(i-2);
		end generate;
		
	S(0)<= '0';
	S(1)<= '0';
	
	
end Behavioral;

