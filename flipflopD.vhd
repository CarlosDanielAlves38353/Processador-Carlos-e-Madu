library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flipflopD is
    Port (
        Clk    : in  std_logic;
        D      : in  std_logic;
        En     : in  std_logic;
        Preset : in  std_logic;
        Clear  : in  std_logic;
        Q      : out std_logic
    );
end flipflopD;

architecture Behavioral of flipflopD is

    signal estado : std_logic := '0';

begin

    process(Clk, Preset, Clear)
    begin

        -- Preset assíncrono ativo em nível baixo
        if Preset = '0' then
            estado <= '1';

        -- Clear assíncrono ativo em nível baixo
        elsif Clear = '0' then
            estado <= '0';

        -- Borda de subida
        elsif rising_edge(Clk) then
            if En = '1' then
                estado <= D;
            end if;
        end if;

    end process;

    Q <= estado;

end Behavioral;