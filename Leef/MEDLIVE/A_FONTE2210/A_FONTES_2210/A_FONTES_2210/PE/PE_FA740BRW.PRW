#INCLUDE "PROTHEUS.CH"
#Include "TopConn.ch"
User Function FA740BRW()
	Local aBotao := {}
	aAdd(aBotao, {'CNAB - Gera arq envio MedLive',"U__MedFina150",   0 , 3    })
Return(aBotao)
User Function _MedFina150()
	Local cQry:=" "
	If SELECT("QRYPRO")>0
		dbselectarea("QRYPRO")
		QRYPRO->(DbCloseArea())
	Endif
	cQry:= "SELECT MAX(EE_ULTDSK) AS EE_ULTDSK  ,EE_CODIGO ,EE_AGENCIA ,EE_CONTA,EE_SUBCTA FROM SEE010 AS SEE WHERE"
	cQry+=" EE_CODIGO IN('422','237','104','748')"
	cQry+=" AND  SEE.D_E_L_E_T_ ='' GROUP BY EE_CODIGO,EE_AGENCIA,EE_CONTA,EE_SUBCTA"
	TCQuery cQry New Alias "QRYPRO"
	While !(QRYPRO->(EoF()))
		DbSelectArea("SEE") //Abro a tabela SC5
		SEE->(dbSetOrder(1)) //Ordeno no índice 1 EE_FILIAL + EE_CODIGO + EE_AGENCIA + EE_CONTA + EE_SUBCTA
		SEE->(dbSeek(xFilial("SEE")+QRYPRO-> EE_CODIGO + QRYPRO-> EE_AGENCIA + QRYPRO->EE_CONTA + QRYPRO->EE_SUBCTA)) //Localizo o meu pedido
		If SEE->(!EOF()) //Se o pedido existe irei continuar
			If  SEE->EE_ULTDSK< QRYPRO->EE_ULTDSK
				RecLock("SEE",.F.)
				SEE->EE_ULTDSK := QRYPRO->EE_ULTDSK
				MsUnLock()
			Endif
		Endif
		QRYPRO->(DbSkip())
	EndDo
	Fina150(2)
Return Nil
