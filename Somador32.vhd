library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Somado32 is
    Port(
        A     : in  std_logic_vector(31 downto 0);
        B     : in  std_logic_vector(31 downto 0);
        Saida : out std_logic_vector(31 downto 0)
    );
end Somado32;

architecture Behavioral of Somado32 is

component somador4bits
    Port(
        A      : in  std_logic_vector(3 downto 0);
        B      : in  std_logic_vector(3 downto 0);
        VemUm  : in  std_logic;
        Saida  : out std_logic_vector(3 downto 0);
        VaiUm  : out std_logic
    );
end component;

signal Carry : std_logic_vector(8 downto 0);

begin

    Carry(0) <= '0';

    GEN_SOMADOR : for i in 0 to 7 generate

        SOMA : somador4bits
        port map(
        A      => A((i*4)+3 downto i*4),
        B      => B((i*4)+3 downto i*4),
        VemUm  => Carry(i),
        Saida  => Saida((i*4)+3 downto i*4),
        VaiUm  => Carry(i+1)
    );
    end generate;

end Behavioral;