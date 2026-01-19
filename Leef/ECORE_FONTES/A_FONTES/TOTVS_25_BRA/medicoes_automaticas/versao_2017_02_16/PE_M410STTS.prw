#Include 'Totvs.ch'

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³PE_M410STTS³ Autor ³ Joao Mattos          ³ Data ³14/10/2016³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Ponto de Entrada no momento da gravacao do pedido venda.   ³±±
// ±±³          ³ Na Inclusao, alteracao ou exclusao.                        ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ U_M410STTS()                                               ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Cliente   ³ ECore                                                      ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³                                                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function M410STTS()

	Local aArea     := GetArea()
	Local aAreaSC6  := SC6->( GetArea() )
	Local cAliasTMP := GetNextAlias()
	Local cQuery    := ""

	If !INCLUI .AND. !ALTERA // EXCLUSAO DO PEDIDO DE VENDA
		// Limpa o numero do pedido de venda no worklog
		cQuery := " SELECT R_E_C_N_O_ "
		cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 "
		cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "'
		cQuery += "   AND SZ2.Z2_PEDIDO = '" + SC5->C5_NUM + "' "
		cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' "
		dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
		dbGoTop()
		While !Eof()

			dbSelectArea("SZ2")
			dbGoTo((cAliasTMP)->R_E_C_N_O_)

			RecLock("SZ2",.f.)
			SZ2->Z2_PEDIDO  := Space(1)
			SZ2->Z2_HRSOVER := 0
			MsUnLock()
			//  Assis em 04/12/24
			//  Atualiza o Comparador com o Numero da Medição
			M2Z->(dbSetOrder(1))
			if M2Z->(DbSeek(SZ2->Z2_WORKLOG))
				if Reclock("M2Z",.F.)
					M2Z->M2Z_PEDIDO := ''
					M2Z->M2Z_MEDICA:= ''
					M2Z->(MSUNLOCK())
				endif
			endif
			dbSelectArea(cAliasTMP)
			dbSkip()
		EndDo
		dbSelectArea(cAliasTMP)
		dbCloseArea()
	ElseIf INCLUI // inclusao do pedido de venda

		If AllTrim(FunName()) == "ECOA020"

			// GRAVACAO DAS ENTIDADES
			dbSelectArea("SC6")
			dbSetOrder(1) // C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
			MsSeek( xFilial("SC6") + SC5->C5_NUM, .t. )
			While !Eof() .and. C6_FILIAL == xFilial("SC6") .and. C6_NUM == SC5->C5_NUM

				RecLock("SC6", .f. )

				If Empty(SC6->C6_CCUSTO)

					SC6->C6_CCUSTO := CNE->CNE_CC
				EndIf

				If Empty(SC6->C6_ITEMCC)

					SC6->C6_ITEMCC := CNE->CNE_ITEMCT
				EndIf

				If Empty(SC6->C6_EC05CR)

					SC6->C6_EC05CR := CNE->CNE_EC05CR
				EndIf

				If Empty(SC6->C6_EC06CR)

					SC6->C6_EC06CR := CNE->CNE_EC06CR
				EndIf

				If Empty(SC6->C6_EC08CR)

					SC6->C6_EC08CR := CNE->CNE_EC08CR
				EndIf

				If Empty(SC6->C6_EC09CR)

					SC6->C6_EC09CR := CNE->CNE_EC09CR
				EndIf

				If Empty(SC6->C6_EC10C)

					SC6->C6_EC10C  := CNE->CNE_EC10C
				EndIf

				If Empty(SC6->C6_EC07CR)

					SC6->C6_EC07CR := CNE->CNE_EC07CR
				EndIf

				If Empty(SC6->C6_CLVL)

					SC6->C6_CLVL   := CNE->CNE_CLVL
				EndIf

				If Empty(SC6->C6_CLORCD)

					SC6->C6_CLORCD := CNE->CNE_CLORCD
				EndIf

				If Empty(SC6->C6_CLORCC)

					SC6->C6_CLORCC := CNE->CNE_CLORCC
				EndIf

				If Empty(SC6->C6_OPERD)

					SC6->C6_OPERD  := CNE->CNE_OPERD
				EndIf

				If Empty(SC6->C6_OPERC)

					SC6->C6_OPERC  := CNE->CNE_OPERC
				EndIf

				If Empty(SC6->C6_UNIORC)

					SC6->C6_UNIORC := CNE->CNE_UNIORC
				EndIf

				MsUnLock()

				dbSelectArea("SC6")
				dbSkip()
			EndDo
		EndIf
	EndIf

	RestArea( aAreaSC6 )
	RestArea( aArea )

Return Nil
