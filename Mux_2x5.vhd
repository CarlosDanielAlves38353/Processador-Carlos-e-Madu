----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:58:42 06/25/2026 
-- Design Name: 
-- Module Name:    Mux_2x5 - Behavioral 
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


entity Mux_2x5 is
Port(
	A : in std_logic_vector (4 downto 0);
	B :  in std_logic_vector (4 downto 0);
	Sel : in std_logic;

	S : out std_logic_vector(4 downto 0)
	);
end Mux_2x5;



architecture Behavioral of Mux_2x5 is

	Component Mux_2x1
		Port(
		A : in std_logic;
		B : in std_logic;
		Sel : in std_logic; 
		
		S: out std_logic
		
		);
	end component;
begin

	Gen_Mux : for i in 0 to 4 generate
	
		begin
			Mux : Mux_2x1
				port map (
					A => A(i),
					B => B(i),
					Sel => Sel,
					S => S(i)
					
				);
		end generate;


end Behavioral;

