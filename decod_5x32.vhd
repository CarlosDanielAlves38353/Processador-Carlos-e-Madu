----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:18:31 06/17/2026 
-- Design Name: 
-- Module Name:    decod_5x32 - Behavioral 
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

entity decod_5x32 is
    Port (
         E : in std_logic_vector(4 downto 0);
        S : out std_logic_vector(31 downto 0)
    );
end decod_5x32;

architecture Structural of decod_5x32 is


component decod_2x4
    Port(
        E : in std_logic_vector(1 downto 0);
        S : out std_logic_vector(3 downto 0)
    );
end component;

component decod3x8   
 Port(
        E : in std_logic_vector(2 downto 0);
        S : out std_logic_vector(7 downto 0)
    );
end component;

signal S2x4 : std_logic_vector(3 downto 0);
signal S3x8 : std_logic_vector(7 downto 0);

begin

		DEC2 : decod_2x4
		port map(
			 E => E(4 downto 3),
			 S => S2x4
		);

		DEC3 : decod3x8
		port map(
			 E => E(2 downto 0),
			 S => S3x8
		);
		
		GEN0 : for j in 0 to 7 generate
			begin
				 S(j) <= S2x4(0) and S3x8(j);
			end generate;

			GEN1 : for j in 0 to 7 generate
			begin
				 S(j+8) <= S2x4(1) and S3x8(j);
			end generate;

			GEN2 : for j in 0 to 7 generate
			begin
				 S(j+16) <= S2x4(2) and S3x8(j);
			end generate;

			GEN3 : for j in 0 to 7 generate
			begin
				 S(j+24) <= S2x4(3) and S3x8(j);
			end generate;

end Structural;
