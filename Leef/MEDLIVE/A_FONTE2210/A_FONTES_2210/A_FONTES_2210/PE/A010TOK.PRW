/* Programa: PE_A010TOK
 * Autor:	 	 PAULO ROBERTO SOARES
 * Criação:  03/05/2016
 * Descrição: Pontos de Entrada para duplicar o cadastro do produto para a filial 0102
*/

#include "protheus.ch"
#include "topconn.ch"

User Function A010TOK
	Local aArea := GetArea()
	Local lRet := .T.
	Local cCod := M->B1_COD
	Local cSql := ""
	Local cFil := ""
	// Local lAchou := .F.

	cFil := FWCodFil()
	If cFil == "0101" .And. M->B1_FILIAL == "0101"
		//Verifica se o produto existe na filial 0105
		DBSelectArea("SB1")
		SB1->(dbSetOrder(1)) 
		SB1->(DbSeek("0105" +  cCod))

		If !EoF() .And. SB1->B1_COD == cCod .And. SB1->B1_FILIAL == "0105" 
			RecLock("SB1",.F.)
			AvReplace("M","SB1")
			SB1->B1_FILIAL = "0105"
			SB1->(DBUnlock())
		Else 
			SB1->(DbSeek("0101" +  cCod))
			RecLock("SB1",.T.)
			AvReplace("M","SB1")
			SB1->B1_FILIAL = "0105"
			SB1->(DBUnlock())
		EndIf
	EndIf
	
	IF(LEN(AllTRIM(M->B1_CODGTIN))>13)
		FWAlertInfo("O Campo B1_CODGTIN deve ser preechido com 13 digitos, não copie e cole o valor. ", "A010TOK-ATENÇÃO")
		lRet := .F.
	else
		lRet := .T.
	EndIf
	RestArea(aArea)
Return lRet 
