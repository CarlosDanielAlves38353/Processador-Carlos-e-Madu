----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:03:40 06/25/2026 
-- Design Name: 
-- Module Name:    Mux_2x1 - Behavioral 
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



entity Mux_2x1 is
Port(

	A : in std_logic;
	B : in std_logic;
	Sel : in std_logic; 
	
	S: out std_logic
);
end Mux_2x1;

architecture Behavioral of Mux_2x1 is
begin


	S <= A when Sel='0' else B;

end Behavioral;

