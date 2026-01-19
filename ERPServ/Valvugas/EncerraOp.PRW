#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include 'TbiConn.ch'


User Function EncerraOp()

	FWMsgRun(, {|oSay| recencop()}, "Processando", "Realizando o encerramento das OPs")

Return



static function recencop()

	Local cQuery    := ""
	Local cC2NUM    := ""
	Local cC2ITEM   := ""
	Local cC2SEQ    := ""
	Local cC2ITGRD  := ""
	Local cC2PROD   := ""
	Local dC2DATRF   := ""
	Local cAliasnew := GetNextAlias()
	Local nC2QTD    := 0
	Local nRecno    := 0

	cQuery := " SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, C2_ITEMGRD, C2_TPOP,  C2_QUANT, C2_QUJE, C2_EMISSAO, C2_DATRF  "
	cQuery += " FROM  "+ RetSqlName("SC2") + " C2 "
	cQuery += " WHERE C2_QUANT > C2_QUJE "
	cQuery += " AND C2_EMISSAO >= '20250101' "
	cQuery += " AND C2.D_E_L_E_T_<>'*' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
	Do While (cAliasnew)->(!Eof())

		nRecno := (cAliasnew)->(Recno())

		cC2NUM   := Alltrim((cAliasnew)->C2_NUM)
		cC2ITEM  := Alltrim((cAliasnew)->C2_ITEM)
		cC2SEQ   := Alltrim((cAliasnew)->C2_SEQUEN)
		cC2ITGRD := Alltrim((cAliasnew)->C2_ITEMGRD)
		cC2PROD  := Alltrim((cAliasnew)->C2_PRODUTO)
		nC2QTD   := (cAliasnew)->C2_QUANT
		dC2DATRF := IIF(!EMPTY((cAliasnew)->C2_DATRF), (cAliasnew)->C2_DATRF, Date())

		DBSelectArea("SC2")
		SC2->(dbSetOrder(1))
		If SC2->(dbseek(xFilial("SC2")+cC2NUM+cC2ITEM+cC2SEQ+cC2ITGRD))
			SC2->(Reclock("SC2",.F.))
			SC2->C2_TPOP  := "F"
			SC2->C2_QUJE  := nC2QTD
			SC2->C2_DATRF := dC2DATRF
			SC2->(MsUnlock())
		EndIf

		(cAliasnew)->(DBGOTO(nRecno))
		(cAliasnew)->(dbSkip())

	EndDo

	(cAliasnew)->(DBCloseArea())

	FWAlertSuccess("Todas as OPs foram encerradas", "Fim!")

Return
