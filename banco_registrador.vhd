----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:20:27 06/17/2026 
-- Design Name: 
-- Module Name:    banco_registrador - Behavioral 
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

library work;
use work.tipo.all;

entity banco_registrador is
    Port(
        Clk          : in  std_logic;
        EscreverReg  : in  std_logic;

        EndEscrita   : in  std_logic_vector(4 downto 0);
        EndLeitura1  : in  std_logic_vector(4 downto 0);
        EndLeitura2  : in  std_logic_vector(4 downto 0);

        DadoEscrita  : in  std_logic_vector(31 downto 0);

        DadoL1       : out std_logic_vector(31 downto 0);
        DadoL2       : out std_logic_vector(31 downto 0)
    );
end banco_registrador;

architecture Structural of banco_registrador is

component reg32
    Port(
        Clk : in std_logic;
        En  : in std_logic;
        D   : in std_logic_vector(31 downto 0);
        Q   : out std_logic_vector(31 downto 0)
    );
end component;

component decod_5x32
    Port(
        E : in std_logic_vector(4 downto 0);
        S : out std_logic_vector(31 downto 0)
    );
end component;

component mux32
    Port(
        E : in tipo_vetor_de_palavras(31 downto 0);
        Sel : in std_logic_vector(4 downto 0);
        Saida   : out tipo_palavra
    );
end component;

signal habilita : std_logic_vector(31 downto 0);

signal registradores : tipo_vetor_de_palavras(31 downto 0);

signal enable_reg : std_logic_vector(31 downto 0);

begin

DEC : decod_5x32
port map(
    E => EndEscrita,
    S => habilita
);

GEN_REG : for i in 0 to 31 generate

begin

    enable_reg(i) <= habilita(i) and EscreverReg;

    REGZERO : if i = 0 generate
    begin

        registradores(0) <= (others => '0');

    end generate;

    REGNORMAL : if i /= 0 generate
    begin

        REG : reg32
        port map(

            Clk => Clk,

            En => enable_reg(i),

            D => DadoEscrita,

            Q => registradores(i)

        );

    end generate;

end generate;

MUX1 : mux32
port map(

    E => registradores,

    Sel => EndLeitura1,

    Saida => DadoL1

);

MUX2 : mux32
port map(

    E => registradores,

    Sel => EndLeitura2,

    Saida => DadoL2

);

end Structural;