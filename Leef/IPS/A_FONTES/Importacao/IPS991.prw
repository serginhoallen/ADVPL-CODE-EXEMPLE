 #INCLUDE "PROTHEUS.CH"

User Function IPS991()
//Programa para GRAVAR Codigo do fornecedores conforme cadastro de fornecedores.
//Dta:28/08/07
//Tercnico:Paola
**/


DbSelectArea("SE2")
DbSetOrder(1)
Dbgotop()
Do while !Eof()

DbSelectArea("SA2")
DbSetOrder(1) //VER
IF DbSeek(xFilial("SA2") + Se2->e2_fornece+ se2->e2_loja)

	RecLock("SE2",.F.)
	SE2->E2_Fornece:=Sa2->a2_Cod
	Se2->e2_loja   :=Sa2->a2_loja
	SE2->E2_Nomfor :=Sa2->a2_nreduz
	MsUnlock()

Endif
DbSelectArea("SE2")
Dbskip()
Enddo
    

Return

