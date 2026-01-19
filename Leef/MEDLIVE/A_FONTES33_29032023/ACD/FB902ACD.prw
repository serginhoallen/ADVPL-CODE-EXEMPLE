#Include 'Protheus.ch'

User Function FB902ACD()
	Local aArea	:= GetArea()
	Local lConf	:= .T.

	IF !CB7->CB7_STATUS $ "012349"
		MsgStop("Pedido nao esta liberado para a Separação")
		lConf := .F.
	Endif

	IF lConf .and. MsgNoYes("Deseja efetuar a Liberação para Faturamento do Pedido "+CB7->CB7_PEDIDO+" ?")

		RecLock("CB7",.F.)
		CB7->CB7_STATUS := "9"
		MsUnLock()
		
		SC9->(DbSetOrder(1))
		
		CB8->(DbSetOrder(1))
		CB8->(MsSeek(xFilial("CB8") + CB7->CB7_ORDSEP))
		While !CB8->(Eof()) .and. CB8->(CB8_FILIAL + CB8_ORDSEP) == xFilial("CB8") + CB7->CB7_ORDSEP
		
			RecLock("CB8",.F.)
			CB8->CB8_SALDOS := 0
			MsUnLock()
			
			SC9->(MsSeek(xFilial("SC9") + CB7->CB7_PEDIDO + CB8->CB8_ITEM + CB8->CB8_SEQUEN + CB8->CB8_PROD))
			While !SC9->(Eof()) .and. xFilial("SC9") + CB7->CB7_PEDIDO + CB8->CB8_ITEM + CB8->CB8_SEQUEN + CB8->CB8_PROD == SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)
			
				RecLock("SC9",.F.)
				SC9->C9_ORDSEP := CB7->CB7_ORDSEP
				MsUnLock()
			
				SC9->(DbSkip())
			End		
			
		
			CB8->(DbSkip())
		End
		
		MsgInfo("Pedido Liberado para Faturamento ("+CB7->CB7_PEDIDO+").")
		MsgInfo("Lembre de informar os Volumes ao Faturista.")
		
	endif

	RestArea(aArea)
Return