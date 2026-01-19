#Include 'Protheus.ch'

User Function MS520DEL()
	Local aArea 	:= GetArea()
	Local cPedido	:= ""
	Local cOrdSep	:= ""
	
	CB7->(DbSetOrder(4))
	IF CB7->(MsSeek(xFilial("CB7") + SF2->F2_DOC + SF2->F2_SERIE ))
		cPedido := CB7->CB7_PEDIDO
		cOrdSep := CB7->CB7_ORDSEP
	endif

	IF !Empty(cOrdSep) .and. !Empty(cPedido)
		SC9->(DbSetOrder(1))
		SC9->(MsSeek(xFilial("SC9") + cPedido ))
		While !SC9->(Eof()) .and. SC9->(C9_FILIAL + C9_PEDIDO) == xFilial("SC9") + cPedido

			RecLock("SC9",.F.)
			SC9->C9_ORDSEP := cOrdSep
			MsUnLock()

			SC9->(DbSkip())
		End
		
		MsgInfo("Lembre de informar os Volumes e o Peso manualmente no próximo Faturamento deste pedido.")
		
	Endif
	
	// Adicionado por Nicolas V. Chinellato 05/01/2016		
	dbSelectArea("SC5")
	SC5->(dbSetOrder(1))

	If SC5->(MsSeek(xFilial("SC5") + SD2->D2_PEDIDO))
		If SC5->C5_MFIDELI == "S"
			
			If SC6->(MsSeek(xFilial("SC5") + SD2->D2_PEDIDO))
				
				dbSelectArea("SZH")
				SZH->(dbSetOrder(1))
				
				RecLock("SZH", .T.)
				
				SZH->ZH_FILIAL 	:= xFilial("SZH")
				SZH->ZH_STATUS 	:= "11"
				SZH->ZH_DATA   	:= MsDate()
				SZH->ZH_HORA	:= Time()
				SZH->ZH_CGC		:= fBuscaCli(SF2->F2_CLIENTE + SF2->F2_LOJA)
				SZH->ZH_ATENDIM	:= fBuscaOrc(cPedido)
				SZH->ZH_PROCESS := "N"
				SZH->ZH_PEDFIDL := SC5->C5_MPEDFID
				SZH->ZH_PEDIDO	:= SC5->C5_NUM
				SZH->ZH_NOTA	:= SF2->F2_DOC
				SZH->ZH_SERIE	:= SF2->F2_SERIE
				SZH->(MsUnLock())

			EndIf
		EndIf
	EndIf
	
	
	RestArea(aArea)
Return

Static Function fBuscaCli(cIndice)
	Local cRet := ""
	
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	
	If SA1->(MsSeek(xFilial("SA1") + cIndice))
		cRet := SA1->A1_CGC
	EndIf
	
Return cRet

Static Function fBuscaOrc(cIndice)
	Local cRet := ""
	
	dbSelectArea("SUA")
	SUA->(dbSetOrder(8))
	
	If SUA->(MsSeek(xFilial("SUA") + cIndice))
		cRet := SUA->UA_NUM
	EndIf
	
Return