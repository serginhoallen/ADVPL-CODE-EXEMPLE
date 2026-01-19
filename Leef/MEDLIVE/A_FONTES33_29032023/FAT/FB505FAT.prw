#Include 'Protheus.ch'

/*/{Protheus.doc} FB505FAT
Construção da tela para o monitor de margens. Utilizando de abas para apresentar 4 views, uma por aba, sendo elas:
	Faturamento por Vendedor
	Faturamento por Produto
	Faturamento por Cliente
	Faturamento por Fabricante

@author Everson da Costa Almeida
@since 26/05/2016
@version 1.0
@return nil
/*/
User Function FB505FAT()
	Local aBntAdic := {} //botões do ações relacionadas
	Local bConfirma := {|| } //bloco do confirmar
	Local bCancela := {|| } //bloco do cancelar
	Local bInit := {|| } //bloco para abertura do MsDialog
	Local bValid := {|| } //bloco para validar MsDialog
	Local aCoord := {} //guarda as posições e dimensões dos objetos HEAD e BODY
	Local lLowered := .T.
	Local lRaised := .F.
	Local nCorFundo := SetTransparentColor( CLR_HGRAY, 80 )
	Local cCombo := "4"
	Local aItens := { "1=Código", "2=Loja", "3=Nome", "4=R$Total", "5=%Lucro", "6=R$Lucro", "7=%Contribuicao", "8=R$Contribuicao" }
	Local cChave := Space( 100 )
	
	Private _oEnchoice := nil
	Private _oSize := nil
	Private _oTela := nil
	Private _oHead := nil
	Private _oBody := nil
	Private _oFoot := nil
	Private _oBtnMulti := nil
	Private _oGrid := nil
	Private _oGroup := nil
	Private _oCombo := nil
	Private _oCpoPesq := nil
	Private _oButton := nil
	Private _nView := 1
	Private _aRet := { dDataBase, dDataBase, Space( TamSX3( "A3_COD" )[1] ), "ZZZZZZ" }
	Private _aDados := {}
	Private _nTotal := 0
	Private _nMargem := 0
	Private _nValMarg := 0
	Private _Contrib := 0
	Private _nValCont := 0
	
	_oSize := FwDefSize():New( .T. /*lEnchoiceBar*/ )
	_oSize:AddObject( "HEAD" /*cIdentificador*/, 100 /*nTamX*/, 20 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:AddObject( "BODY" /*cIdentificador*/, 100 /*nTamX*/, 70 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:AddObject( "FOOT" /*cIdentificador*/, 100 /*nTamX*/, 10 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:lProp := .T.
	_oSize:lLateral := .F.
	_oSize:aMargins := { 3, 3, 3, 3 }
	_oSize:Process()	
	
	_oTela := MsDialog():New( _oSize:aWindSize[1] /*nTop*/, _oSize:aWindSize[2] /*nLeft*/, _oSize:aWindSize[3] /*nBottom*/,;
		_oSize:aWindSize[4] /*nRight*/, "Monitor de Margens - FB505FAT" /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
		/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, /*uParam12*/, /*oWnd*/,	.T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, /*uParam17*/, /*lTransparent*/ )

	aCoord := { _oSize:GetDimension( "HEAD", "LININI" ),;
		_oSize:GetDimension( "HEAD", "COLINI" ),;
		_oSize:GetDimension( "HEAD", "LINEND" ),;
		_oSize:GetDimension( "HEAD", "COLEND" ),;
		_oSize:GetDimension( "HEAD", "XSIZE" ),;
		_oSize:GetDimension( "HEAD", "YSIZE" ) }
		
	_oHead := TPanel():New( aCoord[1] /*nRow*/, aCoord[2] /*nCol*/, "" /*cText*/, _oTela /*oWnd*/, nil /*oFont*/, .F. /*lCentered*/, /*uParam7*/,;
				CLR_BLACK /*nClrText*/, nCorFundo /*nClrBack*/, aCoord[5] /*nWidth*/, aCoord[6] /*nHeight*/, lLowered /*lLowered*/, lRaised /*lRaised*/ )

	 _oBtnMulti := TMultiBTN():New( 01, 01, "Faturamento: ", _oHead, {|x,y| fBrowse( y ) }, 200, 150, "", 0, "Tipo", 4 )
	 _oBtnMulti:SetFonts( "Tahoma", 16, "Tahoma", 10 )
	 _oBtnMulti:AddButton( "Vendedor" )
	 _oBtnMulti:AddButton( "Produto" )
	 _oBtnMulti:AddButton( "Cliente" )
	 _oBtnMulti:AddButton( "Fabricante" )
	
	_oGroup := TGroup():New( aCoord[1] /*nTop*/, aCoord[2] + 210 /*nLeft*/, ( aCoord[3] - ( aCoord[3] - aCoord[6] ) ) - 5 /*nBottom*/,;
		( aCoord[4] - ( aCoord[4] - aCoord[5] ) ) - 5  /*nRight*/, "    Pesquisa:    "/*cCaption*/,	_oHead /*oWnd*/, /*nClrText*/, /*nClrPane*/,;
		.T. /*lPixel*/, /*uParam10*/ )
	
	_oCombo := TComboBox():New( aCoord[1] + 10 /*nRow*/, aCoord[2] + 220 /*nCol*/, {|U| If( PCount() > 0, cCombo := U , cCombo ) } /*bSetGet*/,;
		aItens /*aItens*/, 100 /*nWidth*/, 50 /*nHeight*/, _oHead /*oWnd*/, /*uParam8*/, {|| fOrdena( cCombo ) } /*bChange*/, /*bValid*/,;
		/*nClrBack*/, /*nClrText*/, .T. /*lPixel*/, /*oFont*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
		/*uParam20*/, /*uParam21*/, /*cReadVar*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/ )

	_oCpoPesq := TGet():New( aCoord[1] + 25 /*nRow*/, aCoord[2] + 220 /*nCol*/, {|U| If( PCount() > 0, cChave := U, cChave ) } /*bSetGet*/,;
		_oHead /*oWnd*/, 100 /*nWidth*/, 12 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "cChave" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, "Pesquisa..." /*cPlaceHold*/ )
		
	_oButton := TButton():New( aCoord[1] + 10 /*nRow*/, aCoord[2] + 325 /*nCol*/, "Pesquisar"/*cCaption*/, _oHead /*oWnd*/,;
		{|| fPosiciona( cCombo, cChave ) } /*bAction*/, 60 /*nWidth*/, 30 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/,;
		/*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )				
	
	aCoord := { _oSize:GetDimension( "BODY", "LININI" ),;
		_oSize:GetDimension( "BODY", "COLINI" ),;
		_oSize:GetDimension( "BODY", "LINEND" ),;
		_oSize:GetDimension( "BODY", "COLEND" ),;
		_oSize:GetDimension( "BODY", "XSIZE" ),;
		_oSize:GetDimension( "BODY", "YSIZE" ) }

	_oBody := 	TPanel():New( aCoord[1] /*nRow*/, aCoord[2] /*nCol*/, "" /*cText*/, _oTela /*oWnd*/, nil /*oFont*/, .F. /*lCentered*/, /*uParam7*/,;
					CLR_BLACK /*nClrText*/, nCorFundo /*nClrBack*/, aCoord[5] /*nWidth*/, aCoord[6] /*nHeight*/, lLowered /*lLowered*/, lRaised /*lRaised*/ )
		
	fCriaGrid( 1 )//cria e alimenta o grid

	aCoord := { _oSize:GetDimension( "FOOT", "LININI" ),;
		_oSize:GetDimension( "FOOT", "COLINI" ),;
		_oSize:GetDimension( "FOOT", "LINEND" ),;
		_oSize:GetDimension( "FOOT", "COLEND" ),;
		_oSize:GetDimension( "FOOT", "XSIZE" ),;
		_oSize:GetDimension( "FOOT", "YSIZE" ) }
		
	_oFoot := TPanel():New( aCoord[1] /*nRow*/, aCoord[2] /*nCol*/, "" /*cText*/, _oTela /*oWnd*/, nil /*oFont*/, .F. /*lCentered*/, /*uParam7*/,;
		CLR_BLACK /*nClrText*/, nCorFundo /*nClrBack*/, aCoord[5] /*nWidth*/, aCoord[6] /*nHeight*/, lLowered /*lLowered*/, lRaised /*lRaised*/ )		
		
	_oTotal := TGet():New( 3 /*nRow*/, 5 /*nCol*/, {|U| If( PCount() > 0, _nTotal := U, _nTotal ) } /*bSetGet*/,;
		_oFoot /*oWnd*/, 50 /*nWidth*/, 10 /*nHeight*/, "@E 999,999,999.99" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_nTotal" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "TotalR$"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )

	_oMargem := TGet():New( 3 /*nRow*/, ( 55 + 20 ) /*nCol*/, {|U| If( PCount() > 0, _nMargem := U, _nMargem ) } /*bSetGet*/,;
		_oFoot /*oWnd*/, 50 /*nWidth*/, 10 /*nHeight*/, "@E 999.99" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_nMargem" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Lucro%"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
		
	_oValMarg := TGet():New( 3 /*nRow*/, ( 55 + 75 + 20 ) /*nCol*/, {|U| If( PCount() > 0, _nValMarg := U, _nValMarg ) } /*bSetGet*/,;
		_oFoot /*oWnd*/, 50 /*nWidth*/, 10 /*nHeight*/, "@E 999,999,999.99" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_nValMarg" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "LucroR$"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )

	_oContrib := TGet():New( 3 /*nRow*/, ( 55 + 150 + 20 )  /*nCol*/, {|U| If( PCount() > 0, _Contrib := U, _Contrib ) } /*bSetGet*/,;
		_oFoot /*oWnd*/, 50 /*nWidth*/, 10 /*nHeight*/, "@E 999.99" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_Contrib" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Contribuicao%"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )

	_oValCont := TGet():New( 3 /*nRow*/, ( 55 + 225 + 20 ) /*nCol*/, {|U| If( PCount() > 0, _nValCont := U, _nValCont ) } /*bSetGet*/,;
		_oFoot /*oWnd*/, 50 /*nWidth*/, 10 /*nHeight*/, "@E 999,999,999.99" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_nValCont" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "ContribuicaoR$"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )				

	AADD( aBntAdic, { "" /*cBitmap*/, {|| fParams() } /*bExec*/, "@Parametros" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar
	AADD( aBntAdic, { "" /*cBitmap*/, {|| U_FB607FAT( _nView, _aRet, _aDados ) } /*bExec*/, "@Planilha Analitica" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar
	AADD( aBntAdic, { "" /*cBitmap*/, {|| U_FB608FAT( _aDados, _nTotal, _nMargem, _nValMarg, _Contrib, _nValCont ) } /*bExec*/, "@Impressão" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar

	bConfirma := {|| _oTela:End() } //botão confirma do EnchoiceBar
	bCancela := {|| _oTela:End() } //botão cancela do Enchoicebar
	_oEnchoice := EnchoiceBar( _oTela /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
		/*nRecno */, /*cAlias */) //cria o EnchoiceBar, Ações Relacionadas

	bInit := {|| _oEnchoice }
	bValid := {|| .T. }

	_oTela:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )			

Return

/*/{Protheus.doc} fBrowse
 Destrói o objeto GRID para recriar ele de acordo com a seleção
@author Everson da Costa Almeida
@since 26/05/2016
@version 1.0
@param nY, numérico, índice do botão selecionado
@return nil, nulo
/*/
Static Function fBrowse( nY )

	_oCombo:Select( 4 )

	If nY <> _nView
	
		If nY == 1
		
			_aRet := { dDataBase, dDataBase, Space( TamSX3( "A3_COD" )[1] ), "ZZZZZZ" }
		
		ElseIf nY == 2
			
			_aRet := { dDataBase, dDataBase, Space( TamSX3( "B1_COD" )[1] ), "ZZZZZZZZZZZZZZZ" }
		
		ElseIf nY == 3
			
			_aRet := { dDataBase, dDataBase, Space( TamSX3( "A1_COD" )[1] ), Space( TamSX3( "A1_LOJA" )[1] ), "ZZZZZZ", "ZZ" }
		
		ElseIf nY == 4
	
			_aRet := { dDataBase, dDataBase, Space( TamSX3( "A2_COD" )[1] ), Space( TamSX3( "A2_LOJA" )[1] ), "ZZZZZZ", "ZZ" }
	
		EndIf
		
	Endif
	
	_nView := nY
	
	_oGrid:Hide()
	
	_oGrid := nil
	
	fCriaGrid( nY )

	_oTotal:Refresh()
	_oMargem:Refresh()		
	_oValMarg:Refresh()
	_oContrib:Refresh()
	_oValCont:Refresh()	

Return

/*/{Protheus.doc} fCriaGrid
 Destrói o objeto GRID para recriar ele de acordo com a seleção
@author Everson da Costa Almeida
@since 26/05/2016
@version 1.0
@param nOpcao, numérico, índice do botão selecionado
@return nil, nulo
/*/
Static Function fCriaGrid( nOpcao )
	Local aCoord := {}
	Local nI := 0
	
	Default nOpcao := 1

	aCoord := { _oSize:GetDimension( "BODY", "LININI" ),;
		_oSize:GetDimension( "BODY", "COLINI" ),;
		_oSize:GetDimension( "BODY", "LINEND" ),;
		_oSize:GetDimension( "BODY", "COLEND" ),;
		_oSize:GetDimension( "BODY", "XSIZE" ),;
		_oSize:GetDimension( "BODY", "YSIZE" ) }
	
	CURSORWAIT()
	
	_aDados := aClone( U_FB504FAT( nOpcao, _aRet, 1 ) )
	
	_nTotal := 0
	_nValMarg := 0
	_Contrib := 0
	_nValCont := 0
		
	For nI := 1 To Len( _aDados )
	
		_nTotal += _aDados[nI][4]
		
	Next nI
	
	For nI := 1 To Len( _aDados )
	
		_nValMarg += _aDados[nI][4] * ( _aDados[nI][5] / 100 )
		_nValCont += _aDados[nI][4] * ( _aDados[nI][7] / 100 )
		
	Next nI
	
	_nMargem := ( _nValMarg / _nTotal ) * 100
	_Contrib := ( _nValCont / _nTotal ) * 100
			
	CURSORARROW()

	_oGrid := TCBrowse():New( 5 /*nRow*/, 5 /*nCol*/, aCoord[5] - 13 /*nWidth*/, aCoord[6] - 13 /*nHeight*/, /*bLine*/, /*aHeaders*/,;
		/*aColSizes*/, _oBody /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, {|| U_FB506FAT( _nView, _aRet, _aDados, _oGrid:nAt ) } /*bLDblClick*/, /*bRClick*/,;
		/*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/, /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/,;
		/*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )

	_oGrid:AddColumn( TCColumn():New( "Código" /*cTitulo*/, {|| _aDados[_oGrid:nAt][1] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_COD" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "" /*cTitulo*/, {|| _aDados[_oGrid:nAt][2] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_LOJA" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| _aDados[_oGrid:nAt][3] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_NOME" )[1] + 200 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Total" /*cTitulo*/, {|| _aDados[_oGrid:nAt][4] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "F2_VALMERC" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "% Lucro" /*cTitulo*/, {|| _aDados[_oGrid:nAt][5] } /*bData*/, "@E 999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_MPERCS" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Lucro R$" /*cTitulo*/, {|| _aDados[_oGrid:nAt][6] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "F2_VALMERC" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "% Contribuição" /*cTitulo*/, {|| _aDados[_oGrid:nAt][7] } /*bData*/, "@E 999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_MPERCS" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Contribuição R$" /*cTitulo*/, {|| _aDados[_oGrid:nAt][8] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "F2_VALMERC" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)		
	
	_oGrid:SetArray( _aDados )
	_oGrid:Refresh()		

Return

/*/{Protheus.doc} fParams
 Cria a tela do parambox para definição dos parametros
@author Everson da Costa Almeida
@since 27/05/2016
@version 1.0
@return nil, nulo
/*/
Static Function fParams()
	//Local aRet := {}
	Local aParamBox := {}
	Local bOk := {|| .T. }
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosX := 0
	Local nPosY := 0
	Local oDlg := nil
	Local cLoad := ""
	Local lCanSave := .F.
	Local lUserSave := .F.
	Local lRet := .F.
	
	If _nView == 1	
	
		AADD( aParambox, { 1, "Data Base de", _aRet[1], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Data Base ate", _aRet[2], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Vendedor de", _aRet[3], "@!", "", "SA3", "", 50, .F. } )
		AADD( aParambox, { 1, "Vendedor ate", _aRet[4], "@!", "", "SA3", "", 50, .T. } )
		
	ElseIf _nView == 2
	
		AADD( aParambox, { 1, "Data Base de", _aRet[1], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Data Base ate", _aRet[2], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Produto de", _aRet[3], "@!", "", "SB1", "", 50, .F. } )
		AADD( aParambox, { 1, "Produto ate", _aRet[4], "@!", "", "SB1", "", 50, .T. } )	
	
	ElseIf _nView == 3

		AADD( aParambox, { 1, "Data Base de", _aRet[1], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Data Base ate", _aRet[2], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Cliente de", _aRet[3], "@!", "", "SA1", "", 50, .F. } )
		AADD( aParambox, { 1, "Loja de", _aRet[4], "@!", "", "", "", 50, .F. } )
		AADD( aParambox, { 1, "Cliente ate", _aRet[5], "@!", "", "SA1", "", 50, .T. } )
		AADD( aParambox, { 1, "Loja ate", _aRet[6], "@!", "", "", "", 50, .T. } )
	
	ElseIf _nView == 4
	
		AADD( aParambox, { 1, "Data Base de", _aRet[1], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Data Base ate", _aRet[2], "", "", "", "", 50, .T. } )
		AADD( aParambox, { 1, "Fabricante de", _aRet[3], "@!", "", "SA2", "", 50, .F. } )
		AADD( aParambox, { 1, "Loja de", _aRet[4], "@!", "", "", "", 50, .F. } )
		AADD( aParambox, { 1, "Fabricante ate", _aRet[5], "@!", "", "SA2", "", 50, .T. } )
		AADD( aParambox, { 1, "Loja ate", _aRet[6], "@!", "", "", "", 50, .T. } )	
	
	Endif
	
	If ParamBox( aParamBox, "Parametros", @_aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
				
		fBrowse( _nView )
		
	Endif	

Return

/*/{Protheus.doc} fOrdena
Realiza a ordenação de acordo com a seleção no combobox
podendo considerar os seguintes códigos : { "1=Código", "2=Nome", "3=Cliente", "4=R$Total", "5=%Margem", "6=R$Margem", "7=%Contribuicao", "8=R$Contribuicao" }
@author Everson da Costa Almeida
@since 01/06/2016
@version 1.0
@param cTipo, Caractere, flag de índice do combo 
@return nil, nulo
/*/
Static Function fOrdena( cTipo )
	Local nColuna := Val( cTipo )

	If nColuna > 3
	
		_aDados := ASORT( _aDados, , ,{|X,Y| X[nColuna] > Y[nColuna] } )
		
	Else
	
		_aDados := ASORT( _aDados, , ,{|X,Y| X[nColuna] < Y[nColuna] } )
	
	Endif
	
	_oGrid:nAt := 1	
	_oGrid:SetArray( _aDados )		
	_oGrid:Refresh()
	
Return

/*/{Protheus.doc} fOrdena
Pesquisa e posicionamento pela chave informada na coluna selecionada
{ "1=Código", "2=Nome", "3=Cliente", "4=R$Total", "5=%Margem", "6=R$Margem", "7=%Contribuicao", "8=R$Contribuicao" }
@author Everson da Costa Almeida
@since 01/06/2016
@version 1.0
@param cTipo, Caractere, flag de índice do combo 
@param cChave, Caractere, valor do campo do tipo Get para buscar no array de dados 
@return nil, nulo
/*/
Static Function fPosiciona( cTipo, cChave )
	Local nColuna := Val( cTipo )
	Local nPos := 0
	
	If nColuna < 4
		
		nPos := ASCAN( _aDados, {|X| AllTrim( cChave ) $ X[nColuna]  } )
	
	Endif
	
	If nPos == 0
		
		nPos := 1
	
	Endif
	
	_oGrid:nAt := nPos
	_oGrid:Refresh()

Return


