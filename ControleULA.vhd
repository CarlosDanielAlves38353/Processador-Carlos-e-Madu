----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:47:14 06/25/2026 
-- Design Name: 
-- Module Name:    ControleULA - Behavioral 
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


entity ControleULA is
	Port(
	ALUOp : in std_logic_vector (1 downto 0);
	Funct : in std_logic_vector (5 downto 0);
	
	Ainverte : out std_logic;
	Binverte : out std_logic;
	Op			: out std_logic_vector (1 downto 0)
	);
end ControleULA;

architecture Behavioral of ControleULA is
begin

	Process (ALUOp, Funct)
		begin
		
		--Padrao
			Ainverte <= '0';
			Binverte <= '0';
			Op <= "00";

		case ALUOp is
			--LW,SW,ADDI
			when "00" =>
				Ainverte <= '0';
				Binverte	<= '0';
				OP <= "10";
				
			--BEQ
			when "01" =>
				Ainverte <= '0';
				Binverte	<= '1';
				OP <= "10";
				
			-- Tipo R
			when "10"=>
			
				case Funct is 
				
					--ADD
					when "100000" =>
						Ainverte <= '0';
						Binverte	<= '0';
						OP <= "10";
						
					--SUB
					when "100010" =>
						Ainverte <= '0';
						Binverte	<= '1';
						OP <= "10";
						
					--AND
					when "100100" =>
						Ainverte <= '0';
						Binverte	<= '0';
						OP <= "00";
						
					--OR
					when "100101" =>
						Ainverte <= '0';
						Binverte	<= '0';
						OP <= "01";
						
					--NOR
					when "100111" =>
						Ainverte <= '1';
						Binverte	<= '1';
						OP <= "00";
						
					--SLT
					when "101010" =>
						Ainverte <= '0';
						Binverte	<= '1';
						OP <= "11";
						
					when others =>
						null;
						
				end case;
			
			when others =>
				null;
				
		end case;		
		
	end process;
	
end Behavioral;
