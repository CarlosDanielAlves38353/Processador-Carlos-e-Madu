----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:19:40 06/17/2026 
-- Design Name: 
-- Module Name:    decod_1x2 - Behavioral 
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

entity decod_1x2 is
    Port (
        En : in STD_LOGIC;
        C  : in STD_LOGIC;
        
        S0 : out STD_LOGIC;
        S1 : out STD_LOGIC
    );
end decod_1x2;

architecture Behavioral of decod_1x2 is
begin

    S0 <= En and (not C);
    S1 <= En and C;

end Behavioral;