#Include 'Protheus.ch'

User Function FB901ACD()
	Local aArea	:= GetArea()

	IF MsgNoYes("Deseja efetuar a Liberação para Separação do Pedido "+CB7->CB7_PEDIDO+" ?")
		RecLock("CB7",.F.)
		CB7->CB7_STATUS := "0"
		MsUnLock()
		
		MsgInfo("Pedido Liberado para Separação ("+CB7->CB7_PEDIDO+").")
		
	endif

	RestArea(aArea)
Return

