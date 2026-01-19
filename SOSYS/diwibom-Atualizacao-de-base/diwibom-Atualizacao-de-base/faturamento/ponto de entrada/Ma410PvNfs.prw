#include 'protheus.ch'
#include 'parmtype.ch'

User Function M410PVNF()
	Local lRet := .T.
	
	If !Empty(SC5->C5_BLOQFIN)
		lRet := .F.
	EndIf
	
	//2201002 - Marchi - Integração B2B
	If Alltrim(SC5->C5_TPINTEG) == "B2BUNI" .And.(SC5->C5_B2BPAY <> 'AP' .And. SC5->C5_B2BLCOK <> 'S')
		If UPPER(UsrRetName(__CUSERID)) $ "DIOGO|ADMINISTRADOR|FATURAMENTO|JANETE" 
			If MsgYesNo("Pedido com pagamento não confirmado. Deseja liberar mesmo assim?", "Pedido B2B Sem Pagamento")
				lRet := .T.

				Reclock("SC5",.F.)
					SC5->C5_B2BPAY := "AP"
					SC5->C5_DTSTATS := DTOS(Date())	
					SC5->C5_MENNOTA := "COMPRA B2B PAGAMENTO JA REALIZADO (LM)"
				MsUnlock("SC5")
				
			Else
				lRet := .F.
			EndIf
		Else
			MSGSTOP("Pedido com pagamento não confirmado. Não é possível preparar o Documento de Saída.","Pedido B2B Sem Pagamento")
			lRet := .F.
		EndIf
	EndIf
	
	
Return lRet
