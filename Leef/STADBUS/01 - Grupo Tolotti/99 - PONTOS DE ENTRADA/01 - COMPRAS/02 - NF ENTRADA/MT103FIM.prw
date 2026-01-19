#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: MT102FIM 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: PE utilizado após a gravação dos registro do documento de entrada 
// 			( Não posicionado nas tabelas SF1, SD1. Utilizar variáveis e aCols )
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// FUNCIONALIDADE: Utilizado para pegar os dados de impressão das etiquetas customizadas.
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  17/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

User Function MT103FIM()
	Local cQuery := ""
	Local nOpc := Paramixb[2] // 1=Confirmar  0=Fechar
	Local aDados := {}
	Local cEnter := CHR(13) + CHR(10)
	
	Local lRet := .T.

	Local aArea:= GetArea()

	//Importador XML - Baixa automática.
	Private nOpcao 		:= ParamIxb[1]
	Private nConfirma	:= ParamIxb[2]
	Private _lAuto		:= .F.
	Private _CCGCSM0 	:= Nil	 

	
	If Inclui .Or. (l103Class .and. nOpc == 1) .Or. IsInCallStack("U_FB104COM")

		cQuery := " SELECT SD1.D1_COD, SB1.B1_DESC, SF1.F1_EMISSAO, SD1.D1_QUANT " + cEnter
		cQuery += "   FROM " + RetSqlName("SF1") + " SF1 " + cEnter
		
		cQuery += " INNER JOIN " + RetSqlName("SD1") + " SD1 " + cEnter
		cQuery += "     ON SD1.D1_FILIAL + SD1.D1_DOC + SD1.D1_SERIE = SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE " + cEnter
		cQuery += "    AND SD1.D1_FILIAL = '" + xFilial("SD1") + "' " + cEnter
		
		cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 " + cEnter
		cQuery += "     ON SB1.B1_COD    = SD1.D1_COD " + cEnter
		cQuery += "    AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' " + cEnter
		
		cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 " 
		cQuery += "    ON SF4.F4_CODIGO = SD1.D1_TES " + cEnter
		cQuery += "   AND SF4.F4_FILIAL = '" + xFilial("SF4") + "' " + cEnter
		
		cQuery += " WHERE SF1.D_E_L_E_T_ <> '*' " + cEnter
		cQuery += "   AND SD1.D_E_L_E_T_ <> '*' " + cEnter
		cQuery += "   AND SB1.D_E_L_E_T_ <> '*' " + cEnter
		cQuery += "   AND SF4.D_E_L_E_T_ <> '*' " + cEnter
		cQuery += "   AND SF1.F1_FILIAL = '" + xFilial("SF1") + "' " + cEnter 
		//cQuery += "   AND SF1.F1_DOC    = '" + cnFiscal + "' " + cEnter
		cQuery += "   AND SF1.F1_DOC    = '" + SF1->F1_DOC + "' " + cEnter		
		//cQuery += "   AND SF1.F1_SERIE  = '" +  cSerie  + "' " + cEnter
		cQuery += "   AND SF1.F1_SERIE  = '" +  SF1->F1_SERIE  + "' " + cEnter    
		cQuery += "   AND SF4.F4_ESTOQUE = 'S' " + cEnter
		
		MemoWrite("C:\Temp\MT103FIM-etiquetas.txt", cQuery)
		
		aDados := U_Qry2Array(cQuery)
		
			
		If !Empty(aDados)
			
			If MsgYesNo("Deseja imprimir etiquetas customizadas?")
				
				For i := 1 to Len(aDados)
					aDados[i][3] := DToC(aDados[i][3])
				Next i
				//U_ShowArray(aDados)
				
				U_FB601COM(aDados)
			EndIf
			
		Else
			MemoWrite("C:\Temp\ERROETIQUETAS.log", cQuery)
		EndIf
	EndIf
	
	If l103Class .and. nOpc != 0
		RecLock("SF1", .F.)
		SF1->F1_SAGUARD := "2"
		SF1->F1_SUSUREC := Alltrim(UsrRetName(__CUSERID))
		MsUnlock()
	EndIf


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

// Monta a tela de manifestação manual
// Rhyan Macedo | rhyan.silva@totvs.com.br
// 09/03/2017
User Function naousada  //fTelaManif(lCompleta)  tem funcao homonima no FBTRS009, esta foi desativada cfe combinado cm sr dario em 31/01/20
	Local aStatus 	:= {}
	Local aPerg  	:= {}
	Local _aRet 	:= {}
	Local lRet 		:= .F.

	Private _lAuto		:= .F.
	Private _CCGCSM0 	:= Nil

	Default lCompleta := .F.

	If lCompleta
		AADD(aStatus, 'Confirmação da operação')
	EndIf

	AADD(aStatus, 'Desconhecimento da operação')
	AADD(aStatus, 'Operação não realizada')
	AADD(aStatus, 'Não informar status definitivo para este documento')

	// U_ShowArray(aStatus)

	//--
	AADD(aPerg, {03, 'Informe Status'	, 1  	, aStatus	, 150	, '.T.', .T., '.T.' } )
	AADD(aPerg, {09, ''					, 50  	, 20		, .F.						} )
	AADD(aPerg, {11, 'Justificativa' 	, ''	, '.T.' 	, '.T.'	, .F.				} )

	If Parambox(aPerg, "Manifesto do Destinatário", @_aRet, , , , , , , , .T.)
		If (_aRet[1] == 3 .And. !lCompleta) .Or. (_aRet[1] == 4 .And. lCompleta)
			lRet := .T.
			MsgInfo("O status continuará inalterado para este documento!!")			
		Else
			If ((_aRet[1] == 2 .And. !lCompleta) .Or. (_aRet[1] == 3 .And. lCompleta)) .And. (Empty(AllTrim(_aRet[3])))
				MsgInfo('Como se trata de uma rejeição, o preenchimento do campo Justificativa é obrigatório!')
				Return .F.
			EndIf
			lRet := U_FBMAN006({_aRet[1], _aRet[3]}, .T., lCompleta)
		EndIf
	Else
		MsgInfo("O status continuará inalterado para este documento!")
	EndIf
Return lRet