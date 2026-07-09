library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decod_2x4 is
    Port (
        E : in  STD_LOGIC_VECTOR(1 downto 0);
        S : out STD_LOGIC_VECTOR(3 downto 0)
    );
end decod_2x4;

architecture Structural of decod_2x4 is

    component decod_1x2
        Port (
            En : in STD_LOGIC;
            C  : in STD_LOGIC;
            S0 : out STD_LOGIC;
            S1 : out STD_LOGIC
        );
    end component;

    signal H0, H1 : STD_LOGIC;

begin

    -- Primeiro nível
    D0 : decod_1x2
    port map(
        En => '1',
        C  => E(1),
        S0 => H0,
        S1 => H1
    );

    -- Segundo nível
    D1 : decod_1x2
    port map(
        En => H0,
        C  => E(0),
        S0 => S(0),
        S1 => S(1)
    );

    D2 : decod_1x2
    port map(
        En => H1,
        C  => E(0),
        S0 => S(2),
        S1 => S(3)
    );

end Structural;	