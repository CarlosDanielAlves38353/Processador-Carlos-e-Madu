----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    14:31:20 07/07/2026 
-- Design Name: 
-- Module Name:    mips - Behavioral 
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

	

entity mips is

Port (
	Clk :in std_logic;
	inicializar: in std_logic;
	DebugEndereco : in std_logic_vector(31 downto 0);
	DebugPalavra : out std_logic_vector(31 downto 0);
	
	ds1, ds2, ds5, ds7, ds8, ds9, ds11, ds17, ds20, ds22, ds23, ds24, ds25, ds28, ds29 : out std_logic_vector(31 downto 0);

	ds4 : out std_logic_vector(4 downto 0);

	ds12, ds13 : out std_logic_vector(1 downto 0);

	ds3, ds6, ds10, ds14, ds15, ds16, ds18, ds19, ds21, ds26, ds27, ds30 : out std_logic


);
end mips;

		architecture Behavioral of mips is

signal s_pc,  --1
s_instrucao,  --2
s_WriteDt, 	  --5
s_ReadDtr1,   --7
s_ReadDtr2,   --8
s_SignEx,	  --9
s_MuxALU,	  --11
s_ALUResult,  --17
s_ReadDtm,	  --20
s_Add,		  --22
s_ShiftPC,	  --23
s_ShiftALU,	  --24
s_ALUResultPC,--25
s_MuxAND,--28
s_JumpAddr,
s_JumpAux,  
s_MuxPC	: std_logic_vector(31 downto 0); --29

signal s_WriteReg:std_logic_vector(4 downto 0);   --4	

signal s_ALUOp,s_ALUOPeracao : std_logic_vector (1 downto 0); --12 13

signal s_RegDst, s_RegWrite, s_ALUSrc, s_ALUAinver, s_ALUBinver, s_Zero,s_MemRead,
s_MemWrite,s_MemToReg,s_Branch,s_ResultAND,s_Jump : std_logic; -- 3,6, 10,14,15,16,18,19,21,26,27,30


    component PC
       Port (
        Clk         : in  std_logic;
        Inicializar : in  std_logic;
        D           : in  std_logic_vector(31 downto 0);

        Q           : out std_logic_vector(31 downto 0)
    );
    end component;
	 
	component memInstrucoes
		port (
		Endereco : in std_logic_vector(31 downto 0);
		Palavra : out std_logic_vector(31 downto 0)
		);
	end component;
	
	component UnidadeDeControle 
	Port(
		Opcode : in std_logic_vector(5 downto 0);
		
		ALUOp :     out std_logic_vector (1 downto 0);
		RegWrite :  out std_logic;
		RegDst :    out std_logic;
		ALUsrc :    out std_logic;
		Branch :    out std_logic;
		MemWrite :  out std_logic;
		MemToRead : out std_logic;
		Jump : 	   out std_logic;
		MemRead :   out std_logic
	
	
	);

end component;

component banco_registrador
    Port (
       Clk          : in  std_logic;
        EscreverReg  : in  std_logic;

        EndEscrita   : in  std_logic_vector(4 downto 0);
        EndLeitura1  : in  std_logic_vector(4 downto 0);
        EndLeitura2  : in  std_logic_vector(4 downto 0);

        DadoEscrita  : in  std_logic_vector(31 downto 0);

        DadoL1       : out std_logic_vector(31 downto 0);
        DadoL2       : out std_logic_vector(31 downto 0)
    );
end component;


component ExtensorSinal 

port(
E : in std_logic_vector (15 downto 0);
S : out std_logic_vector(31 downto 0)
);
end component;


component Mux_2x5 
Port(
	A : in std_logic_vector (4 downto 0);
	B :  in std_logic_vector (4 downto 0);
	Sel : in std_logic;

	S : out std_logic_vector(4 downto 0)
	);
end component;

component Mux_2x32 
	Port(
		A : in std_logic_vector(31 downto 0);
		B : in std_logic_vector(31 downto 0);
		Sel : in std_logic;
		
		S : out std_logic_vector(31 downto 0)
	);
end component;

component ControleULA 
	Port(
	ALUOp : in std_logic_vector (1 downto 0);
	Funct : in std_logic_vector (5 downto 0);
	
	Ainverte : out std_logic;
	Binverte : out std_logic;
	Op			: out std_logic_vector (1 downto 0)
	);
end component;

component ULA32 
Port(
    	E1 : in std_logic_vector(31 downto 0);
    E2 : in std_logic_vector(31 downto 0);

    Ainverte32 : in std_logic;
    Binverte32 : in std_logic;

    OP32 : in std_logic_vector(1 downto 0);

    Resultado32 : out std_logic_vector(31 downto 0);
    Zero : out std_logic

);
end component;

component memDados 
	port (
		DadoLido : out std_logic_vector (31 downto 0);
		DadoEscrita : in std_logic_vector (31 downto 0);
		Endereco : in std_logic_vector (31 downto 0);
		EscreverMem : in std_logic;
		Clock : in std_logic;
		LerMem : in std_logic;
		DebugEndereco : in std_logic_vector(31 downto 0);
		DebugPalavra : out std_logic_vector(31 downto 0));
end component;

component Deslocador_2Bits 
	Port(
		E : in std_logic_vector(31 downto 0);
		
		S : out std_logic_vector(31 downto 0)
	
	);

end component;

component Somado32 is
 port(
		  A     : in  std_logic_vector(31 downto 0);
        B     : in  std_logic_vector(31 downto 0);
        Saida : out std_logic_vector(31 downto 0)
		  );
	
	
end component;

begin

PCzinho : PC
	port map(
		Clk => Clk,     
		Inicializar => inicializar,
		D => s_MuxPC,         
		Q => s_pc
	);

MI: memInstrucoes
	port map(
	Endereco => s_pc,
	Palavra =>  s_instrucao
	);
	
	UC : UnidadeDeControle
		port map (
		Opcode => s_instrucao (31 downto 26),
		
		ALUOp =>  s_ALUOp,
		RegWrite	=>  s_RegWrite,
		RegDst => s_RegDst,
		ALUsrc =>  s_ALUSrc,
		Branch => s_Branch,	
		MemWrite => s_MemWrite,
		MemToRead => s_MemToReg,
		Jump => s_Jump,
		MemRead => s_MemRead	
		);
		
	Mux1 : Mux_2x5
		port map(
			A => s_instrucao (20 downto 16),
			B => s_instrucao (15 downto 11),
			Sel => s_RegDst,
			S => s_WriteReg	
		);
		
	BR : banco_registrador
		port map(
		  Clk => Clk,    
        EscreverReg => s_RegWrite,

        EndEscrita =>  s_WriteReg,
        EndLeitura1 => s_instrucao (25 downto 21),
        EndLeitura2 => s_instrucao (20 downto 16),

        DadoEscrita => s_WriteDt,

        DadoL1 => s_ReadDtr1,    
        DadoL2 => s_ReadDtr2		

  
		);

	EXs : ExtensorSinal
		port map(
		E => s_instrucao (15 downto 0),
		S => s_SignEx
		);

	Mux2: Mux_2x32
		port map(
		A =>  s_ReadDtr2,
		B =>  s_SignEx,
		Sel =>  s_ALUSrc,
		S => s_MuxALU
		
		);
		
	CU : ControleULA
		port map(
		ALUOp => s_ALUOp,
		Funct => s_instrucao (5 downto 0),
		Ainverte	=>  s_ALUAinver,
		Binverte =>  s_ALUBinver,
		Op	=> 	s_ALUOPeracao	
		);
	
	ULinha : ULA32
		port map(
			E1 =>  s_ReadDtr1,
			E2 =>  s_MuxALU,

			Ainverte32 =>  s_ALUAinver,
			Binverte32 =>  s_ALUBinver,

			OP32 =>  s_ALUOPeracao,	

			Resultado32 =>  s_ALUResult,	

			Zero => s_Zero
		
		);
		
	MD : memDados
		port map(
		DadoLido =>  s_ReadDtm,	
		DadoEscrita =>  s_ReadDtr2,
		Endereco =>  s_ALUResult, 
		EscreverMem =>  s_MemWrite,
		Clock =>  Clk,
		LerMem =>  s_MemRead,
		DebugEndereco =>  DebugEndereco, 
		DebugPalavra =>  DebugPalavra
		);
		
	Mux3 : Mux_2x32
		port map(
	  A => s_ALUResult,   -- 0 -> ALU
    B => s_ReadDtm,     -- 1 -> Memória
			Sel =>  s_MemToReg,
		
			S => s_WriteDt 
		);
		
	SL1 : Deslocador_2Bits
		port map(
		E =>  s_SignEx,
		
		S => s_ShiftALU

		);
	s_JumpAux <= "000000" & s_instrucao(25 downto 0);
	
		SL2 : Deslocador_2Bits
		port map(
	    E => s_JumpAux,
		 
		S => s_ShiftPC


		);
		
	s_JumpAddr <= s_Add(31 downto 28) & s_ShiftPC(27 downto 0);
	Soma2: Somado32
		port map(
		A =>  s_pc,	
		B => x"00000004",
		Saida =>  s_Add
		);
		
	Soma1 : Somado32
		port map(
		A =>  s_Add,	
		B =>  s_ShiftALU,
		Saida =>  s_ALUResultPC		
		);
		
	
s_ResultAND <= s_Branch and s_Zero;

	M4: mux_2x32	
	port map(
			A 	  => s_Add,
			B 	  => s_ALUResultPC,
			Sel  => s_ResultAND,
			S 	 => s_MuxAND
		);
		
M5: mux_2x32	
	port map(
			A 	 =>  s_MuxAND,
			B   =>  s_JumpAddr,
			Sel =>  s_Jump,
			S 	 =>  s_MuxPC
		);

ds1  <= s_PC;
ds2  <= s_Instrucao;
ds3  <= s_RegDst;
ds4  <= s_WriteReg;
ds5 <= s_WriteDt;
--ds5  <= s_ALUResult teste;
ds6  <= s_RegWrite;
ds7  <= s_ReadDtr1;
ds8  <= s_ReadDtr2;
ds9  <= s_SignEx;
ds10 <= s_ALUSrc;
ds11 <= s_MuxALU;
ds12 <= s_ALUOp;
ds13 <= s_ALUOPeracao;
ds14 <= s_ALUAinver;
ds15 <= s_ALUBinver;
ds16 <= s_Zero;
ds17 <= s_ALUResult;
ds18 <= s_MemRead;
ds19 <= s_MemWrite;
ds20 <= s_ReadDtm;
ds21 <= s_MemToReg;
ds22 <= s_Add;
ds23 <= s_ShiftPC;
ds24 <= s_ShiftALU;
ds25 <= s_ALUResultPC;
ds26 <= s_Branch;
ds27 <= s_ResultAND;
ds28 <= s_MuxAND;
ds29 <= s_MuxPC;
ds30 <= s_Jump;

end Behavioral;

