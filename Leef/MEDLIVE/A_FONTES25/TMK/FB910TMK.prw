#Include 'Protheus.ch'

/*/{Protheus.doc} FB910TMK
Utilizado para centralizar as chamdas para validações de outras rotinas
Para a grade de dados que receberá os itens do orçamento rápido
@type function
@author Everson da Costa Almeida
@since 02/08/2017
@version 1.0
@return lRet, retorno lógico
/*/
User Function FB910TMK( cCampo, nTipo, lDel )
	Local aArea := GetArea()
	Local nLinha := _oGdSUB:nAt
	Local nQuant := 0
	Local nPreco := 0
	Local cTexto := ""
	Local cCodCli := _oCodCli:cText
	Local cLojaCli := _oLojaCli:cText
	Local nMargem := 0
	Local cTES := ""
	Local cOperacao := ""
	Local nI := 0 
	Default cCampo := ""
	Default lDel := .F.
	
	//validação para exclusão de linha
	//somente faço a atualização do total, sem validações
	//If lDel
	
	
	if lDel
	
		If !_oGdSUB:aCols[nLinha][Len( _oGdSUB:aHeader ) + 1]
			//alert("subtraindo 910")
			FreeObj( _oTotal )
			_nTotal -= GdFieldGet( "UBVLRITEM", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
			_oTotal	:= TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
			_oTotal:Align := CONTROL_ALIGN_RIGHT

		
		Else
			//alert("somando 910")
			FreeObj( _oTotal )
			_nTotal += GdFieldGet( "UBVLRITEM", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
			_oTotal	:= TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
			_oTotal:Align := CONTROL_ALIGN_RIGHT
		
		Endif
		
		Return .T.
	
	Endif
	
	//ntipo == 1 - gatilho ; 2 - valida	
	
	If Empty( cCampo ) //valida linha
		
		If GDFieldGet( "UBVRUNIT", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols ) <= 0
			
			RestArea( aArea )
			
			Return .F.
			
		ElseIf GDFieldGet( "UBQUANT", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols ) <= 0
			
			RestArea( aArea )
			
			Return .F.
			
		ElseIf Empty( GDFieldGet( "UBPRODUTO", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols  ) )
			
			RestArea( aArea )
			
			Return .F.
			
		Endif
		
	ElseIf cCampo == "UBPRODUTO"
		
		If nTipo == 1 //gatilho				
			
			fPesquisa( "" )
			
			cProduto := GDFieldGet( "UBPRODUTO", nLinha, .T. )
			
			SB1->( dbSetOrder( 1 ) )
			SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )
			
			cTES 		:= MaTesInt( 2, "01", cCodCli, cLojaCli, "C", cProduto )
			nQuant 		:= SB1->B1_QE
			nPreco 		:= U_GeraPreco()
			
			GdFieldPut( "UBDESCRI",		SB1->B1_DESC			, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBQUANT",		nQuant					, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )			
			GdFieldPut( "UBOPER", 		"01"					, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBTES",  		cTES					, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBPROMO",  	""						, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBVRUNIT",  	nPreco					, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			
			//Alert("Aqui 2")	
			nMargem := U_FB904TMK( "FB501TMK", "1", nLinha, cProduto, nPreco, nQuant, cTES,	dDataBase, cCodCli, cLojaCli )
			
			GdFieldPut( "UBVLRITEM", nQuant * nPreco, 	nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBMPLUCRO", nMargem, 			nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )		
			
			fPesquisa( _cChave )	
			SB1->( dbGoTo( _nRecno ) )
			
			RestArea( aArea )
			
			Return .T.
			
		ElseIf nTipo == 2 //validacampo
			
			fPesquisa( "" )
			
			cProduto := GDFieldGet( "UBPRODUTO", nLinha, .T. )
			
			SB1->( dbSetOrder( 1 ) )
			If !SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )

				fPesquisa( _cChave )	
				SB1->( dbGoTo( _nRecno ) )
				
				RestArea( aArea )
				
				Return .F.
				
			Endif
			
		Endif
		
	ElseIf cCampo == "UBQUANT"
		
		If nTipo == 1//gatilho
			
			nQuant := GDFieldGet( "UBQUANT", nLinha, .T. )
			nPreco := GDFieldGet( "UBVRUNIT", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
			
			GdFieldPut( "UBVLRITEM", nQuant * nPreco, nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			
			
			//após atualizar a quantidade total da linha, calculo o total de toda a cotação
			_nTotal := 0
			For nI := 1 To Len( _oGdSUB:aCols )			
				
				//faço teste para identificar em que linha estou posicionando
				//assim capturo de forma correta o valor que está sendo tratado
				If nI == nLinha

					nQuant := GDFieldGet( "UBQUANT",  nLinha, .T. )
					nPreco := GDFieldGet( "UBVRUNIT", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )				
				
				Else
				
					nQuant := GDFieldGet( "UBQUANT",  nI, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
					nPreco := GDFieldGet( "UBVRUNIT", nI, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
				
				
				Endif
				//_nTotal += nQuant * nPreco
				
				if gdDeleted(nLinha, _oGdSUB:aHeader, _oGdSUB:aCols)
					//alert("subtraindo")
					_nTotal -= nQuant * nPreco
				else 
					//alert("somando")
					_nTotal += nQuant * nPreco
				endif
			
			Next nI

			FreeObj( _oTotal )
			_oTotal	:= TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
			_oTotal:Align := CONTROL_ALIGN_RIGHT
			
			RestArea( aArea )
			
			Return .T.
			
		ElseIf nTipo == 2//validação
			
			fPesquisa( "" )
			
			cProduto 	:= GDFieldGet( "UBPRODUTO", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols  )
			nQuant 		:= GDFieldGet( "UBQUANT", nLinha, .T. )
			
			SB1->( dbSetOrder( 1 ) )
			SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )
			
			If SB1->B1_QE > 0
				
				nQuant := GDFieldGet( "UBQUANT", nLinha, .T. )
				
				If nQuant % SB1->B1_QE <> 0
					
					lRet := .F.
					
					While .T.
						
						If nQuant < 0
							
							cTexto += " 0"
							
							Exit
							
						Endif
						
						If nQuant % SB1->B1_QE <> 0
							
							nQuant --
							
						Else
							
							cTexto += " " + cValToChar( nQuant )
							
							Exit
							
						Endif
						
					End
					
					nQuant := int( GDFieldGet( "UBQUANT", nLinha, .T. ) )
					
					While .T.
						
						If nQuant < 0
							
							Exit
							
						Endif
						
						If nQuant % SB1->B1_QE <> 0
							
							nQuant ++
							
						Else
							
							cTexto += " e " + cValToChar( nQuant )
							
							Exit
							
						Endif
						
					End
					
					MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + cTexto, "Atenção!!![FB910TMK]" )

					fPesquisa( _cChave )	
					SB1->( dbGoTo( _nRecno ) )
					
					RestArea( aArea )
					
					Return .F.
					
				Endif
				
			Endif
			
		Endif
		
	ElseIf cCampo == "UBVRUNIT"
		
		If nTipo == 1//gatilho

			nPreco 		:= GDFieldGet( "UBVRUNIT", 	nLinha, .T. )
			nQuant 		:= GDFieldGet( "UBQUANT",	nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
			cProduto 	:= GDFieldGet( "UBPRODUTO", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols  )	
			cTES 		:= GDFieldGet( "UBTES", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols  )

			fPesquisa( "" )

			SB1->( dbSetOrder( 1 ) )
			SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )			
			//Alert("Aqui 3")	
			//Alert(cTes)
			nMargem := U_FB904TMK( "FB501TMK", "1", nLinha, cProduto, nPreco, nQuant, cTES,	dDataBase, cCodCli, cLojaCli )
			
			GdFieldPut( "UBVLRITEM", nQuant * nPreco, 	nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			GdFieldPut( "UBMPLUCRO", nMargem, 			nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
			
			//após atualização dos campos, realizo o calculo da totalização da cotação
			_nTotal := 0
			For nI := 1 To Len( _oGdSUB:aCols )
			
				If nI == nLinha
				
					nPreco 		:= GDFieldGet( "UBVRUNIT", 	nLinha, .T. )
					nQuant 		:= GDFieldGet( "UBQUANT",	nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )				
				
				Else
				
					nQuant := GDFieldGet( "UBQUANT",  nI, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
					nPreco := GDFieldGet( "UBVRUNIT", nI, .F., _oGdSUB:aHeader, _oGdSUB:aCols )			
				
				Endif
			
				//_nTotal += nQuant * nPreco
				
				if gdDeleted(nLinha, _oGdSUB:aHeader, _oGdSUB:aCols)
					//alert("subtraindo")
					_nTotal -= nQuant * nPreco
				else 
					//alert("somando")
					_nTotal += nQuant * nPreco
				endif
			
			Next nI

			FreeObj( _oTotal )
	
			fPesquisa( _cChave )	
			SB1->( dbGoTo( _nRecno ) )			
			
			_oTotal	:= TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
			_oTotal:Align := CONTROL_ALIGN_RIGHT			
			
			RestArea( aArea )
			
			Return .T.
		
		Else
	
			Return .T.
			
		Endif
	
	ElseIf cCampo == "UBOPER"
	
		If nTipo == 1//gatilho

			fPesquisa( "" )

			SB1->( dbSetOrder( 1 ) )
			SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )
		
			cOperacao := GDFieldGet( "UBOPER", 	nLinha, .T. )
			cTES := MaTesInt( 2, cOperacao, cCodCli, cLojaCli, "C", cProduto )
			GdFieldPut( "UBTES", cTES, 	nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )

			fPesquisa( _cChave )	
			SB1->( dbGoTo( _nRecno ) )

			RestArea( aArea )
			
			Return .T.
		
		Else
				
		
		Endif
	
		
	Endif
	
	RestArea( aArea )
	
Return .T.

/*/{Protheus.doc} fPesquisa
Pesquisa para busca de produtos e classe/subclasse
@type function
@author Everson da Costa Almeida
@since 14/08/2017
@version 1.0
@return nil, nulo
@example
(examples)
(links_or_references)
@obs
/*/
Static Function fPesquisa( _cChave )
	//há uma rotina igual em FB910TMK para acertar posicionamentos
	If _oTipo:nAt == 1
		
		SB1->( dbSetFilter( {|| &( "@B1_MDESCCL + B1_DESCSCL LIKE '%" + AllTrim( _cChave ) + "%'" ) }, "@B1_MDESCCL + B1_DESCSCL LIKE '%" + AllTrim( _cChave ) + "%'" ) )
		   
		SB1->( dbGoTop() )
		
	Elseif _oTipo:nAt == 2
		
		SB1->( dbSetFilter( {|| &( "@B1_DESC LIKE '%" + AllTrim( _cChave ) + "%'" ) }, "@B1_DESC LIKE '%" + AllTrim( _cChave ) + "%'" ) )
		   
		SB1->( dbGoTop() )
		
	Else
	
		SB1->( dbSetFilter( {|| &( "@B1_COD LIKE '%" + AllTrim( _cChave ) + "%'" ) }, "@B1_COD LIKE '%" + AllTrim( _cChave ) + "%'" ) )
		   
		SB1->( dbGoTop() )		
		
	Endif
	
	_oGdSB1:DrawSelect()
	_oGdSB1:Refresh()
	
Return
