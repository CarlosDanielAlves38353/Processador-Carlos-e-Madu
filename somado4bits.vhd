library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity somador4bits is
    port(
        A      : in  std_logic_vector(3 downto 0);
        B      : in  std_logic_vector(3 downto 0);
        VemUm  : in  std_logic;
        Saida  : out std_logic_vector(3 downto 0);
        VaiUm  : out std_logic
    );
end somador4bits;

architecture Behavioral of Somador4Bits is

component Somador is
    port(
        E0, E1, VemUm : in std_logic;
        VaiUm, Soma   : out std_logic
    );
end component;

signal C1, C2, C3 : std_logic;
signal C4 : std_logic;

begin

S1 : Somador
port map(
    E0     => A(0),
    E1     => B(0),
    VemUm  => VemUm,
    VaiUm  => C1,
    Soma   => Saida(0)
);

S2 : Somador
port map(
    E0     => A(1),
    E1     => B(1),
    VemUm  => C1,
    VaiUm  => C2,
    Soma   => Saida(1)
);

S3 : Somador
port map(
    E0     => A(2),
    E1     => B(2),
    VemUm  => C2,
    VaiUm  => C3,
    Soma   => Saida(2)
);

S4 : Somador
port map(
    E0     => A(3),
    E1     => B(3),
    VemUm  => C3,
    VaiUm  => C4,
    Soma   => Saida(3)
);

VaiUm <= C4;

end Behavioral;