----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:04:32 06/24/2026 
-- Design Name: 
-- Module Name:    RegistradorPC - Behavioral 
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

entity PC is
    Port(
        Clk         : in  std_logic;
        Inicializar : in  std_logic;
        D           : in  std_logic_vector(31 downto 0);

        Q           : out std_logic_vector(31 downto 0)
    );
end PC;

architecture Structural of PC is

component flipflopD
    Port(
        Clk    : in  std_logic;
        D      : in  std_logic;
        En     : in  std_logic;
        Preset : in  std_logic;
        Clear  : in  std_logic;
        Q      : out std_logic
    );
end component;

begin

GEN_PC : for i in 0 to 31 generate

    BIT22 : if i = 22 generate
    begin
        FF : flipflopD
        port map(
            Clk    => Clk,
            D      => D(i),
            En     => '1',

            -- Inicializar = '1' -> Preset ativo
            Preset => not Inicializar,
            Clear  => '1',

            Q => Q(i)
        );
    end generate;

    OUTROS : if i /= 22 generate
    begin
        FF : flipflopD
        port map(
            Clk    => Clk,
            D      => D(i),
            En     => '1',

            Preset => '1',

            -- Inicializar = '1' -> Clear ativo
            Clear  => not Inicializar,

            Q => Q(i)
        );
    end generate;

end generate;

end Structural;