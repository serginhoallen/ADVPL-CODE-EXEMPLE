/*
Ponto de Entrada : A720op
Objetivo         : Ponto de entrada para excluir lotes ja gerados anteriormente por pedidos manuais
Retorno          : .T.
.F.
Autor            : Rogerio Aparecido da Silva
Data             : 29/10/2007
Empresa          : Rust Engenharia/Resinar
*/
User Function A720op()
lRet := .T.
Return(lRet)
//------------------
User Function MTA720A()
Local lRet        := .F.
Local aGetArea    := GetArea()
Local aGetAreaSZ2 := SZ2->(GetArea())
Begin Sequence
If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05" // George - Resinar e Ananse E YAN 17/11/16
	Break
EndIf
DBSELECTAREA("SZ2")
SZ2->(dbSetOrder(1))
//SZ2->(dbSeek(xFilial("SZ2")+TRB->(ALLTRIM(NUMOP)+PRODUTO) ))
IF  dbSeek(xFilial("SZ2")+TRB->(ALLTRIM(NUMOP)+PRODUTO) )
	While SZ2->(!Eof() .and. Z2_FILIAL == xFilial() .and.Z2_NUM == substr(TRB->NUMOP,1,6))
		SZ2->(RecLock("SZ2", .F.))
		SZ2->(dbDelete())
		SZ2->(MsUnLock())
		SZ2->(dbSkip())
	End
	lRet := .T.
ENDIF
End Sequence
RestArea(aGetAreaSZ2)
RestArea(aGetArea)
Return(lret)