#Include 'Protheus.ch'

User Function FB101GEN()

	Local aRefSF1 := {}
	Local cLogVinc := ""
	Local cVincCCE1 := ""
	Local cVincCCE2 := ""
	Local _aMenVinc := {}

	Private _cPerg := PADR("FB101GEN", Len(SX1->X1_GRUPO), " ")

	ValidPerg()
	If !Pergunte(_cPerg, .T.)
	Return
	Endif

	if MV_PAR01 == 1

		MsgRun("Processando Notas de Entrada, aguarde...","",{|| CursorWait(), _RodSF1() ,CursorArrow()})

	else
		MsgRun("Processando Notas de Saida, aguarde...","",{|| CursorWait(), _RodSF2() ,CursorArrow()})

	endif


return


Static function _RodSF2()
	local cLogVinc := ""
	Local ACONSC5  := {}
	Local _aMenVinc := {}
	Local cVincCCE1 := ""
	Local cVincCCE2 := ""
	Local aRefSF1 := {}
	Local AREFSC5 := {}
	dbSelectArea("SF2")
	SF2->(dbSetOrder(1))
	SF2->(MsSeek(mv_par04,.T.))


	While !SF2->(EoF()) .AND. SF2->F2_FILIAL <= mv_par05
		
		//***********************************************************
		// Efetua geração de dados nas tabelas CDT - Bloco 0450 SPED
		//***********************************************************
		
		if (SF2->F2_EMISSAO >= mv_par02 .and. SF2->F2_EMISSAO <= mv_par03)// .and. ( SF2->F2_FILIAL >= mv_par04 .and. SF2->F2_FILIAL <= mv_par05)

			dbSelectArea("SF4")
			SF4->(dbSetOrder(1))

			dbSelectArea("SC6")
			SC6->(dbSetOrder(1))
	
			dbSelectArea("SM4")
			SM4->(dbSetOrder(1))
	
			dbSelectArea("CCE")
			CCE->(dbSetOrder(1))
	
			dbSelectArea("SF1")
			SF1->(dbSetOrder(1))
	
	
			SD2->(dbSetOrder(3))
			SD2->(SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE)
	
			cVincCCE1 := ""
	/*	
	SC6 -> C6_TES -> Fórmula -> SM4
	SC5 -> C5_MENPAD -> SM4
	
	SC5 -> C5_MENNOTA -> Texto variável.
	SC5 -> C5_FMSG -> Texto variável.
	SF3 -> F3_OBSERV -> Texto variável.
	*/
	
			Do While !SD2->(EoF()) .AND. SF2->(F2_FILIAL+F2_DOC+F2_SERIE) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
		
				If SF4->(MsSeek( SD2->(D2_FILIAL+D2_TES) ))
			
					If !Empty(SF4->F4_FORMULA)
				
						If SM4->(MsSeek( xFilial("SM4") + SF4->F4_FORMULA )) // SM4 eh compartilhada
							cVincCCE1 := SM4->M4_FREFCCE
							If !Empty(cVincCCE1)
								If CCE->(MsSeek( SD2->D2_FILIAL + cVincCCE1 ))
									U__GeraCDT(CCE->CCE_COD, CCE->CCE_DESCR, "S")
								Else
									cLogVinc += "Registro não encontrado na tabela CCE: " + cVincCCE1 + CHR(13) + CHR(10)
								Endif
							Endif
						Endif
				
					Endif
			
				Endif
		
				SC5->(MsSeek(SD2->(D2_FILIAL+D2_PEDIDO)  ))
		
				If aScan(aConSC5,{|x| Alltrim(x) == Alltrim(SC5->C5_NUM)}) == 0
		
			// Verifica se existe mensagem padrão vinculada
					If SM4->(MsSeek( xFilial("SM4") + SC5->C5_MENPAD ))// SM4 eh compartilhada
						cVincCCE2 := SM4->M4_FREFCCE
					Endif
			
			// Verifico existência dos vinculos na Tabela CCE e efetuo gravação
					If !Empty(cVincCCE2)
						If CCE->(MsSeek( SD2->D2_FILIAL + cVincCCE2 ))
							U__GeraCDT(CCE->CCE_COD, CCE->CCE_DESCR, "S")
						Else
							cLogVinc += "Registro não encontrado na tabela CCE: " + cVincCCE2 + CHR(13) + CHR(10)
						Endif
					Endif
			
			//***********************************************
			// Tratamento para Mensagens Fixas do Doc. Saída
			//***********************************************
			
					aADD(_aMenVinc, { "SC5->C5_MENNOTA", "MPAD01" })
					
					//adicionado por Maurício C.Dani - 29/06/2015
					aADD(_aMenVinc, { "SC5->C5_MENNOTA", "MPAD02" })
					
					
					aADD(_aMenVinc, { "SC5->C5_FMSG",    "MPAD03" })
			
					For _x:=1 to len(_aMenVinc)
			
						If !Empty(&(_aMenVinc[_x,1]))
							If CCE->(MsSeek( SD2->D2_FILIAL + _aMenVinc[_x,2] ))
								U__GeraCDT(_aMenVinc[_x,2], &(_aMenVinc[_x,1]), "S")
							Else
								cLogVinc += "Registro não encontrado na tabela CCE: " + _aMenVinc[_x,2] + CHR(13) + CHR(10)
							Endif
						Endif
			
					Next
			
					aADD(aConSC5, SC5->C5_NUM)
			
				Endif
		
				SC6->(MsSeek( SD2->D2_FILIAL + SD2->D2_PEDIDO +SD2->D2_ITEM ))
		
				If aScan(aRefSC5,{|x| Alltrim(x[1]) == Alltrim(SC6->C6_NFORI) .AND. Alltrim(x[2]) == Alltrim(SC6->C6_SERIORI) }) == 0
			
					If CCE->(MsSeek( SD2->D2_FILIAL + "DREF01" ))
				// Busca NF Referenciada
						IF !Empty(SC6->C6_NFORI + SC6->C6_SERIORI)
							_aAreaF1 := SF1->(GetArea())
							If SF1->(MsSeek( SD2->D2_FILIAL + SC6->C6_NFORI + SC6->C6_SERIORI  ))
								U__GeraCDD(CCE->CCE_COD, CCE->CCE_DESCR, "S", SC6->C6_NFORI, SC6->C6_SERIORI, SF1->F1_FORNECE, SF1->F1_LOJA)
							Else
							//cLogVinc += "Documento referenciado não encontrado: Filial:" + SD2->D2_FILIAL + " NF: " + SC6->C6_NFORI + " Serie: " + SC6->C6_SERIORI + CHR(13) + CHR(10)
							Endif
							restArea(_aAreaF1)
						endif
					Else
						cLogVinc += "Registro não encontrado na tabela CCE: " + "DREF01" + CHR(13) + CHR(10)
					Endif
			
					aADD(aRefSC5, {SC6->C6_NFORI, SC6->C6_SERIORI})
			
				Endif
		
				SD2->(dbSkip())
			EndDo
	
			// Busco observação dos Livros Fiscais gerados
			dbSelectArea("SF3")
			SF3->(dbSetOrder(5)) // F3_FILIAL+F3_SERIE+F3_NFISCAL+F3_CLIEFOR+F3_LOJA
	
			If SF3->(MsSeek( SF2->F2_FILIAL + SF2->F2_SERIE + SF2->F2_DOC + SF2->F2_CLIENTE + SF2->F2_LOJA ))
				If !Empty(SF3->F3_OBSERV)
					U__GeraCDT("MPAD03", SF3->F3_OBSERV, "S")
				Endif
			Endif
	
			
		Endif
	
		SF2->(dbSkip())
	Enddo
	If !Empty(cLogVinc)
		MsgAlert(cLogVinc)
	Endif
	
//RestArea(aArea)
Return


Static function _RodSF1()
	Local aRefSF1 := {}
	Local cLogVinc := ""
	Local CVINCCCE2 := ""
	Local _AMENVINC  := {}

	dbSelectArea("SF1")
	SF1->(dbSetOrder(1))
	SF1->(MsSeek(mv_par04,.T.))


	While !SF1->(EoF()) .and. SF1->F1_FILIAL <= mv_par05
		
		//***********************************************************
		// Efetua geração de dados nas tabelas CDT - Bloco 0450 SPED
		//***********************************************************
		
		if (SF1->F1_DTDIGIT >= mv_par02 .and. SF1->F1_DTDIGIT <= mv_par03)// .and. ( SF1->F1_FILIAL >= mv_par04 .and. SF1->F1_FILIAL <= mv_par05)

			dbSelectArea("SF4")
			SF4->(dbSetOrder(1))
		
			dbSelectArea("SF2")
			SF2->(dbSetOrder(1))
		
			dbSelectArea("SM4")
			SM4->(dbSetOrder(1))
		
		// Busco se existe mensagem vinculada na TES
			SD1->(dbSetOrder(1))
			SD1->(MsSeek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		
			cVincCCE1 := ""
		
			Do While !SD1->(Eof()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	
				If SF4->(MsSeek( SD1->D1_FILIAL + SD1->D1_TES ))
			
					If !Empty(SF4->F4_FORMULA)
				
						If SM4->(MsSeek( xFilial("SM4") + SF4->F4_FORMULA ))
							cVincCCE1 := SM4->M4_FREFCCE
							If !Empty(cVincCCE1)
								If CCE->(MsSeek( SD1->D1_FILIAL + cVincCCE1 ))
									U__GeraCDT(CCE->CCE_COD, CCE->CCE_DESCR, "E")
								Else
									cLogVinc += "Registro não encontrado na tabela CCE: " + cVincCCE1 + CHR(13) + CHR(10)
								Endif
							Endif
						Endif
				
					Endif
			
				Endif
			
				If aScan(aRefSF1,{|x| Alltrim(x[1]) == Alltrim(SD1->D1_NFORI) .AND. Alltrim(x[2]) == Alltrim(SD1->D1_SERIORI) }) == 0
				
					If CCE->(MsSeek( SD1->D1_FILIAL + "DREF01" ))
					// Busca NF Referenciada
						IF !Empty(SD1->D1_NFORI + SD1->D1_SERIORI)
							_aAreaF2 := SF2->(GetArea())
							If SF2->(MsSeek( SD1->D1_FILIAL + SD1->D1_NFORI + SD1->D1_SERIORI ))
								U__GeraCDD(CCE->CCE_COD, CCE->CCE_DESCR, "E", SD1->D1_NFORI, SD1->D1_SERIORI, SF2->F2_CLIENTE, SF2->F2_LOJA)
							Else
								//cLogVinc += "Documento referenciado não encontrado: Filial:" + SD1->D1_FILIAL + " NF: " + SD1->D1_NFORI + " Serie: " + SD1->D1_SERIORI + CHR(13) + CHR(10)
							Endif
							restArea(_aAreaF2)
						endif
					Else
						cLogVinc += "Registro não encontrado na tabela CCE: " + "DREF01" + CHR(13) + CHR(10)
					Endif
				
					aADD(aRefSF1, {SD1->D1_NFORI, SD1->D1_SERIORI})
				
				Endif
			
				SD1->(dbSkip())
			EndDo
		
		// Verifica se existe mensagem padrão vinculada
			If SM4->(MsSeek( xFilial("SM4") + SF1->F1_MENPAD ))
				cVincCCE2 := SM4->M4_FREFCCE
			Endif
		
			dbSelectArea("CCE")
			CCE->(dbSetOrder(1))
	
		//*************************************************
		// Tratamento para Mensagens Fixas do Doc. Entrada
		//*************************************************
		
		// Verifico existência dos vinculos na Tabela CCE e efetuo gravação
			If !Empty(cVincCCE2)
				If CCE->(MsSeek( SF1->F1_FILIAL + cVincCCE2 ))
					U__GeraCDT(CCE->CCE_COD, CCE->CCE_DESCR, "E")
				Else
					cLogVinc += "Registro não encontrado na tabela CCE: " + cVincCCE2 + CHR(13) + CHR(10)
				Endif
			Endif
	
			aADD(_aMenVinc, { "SF1->F1_MENNOTA", "MPAD01" })
			aADD(_aMenVinc, { "SF1->F1_MENNFI1", "MPAD02" })
			aADD(_aMenVinc, { "SF1->F1_MENNFI2", "MPAD03" })
			aADD(_aMenVinc, { "SF1->F1_MENNFI3", "MPAD04" })
			aADD(_aMenVinc, { "SF1->F1_MENNFI4", "MPAD05" })
			aADD(_aMenVinc, { "SF1->F1_MENNFI5", "MPAD06" })
	
			For _x:=1 to len(_aMenVinc)
	
				If !Empty(&(_aMenVinc[_x,1]))
					If CCE->(MsSeek( SF1->F1_FILIAL + _aMenVinc[_x,2] ))
						U__GeraCDT(_aMenVinc[_x,2], &(_aMenVinc[_x,1]), "E")
					Else
						cLogVinc += "Registro não encontrado na tabela CCE: " + _aMenVinc[_x,2] + CHR(13) + CHR(10)
					Endif
				Endif
	
			Next
		
		// Busco observação dos Livros Fiscais gerados
			dbSelectArea("SF3")
			SF3->(dbSetOrder(5)) // F3_FILIAL+F3_SERIE+F3_NFISCAL+F3_CLIEFOR+F3_LOJA
	
			If SF3->(MsSeek( SF1->F1_FILIAL + SF1->F1_SERIE + SF1->F1_DOC + SF1->F1_FORNECE + SF1->F1_LOJA ))
				If !Empty(SF3->F3_OBSERV)
					U__GeraCDT("MPAD07", SF3->F3_OBSERV, "E")
				Endif
			Endif
		
			If !Empty(cLogVinc)
				MsgAlert(cLogVinc)
			Endif
		Endif
		
		SF1->(dbSkip())
	Enddo
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³VALIDPERG ³ Autor ³ Alisson R. Teles      ³ Data ³ 25/05/013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValidPerg()

	Local aArea  := GetArea()
	Local aRegs  := {}
	Local aHelps := {}
	Local i      := 0
	Local j      := 0

	aRegs = {}

//             GRUPO  ORDEM PERGUNT         			            PERSPA PERENG VARIAVL       TIPO TAM DEC    PRESEL GSC      VALID           VAR01                       DEF01             DEFSPA1 DEFENG1 CNT01       VAR02               DEF02              DEFSPA2      DEFENG2 CNT02 	VAR03 					    DEF03 DEFSPA3 DEFENG3 CNT03    VAR04 	    DEF04       DEFSPA4   DEFENG4 CNT04             VAR05           DEF05 DEFSPA5 DEFENG5 CNT05     F3  	GRPSXG
	AADD (aRegs, {_cPerg, "01", "Tipo de Nota      ?", 	"",    	"",    	"mv_ch1", 	"N", 01, 0,  	0,     	"C", 	"",             "mv_par01", 				"Entrada",     	  "",     "",     "",		  "",   				"Saida",         "",			"",		"",		"",     					"", "",  	"",   "",      "",     		"", 	"",   		"",   "",   			"",     	"", "",    "",	"",	    "",     ""})
	AADD (aRegs, {_cPerg, "02", "Da Data           ?", 	"",    	"",    	"mv_ch2", 	"D", 08, 0,  	0,     	"G", 	"",             "MV_PAR02", 				"",           	  "",     "",     "",		  "",   				"",                "",			"",		"",		"",     					"",        "",  	"",   "",      "",     		"",     	"",   		"",   "",   			"",     	"",        "",    "",	"",	    "",     ""})
	AADD (aRegs, {_cPerg, "03", "Ate Data          ?", 	"",    	"",    	"mv_ch3", 	"D", 08, 0,  	0,     	"G", 	"",             "MV_PAR03", 				"",           	  "",     "",     "",		  "",   				"",                "",			"",		"",		"",     					"",        "",  	"",   "",      "",     		"",     	"",   		"",   "",   			"",     	"",        "",    "",	"",	    "",     ""})
	AADD (aRegs, {_cPerg, "04", "Filial De         ?",	"",		"",		"mv_ch4",	"C", 06, 0,		0,	   	"G",	"",				"mv_par04",					"","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	AADD (aRegs, {_cPerg, "05", "Filial Ate        ?",	"",		"",		"mv_ch5",	"C", 06, 0,		0,		"G",	"",				"mv_par05",					"","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	aHelps = {}
//              	Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (aHelps, {"01", {"Informe data inicial", 		  "                             ", "                                    "}})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i := 1 to Len (aRegs)
		If ! DbSeek (_cPerg + aRegs [i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For j := 1 to FCount ()
	// Campos CNT nao sao gravados para preservar conteudo anterior.
		// Alterado por Felipe S. Raota. Devo gravar o CNT, para funcionar tipo Range
			If j <= Len (aRegs [i]) .and. left (fieldname (j), 6) != "X1_CNT" .and. fieldname (j) != "X1_PRESEL"
				FieldPut(j, aRegs [i, j])
			Endif
		Next
		MsUnlock()
	Next

// Deleta do SX1 as perguntas que nao constam em aRegs
	DbSeek (_cPerg, .T.)
	Do While !Eof() .And. x1_grupo == _cPerg
		If Ascan(aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			Reclock("SX1", .F.)
			Dbdelete()
			Msunlock()
		Endif
		Dbskip()
	enddo

// Gera helps das perguntas
	For i := 1 to Len(aHelps)
		PutSX1Help ("P." + alltrim(_cPerg) + aHelps [i, 1] + ".", aHelps [i, 2], {}, {})
	Next
	Restarea(aArea)

Return
