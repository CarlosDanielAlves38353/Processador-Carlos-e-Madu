----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:50:19 06/25/2026 
-- Design Name: 
-- Module Name:    ExtensorSinal - Behavioral 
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

entity ExtensorSinal is

port(
E : in std_logic_vector (15 downto 0);
S : out std_logic_vector(31 downto 0)
);
end ExtensorSinal;

architecture Behavioral of ExtensorSinal is
	begin

--Copía os 16 bits originais 
	Gen_Entrada : for i in 0 to 15 generate
		begin
			S(i)<=E(i);
	end generate;

-- Replica o bit de sinal E(15)
	Gen_Sinal : for i in 16 to 31 generate
		begin
			S(i)<= E(15);
	end generate;

end Behavioral;

