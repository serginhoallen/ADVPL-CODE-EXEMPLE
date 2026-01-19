#Include 'Protheus.ch'

/*/{Protheus.doc} FB506FAT
Tela para visualização do analítico do Monitor de Margens

@author Everson da Costa Almeida
@since 26/05/2016
@version 1.0
@param nView, numérico, identifica a View selecionada(1-Vendedor;2-Produto;3-Cliente;4-Fabricante)
@param aParams, Array de dados, Parametros utilizados para filtros de dados
@param nLinha, numérico, identifica o registro referencia para busca dos dados analíticos

@return nil
/*/
User Function FB506FAT( nView, aParams, aView, nLinha )
	Local aBntAdic := {} //botões do ações relacionadas
	Local bConfirma := {|| } //bloco do confirmar
	Local bCancela := {|| } //bloco do cancelar
	Local bInit := {|| } //bloco para abertura do MsDialog
	Local bValid := {|| } //bloco para validar MsDialog
	Local aCoord := {} //guarda as posições e dimensões dos objetos HEAD e BODY
	Local lLowered := .T.
	Local lRaised := .F.
	Local nCorFundo := SetTransparentColor( CLR_HGRAY, 80 )	
	Local aDados := {}	
	Local oAnalitic := nil
	Local oPainel := nil 
	Local oSize := nil
	Local oTela := nil
	Local nColuna := 0
	
	aParams[3] := aView[nLinha][1]
	aParams[4] := aView[nLinha][1]
	
	If nView > 2
		
		aParams[3] := aView[nLinha][1]
		aParams[4] := aView[nLinha][2]
		aParams[5] := aView[nLinha][1]
		aParams[6] := aView[nLinha][2]
		
	Endif
	
	aDados := aClone( U_FB504FAT( nView, aParams, 2 ) )//analitico
	
	//U_SHOWARRAY( aDados )
	
	oSize := FwDefSize():New( .F. /*lEnchoiceBar*/ )
	oSize:AddObject( "BODY" /*cIdentificador*/, 90 /*nTamX*/, 90 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	oSize:lProp := .T.
	oSize:lLateral := .F.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()	
	
	oTela := MsDialog():New( oSize:aWindSize[1] /*nTop*/, oSize:aWindSize[2] /*nLeft*/, oSize:aWindSize[3] /*nBottom*/,;
		oSize:aWindSize[4] /*nRight*/, "Analitico - FB506FAT" /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
		nOr(WS_VISIBLE,WS_POPUP)/*uParam9*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, /*uParam12*/, /*oWnd*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, /*uParam17*/, /*lTransparent*/ )	

	aCoord := { oSize:GetDimension( "BODY", "LININI" ),;
		oSize:GetDimension( "BODY", "COLINI" ),;
		oSize:GetDimension( "BODY", "LINEND" ),;
		oSize:GetDimension( "BODY", "COLEND" ),;
		oSize:GetDimension( "BODY", "XSIZE" ),;
		oSize:GetDimension( "BODY", "YSIZE" ) }
		
	oPainel := TPanel():New( aCoord[1] /*nRow*/, aCoord[2] /*nCol*/, "" /*cText*/, oTela /*oWnd*/, nil /*oFont*/, .F. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, nCorFundo /*nClrBack*/, aCoord[5] /*nWidth*/, aCoord[6] /*nHeight*/, lLowered /*lLowered*/, lRaised /*lRaised*/ )
			
	oAnalitic := TCBrowse():New( 10 /*nRow*/, 10 /*nCol*/, aCoord[5] - 25 /*nWidth*/, aCoord[6] - 20 /*nHeight*/, /*bLine*/, /*aHeaders*/,;
		/*aColSizes*/, oPainel /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/,;
		/*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/, /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/,;
		/*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )	
	
	oAnalitic:AddColumn( TCColumn():New( "Nota Fiscal" /*cTitulo*/, {|| aDados[oAnalitic:nAt][1] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "D2_DOC" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	oAnalitic:AddColumn( TCColumn():New( "Série" /*cTitulo*/, {|| aDados[oAnalitic:nAt][2] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "D2_SERIE" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	oAnalitic:AddColumn( TCColumn():New( "Item" /*cTitulo*/, {|| aDados[oAnalitic:nAt][3] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "D2_ITEM" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Vendedor" /*cTitulo*/, {|| aDados[oAnalitic:nAt][4] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| aDados[oAnalitic:nAt][5] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)		

	oAnalitic:AddColumn( TCColumn():New( "Pedido" /*cTitulo*/, {|| aDados[oAnalitic:nAt][6] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C5_NUM" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)			

	oAnalitic:AddColumn( TCColumn():New( "Item PV" /*cTitulo*/, {|| aDados[oAnalitic:nAt][7] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_ITEM" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)	

	oAnalitic:AddColumn( TCColumn():New( "Cliente" /*cTitulo*/, {|| aDados[oAnalitic:nAt][8] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A1_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Loja" /*cTitulo*/, {|| aDados[oAnalitic:nAt][9] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A1_LOJA" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| aDados[oAnalitic:nAt][10] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A1_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Produto" /*cTitulo*/, {|| aDados[oAnalitic:nAt][11] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Prod Fabricante" /*cTitulo*/, {|| aDados[oAnalitic:nAt][12] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	oAnalitic:AddColumn( TCColumn():New( "Descricao" /*cTitulo*/, {|| aDados[oAnalitic:nAt][13] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_DESC" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Grupo" /*cTitulo*/, {|| aDados[oAnalitic:nAt][14] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	oAnalitic:AddColumn( TCColumn():New( "Descricao" /*cTitulo*/, {|| aDados[oAnalitic:nAt][15] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_DESC" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)			
	
	oAnalitic:AddColumn( TCColumn():New( "Fabricante" /*cTitulo*/, {|| aDados[oAnalitic:nAt][16] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A2_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Loja" /*cTitulo*/, {|| aDados[oAnalitic:nAt][17] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A2_LOJA" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| aDados[oAnalitic:nAt][18] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A2_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Quantidade" /*cTitulo*/, {|| aDados[oAnalitic:nAt][19] } /*bData*/, "@E 999,999.99999" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_QTDVEN" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)	

	oAnalitic:AddColumn( TCColumn():New( "Preço Unitario" /*cTitulo*/, {|| aDados[oAnalitic:nAt][20] } /*bData*/, "@E 999,999,999.99999" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_PRCVEN" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "Total" /*cTitulo*/, {|| aDados[oAnalitic:nAt][21] } /*bData*/, "@E 999,999,999.99999" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "F2_VALMERC" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "% Lucro" /*cTitulo*/, {|| aDados[oAnalitic:nAt][22] } /*bData*/, "@E 999.99999" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_MPERCS" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "% Contribuição" /*cTitulo*/, {|| aDados[oAnalitic:nAt][23] } /*bData*/, "@E 999.99999" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_MPERCS" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)	

	oAnalitic:AddColumn( TCColumn():New( "TES" /*cTitulo*/, {|| aDados[oAnalitic:nAt][24] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_TES" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:AddColumn( TCColumn():New( "CFOP" /*cTitulo*/, {|| aDados[oAnalitic:nAt][25] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_CF" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	oAnalitic:SetArray( aDados )
	oAnalitic:Refresh()

	bInit := {|| }
	bValid := {|| .T. }

	oTela:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )		

Return






