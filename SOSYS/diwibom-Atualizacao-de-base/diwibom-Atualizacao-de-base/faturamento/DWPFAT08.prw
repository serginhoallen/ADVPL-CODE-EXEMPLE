#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.ch"

//Função para liberação de crédito, chamada pelo ponto de entrada MA410MNU
User function DWPFAT08()

	Local _cUser	:= UPPER(ALLTRIM(Substr(cUsername,1,15)))
	Private cPedido   := SC5->C5_NUM	
	
	If !_cUser $ Alltrim(GetMV("DW_BLOQFIN")) 
		MsgAlert("Usuário sem permissão para aprovação/bloqueio financeiro","Permissão")
		Return
	Endif	
	
	If SC5->C5_BLOQFIN == "P"
		If MsgYesNo("Deseja liberar o pedido " + cPedido + "?", "Aprovação")
			LiberaPed()
		Else
			If MsgYesNo("Deseja bloquear o pedido " + cPedido + "?", "Bloqueio")
				U_DWEstorna()
				EliminaPed()
			EndIf
		EndIf
	Else
		Do Case
			Case SC5->C5_BLOQFIN == " "
				MsgAlert("Pedido " + cPedido + " não está em Análise Financeira. Operação Inválida", "Aviso")
			Case SC5->C5_BLOQFIN == "B"
				MsgAlert("Pedido " + cPedido + " já sofreu bloqueio financeiro. Operação inválida", "Aviso")
	   	EndCase
	EndIf
Return

Static Function LiberaPed()
    Local aArea     := GetArea()
    Local aAreaC5   := SC5->(GetArea())
    Local aAreaC6   := SC6->(GetArea())
    Local aAreaC9   := SC9->(GetArea())
	//Local cBlqCred  := "  "
	//Local cBlqEst   := "  "
	//Local aLocal    := {}
	Default cPedido := ""

	DbSelectArea('SC5')
	SC5->(DbSetOrder(1)) //C5_FILIAL + C5_NUM
	SC5->(DbGoTop())

	DbSelectArea('SC6')
	SC6->(DbSetOrder(1)) //C6_FILIAL + C6_NUM + C6_ITEM
	SC6->(DbGoTop())

	DbSelectArea('SC9')
	SC9->(DbSetOrder(1)) //C9_FILIAL + C9_PEDIDO + C9_ITEM
	SC9->(DbGoTop())
	//Se conseguir posicionar no pedido
	If SC5->(DbSeek(xFilial('SC5') + cPedido))

		//Se conseguir posicionar nos itens do pedido
		If SC6->(DbSeek(xFilial('SC6') + cPedido))

			//Percorre todos os itens
			While ! SC6->(EoF()) .And. SC6->C6_FILIAL = xFilial('SC6') .And. SC6->C6_NUM == cPedido
				//Posiciona na liberação do item do pedido e estorna a liberação
				SC9->(DbSeek(xFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM))
				While  (!SC9->(Eof())) .AND. SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM) == xFilial('SC9')+SC6->(C6_NUM+C6_ITEM)
					SC9->(a460Estorna(.T.))
					SC9->(DbSkip())
				EndDo

				MaLibDoFat(SC6->(Recno()),SC6->C6_QTDVEN,,,,,,SC6->C6_QTDVEN) 
				Begin Transaction
					SC6->(MaLiberOk({SC6->C6_NUM},.F.))  
				End Transaction 					

				SC6->(DbSkip())
			EndDo

			RecLock("SC5", .F.)
			//SC5->C5_LIBEROK := ""
			SC5->C5_BLOQFIN := ""
			SC5->(MsUnLock())

			//Percorre todos os itens
			While ! SC6->(EoF()) .And. SC6->C6_FILIAL = xFilial('SC6') .And. SC6->C6_NUM == cPedido
				//StaticCall(FATXFUN, MaGravaSC9, SC6->C6_QTDVEN, cBlqCred, /*cBlqEst*/, aLocal)
				MaLibDoFat(SC6->(Recno()),SC6->C6_QTDVEN,,,,,,SC6->C6_QTDVEN) 
				Begin Transaction
					SC6->(MaLiberOk({SC6->C6_NUM},.F.))  
				End Transaction
				SC6->(DbSkip())
			EndDo
		EndIf
	EndIf

	RestArea(aAreaC9)
	RestArea(aAreaC6)
	RestArea(aAreaC5)
	RestArea(aArea)	
Return 
//Declarado como user function para ser chamado também na importação (dv_mpalm)
User Function DWEstorna(cPedido)

	Default cPedido := ""

	DbSelectArea("SC9")
	DbSeek(xFilial('SC9')+cPedido)
	While (!SC9->(EOF()) .AND. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_PEDIDO == cPedido)
		Begin Transaction
			SC9->(A460Estorna())
		End Transaction 
		SC9->(DbSkip())
	EndDo
	
Return

Static Function EliminaPed()

	Default cPedido := ""

	Begin Transaction
		DbSelectArea("SC6")
		DbSeek(xFilial("SC6")+cPedido)
		While (!SC6->(Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == cPedido)
			lValido  := .T.
			If FindFunction("EECZERASALDO")
				lValido := EECZeraSaldo(,"",,.T.,cPedido)
			Else
				lValido := EECCancelPed(,"",,.T.,cPedido)
			EndIf
			MaResDoFat(,.T.,.F.)
			SC6->(MaLiberOk({cPedido},.T.))
			SC6->(DbSkip())
		EndDo
	End Transaction
	
	DbSelectArea("SC5")
	DbSeek(xFilial("SC5")+cPedido)
	RecLock("SC5", .F.)
	SC5->C5_BLOQFIN := "B"
	SC5->(MsUnLock())
	
Return
