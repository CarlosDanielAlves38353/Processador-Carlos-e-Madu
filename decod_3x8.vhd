----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:00:52 07/08/2026 
-- Design Name: 
-- Module Name:    decod_3x8 - Behavioral 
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

entity decod3x8 is
    Port (
        E : in  STD_LOGIC_VECTOR(2 downto 0);
        S : out STD_LOGIC_VECTOR(7 downto 0)
    );
end decod3x8;

architecture Behavioral of decod3x8 is

signal n0, n1, n2 : STD_LOGIC;

begin

    -- Inversores
    n0 <= not E(0);
    n1 <= not E(1);
    n2 <= not E(2);

    -- Decodificação
    S(0) <= n2 and n1 and n0;
    S(1) <= n2 and n1 and E(0);
    S(2) <= n2 and E(1) and n0;
    S(3) <= n2 and E(1) and E(0);
    S(4) <= E(2) and n1 and n0;
    S(5) <= E(2) and n1 and E(0);
    S(6) <= E(2) and E(1) and n0;
    S(7) <= E(2) and E(1) and E(0);

end Behavioral;