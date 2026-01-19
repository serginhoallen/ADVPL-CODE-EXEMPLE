#INCLUDE "PROTHEUS.CH"

/*---------------------------------------------------------------------------------------------
Programa...: grvX1
Autor......: Guilherme Reiter
Data.......: 12/02/2014
Cliente....: Generico
Descricao..: Grava conteudo no sx1 passar a ordem, o valor, o cperg e se é combo ou nao
-----------------------------------------------------------------------------------------------*/
user Function grvX1(cOrd, cValor,_cPerg, lCombo)
Default lCombo := .F.
DbSelectArea("SX1")
If (SX1->(dbSeek(_cPerg + cOrd , .T.)))
	RecLock("SX1",.F.,.T.)
	If lCombo == .F.
		SX1->X1_CNT01 := cValor
	Else
		SX1->X1_PRESEL := cValor
	EndIf
	MsUnlock()
Endif
Return(.T.)