#Include 'Protheus.ch'

User Function M410STTS()

	// Local _nOper := PARAMIXB[1]

	// If _nOper==3
	If SC5->(FieldPos("C5_XGUIA"))>0 .And. !Empty(SC5->C5_XGUIA) .And. U_SldGuia(SC5->C5_XGUIA)
		U_BloqRegra(.T.)
	EndIf
	// EndIf


Return

User Function BloqRegra(lBloquear,cNumTit)
	Local aAreaAtu := GetArea()
	Local aAreaSC5 := SC5->(GetArea())
	Local aAreaSC6 := SC6->(GetArea())
	Local cFilSC6  := xFilial("SC6")
	Local aMarcas  :={"", ""}
	Local aItens   := {}

	Default cNumTit := ""

	If lBloquear
		aMarcas:={"1","01"}
	EndIf

	SC5->(RecLock("SC5",.F.))
	SC5->C5_BLQ:=aMarcas[1]

	If Empty(SC5->C5_BLQ)
		SC5->C5_XGUIA1:=SC5->C5_XGUIA
	EndIf

	If lBloquear .And. Empty(SC5->C5_XGUIA)
		SC5->C5_XGUIA:=cNumTit
	EndIf

	SC5->(MsUnLock())

	SC6->(dbsetorder(1))
	SC6->(dbseek(cFilSC6+SC5->C5_NUM))
	Do While !SC6->(Eof()) .And. SC6->(C6_FILIAL+C6_NUM) == cFilSC6+SC5->C5_NUM
		AAdd(aItens,SC6->(Recno()))
		SC6->(RecLock("SC6",.F.))
		SC6->C6_BLOQUEI:=aMarcas[2]
		SC6->(MsUnLock())
		SC6->(DbSkip())
	EndDo

	VerificarLib(aItens)

	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaAtu)

Return



User Function SldGuia(cNum)
	Local aAreaAtu  := GetArea()
	Local cAliasQry := GetNextAlias()
	Local lRet

	BeginSql Alias cAliasQry
        Select E2_SALDO
        From %Table:SE2% SE2
        Where SE2.E2_FILIAL=%xFilial:SE2%
        And SE2.E2_PREFIXO='REE'
        And SE2.E2_NUM=%Exp:cNum%
        And SE2.%NotDel%
	EndSql

	lRet:=(cAliasQry)->E2_SALDO>0

	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAtu)
Return lRet


User Function VldQtdLib()
	Local nPosQtdLib

	If U_SldGuia(M->C5_XGUIA)
		If (nPosQtdLib:=GdFieldPos("C6_QTDLIB"))>0
			aCols[n][nPosQtdLib]:=0
		Endif
	EndIf

Return .T.


Static Function VerificarLib(aItens)
	Local aAreaAtu := GetArea()
	Local aAreaSC9 := SC9->(GetArea())
	Local aAreaSC6 := SC6->(GetArea())
	Local cChave   := xFilial("SC9")+SC5->C5_NUM
	Local nInd
	Local nRecno

	SC9->(DbSetOrder(1))//C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	SC9->(MsSeek(cChave ))
	Do While SC9->(!Eof()) .And. SC9->(C9_FILIAL+C9_PEDIDO)==cChave
		SC9->(a460Estorna(.T.))
		SC9->(DbSkip())
	EndDo

	For nInd:=1 To Len(aItens)
		nRecno:=aItens[nInd]
		SC6->(DbGoTo(nRecno))
		// MaLibDoFat(nRecno,SC6->C6_QTDVEN,.F.,.F.,.F.,.F.,.T.)
		MaLibDoFat( nRecno/*nRegSC6*/, SC6->C6_QTDVEN/*nQtdaLib*/,.T./*lCredito*/,.T./*lEstoque*/,.F./*lAvCred*/,.F./*lAvEst*/,.T./*lLibPar*/,/*lTrfLocal*/,/*aEmpenho*/,/*bBlock*/,/*aEmpPronto*/,/*lTrocaLot*/,/*lGeraDCF*/,99999999999/*nVlrCred*/,/*nQtdalib2*/,/*lLogMsg*/,/*lOrdSepLib*/)
	Next

	

	MaLiberOk({SC5->C5_NUM}, .T.)

	RestArea(aAreaSC6)
	RestArea(aAreaSC9)
	RestArea(aAreaAtu)

Return 
