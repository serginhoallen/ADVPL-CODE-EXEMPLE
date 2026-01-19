 #INCLUDE "PROTHEUS.CH"

User Function IPS999()
//Programa para GRAVAR Sequencial no cadastro de fornecedores
//Dta:28/08/07
//Tercnico:Paola
**/


DbSelectArea("SE1")
DbSetOrder(1)
Dbgotop()
Do while !Eof()

//Busca nome do cliente
DbSelectArea("SA1")
//DbSetOrder(8)      
dbordernickname("CODANT")
if DbSeek(xfilial("SA1") + Se1->e1_cliente)


 RecLock("SE1",.F.)
// Para ajustar codigo do cliente
SE1->E1_CLIENTE:=SA1->A1_COD
// Para ajustar nome do cliente
SE1->E1_NOMCLI:=SA1->A1_NREDUZ
MsUnlock()

Endif


DbSelectArea("SE1")
Dbskip()
Enddo
    

Return

