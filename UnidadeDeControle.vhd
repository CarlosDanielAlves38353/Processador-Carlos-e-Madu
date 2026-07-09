----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:23:10 06/25/2026 
-- Design Name: 
-- Module Name:    UnidadeDeControle - Behavioral 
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

entity UnidadeDeControle is
    Port(
        Opcode : in std_logic_vector(5 downto 0);

        ALUOp     : out std_logic_vector(1 downto 0);
        RegWrite  : out std_logic;
        RegDst    : out std_logic;
        ALUSrc    : out std_logic;
        Branch    : out std_logic;
        MemWrite  : out std_logic;
        MemToRead : out std_logic;
        Jump      : out std_logic;
        MemRead   : out std_logic
    );
end UnidadeDeControle;

architecture Behavioral of UnidadeDeControle is
begin

process(Opcode)
begin

    -- Valores padrão
    ALUOp     <= "00";
    RegWrite  <= '0';
    RegDst    <= '0';
    ALUSrc    <= '0';
    Branch    <= '0';
    MemWrite  <= '0';
    MemToRead <= '0';
    Jump      <= '0';
    MemRead   <= '0';

    case Opcode is

        -- Tipo R
        when "000000" =>
            ALUOp     <= "10";
            RegWrite  <= '1';
            RegDst    <= '1';

        -- addi
        when "001000" =>
            ALUOp     <= "00";
            RegWrite  <= '1';
            RegDst    <= '0';
            ALUSrc    <= '1';

        -- lw
        when "100011" =>
            ALUOp     <= "00";
            RegWrite  <= '1';
            RegDst    <= '0';
            ALUSrc    <= '1';
            MemToRead <= '1';
            MemRead   <= '1';

        -- sw
        when "101011" =>
            ALUOp     <= "00";
            ALUSrc    <= '1';
            MemWrite  <= '1';

        -- beq
        when "000100" =>
            ALUOp     <= "01";
            Branch    <= '1';

        -- j
        when "000010" =>
            Jump      <= '1';

        when others =>
            null;

    end case;

end process;

end Behavioral;