#Include 'Protheus.ch'

User Function AtuSZ9()

Local _cNomArq := 'EstruturaCCusto.csv'
Local nI := 0

If !MsgYesNo('Confirma Atualização da tabela SZ9?')
	Return
EndIf	

If File(_cNomArq)
	
	//-- Abre arquivo e posiciona no inicio
	FT_FUSE(_cNomArq)
	FT_FGOTOP()
	
	While !FT_FEOF()
		
		cLinTxt := FT_FREADLN()
		nPos    := 1
		cDadTxt := ''
		cFilEnt := ''
		cCCusto := ''
		cItemCta:= ''
		cClvl   := ''
		
		For nI := 1 To Len(cLinTxt)
			If Substr(cLinTxt,nI,1) == ';'
				If nPos == 1
					cFilEnt := cDadTxt
				ElseIf nPos == 2
					cCCusto := cDadTxt
				ElseIf nPos == 3
					cItemCta:= cDadTxt
				EndIf													 
				nPos    += 1
				cDadTxt := ''
			Else
				cDadTxt += Substr(cLinTxt,nI,1)
			EndIf
		Next nI  
		
		If nPos == 4 .And. !Empty(cDadTxt)
			cClvl:= cDadTxt
		EndIf		
		
		SZ9->(dbSetOrder(1))
		If SZ9->(!dbSeek(xFilial('SZ9')+cFilEnt+cCCusto))
			RecLock('SZ9',.T.)
			SZ9->Z9_FILIAL := xFilial('SZ9')
			SZ9->Z9_FILENT := cFilEnt
			SZ9->Z9_CC     := cCCusto
			MsUnLock()
		EndIf
		
		SZA->(dbSetOrder(2))
		If SZA->(!dbSeek(xFilial('SZA')+cFilEnt+cCCusto+cItemCta))
			SZA->(dbSetOrder(1))
			SZA->(dbSeek(xFilial('SZA')+cFilEnt+cCCusto+'z',.T.))
			SZA->(dbSkip(-1))
			If SZA->(Eof()) .Or. SZA->(ZA_FILIAL+ZA_FILENT+ZA_CC) != xFilial('SZA')+cFilEnt+cCCusto	
				cItem := StrZero(1,Len(SZA->ZA_ITEM))
			Else
				cItem := Soma1(SZA->ZA_ITEM)
			EndIf
			RecLock('SZA',.T.)
			SZA->ZA_FILIAL := xFilial('SZA')
			SZA->ZA_FILENT := cFilEnt
			SZA->ZA_CC     := cCCusto
			SZA->ZA_ITEM   := cItem
			SZA->ZA_ITEMCTA:= cItemCta
			MsUnLock() 
			
			SZB->(dbSetOrder(2))
			If SZB->(!dbSeek(xFilial('SZB')+cFilEnt+cCCusto+cItemCta+cClvl))
				SZB->(dbSetOrder(1))
				SZB->(dbSeek(xFilial('SZB')+cFilEnt+cCCusto+cItemCta+'z',.T.))
				SZB->(dbSkip(-1))
				If SZB->(Eof()) .Or. SZB->(ZB_FILIAL+ZB_FILENT+ZB_CC+ZB_ITEMCTA) != xFilial('SZB')+cFilEnt+cCCusto+cItemCta	
					cItem := StrZero(1,Len(SZB->ZB_ITEM))
				Else
					cItem := Soma1(SZB->ZB_ITEM)
				EndIf
				RecLock('SZB',.T.)
				SZB->ZB_FILIAL := xFilial('SZB')
				SZB->ZB_FILENT := cFilEnt
				SZB->ZB_CC     := cCCusto
				SZB->ZB_ITEMCTA:= cItemCta
				SZB->ZB_ITEM   := cItem
				SZB->ZB_CLVL   := cClvl
				MsUnLock()
			EndIf
		EndIf			
		
		FT_FSKIP()
	EndDo
	
	//-- Fecha arquivo
	FT_FUSE()
	
EndIf

MsgAlert('Atualização SZ9 finalizada com sucesso!')

Return
