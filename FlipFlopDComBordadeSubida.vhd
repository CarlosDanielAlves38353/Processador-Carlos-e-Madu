----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    14:55:38 06/24/2026 
-- Design Name: 
-- Module Name:    FlipFlopDComBordadeDescida - Behavioral 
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

entity FlipFlopDComBordadeSubida is
port(
    Clk,D,Preset,En,Clear : in std_logic; 
    Q: out std_logic
);
end FlipFlopDComBordadeSubida;

architecture Behavioral of FlipFlopDComBordadeSubida is

signal estado : std_logic := '0';

begin

process(Clk, Preset, Clear)
begin

    if Preset = '0' then
        estado <= '1';

    elsif Clear = '0' then
        estado <= '0';

    elsif rising_edge(Clk) then
        if En = '1' then
            estado <= D;
        end if;
    end if;

end process;

Q <= estado;

end Behavioral;