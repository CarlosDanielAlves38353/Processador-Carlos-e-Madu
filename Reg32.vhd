library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg32 is
    Port (
        Clk : in STD_LOGIC;
        En  : in STD_LOGIC;
        D   : in STD_LOGIC_VECTOR(31 downto 0);
        Q   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end reg32;

architecture Structural of reg32 is

component flipflopD
    Port (
        Clk    : in STD_LOGIC;
        D      : in STD_LOGIC;
        En     : in STD_LOGIC;
        Preset : in STD_LOGIC;
        Clear  : in STD_LOGIC;
        Q      : out STD_LOGIC
    );
end component;

begin

GEN_BITS : for i in 0 to 31 generate

begin

    FF : flipflopD
    port map(
        Clk    => Clk,
        D      => D(i),
        En     => En,

        
        Preset => '1',
        Clear  => '1',

        Q      => Q(i)
    );

end generate;

end Structural;