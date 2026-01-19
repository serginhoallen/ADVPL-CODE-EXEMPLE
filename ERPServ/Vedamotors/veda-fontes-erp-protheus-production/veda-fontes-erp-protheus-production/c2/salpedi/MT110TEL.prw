#Include "Protheus.ch"

User Function MT110TEL()

	Local aAreaSC1 := SC1->(GetArea())
	Local cNumSC1 := SC1->C1_NUM

	Public _aC2SC1Alt
//msgalert("mt110tel")	
	If altera
	
		_aC2SC1Alt := {}
		
		DbSelectArea("SC1")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("SC1")+cNumSC1)
		
		While SC1->(!EoF()) .And. xFilial("SC1")+cNumSC1 == SC1->(C1_FILIAL + C1_NUM)
		
			AADD(_aC2SC1Alt, {SC1->C1_NUM, SC1->C1_PRODUTO, SC1->C1_QUANT, SC1->(RecNo())})
		
			SC1->(DBSkip())
		
		EndDo
		
	EndIf         
	
	RestArea(aAreaSC1)

Return