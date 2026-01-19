#INCLUDE "PROTHEUS.CH"
// -------------------------------------------------------------------------------------
/*/{Protheus.doc} SF1140I
Gravação do Rateio Multi Naturezas na Pré-Nota Entrada
@param: Nil
@author: MBarros
@since: 29/11/2016
@Uso: A KONECTA
/*/
// -------------------------------------------------------------------------------------
USER Function SF1140I

Local nY := 0
Local nZ := 0
Local nM := 0
Local nW := 0

Local nUsadoSDE := 0
Local aAreaSF1  := SF1->(GetArea())
Local aAreaSD1  := SD1->(GetArea())
Local aAreaAtu  := GetArea()
Local lTemRat   := .F.

// GRAVA CAMPO ACT
IF SF1->(FIELDPOS("F1_XACT")) > 0 .AND. Type("cNumAct") == "C"
	Reclock("SF1",.F.)
	SF1->F1_XACT := cNumAct
	SF1->(MsUnLock())
ENDIF

IF (PARAMIXB[1] .OR. PARAMIXB[2]) .AND. Type("aColsSDE")=="A"  // Se for Inclusão ou Alteracao
    nUsadoSDE := Len(aHeadSDE)
	SD1->(DbSetOrder(1))
	SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.F.))
	
	While ! SD1->(Eof()) .AND. SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA==SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
	
		If (nY	:= aScan(aColsSDE,{|x| x[1] == SD1->D1_ITEM})) > 0

		    // Mbarros Grava Campo na SD1 quando informado Rateio
			RecLock("SD1",.F.)
			SD1->D1_RATEIO := "1"  // Item com Rateio
			SD1->(MsUnLock())
		    lTemRat := .F.

			For nZ := 1 To Len(aColsSDE[nY][2])
				If !aColsSDE[nY][2][nZ][nUsadoSDE+1]
				    lTemRat := .T.
					SDE->(DbSetOrder(1))
					lAchou:=SDE->(MsSeek(xFilial("SDE")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+SD1->D1_ITEM+GdFieldGet("DE_ITEM",nz,NIL,aHeadSDE,ACLONE(aColsSDE[NY,2]))))
					RecLock("SDE",!lAchou)
					For nW := 1 To nUsadoSDE
						If aHeadSDE[nW][10]<>"V" .And. aColsSDE[nY][2][nZ][nW]<>Nil
							SDE->(FieldPut(FieldPos(aHeadSDE[nW][2]),aColsSDE[nY][2][nZ][nW]))
						EndIf
					Next nW
					SDE->DE_FILIAL	:= xFilial("SDE")
					SDE->DE_DOC		:= SD1->D1_DOC
					SerieNfId("SDE",1,"DE_SERIE",,,, SD1->D1_SERIE )
					SDE->DE_FORNECE	:= SD1->D1_FORNECE
					SDE->DE_LOJA	:= SD1->D1_LOJA
					SDE->DE_ITEMNF	:= SD1->D1_ITEM
					
					// MBARROS - Os Custos serão atualizados na Classificação da Nota de Entrada
					//For nW:= 1 To Len(aCustoEnt)
					//	SDE->(FieldPut(FieldPos("DE_CUSTO"+Alltrim(str(nW))),aCustoEnt[nW]*(SDE->DE_PERC/100)))
					//	aCustoSDE[nW] += SDE->(FieldGet(FieldPos("DE_CUSTO"+Alltrim(str(nW)))))
					//Next nW
					/*
					If SF4->F4_DUPLIC=="S"
						nW := aScan(aSEZ,{|x| x[1] == SDE->DE_CC .And. x[2] == SDE->DE_ITEMCTA .And. x[3] == SDE->DE_CLVL })
						If nW == 0
							aadd(aSEZ,{SDE->DE_CC,SDE->DE_ITEMCTA,SDE->DE_CLVL,0,0})
							nW := Len(aSEZ)
						EndIf
						If nZ <> Len(aColsSDE[nY][2])
							aSEZ[nW][5] += SDE->DE_CUSTO1
						EndIf
					EndIf
					*/
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava os campos Memos Virtuais da Tabela SDE       				  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Type("aMemoSDE") == "A"
						For nM := 1 to Len(aMemoSDE)
							nPosMemo := aScan(aHeadSDE,{|x| AllTrim(x[2])== aMemoSDE[nM][2] })
							If nPosMemo <> 0 .And. !Empty(aColsSDE[nY][2][nZ][nPosMemo])
								MSMM(aMemoSDE[nM][1],,,aColsSDE[nY][2][nZ][nPosMemo],1,,,"SDE",aMemoSDE[nM][1])
							EndIf
						Next nM
					EndIf
					
				EndIf
				// MBARROS - Os Custos serão atualizados na Classificação da Nota de Entrada
				/*
				If nZ == Len(aColsSDE[nY][2])
					For nW := 1 To Len(aCustoEnt)
						SDE->(FieldPut(FieldPos("DE_CUSTO"+Alltrim(str(nW))),FieldGet(FieldPos("DE_CUSTO"+Alltrim(str(nW))))+aCustoEnt[nW]-aCustoSDE[nW]))
					Next nW
					nW := aScan(aSEZ,{|x| x[1] == SDE->DE_CC .And. x[2] == SDE->DE_ITEMCTA .And. x[3] == SDE->DE_CLVL })
					If nW <> 0
						aSEZ[nW][5] += SDE->DE_CUSTO1
					EndIf
				EndIf
				*/
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de Entrada para o Template                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (ExistTemplate("SDE100I"))
					ExecTemplate("SDE100I",.F.,.F.,{lConFrete,lConImp,nOper,Len(aColsSDE[nY][2])})
				EndIf
				If (ExistBlock("SDE100I"))
					ExecBlock("SDE100I",.F.,.F.,{lConFrete,lConImp,nOper,Len(aColsSDE[nY][2])})
				Endif
				
			Next nZ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Elimina Registros na SDE que não existem mais no Acols							 |
			//|Esta situacao podera ocorrer quando a SDE ja estiver gravada seja através de      |
			//|Pre-Nota ou bloqueio de Tolerancia e em seguida no momento da classificacao o     |
			//|Array ser manipulado                                                              |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosDeIt := aScan(aHeadSDE,{|x| Alltrim(x[2])=='DE_ITEM'})
			SDE->(DbSetOrder(1))
			SDE->(MsSeek(xFilial("SDE")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+SD1->D1_ITEM))
			While !SDE->(Eof()) .And. (SDE->DE_FILIAL == xFilial("SDE") .And. SDE->DE_DOC == SF1->F1_DOC .And. SDE->DE_SERIE == SF1->F1_SERIE .And. SDE->DE_FORNECE == SF1->F1_FORNECE .And. SDE->DE_LOJA == SF1->F1_LOJA .And. SDE->DE_ITEMNF == SD1->D1_ITEM)
				nW:=0
				For nZ:=1 to Len(aColsSDE[nY][2])
					If aColsSDE[nY][2][nZ][nPosDeIt]==SDE->DE_ITEM
						nW:=nW+1
						exit
					EndIf
				Next nZ
				If nW==0
					RecLock("SDE",.F.)
					SDE->(dbDelete())
				EndIf
				SDE->(DbSkip())
			EndDo
		EndIf
		
		If ! lTemRat  // Não informado Rateio 
		    // Mbarros Grava Campo na SD1 quando Não informado Rateio
			RecLock("SD1",.F.)
			SD1->D1_RATEIO := "2"  // Item Sem Rateio
			SD1->(MsUnLock())
		Endif
	    
		SD1->(DbSkip(+1))
	END
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento da gravacao do SDE na Integridade Referencial            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SDE->(FkCommit())
ENDIF
RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaAtu)
Return .T.
