// ######################################################################################################################## //
// AUTOR 		|	ARTHUR CORSO																							//
// DATA 		|	23.02.2016																								//
// FUNCAO		|	FB905FAT																								//
// DESCRICAO	|	TELA PARA APRESENTACAO DOS ACUMULADOS DE MARGEM DE LUCRO E MARGEM DE CONTRIBUICAO						//
//																															//
// ALTERACOES																												//
// 20.05.2016	|	MUDANCA NO CALCULO DAS MEDIAS DE LUCRO E DE CONTRIBUICAO SOCIAL E NO CAMPO DE VALMERC					//
// 				|																											//
//				|																							                //
// ######################################################################################################################## //


#Include "TopConn.ch"
#Include "Protheus.ch"
User Function FB905FAT( cTabela, cTipo )
	Local nLinha := 20
	Local oDlg1 := nil
	Local oSize := nil
	Local oGroup1 := nil
	Local oGroup2 := nil
	Local aCoord := {}
	Local cVendedor := ""	
	Local cContrato := ""
	Local cTitulo := ""
	Local cTitulo2 := ""
	Local cTitulo3 := ""
	Local dDtIni := CTOD( "" )
	Local dDtFim := CTOD( "" )
	Local aUsuarios := StrTokArr( GetMV( "FS_USERMAR" ), ";" )
	Local lPermissao := .F.
	Local aInf 	   := {}
	Local nValMerc := 0
	Local nValMed  := 0
	Local nValCom  := 0
	Local nTotal   := 0
	Local aMLucro  := {}
	Local aMComiss := {}
	Local nMLucro  := 0
	Local nMComiss :=0
	Local nI 	   := 0
	Local cPai 	   := ''
	Local cFil 	   := ''
	Local cCpom    := ''
	Local cField   := ''
	Local cCpoa    := ''
	Local cItem    := ''
	Local cPed 	   := ''
	
	If aScan( aUsuarios, cUserName ) > 0
	
		lPermissao := .T.
	
	Endif	
		
	aInf := ACLONE( doBox() )
	
	If ValType( aInf[1] ) == 'L'
	
		If !aInf[1]
		
			MsgAlert('Operacao cancelada pelo usuario.', 'Cancelado!')
			Return
		
		EndIf
	
	EndIf
	
	If Empty(aInf[1]) .Or. Empty(aInf[2]) .Or. Empty(aInf[3])
	
		MsgAlert('Parametros nao preenchidos corretamente.', 'Cancelado!')
		Return
	
	EndIf
	
	SA3->( dbSetOrder( 1 ) )
	
	If !SA3->( MsSeek( xFilial( 'SA3' ) + aInf[1] ) )
	
		MsgAlert('Vendedor nao encontrado.', 'Cancelado!')
		Return
	
	EndIf
	
	If aInf[2] > aInf[3] .OR. aInf[3] > Date() .OR. aInf[2] > Date()
	
		MsgAlert('Data invalida.', 'Cancelado!')
		Return
	
	EndIf

	CursorWait()
	
	cVendedor := aInf[1]
	
	dDtIni := aInf[2]
	dDtFim := aInf[3]
	
	If cTabela == 'SC5'
	
		SC6->( dbSetOrder( 1 ) )	// filial + num + item...
	 	
//	 	cPai   := 'SF2'
	 	cFil   := 'SC6'
	 	cField := 'SC6->C6_VALOR'
	 	cCpom  := 'SC6->C6'
	 	cCpoa  := 'SC6->C6_NUM'
	 	cItem  := 'SC6->C6_ITEM'
		
	ElseIf cTabela == 'SUA'
	
		SUA->( dbSetOrder( 1 ) )	// filial + num...	
		SUB->( dbSetOrder( 3 ) )	// filial + ped + item
		
		cFil   := 'SUB'
		cField := 'SUB->UB_VLRITEM'
		cCpom  := 'SUB->UB'
		cCpoa  := 'SUB->UB_NUMPV'
		cItem  := 'SUB->UB_ITEM'
	
	ElseIf cTabela == 'CND' // STAND-BY
	
		CNE->( dbOrderNickName( "TRSCNE001" ) )	// filial + pedido + item

		cFil   := 'CNE'
		cField := 'CNE->CNE_VLTOT'
		cCpom  := 'CNE->CNE'
		cCpoa  := 'CNE->CNE_PEDIDO'
		cItem  := 'CNE->CNE_'
	
	ElseIf cTabela == 'SZ9' // STAND-BY
	
	EndIf
	
	SF2->( dbSetOrder( 3 ) )	// filial + ecf + emissao...
	SD2->( dbSetOrder( 3 ) )	// filial + doc + serie...
	SF4->( dbSetOrder( 1 ) )	// filial + cod...
	
	While .T.
		
		If SF2->( MsSeek( xFilial( 'SF2' ) + ' ' + DTOS( dDtIni ) ) )
		
			Exit
		
		Else
		
			dDtIni += 1
			
			If dDtIni > dDtFim
			
				Exit
			
			Endif
		
		Endif
		
	End
	
	aDados := {}
	
	While SF2->F2_EMISSAO >= dDtIni .And. SF2->F2_EMISSAO <= dDtFim
		
		If cVendedor == SF2->F2_VEND1
		
			SD2->( MsSeek( xFilial( 'SD2' ) + SF2->F2_DOC + SF2->F2_SERIE ) )

			//If &( cFil + '->( MsSeek( xFilial( "' + cFil + '" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )' )
			
				//While SD2->D2_PEDIDO == &( cCpoa )
				While !SD2->( EOF() ) .AND. SD2->D2_DOC + SD2->D2_SERIE == SF2->F2_DOC + SF2->F2_SERIE
					
					//adicionado por Everson da Costa Almeida 26/12/2016
					//ignorar os itens adicionados por promoção no pedido ou callcenter
					If cFil == "SC6"
					
						If SC6->( MsSeek( xFilial( "SC6" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
						
							If !Empty( SC6->C6_PROMO )
							
								SD2->( dbSkip() )
								
								Loop
							
							Endif
						
						Endif
						
					ElseIf cFil == "SUB"
						
						If SUB->( MsSeek( xFilial( "SUB" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
						
							If !Empty( SUB->UB_PROMO )
							
								SD2->( dbSkip() )
								
								Loop
							
							Endif
						
						Endif						
					
					Endif
					//fim alteração por Everson
					
					If SF4->( MsSeek( xFilial( 'SF4' ) + SD2->D2_TES ) ) .And. SF4->F4_DUPLIC == 'S'

						nTotal += SD2->D2_TOTAL
						
						//aadd( aDados,{ SD2->D2_DOC, SD2->D2_ITEM, SD2->D2_TOTAL, SD2->D2_COD, SD2->D2_PEDIDO, SD2->D2_ITEMPV } )

						//If SD2->D2_ITEMPV == &( cItem )
						If &( cFil + '->( MsSeek( xFilial( "' + cFil + '" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )' )
						
							nMLucro  += SD2->D2_TOTAL * ( &( cCpom + '_MPLUCRO' ) / 100 )
							nMComiss += SD2->D2_TOTAL * ( &( cCpom + '_MPERCS'  ) / 100 )
						
						EndIf
					
					EndIf
					
					&( cFil + '->( dbSkip() )' )
					
					SD2->( dbSkip() )
				
				End
			
			//EndIf
		
		EndIf
	
		SF2->( dbSkip() )
	
	End
	
	//U_ShowArray( aDados )
		
	nValMed := ( nMLucro  / nTotal ) * 100	// margem lucro			
	nValCom := ( nMComiss / nTotal ) * 100	// margem contribuicao social
	
	cContrato := ''
	cTitulo := "R$ - Total venda acumulada: "
	cTitulo2 := "% - Margem de lucro acumulado: "
	cTitulo3 := "% - Margem de contribuição social acumulado: "
	
	If cTabela == "CN9"
		
		dbSelectArea( "CN9" )
		CN9->( dbSetOrder( 1 ) )
		If !CN9->( MsSeek( xFilial( "CN9" ) + cContrato ) )
		
			cContrato := ""
		
		EndIf
		
	ElseIf cTabela == "CND"
		
		dbSelectArea( "CND" )
		CN9->( dbSetOrder( 1 ) )
		If !CN9->( MsSeek( xFilial( "CND" ) + cContrato ) )
		
			cContrato := ""
		
		EndIf
		
	EndIf
	
	CursorArrow()
	
	oSize := FwDefSize():New( .F. /*lEnchoiceBar*/, .F. /*lAdvanced*/, /*nMinima*/, .T. /*lProporcao*/, .F. /*lLateralmente*/ )
	
	oSize:AddObject( "CABECALHO" /*cIdentificador*/, 100 /*nTamX*/, 80 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:AddObject( "RODAPE" /*cIdentificador*/,  100 /*nTamX*/, 20 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	
	oSize:lProp := .T.
	oSize:aMargins := { 3, 3, 3, 3 }
	
	oSize:Process()	
	
	oDlg1 := MsDialog():New( 200 /*[nTop*/, 100 /*nLeft*/, 600 /*nBottom*/,	490 /*nRight*/, "Margem Lucro" /*cCaption*/, /*uParam6*/, /*uParam7*/,;
		/*uParam8*/, /*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, /*uParam12*/, /*oWnd*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )
			
	oGroup1 := TGroup():New( 10 /*nTop*/, 10 /*nLeft*/, 195 /*nBottom*/, 185 /*nRight*/,;
		"% Totais"/*cLabel*/, oDlg1 /*oWnd*/, /*nClrText*/, /*nClrPane*/, .T. /*lPixel*/, /*uParam10*/ )		

	TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| "Período Calculado: " + DTOC( dDtIni ) + " até " + DTOC( dDtFim ) } /*bText*/,;
		oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )
	
	nLinha += 20

	If !Empty( cVendedor )
		
		TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| "Vendedor: "} /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )
		
		nLinha += 7
		
		TSay():New( nLinha /*nRow*/, 22 /*nCol*/, {|| SA3->A3_COD + " - " + SA3->A3_NOME } /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 25 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )

		nLinha += 15			
	
	EndIf

	If !Empty( cContrato )
	
		TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| "Código Contrato: " } /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )
		
		nLinha += 7

		TSay():New( nLinha /*nRow*/, 22 /*nCol*/, {|| CN9->CN9_NUMERO } /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 25 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )

		nLinha += 15				
	
	EndIf

	TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| cTitulo } /*bText*/,;
		oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
	
	nLinha += 7
	
	TSay():New( nLinha /*nRow*/, 22 /*nCol*/, {|| Transform( nTotal, "@E 999,999,999.9999" ) } /*bText*/,;
		oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 25 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
	
	nLinha += 7
	
	TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| cTitulo2 } /*bText*/,;
		oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
	
	nLinha += 7
	
	TSay():New( nLinha /*nRow*/, 22 /*nCol*/, {|| Transform( nValMed, "@E 999,999.9999" ) } /*bText*/,;
		oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 25 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )

	nLinha += 7
	
	If lPermissao
	
		TSay():New( nLinha /*nRow*/, 20 /*nCol*/, {|| cTitulo3 } /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
		
		nLinha += 7
		
		TSay():New( nLinha /*nRow*/, 22 /*nCol*/, {|| Transform( nValCom, "@E 999,999.9999" ) } /*bText*/,;
			oGroup1 /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_RED /*nClrText*/, CLR_WHITE /*nClrBack*/,;
			200 /*nWidth*/, 25 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
	
	EndIf
	
	oDlg1:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, {||} /*bValid*/, /*uParam6*/,;
		{||} /*bInit*/, /*uParam8*/, /*uParam9*/ )

Return

// ###################################################################################################################################################### //
//																																						  //
// AUTOR 		|	ARTHUR CORSO																								 						  //
// DATA 		|	23.02.2016																															  //
// FUNCAO		|	DOBOX()																																  //
// DESCRICAO	|	TELA DE PARAMETROS																										 			  //
// PARAM I		|	NULL																																  //
// PARAM II		|	NULL																																  //
// PARAM III	|	NULL																																  //
//																																						  //
// ###################################################################################################################################################### //
Static Function doBox()

	//Usar como modelo para Parambox().
    Local aRet := {}			  // Guarda retorno do formulario.
    Local aParambox := {}		  // Array com as pergiuntas.
    Local bOk := {||.T.}		  // Validacao dos campos informados.
    Local aButtons := {}		  // "Outras acoes"
    Local lCentered := .T.        // Posicionamento central, se falso, utilizar posicionamento nPosX e nPosY.
    Local nPosX := 0			  // PosX
    Local nPosY := 0			  // PosY
    Local oDlg := nil			  // Objeto que cria a janela.
    Local cLoad := ""             // Para iniciar com infos anteriores, botar nome arq aqui.
    Local lCanSave := .F.         // Se for usar cLoad, .T. para autorizar save.
    Local lUserSave := .F.	  	  // Se eh por usuario as ultimas infos (cLoad), se .F., Traz em branco.
    Local lRet := .F.			  // Confirma ou Cancela a Janela.
    //--------------------------------
    
    AADD( aParambox , { 1, "Vendedor ", Space(6), "@!", "", "SA3", ".T.", 6, .F. } )	// GET
    AADD( aParamBox , { 1, "Periodo De " , Ctod(Space(8)), "", "", "", "" , 50, .F.})	// DATA
    AADD( aParamBox , { 1, "Periodo Ate " , Ctod(Space(8)), "", "", "", "" , 50, .F.})	// DATA
      
    If Parambox( aParambox, "Margem de Lucro" /*Titulo da janela*/, @aRet, bOk, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
      
      aRet[1] := AllTrim(aRet[1])
	  
	EndIf

	AADD( aRet , lRet )

Return aRet