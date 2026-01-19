#Include 'Protheus.ch'

//Ponto de entrada MVC para tratamento de cotações de moeda;
//Maurício Cemin Dani - TOTVS RS - 20/07/2017

User Function EXPP013()

Local aParam := PARAMIXB
Local xRet   := .T.
Local aArea  := GetArea()
Local cMoeda := ""

	
	If aParam[2] == "MODELCOMMITNTTS"
		If Inclui .OR. Altera
			CTO->(dbSetOrder(1))
			CTO->(dbGoTop())
			While !CTO->(EoF())
				If AllTrim(CTO->CTO_SIMB) == 'U$' .AND. AllTrim(SYE->YE_MOEDA) == "US$"        
					cMoeda := CTO->CTO_MOEDA
					Exit
				EndIf
				If AllTrim(CTO->CTO_SIMB) == 'EUR' .AND. AllTrim(SYE->YE_MOEDA) == "EUR"        
					cMoeda := CTO->CTO_MOEDA
					Exit
				EndIf
				CTO->(dbSkip())
			End		
			
			CTP->(dbSetOrder(1))
			If CTP->(MsSeek(xFilial("CTP")+DtoS(SYE->YE_DATA)+cMoeda))
				Reclock("CTP",.F.)
					CTP->CTP_TAXA := SYE->YE_TX_COMP
				MsUnlock()	
			EndIf
		Else
			//Não faz nada na exclusão - segundo informações do analista
		EndIf
		
	EndIf

	RestArea(aArea)
	
Return xRet

