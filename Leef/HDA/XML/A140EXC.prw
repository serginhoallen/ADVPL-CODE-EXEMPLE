#Include 'protheus.ch'

User Function A140EXC()

	Local 	aZone	:= GetArea()
	Local 	lRet 	:= .F.
	Private _aRet 	:= {}

	If !SuperGetMV('009_USAMAN', .F., .F.)
		Return .T.
	EndIf


	ZA1->(dbSetOrder(5))
	ZTB->(dbSetOrder(1))

	// Posiciona na ZTB(Manifesto) para verificar se a nota foi baixada via manifesto eletrônico
	If !ZTB->(MsSeek(xFilial('ZTB') + SF1->F1_CHVNFE))
		// MsgInfo("Não foi possível localizar essa nota ou ela não teve download realizado via manifesto eletrônico!")
		Return .T.
	EndIf

	// Alert('Encontrou a nota no painel XML')
	// Alert("Manifestação manual")
	lRet := U_fTelaManif()
	RestArea(aZone)
	// Alert("lRet " + cValToChar(lRet))
Return lRet
