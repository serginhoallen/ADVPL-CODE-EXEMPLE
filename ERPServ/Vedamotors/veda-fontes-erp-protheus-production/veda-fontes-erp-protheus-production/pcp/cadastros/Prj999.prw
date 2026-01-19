#INCLUDE "MATA215.CH"
#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATJ999  ³ Autor ³ Jose Lucas            ³ Data ³ 01.09.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Refazer os valores acumulados dos arquivos                 ³±±
±±³          ³ SA1, SA2 , SB2, SB8, SBF                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PRJ999(lBat)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca := 0, oDlg
LOCAL cSaveMenuh
LOCAL cCadastro := OemtoAnsi(STR0001)  		//"Refaz Acumulados"
Local aSays:={}, aButtons := {}

lBat:=If(lBat == NIL,.F.,lBat)
#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF
If !lBat
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nova forma de criar dialogos para processos Batch            ³
	//³ COMPATIVEL COM PROTHEUS (BOF)                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aSays,OemToAnsi(STR0002))
	AADD(aSays,OemToAnsi(STR0003))
	AADD(aSays,OemToAnsi(STR0004))
	
	AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,IF(J999OK(),o:oWnd:End(),nOpca:=0) } } )
	AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
	
	FormBatch( cCadastro, aSays, aButtons,,200,405 )
Else
	nOpca:=1
EndIf
If nOpcA == 1
	If lBat
		J999Processa(lBat)
	Else
		Processa({|lEnd| J999Processa(lBat)})
	EndIf	
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³J999PROCE ³ Autor ³Rosane Luciane Chene   ³ Data ³24.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATJ999                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function J999Processa(lBat)
Local  nQtdPed, nQtde, nSoma, cSavTit
Local  cXFilial := ''
Local  cProcNam := ''
Local  cSeekSDC := '',cSeek:='',cCompara:=''
Local  aResult[1]
Local  aTravas  := {}
Local  nSomaReserva:=0
Local aAreaSB8  :={}
Local  nMCusto  := 0
Local lResEst   := GetMV('MV_RESEST', .F., .F.)
Local cSavFil   := cFilAnt
Local cFirst    := ""

#IFDEF TOP
	cProcNam := 'MATJ999'

	If ExistProc(cProcNam)
		aResult  := {}
		cXFilial := BuildStrFil('SA1,SB1,SB2,SB6,SB8,SBF,SDA,SC0,SC1,SC2,SC5,SC6,SC7,SC9,SD1,SD4,SDC,SDD,SF4,SCQ')
		cMvCusto := GetMv("MV_MCUSTO")
	
		aResult := TCSPEXEC( xProcedures(cProcNam),;
		cXFilial,cMvCusto,;
		SM0->M0_CODFIL,;
		SubStr(cUsuario, 7, 15) )
	
		If Empty(aResult)
			MsgAlert('Erro na chamada do processo')
		Elseif aResult[1] == "01" .Or. aResult[1] == "1"
			MsgAlert('Refaz Acumulados OK')
		Else	
			MsgAlert('Refaz Acumulados com Erro')
		Endif
	Else
#ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre todos os arquivos de forma exclusiva                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(MA280FLock("SA1") .And. MA280FLock("SB1") .And. MA280FLock("SB2") .And. MA280FLock("SB8") .And. ;
			MA280FLock("SC0") .And. MA280FLock("SC6") .And.	MA280FLock("SC7") .And. ;
			MA280FLock("SC9") .And. MA280FLock("SD1") .And. MA280FLock("SD4") .And. ;
			MA280FLock("SDC") .And.	MA280FLock("SDD") .And. MA280FLock("SC1") .And. ;
			MA280FLock("SC2") .And. MA280FLock("SB6") .And. MA280FLock("SBF") .And. ;
			MA280FLock("SDA") .And. MA280FLock("SCQ") )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbCloseAll()
		OpenFile(SubStr(cNumEmp,1,2))
		Return(NIL)
	EndIf
	
	OpenIndx("SA1")
	OpenIndx("SB1")
	OpenIndx("SB2")
	OpenIndx("SB8")
	OpenIndx("SBF")
	OpenIndx("SDA")
	OpenIndx("SC0")
	OpenIndx("SC6")
	OpenIndx("SC7")
	OpenIndx("SC9")
	OpenIndx("SD1")
	OpenIndx("SD4")
	OpenIndx("SDC")
	OpenIndx("SDD")
	OpenIndx("SC1")
	OpenIndx("SC2")
	OpenIndx("SB6")
	OpenIndx("SCQ")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na Primeira Filial                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SM0")
	dbSetOrder(1)
	If Empty(xFilial("SA1")) .Or. Empty(xFilial("SB2"))
		MsSeek(cEmpAnt)
		cFirst := SM0->M0_CODFIL
	Else
		MsSeek(cEmpAnt+cFilAnt)
		cFirst := SM0->M0_CODFIL
	EndIf
	
	
	While !Eof() .And. cEmpAnt == SM0->M0_CODIGO         
	
		cFilAnt := SM0->M0_CODFIL
		
		dbSelectArea("SB1")
		dbSetorder(1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Zerar Campos no  arquivo SB2 Saldo Fisico e Financeiro.      ³
		//³ B2_RESERVA, B2_QEMP, B2_QEMPN, B2_NAOCLAS, B2_QEMPPRE ,etc.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (!Empty(xFilial("SB2")) .Or. cFilAnt == cFirst )	
		
			dbSelectArea("SB2")
			dbSeek(xFilial(),.T.)
		
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SB2->(RecCount()))
			EndIf
			While !Eof() .And. B2_FILIAL == xFilial()
				If !lBat
					IncProc()
				EndIf	
				RecLock("SB2",.F.)
				Replace B2_RESERVA  With 0, B2_QEMP    WITH 0,;
					B2_QEMPN    With 0, B2_NAOCLAS With 0,;
					B2_SALPEDI  With 0, B2_QPEDVEN With 0,;
					B2_QTNP     With 0, B2_QNPT    With 0,;
					B2_QTER     With 0, B2_QEMPPRE With 0,;
					B2_SALPPRE	With 0, B2_QACLASS With 0,;
					B2_QEMPSA   With 0, B2_QEPRE2  With 0
				MsUnLock()
				dbSkip()
			EndDo
		Endif
		
		If (!Empty(xFilial("SB8")) .Or. cFilAnt == cFirst )	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Zerar Campos no arquivo SB8 Saldos por Lote.                 ³
			//³ B8_QEMP                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SB8")
			dbSeek(xFilial(),.T.)
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SB8->(RecCount()))
			EndIf	
			While !Eof() .And. B8_FILIAL == xFilial() 
				If !lBat
					IncProc()
				EndIf	
				RecLock("SB8",.F.)
				Replace B8_EMPENHO With 0
				Replace B8_QACLASS With 0
				Replace B8_QEMPPRE With 0
				Replace B8_QEPRE2  With 0
				MsUnLock()
				dbSkip()
			EndDo
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Zerar Campos no arquivo SBF Saldos por Localizacao Fisica    ³
			//³ BF_QEMP                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Endif	
			
	
		If (!Empty(xFilial("SBF")) .Or. cFilAnt == cFirst )	
			
			dbSelectArea("SBF")
			dbSeek(xFilial(),.T.)
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SBF->(RecCount()))
			EndIf	
			While !Eof() .And. BF_FILIAL == xFilial() 
				If !lBat
					IncProc()
				EndIf	
				RecLock("SBF",.F.)
				Replace BF_EMPENHO With 0
				Replace BF_QEMPPRE With 0
				Replace BF_QEPRE2  With 0
				MsUnLock()
				dbSkip()
			EndDo
		
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A partir dos movim. de SC1 atualiza B2_SALPEDI e o B2_SALPPRE³
		//³ Obs. Toda SC atualiza o B2 desde que a SC esteja aberta.     ³
		//³      Todo PC atualiza o B2 se nao tiver SC e estiver aberto. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (!Empty(xFilial("SC1")) .Or. cFilAnt == cFirst )		
		
			dbSelectArea("SC1")
			#IFDEF TOP
				cFilSC1 := 'C1_QUJE < C1_QUANT'
				MsFilter(cFilSC1)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SC1->(RecCount()))
			EndIf	
			nTotal := LastRec()
			While !Eof() .And. C1_FILIAL == xFilial()
				If !lBat
					IncProc()
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a existencia de Cotacoes e filial do produto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SC1->C1_QUJE >= SC1->C1_QUANT .Or. !J999FilOk(SC1->C1_PRODUTO)
					dbSkip()
					Loop
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada para Tratamentos Especiais         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("M215SC")
					If ExecBlock("M215SC",.f.,.f.)
						dbSkip()
						loop
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Prevista de Produtos SB2.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SB2")
				cSeek := xFilial()+SC1->C1_PRODUTO+SC1->C1_LOCAL
				dbSeek(cSeek)
				If Eof()
					CriaSB2(SC1->C1_PRODUTO,SC1->C1_LOCAL)
				EndIf
				GravaB2Pre("+",(SC1->C1_QUANT - SC1->C1_QUJE),SC1->C1_TPOP)
				dbSelectArea("SC1")
				dbSkip()
			EndDo
		
			RETINDEX("SC1")
			Set Filter to
		
		Endif	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apartir dos Pedidos SC7 para Atualiza B2_SALPEDI e B2_SALPPRE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	
		If (!Empty(xFilial("SC7")) .Or. cFilAnt == cFirst )		
		
			dbSelectArea("SC7")
			#IFDEF TOP
				cFilSC7 := 'C7_QUJE < C7_QUANT .and. C7_RESIDUO == "'+Space(Len(C7_RESIDUO))+'"'
				MsFilter(cFIlSC7)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SC7->(RecCount()))
			EndIf	
		
			While !Eof() .And. C7_FILIAL == xFilial()
			
				If !lBat
					IncProc()
				EndIf	
			
				If ( C7_QUJE >= C7_QUANT ) .Or.;
						!Empty(C7_RESIDUO) .Or. !J999FilOk(SC7->C7_PRODUTO)
					dbSkip()
					Loop
				EndIf
			
				nSoma := 0
				If !Empty(C7_NUMSC)
					dbSelectArea("SC1")
					dbSetOrder(1)
					If	dbSeek(xFilial()+SC7->C7_NUMSC+SC7->C7_ITEMSC)
						If SC1->C1_QUJE >= SC1->C1_QUANT
							nSoma := SC1->C1_QUANT - SC1->C1_QUJE
						EndIf
					EndIf
					dbSelectArea("SC7")
				EndIf
				
				If nSoma <= 0
					nSoma := SC7->C7_QUANT-SC7->C7_QUJE
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Prevista de Produtos SB2.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SB2")
				cSeek := xFilial()+SC7->C7_PRODUTO+SC7->C7_LOCAL
				dbSeek(cSeek)
				If Eof()
					CriaSB2(SC7->C7_PRODUTO,SC7->C7_LOCAL)
				EndIf
				GravaB2Pre("+",nSoma,SC7->C7_TPOP)
				dbSelectArea("SC7")
				dbSkip()
			EndDo
			RETINDEX("SC7")
			Set Filter to
		
		Endif
	
		If (!Empty(xFilial("SC2")) .Or. cFilAnt == cFirst )	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A partir das OP's SC2  Atualiza B2_SALPEDI e B2_SALPPRE      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SC2")
			#IFDEF TOP
				cFilSC2 := 'C2_QUANT > C2_QUJE+C2_PERDA'
				MsFilter(cFilSC2)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SC2->(RecCount()))
			EndIf	
			While !Eof() .And. C2_FILIAL == xFilial()
				If !lBat
					IncProc()
				EndIf	
				If aSC2Sld() <= 0 .Or. !J999FilOk(SC2->C2_PRODUTO)
					dbSkip()
					Loop
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Prevista de Produtos SB2.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SB2")
				cSeek := xFilial()+SC2->C2_PRODUTO+SC2->C2_LOCAL
				dbSeek(cSeek)
				If Eof()
					CriaSB2(SC2->C2_PRODUTO,SC2->C2_LOCAL)
				EndIf
				GravaB2Pre("+",IIF(Empty(SC2->C2_DATRF),( aSC2Sld()) ,0),SC2->C2_TPOP)
				dbSelectArea("SC2")
				dbSkip()
			EndDo   	
		
			RETINDEX("SC2")
			Set Filter to
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Corre SD4 para Atualizar B2_QEMP e B2_QEMPPRE no SB2 ,       ³
		//³ B8_EMPENHO no SB8 e BF_EMPENHO no SBF                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (!Empty(xFilial("SD4")) .Or. cFilAnt == cFirst )		
		
			dbSelectArea("SD4")
			#IFDEF TOP
				cFilSD4 := 'D4_QUANT > 0'
				MsFilter(cFIlSD4)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SD4->(RecCount()))
			EndIf	
			nTotal := LastRec()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona arquivos nas ordens utilizadas            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SC2->(dbSetOrder(1))
			SDC->(dbSetOrder(2))
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se varre o SD4 ou o SDC para recompor os empenhos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While !Eof() .And. D4_FILIAL == xFilial()
				If !lBat
					IncProc()
				EndIf	
				If !J999FilOk(SD4->D4_COD)
					dbSkip()
					Loop
				EndIf	
				aTravas  := {}
				cSeekSDC := xFilial("SDC")+SD4->D4_COD+SD4->D4_LOCAL+SD4->D4_OP+SD4->D4_TRT+SD4->D4_LOTECTL+SD4->D4_NUMLOTE
				If Localiza(SD4->D4_COD) .And. SDC->(dbSeek(cSeekSDC))
					dbSelectArea("SDC")
					While !Eof() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE == cSeekSDC
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza arquivo de empenhos               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GravaEmp(SDC->DC_PRODUTO,;
							SDC->DC_LOCAL,;
							SDC->DC_QUANT,;
							SDC->DC_QTSEGUM,;
							SDC->DC_LOTECTL,;
							SDC->DC_NUMLOTE,;
							SDC->DC_LOCALIZ,;
							SDC->DC_NUMSERIE,;
							SDC->DC_OP,;
							SDC->DC_TRT,;
							NIL,;
							NIL,;
							"SC2",;
							NIL,;
							NIL,;
							@aTravas,;
							.F.,;
							.F.,;
							.T.,;
							.F.,;
							NIL,;
							.T.,;
							.F.)
						dbSelectArea("SDC")
						dbSkip()
					EndDo
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza arquivo de empenhos               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					GravaEmp(SD4->D4_COD,;
						SD4->D4_LOCAL,;
						SD4->D4_QUANT,;
						SD4->D4_QTSEGUM,;
						SD4->D4_LOTECTL,;
						SD4->D4_NUMLOTE,;
						NIL,;
						NIL,;
						SD4->D4_OP,;
						SD4->D4_TRT,;
						NIL,;
						NIL,;
						"SC2",;
						SD4->D4_OPORIG,;
						SD4->D4_DATA,;
						@aTravas,;
						.F.,;
						.F.,;
						.T.,;
						.F.,;
						NIL,;
						.T.,;
						.F.)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Remove travas dos registros utilizados                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaDesTrava(aTravas)
				dbSelectArea("SD4")
				dbSkip()
			EndDo
			RETINDEX("SD4")
			Set Filter to
		Endif		
	
		If (!Empty(xFilial("SDD")) .Or. cFilAnt == cFirst )	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Varre o SDD e refaz os bloqueios existentes                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SDD")
			dbSetOrder(1)
			dbSeek(xFilial())
			While !Eof() .And. DD_FILIAL == xFilial()
				If DD_SALDO > 0 .And. J999FilOk(SDD->DD_PRODUTO)
					Reclock("SDD",.F.)
					Replace DD_QUANT With DD_SALDO
					MsUnlock()
					cSeekSDC := xFilial("SDC")+SDD->DD_PRODUTO+SDD->DD_LOCAL+"SDD"+;
						SDD->DD_DOC+Criavar("DC_ITEM")+Criavar("DC_SEQ")+;
						SDD->DD_LOTECTL+SDD->DD_NUMLOTE+If(!Empty(SDD->DD_LOCALIZ),SDD->DD_LOCALIZ,"")+;
						If(!Empty(SDD->DD_NUMSERI),SDD->DD_NUMSERI,"")
					SDC->(dbSetOrder(1))
					aTravas  := {}
					If Localiza(SDD->DD_PRODUTO) .And. SDC->(dbSeek(cSeekSDC))
				
						dbSelectArea("SDC")
						While !Eof() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+;
								DC_PEDIDO+DC_ITEM+DC_SEQ+DC_LOTECTL+DC_NUMLOTE+;
								If(!Empty(SDD->DD_LOCALIZ),SDC->DC_LOCALIZ,"")+If(!Empty(SDD->DD_NUMSERI),SDC->DC_NUMSERI,"") == cSeekSDC 
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza arquivo de empenhos               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							GravaEmp(SDC->DC_PRODUTO,;
								SDC->DC_LOCAL,;
								SDC->DC_QUANT,;
								SDC->DC_QTSEGUM,;
								SDC->DC_LOTECTL,;
								SDC->DC_NUMLOTE,;
								SDC->DC_LOCALIZ,;
								SDC->DC_NUMSERI,;
								Nil,;
								Nil,;
								SDC->DC_PEDIDO,;
								Nil,;
								"SDD",;
								Nil,;
								Nil,;
								@aTravas,;
								.F.,;
								.F.,;
								.T.,;
								.F.,;
								NIL,;
								.T.,;
								.F.)
							dbSelectArea("SDC")
							dbSkip()
						EndDo
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Remove travas dos registros utilizados                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						MaDesTrava(aTravas)
					Else
						ProcSDD(.F.)
					EndIf
				EndIf		
				dbSelectArea("SDD")
				dbSkip()
			EndDo
		Endif		
	
	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Corre SCQ para Atualizar B2_QEMP  em Produtos SB2.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (!Empty(xFilial("SCQ")) .Or. cFilAnt == cFirst )	
			dbSelectArea("SCQ")
			#IFDEF TOP
				cFilSCQ := 'CQ_QTDISP > 0'
				MsFilter(cFIlSCQ)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SCQ->(RecCount()))
			EndIf	
			nTotal := LastRec()
			While !Eof() .And. CQ_FILIAL == xFilial() 
				If !lBat
					IncProc()
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Empenhada  em Produtos SB2.          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SCQ->CQ_QTDISP > 0 .And. Empty(SCQ->CQ_NUMREQ) .And. J999FilOk(SCQ->CQ_PRODUTO)
					dbSelectArea("SB2")
					cSeek := xFilial()+SCQ->CQ_PRODUTO+SCQ->CQ_LOCAL
					dbSeek(cSeek)
					If Eof()
						CriaSB2(SCQ->CQ_PRODUTO,SCQ->CQ_LOCAL)
					Else
						RecLock("SB2",.F.)
					EndIf
					Replace B2_QEMPSA     With B2_QEMPSA + (SCQ->CQ_QTDISP)
					MsUnLock()
				EndIf
				dbSelectArea("SCQ")
				dbSkip()
			EndDo
			RETINDEX("SCQ")
			Set Filter to
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A partir do SDA atualiza B2_QACLASS e B8_QACLASS             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (!Empty(xFilial("SDA")) .Or. cFilAnt == cFirst )		
		
			dbSelectArea("SDA")
			#IFDEF TOP
				cFilSDA := 'DA_SALDO > 0'
				MsFilter(cFilSDA)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SDA->(RecCount()))
			EndIf	
			nTotal := LastRec()
			While !Eof() .And. DA_FILIAL == xFilial() 
				If !lBat
					IncProc()
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Prevista de Produtos SB2.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If DA_SALDO > 0 .And. J999FilOk(SDA->DA_PRODUTO)
					dbSelectArea("SB2")
					cSeek := xFilial()+SDA->DA_PRODUTO+SDA->DA_LOCAL
					dbSeek(cSeek)
					If Eof()
						CriaSB2(SDA->DA_PRODUTO,SDA->DA_LOCAL)
					EndIf
					Reclock("SB2",.F.)
					Replace B2_QACLASS With B2_QACLASS + SDA->DA_SALDO
					MsUnlock()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso use rastreabilidade, GRAVA a quantidade do SDA   ³
					//³ no SB8 para que o Saldo por Sub-Lote fique bloqueado  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Rastro(SDA->DA_PRODUTO)
						dbSelectArea("SB8")
						aAreaSB8:=GetArea()
						dbSetOrder(3)
						If Rastro(SDA->DA_PRODUTO,"S")
							cSeek:=xFilial()+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL+SDA->DA_NUMLOTE
							cCompara:="B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE"
						Else
							cSeek:=xFilial()+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL
							cCompara:="B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL"
						EndIf
						dbSeek(cSeek)
						nEmpenho:=SDA->DA_SALDO
						Do While !Eof() .And. nEmpenho > 0 .And. cSeek == &(cCompara)
							nBaixaEmp:=Min(nEmpenho,SB8Saldo())
							RecLock("SB8",.F.)
							Replace B8_QACLASS With B8_QACLASS + nBaixaEmp
							nEmpenho -= nBaixaEmp
							MsUnlock()
							dbSkip()
						EndDo
						RestArea(aAreaSB8)
					EndIf
				EndIf
				dbSelectArea("SDA")
				dbSkip()
			EndDo
			RETINDEX("SDA")
			Set Filter to
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Corre SD1 para Atualizar B2_NAOCLAS em SB2.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (!Empty(xFilial("SD1")) .Or. cFilAnt == cFirst )	
		
			dbSelectArea("SD1")
			#IFDEF TOP
				cFilSD1 := 'D1_TES == "'+Space(Len(D1_TES))+'"'
				MsFilter(cFIlSD1)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SD1->(RecCount()))
			EndIf	
			nTotal := LastRec()
			While !Eof() .And. D1_FILIAL == xFilial()  
				If !lBat
					IncProc()
				EndIf	
				
				#IFDEF SHELL
					If D1_CANCEL == "S"
						dbSkip()
						Loop
					EndIf
				#ENDIF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Qtde Nao Classificada  em Saldos SB2.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(D1_TES) .And. J999FilOk(SD1->D1_COD)
					dbSelectArea("SB2")
					cSeek := xFilial()+SD1->D1_COD+SD1->D1_LOCAL
					dbSeek(cSeek)
					If Eof()
						CriaSB2(SD1->D1_COD,SD1->D1_LOCAL)
					Else
						RecLock("SB2",.F.)
					EndIf
					Replace B2_NAOCLAS   With B2_NAOCLAS + SD1->D1_QUANT
					MsUnLock()
					dbSelectArea("SD1")
				EndIf
				dbSkip()
			EndDo
			RETINDEX("SD1")
			Set FIlter to
	    Endif
		
		If (!Empty(xFilial("SC0")) .Or. cFilAnt == cFirst )	
		
			SDC->(dbSetOrder(1))
			dbSelectArea("SC0")
			#IFDEF TOP
				cFilSC0 := 'C0_QUANT > 0'
				MsFilter(cFIlSC0)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			nAtual := 0
			If !lBat
				ProcRegua(SC0->(RecCount()))
			EndIf	
			nTotal := LastRec()
			While !Eof() .And. C0_FILIAL == xFilial()  
				If !lBat
					IncProc()
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar Reserva em Saldos SB2.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( SC0->C0_QUANT > 0 ) .And. J999FilOk(SC0->C0_PRODUTO)
					aTravas  := {}
					cSeekSDC := xFilial("SDC")+SC0->C0_PRODUTO+SC0->C0_LOCAL+"SC0"+;
						SC0->C0_NUM+Criavar("DC_ITEM")+Criavar("DC_SEQ")+;
						SC0->C0_LOTECTL+SC0->C0_NUMLOTE+SC0->C0_LOCALIZ+SC0->C0_NUMSERI
					If Localiza(SC0->C0_PRODUTO) .And. SDC->(dbSeek(cSeekSDC))
						nQtde:=SC0->C0_QUANT
						dbSelectArea("SDC")
						While !Eof() .And. QtdComp(nQtde) > QtdComp(0) .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+DC_PEDIDO+DC_ITEM+DC_SEQ+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI == cSeekSDC
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza arquivo de empenhos               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nSoma:=Min(nQtde,SDC->DC_QUANT)
							nQtde-=nSoma
							GravaEmp(SDC->DC_PRODUTO,;
								SDC->DC_LOCAL,;
								nSoma,;
								SDC->DC_QTSEGUM,;
								SDC->DC_LOTECTL,;
								SDC->DC_NUMLOTE,;
								SDC->DC_LOCALIZ,;
								SDC->DC_NUMSERI,;
								Nil,;
								Nil,;
								SDC->DC_PEDIDO,;
								Nil,;
								"SC0",;
								Nil,;
								Nil,;
								@aTravas,;
								.F.,;
								.F.,;
								.T.,;
								.F.,;
								NIL,;
								.T.,;
								.F.)
							dbSelectArea("SDC")
							dbSkip()
						EndDo
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza arquivo de empenhos               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GravaEmp(SC0->C0_PRODUTO,;
							SC0->C0_LOCAL,;
							SC0->C0_QUANT,;
							NIL,;
							SC0->C0_LOTECTL,;
							SC0->C0_NUMLOTE,;
							SC0->C0_LOCALIZ,;
							SC0->C0_NUMSERI,;
							Nil,;
							Nil,;
							SC0->C0_NUM,;
							Nil,;
							"SC0",;
							Nil,;
							Nil,;
							@aTravas,;
							.F.,;
							.F.,;
							.T.,;
							.F.)
					EndIf	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Remove travas dos registros utilizados                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaDesTrava(aTravas)
				EndIf
				dbSelectArea("SC0")
				dbSkip()
			EndDo
			RETINDEX("SC0")
			Set Filter to
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A partir de SC6 atualizar A1_SALPED, A1_SALPEDL, B2_QEMPN,   ³
		//³ B2_RESERVA, A1_SALPEDB                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial(),.T.)
		If Found()
			nAtual := 0
			nTotal := LastRec() - Recno()
			If !lBat
				ProcRegua(SA1->(RecCount()))
			EndIf	
			While !Eof() .And. A1_FILIAL == xFilial()
				If !lBat
					IncProc()
				EndIf
				RecLock("SA1",.F.)
				Replace A1_SALPED  With 0, A1_SALPEDL With 0, A1_SALPEDB With 0
				MsUnLock()
				dbSkip()
			EndDo
		EndIf
		
		If (!Empty(xFilial("SC9")) .Or. cFilAnt == cFirst )	
		
			dbSelectArea("SC9")
			#IFDEF TOP
				cFilSC9 := 'C9_NFISCAL == "'+Space(Len(C9_NFISCAL))+'"'
				If cPaisLoc<>"BRA"
	        	   cFilSC9:=cFilSC9+' .And. C9_REMITO == "'+Space(Len(C9_REMITO))+'"'
				Endif
				MsFilter(cFilSC9)
			#ENDIF
		
			dbSelectArea("SC6")
			#IFDEF TOP
				If ( GetMv("MV_LIBACIM") )
					cFilSC6 := 'C6_QTDENT < C6_QTDVEN .and. C6_BLQ == "'+Space(Len(C6_BLQ))+'"'
				Else
					cFilSC6 := 'C6_BLQ == "'+Space(Len(C6_BLQ))+'"'				
				EndIf
				MsFilter(cFilSC6)
			#ENDIF
			dbSetOrder(1)
			dbSeek(xFilial())
			If !lBat
				ProcRegua(SC6->(RecCount()))
			EndIf	
			nAtual := 0
			nTotal := LastRec()
			While !Eof() .And. C6_FILIAL == xFilial() 
				nSomaReserva := 0
				If !lBat
					IncProc()
				EndIf
				If !J999FilOk(SC6->C6_PRODUTO)
					dbSkip()
					Loop
				EndIf	
				aTravas  := {}
				RecLock("SC6",.F.)
				Replace C6_QTDEMP With 0
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar C6_QTDEMP E C6_QTDENT antes de atualizar os SB2,basea ³
				//³ do no SC6                                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC9")
				dbSetOrder(1)
				dbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
				While !Eof() .And. xFilial()+SC6->C6_NUM+SC6->C6_ITEM == ;
						SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM  
					If Empty(C9_NFISCAL) .And. (C9_PRODUTO == SC6->C6_PRODUTO) .And. If(cPaisLoc<>"BRA",Empty(C9_REMITO),.T.)
						RecLock("SC6",.F.)
						SC6->C6_QTDEMP += SC9->C9_QTDLIB
					Endif
					MsUnlock()
					dbselectarea("SC9")
					dbSkip()
				End
				dbSelectArea("SC6")
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualizar B2_QPEDVEN, B2_QEMPN e B2_RESERVA em Saldos SB2.      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if !Empty(C6_BLQ)
					dbSkip()
					Loop
				Endif
				dbSelectArea("SF4")
				dbSeek(xFilial()+SC6->C6_TES)
				dbSelectArea("SC6")
				If SF4->(Found()) .And. SF4->F4_ESTOQUE == "S"
	 				nQtde := 0
					If C6_QTDEMP+C6_QTDENT > 0
						dbSelectArea("SC9")
						dbSetOrder(1)
						dbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
						If Found()
							While C9_PEDIDO+C9_ITEM == SC6->C6_NUM+SC6->C6_ITEM .And. !Eof()
								If (C9_PRODUTO == SC6->C6_PRODUTO) .And. (C9_BLEST == "02" .Or. If(lResEst,'  ',C9_BLCRED)$"01/04/09")
									nQtde += C9_QTDLIB
								EndIf
								dbSkip()
							End
						EndIf
					EndIf
					dbSelectArea("SB2")
					cSeek := xFilial()+SC6->C6_PRODUTO+SC6->C6_LOCAL
					dbSeek(cSeek)
					If Eof()
						CriaSB2(SC6->C6_PRODUTO,SC6->C6_LOCAL)
					Else
						RecLock("SB2",.F.)
					EndIf
					IF ( SC6->C6_QTDVEN - ( SC6->C6_QTDEMP + SC6->C6_QTDENT ) + nQtde ) > 0
						If SC6->C6_OP $ "01#03#05"
							Replace B2_QEMPN		With B2_QEMPN + ( SC6->C6_QTDVEN - ( SC6->C6_QTDEMP + SC6->C6_QTDENT ) + nQtde )
						EndIf
						If ( Empty(SC6->C6_RESERVA) )
							Replace B2_QPEDVEN	With B2_QPEDVEN + ( SC6->C6_QTDVEN - ( SC6->C6_QTDEMP + SC6->C6_QTDENT ) + nQtde )
							nSomaReserva:=SC6->C6_QTDRESE
						Else
							nSomaReserva:=SC6->C6_QTDRESE
							Replace B2_QPEDVEN   With B2_QPEDVEN + ( SC6->C6_QTDVEN - ( SC6->C6_QTDEMP + SC6->C6_QTDENT + SC6->C6_QTDRESE ) + nQtde )
						EndIf
					Endif
					MsUnLock()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Empenha/Reserva qtds no SB2,SB8,SBF        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pedidos com localizacao com ou sem rastro  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Localiza(SC6->C6_PRODUTO)
						dbSelectArea("SC9")
						dbSetOrder(1)
						dbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
						While !Eof() .And. C9_FILIAL+C9_PEDIDO+C9_ITEM == xFilial()+SC6->C6_NUM+SC6->C6_ITEM
							If Empty(C9_NFISCAL) .And. (C9_PRODUTO == SC6->C6_PRODUTO) .And. If(cPaisLoc<>"BRA",Empty(C9_REMITO),.T.)
								dbSelectArea("SDC")
								dbSetOrder(1)
								cSeekSDC := xFilial("SDC")+SC6->C6_PRODUTO+SC9->C9_LOCAL+"SC6"+SC6->C6_NUM+SC6->C6_ITEM+SC9->C9_SEQUEN
								If dbSeek(cSeekSDC)
									While !Eof() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+DC_PEDIDO+DC_ITEM+DC_SEQ == cSeekSDC
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza arquivo de empenhos               ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										GravaEmp(SDC->DC_PRODUTO,;
											SDC->DC_LOCAL,;
											SDC->DC_QUANT,;
											SDC->DC_QTSEGUM,;
											SDC->DC_LOTECTL,;
											SDC->DC_NUMLOTE,;
											SDC->DC_LOCALIZ,;
											SDC->DC_NUMSERI,;
											NIL,;
											NIL,;
											SDC->DC_PEDIDO,;
											SDC->DC_ITEM,;
											"SC6",;
											NIL,;
											NIL,;
											@aTravas,;
											.F.,;
											.F.,;
											.T.,;
											.F.,;
											NIL,;
											NIL,;
											.F.)
										dbSelectArea("SDC")
										dbSkip()
									End
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica se o item bloqueado tem quantidade³
								//³ reservada para refazer a reserva.          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								ElseIf SC9->C9_QTDRESE > 0
									dbSelectArea("SDC")
									dbSetOrder(1)
									cSeekSDC := xFilial("SDC")+SC6->C6_PRODUTO+SC9->C9_LOCAL+"SC0"+SC9->C9_RESERVA
									dbSeek(cSeekSDC)
									nQtde:=SC9->C9_QTDRESE
									While !Eof() .And. QtdComp(nQtde) > QtdComp(0) .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+DC_PEDIDO == cSeekSDC
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza arquivo de empenhos               ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nSoma:=Min(nQtde,SDC->DC_QUANT)
										nQtde-=nSoma
										GravaEmp(SDC->DC_PRODUTO,;
										SDC->DC_LOCAL,;
										nSoma,;
										SDC->DC_QTSEGUM,;
										SDC->DC_LOTECTL,;
										SDC->DC_NUMLOTE,;
										SDC->DC_LOCALIZ,;
										SDC->DC_NUMSERI,;
										Nil,;
										Nil,;
										SDC->DC_PEDIDO,;
										Nil,;
										"SC0",;
										Nil,;
										Nil,;
										@aTravas,;
										.F.,;
										.F.,;
										.T.,;
										.F.,;
										NIL,;
										.T.,;
										.F.)
										dbSelectArea("SDC")
										dbSkip()
									End
								EndIf	
							EndIf
							dbSelectArea("SC9")			
							dbSkip()
						EndDo
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pedidos com rastreabilidade sem localizacao       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf Rastro(SC6->C6_PRODUTO)
						dbSelectArea("SC9")
						dbSetOrder(1)
						dbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
						Do While !Eof() .And. SC6->C6_FILIAL+SC6->C6_NUM+SC6->C6_ITEM == ;
								xFilial()+SC9->C9_PEDIDO+SC9->C9_ITEM
							If Empty(C9_NFISCAL) .And. (C9_PRODUTO == SC6->C6_PRODUTO) .And. If(cPaisLoc<>"BRA",Empty(C9_REMITO),.T.)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica se o item bloqueado tem quantidade³
								//³ reservada para refazer a reserva.          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If SC9->C9_QTDRESE > 0 .And. Empty(SC9->C9_LOTECTL+SC9->C9_NUMLOTE)
									SC0->(dbSetOrder(1))
									If SC0->(dbSeek(xFilial("SC0")+SC9->C9_RESERVA+SC6->C6_PRODUTO+SC9->C9_LOCAL))
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza arquivo de empenhos               ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										GravaEmp(SC0->C0_PRODUTO,;
										SC0->C0_LOCAL,;
										SC9->C9_QTDRESE,;
										NIL,;
										SC0->C0_LOTECTL,;
										SC0->C0_NUMLOTE,;
										SC0->C0_LOCALIZ,;
										SC0->C0_NUMSERI,;
										Nil,;
										Nil,;
										SC0->C0_NUM,;
										Nil,;
										"SC0",;
										Nil,;
										Nil,;
										@aTravas,;
										.F.,;
										.F.,;
										.T.,;
										.F.)
									EndIf		
								Else
									If C9_BLEST == '  ' .And. If(lResEst,'  ',C9_BLCRED)=='  '
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza arquivo de empenhos               ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										GravaEmp(SC6->C6_PRODUTO,;
											SC9->C9_LOCAL,;
											SC9->C9_QTDLIB,;
											NIL,;
											SC9->C9_LOTECTL,;
											SC9->C9_NUMLOTE,;
											NIL,;
											NIL,;
											NIL,;
											NIL,;
											SC6->C6_NUM,;
											SC6->C6_ITEM,;
											"SC6",;
											NIL,;
											NIL,;
											@aTravas,;
											.F.,;
											.F.,;
											.T.,;
											.F.,;
											NIL,;
											NIL,;
											.F.)
									EndIf
								EndIf						
							EndIf
							dbselectarea("SC9")
							dbSkip()
						EndDo
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pedidos sem rastreabilidade e sem localizacao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf !Localiza(SC6->C6_PRODUTO) .And. !Rastro(SC6->C6_PRODUTO)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza arquivo de empenhos               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GravaEmp(SC6->C6_PRODUTO,;
							SC6->C6_LOCAL,;
							SC6->C6_QTDEMP+nSomaReserva-nQtde,;
							NIL,;
							NIL,;
							NIL,;
							NIL,;
							NIL,;
							NIL,;
							NIL,;
							SC6->C6_NUM,;
							SC6->C6_ITEM,;
							"SC6",;
							NIL,;
							NIL,;
							@aTravas,;
							.F.,;
							.F.,;
							.T.,;
							.F.,;
							NIL,;
							NIL,;
							.F.)
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Remove travas dos registros utilizados                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaDesTrava(aTravas)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Buscar Qtde no arquivo SC9 (itens liberados) p/ A1_SALPEDL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC5")
				dbSetOrder(1)
				dbSeek(xFilial()+SC6->C6_NUM)
				dbSelectArea("SC6")
				If At(SC5->C5_TIPO,"DBIP") == 0 .And. SC5->(Found())
					dbSelectArea("SC9")
					dbSetOrder(2)
					cSeek := xFilial()+SC6->C6_CLI+SC6->C6_LOJA+SC6->C6_NUM+SC6->C6_ITEM
					dbSeek(cSeek)
					If Found()
						dbSelectArea("SF4")
						dbSeek(xFilial()+SC6->C6_TES)
						If Found() .And. F4_DUPLIC == "S"
							dbSelectArea("SC9")
							While !Eof() .And. C9_FILIAL+C9_CLIENTE+C9_LOJA+C9_PEDIDO+C9_ITEM == cSeek
								If Empty(C9_NFISCAL) .And. (C9_PRODUTO == SC6->C6_PRODUTO) .And. If(cPaisLoc<>"BRA",Empty(C9_REMITO),.T.)
									dbSelectArea("SA1")
									dbSetOrder(1)
									If dbSeek(xFilial()+SC6->C6_CLI+SC6->C6_LOJA)
										RecLock("SA1",.F.)
		                                nMCusto :=  If(SA1->(FIELDPOS("A1_MOEDALC")) > 0 .And. SA1->A1_MOEDALC > 0,;
	    	                                           SA1->A1_MOEDALC, Val(GetMv("MV_MCUSTO")))
										If Empty(If(lResEst,'  ',SC9->C9_BLCRED))
											Replace A1_SALPEDL With A1_SALPEDL + xMoeda( SC9->C9_QTDLIB * SC9->C9_PRCVEN , SC5->C5_MOEDA , nMCusto , SC9->C9_DATALIB )
										Else
											Replace A1_SALPEDB With A1_SALPEDB + xMoeda( SC9->C9_QTDLIB * SC9->C9_PRCVEN , SC5->C5_MOEDA , nMCusto , SC9->C9_DATALIB )
										EndIf
										MsUnlock()
									EndIf
									dbSelectArea("SC9")
								EndIf
								dbSkip()
							End
						EndIf   	
					Endif
					dbSelectArea("SC9")
					dbSetOrder(1)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Buscar Qtde no arquivo SC6 p/ A1_SALPED         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If At(SC5->C5_TIPO,"DB") == 0
					dbSelectArea("SF4")
					dbSeek(xFilial()+SC6->C6_TES)
					If Found() .And. F4_DUPLIC == "S"
						nQtdPed := SC6->C6_QTDVEN - SC6->C6_QTDEMP - SC6->C6_QTDENT
						nQtdPed := IIf( nQtdPed < 0 , 0 , nQtdPed )
						dbSelectArea("SA1")
						dbSetOrder(1)
						If dbSeek(xFilial()+SC6->C6_CLI+SC6->C6_LOJA)
							RecLock("SA1",.F.)
	    	                nMCusto :=  If(SA1->(FIELDPOS("A1_MOEDALC")) > 0 .And. SA1->A1_MOEDALC > 0,;
	        	                           SA1->A1_MOEDALC, Val(GetMv("MV_MCUSTO")))
							Replace A1_SALPED With A1_SALPED + xMoeda( nQtdPed * SC6->C6_PRCVEN , SC5->C5_MOEDA , nMCusto , SC5->C5_EMISSAO )
							MsUnLock()
						EndIf
					EndIf
				EndIf
				dbSelectArea("SC6")
				dbSkip()
			EndDo
		
		Endif
		
		
		If (!Empty(xFilial("SB6")) .Or. cFilAnt == cFirst )	
		
			dbSelectArea("SB6")
			dbSetOrder(1)
			nAtual := 0
			nTotal := LastRec()
			If !lBat
				ProcRegua(SB6->(RecCount()))
			EndIf
			dbSeek(xFilial())
			While !Eof() .And. xFilial() == B6_FILIAL
				If !lBat
					IncProc()
				EndIf
				If !J999FilOk(SB6->B6_PRODUTO)
					dbSkip()
					Loop
				EndIf	
				
				dbSelectArea("SF4")
				dbSeek(xFilial()+SB6->B6_TES)
				
				dbSelectArea("SB2")
				dbSeek(xFilial()+SB6->B6_PRODUTO+SB6->B6_LOCAL)
				If Found()
					RecLock("SB2",.F.)
				Else
					CriaSB2(SB6->B6_PRODUTO,SB6->B6_LOCAL)
				Endif
				If SF4->F4_CODIGO > "500"
					If SF4->F4_ESTOQUE == "S"
						If SB6->B6_PODER3 == "R"
							Replace B2_QNPT with B2_QNPT + SB6->B6_QUANT
						Else
							Replace B2_QTNP with B2_QTNP - SB6->B6_QUANT
						Endif
					Else
						If SB6->B6_PODER3 == "R"
							Replace B2_QTER with B2_QTER + SB6->B6_QUANT
						Else
							Replace B2_QTER with B2_QTER - SB6->B6_QUANT
						Endif
					Endif
				Else
					If SF4->F4_ESTOQUE == "S"
						If SB6->B6_PODER3 == "R"
							Replace B2_QTNP with B2_QTNP + SB6->B6_QUANT
						Else
							Replace B2_QNPT with B2_QNPT - SB6->B6_QUANT
						Endif
					Else
						If SB6->B6_PODER3 == "R"
							Replace B2_QTER with B2_QTER + SB6->B6_QUANT
						Else
							Replace B2_QTER with B2_QTER - SB6->B6_QUANT
						Endif
					Endif
				Endif
				dbSelectArea("SB6")
				dbSkip()
			End
		
			RETINDEX("SC6")
			Set Filter to
			RETINDEX("SC9")
			Set Filter to
		Endif	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se deve continuar a atualizar as demais filiais     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (!Empty(xFilial("SA1")) .And. !Empty(xFilial("SB2")) )
			Exit
		EndIf
		
		dbSelectArea("SM0")	
		dbSkip()
	EndDo
	
	cFilAnt := cSavFil
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))

#IFDEF TOP
Endif
#ENDIF


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³J999OK    ³ Autor ³Rosane Luciane Chene   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Mensagem de OK antes de executar o processamento           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mata430                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function J999Ok()
Return (MsgYesNo(OemToAnsi(STR0005),OemToAnsi(STR0006)))		//"Confirma Refaz Acumulados       ?"###"Aten‡„o"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³J999FilOk   ³ Autor ³Rodrigo de A Sartorio³ Data ³ 01/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica no SB1 a existencia do produto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ J999FilOk(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Codigo do produto a ser pesquisado                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATJ999                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function J999FilOk(cProd)
Return SB1->(dbSeek(xFilial("SB1")+cProd))