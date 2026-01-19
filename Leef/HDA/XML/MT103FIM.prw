#Include 'Protheus.ch'

// Ponto de Entrada para validação das linhas do grid na rotina de documento de entrada.
//Criado por Maurício C. Dani - TOTVS RS - 15/05/2018


User Function MT103FIM()

	Local lRet:= .T.
	Local aArea:= GetArea()

	//Importador XML - Baixa automática.
	Private nOpcao 		:= ParamIxb[1]
	Private nConfirma	:= ParamIxb[2]
	Private _lAuto		:= .F.
	Private _CCGCSM0 	:= Nil


	If nOpcao != 4
		Return lRet
	EndIf 

	If !SuperGetMV('009_USAMAN', .F., .F.)
		Return .T.
	EndIf	
	
	fConfManif()
	RestArea(aArea)

Return lRet


Static Function fConfManif()
	ZA1->(dbSetOrder(5))
	ZTB->(dbSetOrder(1))

	// Posiciona na ZTB(Manifesto) para verificar se a nota foi baixada via manifesto eletrônico
	If !ZTB->(MsSeek(xFilial('ZTB') + SF1->F1_CHVNFE))
		// MsgInfo("Não foi possível localizar essa nota ou ela não foi teve download realizado via manifesto eletrônico!")
		Return
	ElseIf ZA1->(MsSeek(xFilial('ZA1') + SF1->F1_CHVNFE))
		// Aqui garante que se a nota foi baixada via manifesto a informação permaneça correta na ZA1010
		RecLock('ZA1', .F.)
		ZA1->ZA1_BXAUTO := 'S'
		ZA1->(MsUnlock())
	EndIf

	If ZTB->ZTB_STATUS != '4'
		Return
	EndIf

	If nOpcao == 4 .And. nConfirma == 1 // Se confirmar a classificação, faz a manifestação automática de confirmação da operação
		// MsgInfo('Manifestação automática')
		lRet := U_FBMAN006({1, ''}, .F., .T.)
		// U_fManifest({ZA1->ZA1_CHVNFE}, 1) // Confirmação da Operação
	EndIf

Return