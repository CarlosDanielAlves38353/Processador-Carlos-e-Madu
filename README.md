# Integrantes:
Carlos Daniel Alves e Maria Eduarda Silva Mayrinks Santos<br>
Universidade Federal de São João del-Rei (UFSJ)

## Referências de dias

- **1º Dia (27/05):** Tentativa de fazer ULA de 1 bit.
- **2º Dia (31/05):** ULA de 32 bits realizada no laboratório.
- **3º Dia (03/06):** A dupla faltou, mas realizou as atividades em casa (Decodificador 32x32).
- **4º Dia (10/06):** Maria Eduarda estava de atestado e Carlos realizou em casa o Banco de Registradores.
- **5º Dia (25/06):** Desenvolvimento do PC, multiplexadores, deslocador, Unidade de Controle e Controle da ULA.
- **6º Dia (07/07):** Integração dos módulos no arquivo `mips.vhd`.
- **7º Dia (08/07):** Correção de erros na ULA, `somador4bits.vhd` e demais módulos.
- **8º Dia (09/07):** Correção do `pc.vhd`. O processador passou a funcionar corretamente.
- **9º Dia (09/07):** Carlos realizou a identação e documentação do código enquanto Maria finalizou os detalhes do projeto.

| Sinal | Nome |
|-------|------|
| 1 | s_pc |
| 2 | s_instrucao |
| 3 | s_RegDst |
| 4 | s_WriteReg |
| 5 | s_WriteDt |
| 6 | s_RegWrite |
| 7 | s_ReadDtr1 |
| 8 | s_ReadDtr2 |
| 9 | s_SignEx |
| 10 | s_ALUSrc |
| 11 | s_MuxALU |
| 12 | s_ALUOp |
| 13 | s_ALUOPeracao |
| 14 | s_ALUAInver |
| 15 | s_ALUBinver |
| 16 | s_Zero |
| 17 | s_ALUResult |
| 18 | s_MemRead |
| 19 | s_MemWrite |
| 20 | s_ReadDtm |
| 21 | s_MemToReg |
| 22 | s_Add |
| 23 | s_ShiftPC |
| 24 | s_ShiftALU |
| 25 | s_ALUResultPC |
| 26 | s_Branch |
| 27 | s_ResultAND |
| 28 | s_MuxAND |
| 29 | s_MuxPC |
| 30 | s_Jump |
