#Include 'Protheus.ch'


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FB502FAT()  º Autor ³ Diego Peruzzo      Data ³ 03/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consultas Padrões                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FB502FAT                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/



User Function FB502FAT()
	Local lRet := .T.
	Local nTipo := ParamIXB
	
	Public __cRetVal := ""

	do Case
		case nTipo == 1
			lRet := _fSegmentos()
	end case

Return lRet


Static Function _fSegmentos()

	Local aArea		:= GetArea()
	Local cTitulo	:= "Seleção de Segmentos"
	Local lRet		:= .T.
	Local aBox		:= {}
	Local MvParDef	:= ""
	Local nTam     	:= 6
	Local nElem		:= 180
	Local cQuery    := ""
	//Local cReadOld	:= &(Alltrim(ReadVar())) 
	Local cReadOld	:= Alltrim(M->ZC_SEG1) + Alltrim(M->ZC_SEG2) + Alltrim(M->ZC_SEG3) + Alltrim(M->ZC_SEG4) + Alltrim(M->ZC_SEG5) 
	
	MvParDef := ""

	SX5->(DbSetOrder(1))
	SX5->(MsSeek(xFilial("SX5") + "T3"))

	While SX5->(!EoF()) .and. SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5") + "T3"
	
		aADD(aBox, Alltrim(SX5->X5_CHAVE) + " - " + SX5->X5_DESCRI )
		MvParDef += Alltrim(SX5->X5_CHAVE)

		SX5->(DbSkip())
	Enddo

	MvPar := cReadOld		// Carrega Nome da Variavel do Get em Questao
	//mvRet := Alltrim(ReadVar())			// Iguala Nome da Variavel ao Nome variavel de Retorno

	Do While .T.
	
		lRet := f_Opcoes(	@MvPar,;		// uVarRet
							cTitulo,;		// cTitulo
							@aBox,;			// aOpcoes
							MvParDef,;		// cOpcoes
							,;				// nLin1
							,;				// nCol1
							.F.,;			// l1Elem
							nTam,; 			// nTam
							nElem,;			// nElemRet
							,;				// lMultSelect
							,;				// lComboBox
							,;				// cCampo
							,;				// lNotOrdena
							,;				// NotPesq
							.T.,;			// ForceRetArr
							)				// F3
	
		If lRet .AND. !Empty(MvPar)
			__cRetVal := ""
			For nFor := 1 To Len( MvPar )
				__cRetVal += MvPar[nFor]+";"
			Next
			//cRetVal += Space(Len(MvParDef)-Len(&MvRet))
			Exit
		Else
			__cRetVal := cReadOld
			Exit
		Endif
	
	EndDo

	RestArea(aArea)
Return lRet

