#Include 'Totvs.ch'

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Programa  ³ECOA025    ³ Autor ³ Joao Mattos          ³ Data ³18/07/2016³±± 
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Ponto de Entrada no estorno da medicao                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ U_ECOA025()                                                ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Uso       ³ CNTA120                                                    ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³                                                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function ECOA025( _cMedicao )

	Local aArea     := GetArea()
	Local aAreaSC9  := SC9->( GetArea() )
	Local aAreaSC5  := SC5->( GetArea() )
	Local aAreaSC6  := SC6->( GetArea() )
	Local cAliasTMP := GetNextAlias()
	Local cAliasTM2 := GetNextAlias()
	Local cQuery    := ""
	Local aPedidos  := {}
	Local nScan     := 0
	Local nJ        := 0
	// Local aCabPed   := {}
	// Local aLinhaPed := {}
	// Local aItensPed := {}
	// Local aReturn   := {}
	Local cLog      := ""
	//Local aLog      := {}

	cQuery := " SELECT R_E_C_N_O_ "
	cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 "
	cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "'
	cQuery += "   AND SZ2.Z2_MEDICAO = '" + _cMedicao + "' "
	cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' "
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	dbGoTop()
	While !Eof()

		dbSelectArea("SZ2")
		dbGoTo((cAliasTMP)->R_E_C_N_O_)

		// Guardar os pedidos para estornar liberacoes e exclui-los
		If !Empty( SZ2->Z2_PEDIDO )

			If (nScan := AsCan( aPedidos, SZ2->Z2_PEDIDO )) == 0

				aAdd ( aPedidos, SZ2->Z2_PEDIDO )
			EndIf
		EndIf

		RecLock("SZ2",.f.)
		SZ2->Z2_MEDICAO := Space(1)
		SZ2->Z2_PEDIDO  := Space(1)
		SZ2->Z2_HRSOVER := 0
		MsUnLock()
		//  Assis em 23/05/2024
		//  Atualiza o Comparador com o Numero da Medição/pv
			M2Z->(dbSetOrder(1))
			if M2Z->(DbSeek(SZ2->Z2_WORKLOG))
				if Reclock("M2Z",.F.)
					M2Z->M2Z_PEDIDO := ''
					M2Z->M2Z_MEDICA:= ''
					M2Z->(MSUNLOCK())
				endif
			endif
		//
		dbSelectArea(cAliasTMP)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	cQuery := " SELECT C5_NUM "
	cQuery += " FROM " + RetSqlName("SC5") + " SC5 "
	cQuery += " WHERE C5_FILIAL = '" + xFilial("SC5") + "' "
	cQuery += " AND C5_MDNUMED = '" + _cMedicao + "' "
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTM2,.F.,.T. )
	dbGoTop()
	While !Eof()

		// Guardar os pedidos para estornar liberacoes e exclui-los
		If !Empty( (cAliasTM2)->C5_NUM )

			If (nScan := AsCan( aPedidos, (cAliasTM2)->C5_NUM )) == 0

				aAdd ( aPedidos, (cAliasTM2)->C5_NUM )
			EndIf
		EndIf

		dbSelectArea(cAliasTM2)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTM2)
	dbCloseArea()

	aPedidos := aSort(aPedidos)

	//Estornar as Liberacoes dos Pedidos de Venda e Exclui-los
	dbSelectArea("SC9")
	dbSetOrder(1) // C9_FILIAL + C9_PEDIDO + C9_ITEM + C9_SEQUEN + C9_PRODUTO
	dbSelectArea("SC5")
	dbSetOrder(1) // C5_FILIAL + C5_NUM
	dbSelectArea("SC6")
	dbSetOrder(1) // C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
	For nJ := 1 to Len(aPedidos)
		DbSelectArea("SC9")
		MsSeek( xFilial("SC9") + aPedidos[nJ], .t. )
		While !Eof() .and. C9_FILIAL == xFilial("SC9") .and. C9_PEDIDO == aPedidos[nJ]
			//--< Estornar Liberacao do Item do Pedido de Venda >--\\
			A460Estorna()
			dbSelectArea("SC9")
			dbSkip()
		EndDo

		DbSelectArea("SC5")
		If MsSeek(xFilial("SC5")+aPedidos[nJ])

			DbSelectArea("SC6")
			MsSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
			While !Eof() .and. C6_FILIAL == xFilial("SC6") .and. C6_NUM == SC5->C5_NUM

				RecLock("SC6",.f.)
				DbDelete()
				MsUnLock()

				DbSelectArea("SC6")
				DbSkip()
			EndDo

			DbSelectArea("SC5")
			RecLock("SC5",.f.)
			DbDelete()
			MsUnLock()

			If nJ == 1
				cLog := "Exclusao do(s) pedidos de vendas da Medição:  " +_cMedicao  + CRLF
			EndIf
			cLog += "Pedido de Venda " + SC5->C5_NUM + "." + CRLF
		EndIf
	Next nJ
// 	If Len( aLog ) > 0
// 		aEval( aLog, {|x| AutoGrLog( x ) } )
// 		MostraErro()
// 	endIf

	RestArea( aAreaSC6 )
	RestArea( aAreaSC5 )
	RestArea( aAreaSC9 )
	RestArea( aArea )

Return ( cLog )

