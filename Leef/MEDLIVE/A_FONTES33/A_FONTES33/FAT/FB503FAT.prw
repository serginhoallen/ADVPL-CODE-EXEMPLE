// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : FB503FAT
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 12/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Tela para monitoramento de posição de Pedidos de Venda
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +

//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "TopConn.ch"
#Include "Protheus.ch"
User Function FB503FAT()
	Private _oTela := nil
	Private _cPedido := Space( TAMSX3( "C5_NUM" )[1] )
	Private _cTipoData := "2"
	Private _dDataIni := dDataBase
	Private _dDataFim := dDataBase
	Private _aPedidos := {}
	Private _aItens := {}
	Private _aDados := {}
	Private _aDados2 := {}
	Private _aDadosAux := {}
	Private _oEnchoice := nil //objeto que instancia a EnchoiceBar(ações relacionadas)	
	Private _oSize := nil //guarda as dimensões calculadas
	Private _oScroll1 := nil
	Private _oScroll2 := nil
	Private _oGrpParam := nil
	Private _oAtualiza := nil
	Private _oPesquisa := nil	
	Private _oPedido := nil
	Private _oDataIni := nil
	Private _oDataFim := nil
	Private _oAberto := nil
	Private _lAberto := .F.
	Private _oData := nil
	Private _oFolder := nil
	Private _oGrid := nil
	Private _oGridItem := nil
	Private _oCodigo := nil
	Private _oTotal := nil
	Private _nTotal := 0	
	Private _oTotal1 := nil
	Private _nTotal1 := 0	
	Private _oTotal2 := nil
	Private _nTotal2 := 0
	Private _oTotal3 := nil
	Private _nTotal3 := 0	
	Private _oTotal4 := nil
	Private _nTotal4 := 0	
	Private _oTotal5 := nil
	Private _nTotal5 := 0	
	Private _oTotal6 := nil
	Private _nTotal6 := 0		
	Private _aAbas := { "Geral", "Carteira", "Blq. Regras", "Blq. Credito", "Blq. Estoque", "Aguard. Separação", "Em Separação", "Aguard. Conferencia", "Conferencia", "Aguard. Faturamento", "Aguard. Expedição", "Expedido" }			
	
	fTela()

Return


// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fTela
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 12/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Montagem da tela de fundo
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | Objeto que será atualizado dentro da função(tela principal)
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fTela()
	Local aBntAdic := {} //botões do ações relacionadas
	Local bConfirma := {|| } //bloco do confirmar
	Local bCancela := {|| } //bloco do cancelar
	Local bInit := {|| } //bloco para abertura do MsDialog
	Local bValid := {|| } //bloco para validar MsDialog
	Local aCoord := {} //guarda as posições e dimensões dos objetos HEAD e BODY
	
	_oSize := FwDefSize():New( .T. /*lEnchoiceBar*/ )
	_oSize:AddObject( "LEFT" /*cIdentificador*/, 15 /*nTamX*/, 100 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:AddObject( "RIGHT" /*cIdentificador*/, 85 /*nTamX*/, 100 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:lProp := .T.
	_oSize:lLateral := .T.
	_oSize:aMargins := { 3, 3, 3, 3 }
	_oSize:Process()

	_oTela := MsDialog():New( _oSize:aWindSize[1] /*nTop*/, _oSize:aWindSize[2] /*nLeft*/, _oSize:aWindSize[3] /*[nBottom*/,;
		_oSize:aWindSize[4] /*nRight*/, "Posição dos Pedidos - FB503FAT" /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
		/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, /*uParam12*/, /*oWnd*/,;
		.T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )
		
	aCoord := { _oSize:GetDimension( "LEFT", "LININI" ),;
		_oSize:GetDimension( "LEFT", "COLINI" ),;
		_oSize:GetDimension( "LEFT", "LINEND" ),;
		_oSize:GetDimension( "LEFT", "COLEND" ),;
		_oSize:GetDimension( "LEFT", "XSIZE" ),;
		_oSize:GetDimension( "LEFT", "YSIZE" ) }
		
	fLeft( aCoord )

	aCoord := { _oSize:GetDimension( "RIGHT", "LININI" ),;
		_oSize:GetDimension( "RIGHT", "COLINI" ),;
		_oSize:GetDimension( "RIGHT", "LINEND" ),;
		_oSize:GetDimension( "RIGHT", "COLEND" ),;
		_oSize:GetDimension( "RIGHT", "XSIZE" ),;
		_oSize:GetDimension( "RIGHT", "YSIZE" ) }
		
	fRight( aCoord )
		
	AADD( aBntAdic, { "" /*cBitmap*/, {|| Alert( "Função" ) } /*bExec*/, "Alert" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar

	bConfirma := {|| _oTela:End() } //botão confirma do EnchoiceBar

	bCancela := {|| _oTela:End() } //botão cancela do Enchoicebar

	_oEnchoice := EnchoiceBar( _oTela /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
		/*nRecno */, /*cAlias */) //cria o EnchoiceBar, Ações Relacionadas

	bInit := {|| _oEnchoice }

	bValid := {|| .T. }

	_oTela:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )		

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fLeft
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 12/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Montagem do grupo de parametros
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | Array com os dados de posição e dimensão
//    2     | 
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fLeft( aCoord )
	Local aItemTipo := { "1=Pedidos de Venda" }
	Local aItemData := { "1=Emissão", "2=Entrega" }	
	Local cCodigo := Space( TamSX3( "C5_NUM" )[1] )
	
	//grupo parametros
	_oGrpParam := TGroup():New( aCoord[1] /*nTop*/, aCoord[2] /*nLeft*/, aCoord[3] /*nBottom*/, aCoord[4] /*nRight*/, "Parametros" /*cCaption*/,;
		_oTela /*oWnd*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrPane*/, .T. /*lPixel*/, /*uParam10*/ ) 
	
	_oScroll1 := TScrollBox():New( _oGrpParam /*oWnd*/, aCoord[1] + 10 /*nTop*/, aCoord[2] + 3 /*nLeft*/, aCoord[3] / 2 /*nHeight*/, aCoord[4] - 10 /*nWidth*/,;
		.T. /*lVertical*/, .T. /*lHorizontal*/, .T. /*lBorder*/ )		
		
	_oAtualiza := TButton():New( 2 /*nRow*/, 2 /*nCol*/, "Atualiza" /*cCaption*/, _oScroll1 /*oWnd*/, {|| fAtualiza() } /*bAction*/, aCoord[5] - 27 /*nWidth*/,;
		20 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )

	_oData := TComboBox():New( 25 /*nRow*/, 2 /*nCol*/, {|U| If( PCount() > 0, _cTipoData := U, _cTipoData ) } /*bSetGet*/, aItemData /*nItens*/,;
		70 /*nWidth*/, 20 /*nHeight*/, _oScroll1 /*oWnd*/, /*uParam8*/, /*bChange*/, /*bValid*/, /*nClrBack*/, /*nClrText*/, .T. /*lPixel*/,;
		/*oFont*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/, /*uParam20*/, /*uParam21*/, "_cTipoData" /*cReadVar*/,;
		/*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/  )
		
	_oAberto := TCheckBox():New( 42 /*nRow*/, 2 /*nCol*/, "Somente em Aberto" /*cCaption*/, {|| _lAberto } /*bSetGet*/,;
		_oScroll1 /*oDlg*/, 60 /*nWidth*/, 10 /*nHeight*/, /*uParam8*/, {|| _lAberto := Iif( _lAberto, .F., .T. ) } /*bLClicked*/, /*oFont*/, /*bValid*/, /*nClrText*/, /*nClrPane*/, /*uParam14*/,;
		.T. /*lPixel*/, /*cMsg*/, /*uParam17*/, /*bWheadmin	n*/ )		
				
	_oPedido := TGet():New( 57 /*nRow*/, 2 /*nCol*/, {|U| If( PCount() > 0, _cPedido := U, _cPedido ) } /*bSetGet*/, _oScroll1 /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "SC5" /*F3*/,;
		"_cPedido" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .T. /*lHasButton*/, .F. /*lNoButton*/, /*??????*/, "Pedido" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )

	_oDataIni := TGet():New( 82 /*nRow*/, 2 /*nCol*/, {|U| If( PCount() > 0, _dDataIni := U, _dDataIni ) } /*bSetGet*/, _oScroll1 /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/, /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_dDataIni" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .T. /*lHasButton*/, .F. /*lNoButton*/, /*??????*/, "Data Inicial" /*[cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )	

	_oDataFim := TGet():New( 107 /*nRow*/, 2 /*nCol*/, {|U| If( PCount() > 0, _dDataFim := U, _dDataFim ) } /*bSetGet*/, _oScroll1 /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/, /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_dDataFim" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .T. /*lHasButton*/, .F. /*lNoButton*/, /*??????*/, "Data Final" /*[cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )

	_oScroll2 := TScrollBox():New( _oGrpParam /*oWnd*/, aCoord[3] / 2 + 25  /*nTop*/, aCoord[2] + 3 /*nLeft*/, 60 /*nHeight*/, aCoord[4] - 10 /*nWidth*/,;
		.T. /*lVertical*/, .T. /*lHorizontal*/, .T. /*lBorder*/ )

	_oPesquisa := TButton():New( 2 /*nRow*/, 2 /*nCol*/, "Pesquisa" /*cCaption*/, _oScroll2 /*oWnd*/, {|| fPesquisa( cCodigo ) } /*bAction*/, aCoord[5] - 27 /*nWidth*/,;
		20 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )

	_oCodigo := TGet():New( 25 /*nRow*/, 2 /*nCol*/, {|U| If( PCount() > 0, cCodigo := U, cCodigo ) } /*bSetGet*/, _oScroll2 /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/,;
		"cCodigo" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .T. /*lHasButton*/, .F. /*lNoButton*/, /*??????*/, "Numero Pedido" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )		
							 		

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fRight
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 13/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Montagem do grupo de Folders com Grades
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | Array com os dados de posição e dimensão
//    2     | 
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fRight( aCoord )

	_aPedidos := {}
	
	_aItens := {}
	
	fConsulta()	

	_oFolder := TFolder():New( aCoord[1] /*nTop*/, aCoord[2] /* nLeft*/, _aAbas /*aPrompts*/, /* aDialogs*/, _oTela /* oWnd*/,;
		1 /*nOption*/, CLR_GREEN /*nClrFore*/, CLR_GREEN /* nClrBack*/, .T. /*lPixel*/, /*uParam10*/, aCoord[5] /*nWidth*/, aCoord[6] /*nHeight*/,;
		/*cMsg*/, /*uParam14*/ )
		
	_oFolder:bChange:={|| fGrades( aCoord ), fChange( _oGrid:aArray[_oGrid:nAt][2], 1 ), fMediaSC6() }
	
	fGrades( aCoord )					

Return


// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fGrades
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 13/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | Array com os dados de posição e dimensão
//    2     | 
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fGrades( aCoord )
	
	CURSORWAIT()
	
	//_nTotal5 := 0
	_nTotal6 := 0	
	
	_oGrid := nil
	_oGridItem := nil
	
	_oGrid := TCBrowse():New( 5 /*nRow*/, 5 /*nCol*/, aCoord[5] - 10 /*nWidth*/, aCoord[6] / 4 /*nHeight*/, /*bLine*/, /*aHeaders*/,;
		/*aColSizes*/, _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/,;
		/*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/, "SC5" /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/,;
		/*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )

	_oGrid:AddColumn( TCColumn():New( "" /*cTitulo*/, {|| fDescStat( _aDados[_oGrid:nAt][1] ) } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, 40 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Pedido" /*cTitulo*/, {|| _aDados[_oGrid:nAt][2] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C5_NUM" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Entrega" /*cTitulo*/, {|| _aDados[_oGrid:nAt][3] } /*bData*/, /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C5_FECENT" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Cliente / Loja" /*cTitulo*/, {|| _aDados[_oGrid:nAt][4] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "A1_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Vendedor" /*cTitulo*/, {|| _aDados[_oGrid:nAt][5] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "A3_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Transp." /*cTitulo*/, {|| _aDados[_oGrid:nAt][6] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "A4_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Emissao" /*cTitulo*/, {|| _aDados[_oGrid:nAt][7] } /*bData*/, /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C5_EMISSAO" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)		
	
	fPedidos()
	
	_oGrid:SetArray( _aDados )
	_oGrid:Refresh()
	_oGrid:bChange := {|| ( fChange( _oGrid:aArray[_oGrid:nAt][2] ), fMediaSC6() ) }
	
	_oGridItem := TCBrowse():New( aCoord[6] / 4 + 10 /*nRow*/, 5 /*nCol*/, aCoord[5] - 10 /*nWidth*/, aCoord[6] * 0.4 /*nHeight*/, /*bLine*/, /*aHeaders*/,;
		/*aColSizes*/, _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/,;
		/*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/, /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/,;
		/*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )	

	_oGridItem:AddColumn( TCColumn():New( "" /*cTitulo*/, {|| fDescStat( _aDados2[_oGridItem:nAt][1] ) } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, 40 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "Item" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][2] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C6_ITEM" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
		
	_oGridItem:AddColumn( TCColumn():New( "Produto" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][3] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "B1_DESC" )[1] + 100 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "UM" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][4] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "B1_UM" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "Quantidade" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][5] } /*bData*/, X3PICTURE( "C6_QTDVEN" ) /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_QTDVEN" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "Preço" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][6] } /*bData*/, X3PICTURE( "C6_PRCVEN" ) /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_PRCVEN" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "Valor Total" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][7] } /*bData*/, X3PICTURE( "C6_VALOR" ) /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_VALOR" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGridItem:AddColumn( TCColumn():New( "Margem de Lucro" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][8] } /*bData*/,  X3PICTURE( "C6_MPLUCRO" ) /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C6_MPLUCRO" )[1] + 20 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)			
		
	_oGridItem:AddColumn( TCColumn():New( "Nota Fiscal" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][9] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "C6_NOTA" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
		
	_oGridItem:AddColumn( TCColumn():New( "Class. Fiscal" /*cTitulo*/, {|| _aDados2[_oGridItem:nAt][11] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, /*cAlinhamento*/, TamSX3( "F4_CF" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)					
	
	fItens( _aDados[1][2] )	
	_oGridItem:SetArray( _aDados2 )
	_oGridItem:Refresh()
			
	_oTotal2 := TGet():New( aCoord[6] * 0.7 /*nRow*/, 6 /*nCol*/, {|U| If( PCount() > 0, _nTotal2 := U, _nTotal2 ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal2" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, "Status - Total Itens" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )			

	_oTotal := TGet():New( aCoord[6] * 0.7 + 25 /*nRow*/, 6 /*nCol*/, {|U| If( PCount() > 0, _nTotal := U, _nTotal ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, "Status - Total Pedidos" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )

	_oTotal4 := TGet():New( ( aCoord[6] * 0.7 ) /*nRow*/, 100 /*nCol*/, {|U| If( PCount() > 0, _nTotal4 := U, _nTotal4 ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParaom15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal4" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, "PV - Total Itens" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )
						
	_oTotal5 := TGet():New( ( aCoord[6] * 0.7 ) + 25 /*nRow*/, 100 /*nCol*/, {|U| If( PCount() > 0, _nTotal5 := U, _nTotal5 ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal5" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, "PV - Total Pedidos" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )

	_oTotal3 := TGet():New( ( aCoord[6] * 0.7 ) /*nRow*/, 194 /*nCol*/, {|U| If( PCount() > 0, _nTotal3 := U, _nTotal3 ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParaom15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal3" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, " PV - Margem do Pedido" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )
						
	_oTotal6 := TGet():New( ( aCoord[6] * 0.7 ) + 25 /*nRow*/, 194 /*nCol*/, {|U| If( PCount() > 0, _nTotal6 := U, _nTotal6 ) } /*bSetGet*/,  _oFolder:aDialogs[_oFolder:nOption] /*oWnd*/, 70 /*nWidth*/,;
		12 /*nHeight*/,  X3PICTURE( "C6_VALOR" ) /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/,;
		/*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/, {|| }/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/,;
		"_nTotal6" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/, .F. /*lHasButton*/, .T. /*lNoButton*/, /*??????*/, "PV - Margem do Status" /*cLabelText*/,;
		1/*[nLabelPos*/, /*[oLabelFont*/, CLR_RED /*[nLabelColor*/, "" /*[cPlaceHold*/ )							

	fChange( _oGrid:aArray[_oGrid:nAt][2], 1 )
	fMediaSC6()
	
	CURSORARROW()
	
Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fPedidos
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 18/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Consulta dos Pedidos
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fPedidos()
	Local cQuery := ""
	Local nI := 0
	
	_aDados := {}	
	
	CURSORWAIT()	
	
	If _oFolder:nOption == 1
		
		_aDados := {}
		
		_aDados := aClone( _aPedidos )
		
	Else
	
		_aDados := {}
	
		For nI := 1 To Len( _aPedidos )
		
			If _oFolder:nOption == 2 .AND. _aPedidos[nI][1] == "02"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
				
			ElseIf _oFolder:nOption == 3 .AND. _aPedidos[nI][1] == "03"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
			
			ElseIf _oFolder:nOption == 4 .AND. _aPedidos[nI][1] == "04"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif	
				
				Loop
			
			ElseIf _oFolder:nOption == 5 .AND. _aPedidos[nI][1] == "05"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop			
			
			ElseIf _oFolder:nOption == 6 .AND. _aPedidos[nI][1] == "06"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
			
			ElseIf _oFolder:nOption == 7 .AND. _aPedidos[nI][1] == "07"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif		
				
				Loop		
			
			ElseIf _oFolder:nOption == 8 .AND. _aPedidos[nI][1] == "08"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif	
				
				Loop		
			
			ElseIf _oFolder:nOption == 9 .AND. _aPedidos[nI][1] == "09"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
			
			ElseIf _oFolder:nOption == 10 .AND. _aPedidos[nI][1] == "10"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif	
				
				Loop
				
			ElseIf _oFolder:nOption == 11 .AND. _aPedidos[nI][1] == "11"
			
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
			
			ElseIf _oFolder:nOption == 12 .AND. _aPedidos[nI][1] == "12"
				
				If aScan( _aDados, {|x| x[2] == _aPedidos[nI][2] } ) == 0
				
					AADD( _aDados, _aPedidos[nI] )
					
				Endif
				
				Loop
			
			Endif		
		
		Next
	
	Endif
	
	If _oFolder:nOption == 1
		_nTotal5 := 0
	Endif	
	
	_nTotal6 := 0
	
	xPedido := ""
	
	For nI := 1 To Len( _aDados )
		
		If xPedido <> _aDados[nI][2]
		
			fTotalSC6( _aDados[nI][2], _oFolder:nOption )
			
			xPedido := _aDados[nI][2]
		
		Endif
	
	Next nI
	
	If Len( _aDados ) < 1
	
		AADD( _aDados, { "", "", "", "", "", "", "" } )
	
	Endif
	
		
	CURSORWAIT()
	
Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fItens
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 19/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Consulta dos Pedidos
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fItens( cPedido, nOpcao )
	Local cQuery := ""
		
	Default nOpcao := 0
		
	_nTotal2 := 0
		
	_aDados2 := {}	
	
	CURSORWAIT()
	
	For nI := 1 To Len( _aItens )
				
		If _oFolder:nOption == 1 .AND. _aItens[nI][10] == cPedido 
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop
			
		ElseIf _oFolder:nOption == 2 .AND. _aItens[nI][1] == "02" .AND. _aItens[nI][10] == cPedido 
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop
			
		ElseIf _oFolder:nOption == 3 .AND. _aItens[nI][1] == "03"  .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop	
		
		ElseIf _oFolder:nOption == 4 .AND. _aItens[nI][1] == "04" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 5 .AND. _aItens[nI][1] == "05" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 6 .AND. _aItens[nI][1] == "06" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 7 .AND. _aItens[nI][1] == "07" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 8 .AND. _aItens[nI][1] == "08" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 9 .AND. _aItens[nI][1] == "09" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 10 .AND. _aItens[nI][1] == "10" .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 11 .AND. _aItens[nI][1] == "11"  .AND. _aItens[nI][10] == cPedido
		
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop					
		
		ElseIf _oFolder:nOption == 12 .AND. _aItens[nI][1] == "12" .AND. _aItens[nI][10] == cPedido
							
			AADD( _aDados2, _aItens[nI] )
			
			_nTotal2 += _aItens[nI][7]	
			
			Loop	
			
		Endif	
	
	Next
		
	If Len( _aDados2 ) < 1
	
		AADD( _aDados2, { "", "", "", "", 0, 0, 0, 0, "", "", "" } )
		
	Endif		
	
	For nI := 1 To Len( _aDados2 )
		
		_nTotal1 += ( _aDados2[nI][7] / _nTotal2 ) * _aDados2[nI][8]
	
	Next nI 
	
	If nOpcao == 1
		
		_nTotal += _nTotal2
	
	Endif	

	CURSORARROW()

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fChange
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 19/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fChange( cPedido, nOpcao )
	Local nI := 0

	Default nOpcao := 0
	
	_nTotal4 := 0	

	If nOpcao == 1
	
		_nTotal := 0
		
		xPedido := ""
		
		For nI := 1 To Len( _oGrid:aArray ) //para cada item do array de pedidos para somar ao tota de itens de todos os pedidos
			
			If xPedido <> _oGrid:aArray[nI][2]
			
				fItens( _oGrid:aArray[nI][2], 1 )
				
				xPedido := _oGrid:aArray[nI][2]
			
			Endif
		
			//_oGridItem:SetArray( _aDados2 )
				
			//_oGridItem:Refresh()
			
			//_oTotal:Refresh()
			//_oTotal2:Refresh()
			//_oTotal3:Refresh()
			
		 Next nI 
	 
	 Endif
	
	fItens( cPedido )
	
	fTotalSC6( cPedido )
	
	_oGridItem:SetArray( _aDados2 )
		
	_oGridItem:Refresh()

	_oTotal:Refresh()
	_oTotal2:Refresh()
	_oTotal3:Refresh()
	_oTotal4:Refresh()
	_oTotal5:Refresh()
	_oTotal6:Refresh()

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fAtualiza
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 19/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fAtualiza()

	_aPedidos := {}	
	_aItens := {}
	
	fConsulta()	
	
	fPedidos()
	_oGrid:SetArray( _aDados )
	_oGrid:Refresh()
	
	fItens( _aDados[1][2] )	
	_oGridItem:SetArray( _aDados2 )		
	_oGridItem:Refresh()


Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fDescStat
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 24/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fDescStat( cCodStatus )
	Local cReturn := ""
	
	If Val( cCodStatus ) > 0
	
		cReturn := _aAbas[Val( cCodStatus )]
		
	Endif
	
Return cReturn

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fDescStat
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 24/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fPesquisa( cCodigo )
	Local nPos := 1
	
	nPos := aScan( _oGrid:aArray, {|x| x[2] == cCodigo } )
	
	nPos := Iif( nPos == 0, 1, nPos )
	
	_oGrid:nAt := nPos

	_oGrid:Refresh()

Return


Static Function fConsulta()
	Local cQuery := ""
	Local nI := 0
	Local cNatureza := ""
	
	CURSORWAIT()
	
	_aDados := {}
	
	_aDadosAux := {}
	
	_aPedidos := {}
	
	_aItens := {}

	cQuery += " SELECT " + CRLF 
	cQuery += "  	'' AS STATUS, " + CRLF 
	cQuery += "  	SC6.C6_NUM, " + CRLF
	cQuery += "  	SC5.C5_EMISSAO, " + CRLF
	cQuery += "  	SC6.C6_ENTREG, " + CRLF
	cQuery += " 	( SC5.C5_CLIENTE + SC5.C5_LOJACLI + ' - ' + SA1.A1_NOME ) AS C5_CLIENTE, " + CRLF 
	//cQuery += "  	SA1.A1_NOME, " + CRLF
	cQuery += "  	( SC5.C5_VEND1 + ' -'  +  COALESCE( SA3.A3_NOME, '' ) ) AS NOME , " + CRLF
	//cQuery += "  	COALESCE( SA3.A3_NOME, '' ) AS A3_NOME, " + CRLF 
	cQuery += "  	( SC5.C5_TRANSP + ' - ' + COALESCE( SA4.A4_NOME, '' ) ) AS A4_NOME,  " + CRLF
	//cQuery += "  	COALESCE( SA4.A4_NOME, '' ) AS A4_NOME,  " + CRLF
	cQuery += " 	SC6.C6_ITEM, " + CRLF
	cQuery += " 	SC6.C6_PRODUTO + ' - ' + SB1.B1_DESC, " + CRLF
	//cQuery += " 	SB1.B1_DESC, " + CRLF
	cQuery += " 	SB1.B1_UM, " + CRLF
	cQuery += " 	SC6.C6_QTDVEN, " + CRLF
	cQuery += " 	SC6.C6_PRCVEN, " + CRLF
	cQuery += " 	SC6.C6_VALOR, " + CRLF
	cQuery += " 	SC6.C6_MPLUCRO, " + CRLF
	cQuery += " 	SC6.C6_NOTA, " + CRLF
	cQuery += " 	SC6.C6_TES " + CRLF
	cQuery += " FROM " + RetSQLName( "SC6" ) + " SC6 " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SC5" ) + " SC5 " + CRLF
	cQuery += " 		ON SC6.C6_NUM = SC5.C5_NUM " + CRLF
	cQuery += " 		AND SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SB1" ) + " SB1 " + CRLF
	cQuery += " 		ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
	cQuery += " 		AND SC6.C6_PRODUTO = SB1.B1_COD " + CRLF
	cQuery += "  	INNER JOIN " + RetSQLName( "SA1" ) + "  SA1  " + CRLF
	cQuery += "  		ON SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF
	cQuery += "  		AND SC5.C5_CLIENTE = SA1.A1_COD  " + CRLF
	cQuery += "  		AND SC5.C5_LOJACLI = SA1.A1_LOJA  " + CRLF
	cQuery += "  	LEFT JOIN " + RetSQLName( "SA3" ) + " SA3  " + CRLF
	cQuery += "  		ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
	cQuery += "  		AND SC5.C5_VEND1 = SA3.A3_COD  " + CRLF
	cQuery += "  	LEFT JOIN " + RetSQLName( "SA4" ) + " SA4  " + CRLF
	cQuery += "  		ON SA4.A4_FILIAL = '" + xFilial( "SA4" ) + "' " + CRLF
	cQuery += "  		AND SC5.C5_TRANSP = SA4.A4_COD  " + CRLF
	cQuery += " WHERE SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 	AND SC6.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.C6_BLQ <> 'R' " + CRLF
	cQuery += " 	AND SB1.D_E_L_E_T_ = '' " + CRLF
	cQuery += "  	AND SC5.D_E_L_E_T_ = ''  " + CRLF
	cQuery += "  	AND SA1.D_E_L_E_T_ = ''  " + CRLF
	cQuery += "  	AND SA3.D_E_L_E_T_ = ''  " + CRLF
	cQuery += "  	AND SA4.D_E_L_E_T_ = ''  " + CRLF
	If !Empty( AllTrim( _cPedido ) )
		
		cQuery += " 	AND SC6.C6_NUM = '" + _cPedido + "' " + CRLF
	
	Endif
	
	If _cTipoData == "1"
	
		If !Empty( DTOS( _dDataIni ) ) .AND. !Empty( DTOS( _dDataFim ) )
			
			cQuery += " 	AND SC5.C5_EMISSAO >= '" + DTOS( _dDataIni ) + "' " + CRLF
			cQuery += " 	AND SC5.C5_EMISSAO <= '" + DTOS( _dDataFim ) + "' " + CRLF		
		
		Endif		
		
	Else	
		
		If !Empty( DTOS( _dDataIni ) ) .AND. !Empty( DTOS( _dDataFim ) )	
			cQuery += " 	AND SC6.C6_ENTREG >= '" + DTOS( _dDataIni ) + "' " + CRLF
			cQuery += " 	AND SC6.C6_ENTREG <= '" + DTOS( _dDataFim ) + "' " + CRLF
			
		Endif
	
	Endif

	cQuery += " ORDER BY SC6.C6_NUM " + CRLF

	_aDados := U_QRY2ARRAY( cQuery )
	
	If Len( _aDados ) < 1

		AADD( _aDados, { "", "", "", "", "", "", "", "", "", "", 0, 0, 0, 0, "", "" } )
			
	Else

		dbSelectArea( "SC5" )
		SC5->( dbSetOrder( 1 ) )
		
		dbSelectArea( "SC6" )
		SC6->( dbSetOrder( 1 ) )
		
		dbSelectArea( "SF2" )
		SF2->( dbSetOrder( 1 ) )

		dbSelectArea( "SD2" )
		SD2->( dbSetOrder( 8 ) )		
		
		dbSelectArea( "SC9" )
		SC9->( dbSetOrder( 1 ) )
		
		dbSelectArea( "DCF" )
		DCF->( dbSetOrder( 2 ) )
		
		dbSelectArea( "SDB" )
		SDB->( dbSetOrder( 6 ) )	
		
		dbSelectArea( "CB7" )
		CB7->( dbSetOrder( 2 ) )
				
		dbSelectArea( "CB8" )
		CB8->( dbSetOrder( 1 ) )
		
		For nI := 1 To Len( _aDados )
			
			AADD( _aDadosAux, aClone( _aDados[nI] ) )//aqui estou adicionando registros a esse array para poder adicionar linhas conforme as regras abaixo
			
			If SC5->( MsSeek( xFilial( "SC5" ) + _aDados[nI][2] ) )
				
				If SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM + _aDados[nI][8] ) )
				
					If !_lAberto
					
						If SD2->( MsSeek( xFilial( "SD2" ) + SC6->C6_NUM + SC6->C6_ITEM ) )
						
							While !SD2->( EoF() ) .AND. SD2->( D2_FILIAL + D2_PEDIDO + D2_ITEMPV ) == xFilial( "SD2" ) + SC6->C6_NUM + SC6->C6_ITEM
						
								SF2->( MsSeek( xFilial( "SF2" ) + SD2->D2_DOC + SD2->D2_SERIE ) )
								
								If !Empty( SF2->F2_CARGA )
									
									If SD2->D2_QUANT == SC6->C6_QTDVEN
										
										_aDadosAux[Len( _aDadosAux )][1] := "12"//expedido
										
										_aDados[nI][11] -= SD2->D2_QUANT 
										
										Exit
									
									Else
	
										//verifico se já fiz uma inclusão desse registro
										//se sim atualizo o saldo
										//senão adiciono com o valor inicial e posteriormente atualizar
										nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "12" + _aDados[nI][2] + _aDados[nI][8] ) } )
										
										If nPos == 0								
										
											_aDadosAux[Len( _aDadosAux )][1] := "12"//expedido
										
											_aDadosAux[Len( _aDadosAux )][11] := SD2->D2_QUANT
										
											_aDados[nI][11] -= SD2->D2_QUANT //atualizo o saldo, lembra de alterar na linha lá de baixo igual a essa 
										
											AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
																	
										Else
														
											_aDadosAux[nPos][11] += SD2->D2_QUANT
											
											_aDados[nI][11] -= SD2->D2_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
										
										Endif					
										
									Endif
									
								Else//se a carga estiver vazia
									
									If SD2->D2_QUANT == SC6->C6_QTDVEN
										
										_aDadosAux[Len( _aDadosAux )][1] := "11"//Aguard. Expedição
										
										_aDados[nI][11] -= SD2->D2_QUANT 
										
										Exit
										
									Else
								
										//verifico se já fiz uma inclusão desse registro
										//se sim atualizo o saldo
										//senão adiciono com o valor inicial e posteriormente atualizar
										nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "11" + _aDados[nI][2] + _aDados[nI][8] ) } )
										
										If nPos == 0								
										
											_aDadosAux[Len( _aDadosAux )][1] := "11"//Aguard. Expedição
										
											_aDadosAux[Len( _aDadosAux )][11] := SD2->D2_QUANT
										
											_aDados[nI][11] -= SD2->D2_QUANT //atualizo o saldo, lembra de alterar na linha lá de baixo igual a essa 
										
											AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
																	
										Else
														
											_aDadosAux[nPos][11] += SD2->D2_QUANT
											
											_aDados[nI][11] -= SD2->D2_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
										
										Endif	
																		
									Endif
								
								Endif//testa se carga esta vazia
	
								SD2->( dbSkip() )
							
							End							
						
						Endif//posiciona SD2
					
					Endif// testa se busca somente abertos					

					If _aDados[nI][11] > 0

						If SC9->( MsSeek( xFilial( "SC9" ) + SC6->C6_NUM + SC6->C6_ITEM ) )
						
							While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO + C9_ITEM ) == xFilial( "SC9" ) + SC6->C6_NUM + SC6->C6_ITEM			
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif
								
								If CB7->( MsSeek( xFilial( "CB7" ) + PADR( SC9->C9_PEDIDO, TamSX3( "CB7_PEDIDO" )[1], "" ) ) )
									
									If CB8->( MsSeek( xFilial( "CB8" ) + CB7->CB7_ORDSEP ) )
									
										While !CB8->( EOF() ) .AND. CB8->( CB8_FILIAL + CB8_ORDSEP ) == xFilial( "CB8" ) + CB7->CB7_ORDSEP
										
											If _aDados[nI][11] <= 0
											
												Exit
											
											Endif										
									
											If CB8->( CB8_PEDIDO + CB8_ITEM ) == SC6->C6_NUM + SC6->C6_ITEM
											
												If CB7->CB7_STATUS == "9"						
												
													//verifico se já fiz uma inclusão desse registro
													//se sim atualizo o saldo
													//senão adiciono com o valor inicial e posteriormente atualizar
													nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "10" + _aDados[nI][2] + _aDados[nI][8] ) } )
													
													If nPos == 0
														
														_aDadosAux[Len( _aDadosAux )][1] := "10"//Em Conferencia
														
														_aDadosAux[Len( _aDadosAux )][11] := CB8->CB8_QTDORI
														
														_aDados[nI][11] -= CB8->CB8_QTDORI //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
														
														AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido												
										
													Else
													
														_aDadosAux[nPos][11] += CB8->CB8_QTDORI
														
														_aDados[nI][11] -= CB8->CB8_QTDORI //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
													
													Endif	
													
												Endif//teste CB7->CB7_STATUS == "9"
												
												If _aDados[nI][11] <= 0
												
													Exit
												
												Endif												
											
												If CB7->CB7_STATUS <> "3"
												
													//verifico se já fiz uma inclusão desse registro
													//se sim atualizo o saldo
													//senão adiciono com o valor inicial e posteriormente atualizar
													nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "09" + _aDados[nI][2] + _aDados[nI][8] ) } )
													
													If nPos == 0
														
														_aDadosAux[Len( _aDadosAux )][1] := "09"//Em Conferencia
		
														_aDadosAux[Len( _aDadosAux )][11] := CB8->CB8_QTDORI
														
														_aDados[nI][11] -= CB8->CB8_QTDORI //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
														
														AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
								
													Else
													
														_aDadosAux[nPos][11] += CB8->CB8_QTDORI
														
														_aDados[nI][11] -= CB8->CB8_QTDORI //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
													
													Endif
												
												Endif//teste CB7->CB7_STATUS <> "3"
											
											Endif//testa se CB8->( CB8_PEDIDO + CB8_ITEM ) == SC6->C6_NUM + SC6->C6_ITEM
											
											CB8->( dbSkip() )
											
										End//laço CB8
									
									Endif//posiciona na CB8
								
								Endif//posiciona CB7
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif								

								If SDB->( MsSeek( xFilial( "SDB" ) + PADR( SC9->C9_PEDIDO, TamSX3( "DB_DOC" )[1], "" ) + PADR( SC9->C9_ITEM, TamSX3( "DB_SERIE" )[1], "" ) ) )
								
									While !SDB->( EoF() ) .AND. SDB->( DB_FILIAL + DB_DOC + DB_SERIE ) == xFilial( "SDB" ) + PADR( SC9->C9_PEDIDO, TamSX3( "DB_DOC" )[1], "" ) + PADR( SC9->C9_ITEM, TamSX3( "DB_SERIE" )[1], "" ) 

										If _aDados[nI][11] <= 0
										
											Exit
										
										Endif
									
										If SDB->DB_STATUS == "1"
											
											//verifico se já fiz uma inclusão desse registro
											//se sim atualizo o saldo
											//senão adiciono com o valor inicial e posteriormente atualizar
											nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "08" + _aDados[nI][2] + _aDados[nI][8] ) } )
											
											If nPos == 0
												
												_aDadosAux[Len( _aDadosAux )][1] := "08"//Aguardando Conferencia
												
												_aDadosAux[Len( _aDadosAux )][11] := SDB->DB_QUANT
												
												_aDados[nI][11] -= SDB->DB_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
												
												AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
												
											Else
											
												_aDadosAux[nPos][11] += SDB->DB_QUANT
												
												_aDados[nI][11] -= SDB->DB_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
											
											Endif
										
										Endif//teste SDB->DB_STATUS == "1"
										
										SDB->( dbSkip() )
									
									End	//laço SDB	
								
								Endif//posiciona na SDB
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif
								
								If DCF->( MsSeek( xFilial( "DCF" ) + PADR( SC9->C9_SERVIC, TamSX3( "DCF_SERVIC" )[1], "" ) + PADR( SC9->C9_PEDIDO, TamSX3( "DCF_DOCTO" )[1], "" ) + PADR( SC9->C9_ITEM, TamSX3( "DCF_SERIE" )[1], "" ) ) )
								
									If DCF->DCF_SERVIC == "003"
									
										//verifico se já fiz uma inclusão desse registro
										//se sim atualizo o saldo
										//senão adiciono com o valor inicial e posteriormente atualizar
										nPos := aScan( _aDadosAux, {|x| ( x[1] + x[2] + x[8] ) == ( "07" + _aDados[nI][2] + _aDados[nI][8] ) } )
										
										If nPos == 0

											_aDadosAux[Len( _aDadosAux )][1] := "07"//Em Separação
											
											_aDadosAux[Len( _aDadosAux )][11] := DCF->DCF_QUANT
											
											_aDados[nI][11] -= DCF->DCF_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
											
											AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
											
										Else
										
											_aDadosAux[nPos][11] += DCF->DCF_QUANT
											
											_aDados[nI][11] -= DCF->DCF_QUANT //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa											
										
										Endif
									
									Endif //teste DCF->DCF_SERVIC == "003"	
								
								Endif//posiciona na DCF	
														
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif														
															
								If Empty( SC9->C9_NFISCAL ) .AND. Empty( SC9->C9_BLCRED ) .AND. Empty( SC9->C9_BLEST ) .AND. SC9->C9_BLWMS == "01"
								
									_aDadosAux[Len( _aDadosAux )][1] := "06"//Aguard. Separação
									
									_aDadosAux[Len( _aDadosAux )][11] := SC9->C9_QTDLIB
									
									_aDados[nI][11] -= SC9->C9_QTDLIB //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
									
									AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido

								
								Endif
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif								
								
								If Empty( SC9->C9_NFISCAL ) .AND. Empty( SC9->C9_BLCRED ) .AND. SC9->C9_BLEST <> "10"
								
									_aDadosAux[Len( _aDadosAux )][1] := "05"//Bloq. Estoque
									
									_aDadosAux[Len( _aDadosAux )][11] := SC9->C9_QTDLIB
									
									_aDados[nI][11] -= SC9->C9_QTDLIB //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
									
									AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
								
								Endif
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif											
							
								If Empty( SC9->C9_NFISCAL ) .AND. !Empty( SC9->C9_BLCRED )
								
									_aDadosAux[Len( _aDadosAux )][1] := "04"//Bloq. Credito
									
									_aDadosAux[Len( _aDadosAux )][11] := SC9->C9_QTDLIB
									
									_aDados[nI][11] -= SC9->C9_QTDLIB //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
									
									AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido
				
								Endif	
								
								If _aDados[nI][11] <= 0
								
									Exit
								
								Endif																						
							
								SC9->( dbSkip() )
							
							End//fim laço SC9
						
						Endif//posiciona SC9	
					
					Endif//testa se ainda tem quantidade para buscar nos status/posições					

					If _aDados[nI][11] <= 0
					
						Loop
					
					Endif
				
					If SC5->C5_BLQ = "1"
					
						_aDadosAux[Len( _aDadosAux )][1] := "03"//Bloq. Regras
						
						_aDadosAux[Len( _aDadosAux )][11] := SC6->C6_QTDVEN
						
						_aDados[nI][11] -= SC6->C6_QTDVEN //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
						
						AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido			
					
					Endif

					If _aDados[nI][11] <= 0
					
						Loop
					
					Endif
					
					If !SC9->( MsSeek( xFilial( "SC9" ) + SC5->C5_NUM ) )
					
						_aDadosAux[Len( _aDadosAux )][1] := "02"//Carteira
						
						_aDadosAux[Len( _aDadosAux )][11] := SC6->C6_QTDVEN
						
						_aDados[nI][11] -= SC6->C6_QTDVEN //atualizo o saldo, lembra de alterar na linha lá de cima igual a essa
						
						AADD( _aDadosAux, aClone( _aDados[nI] ) ) //adiciono essa linha para pode incluir novos casos de status e localização do pedido				
					
					Endif		
				
				Endif//posiciona SC6						
				
			Endif//posiciona na SC5

		Next//for de dados _aDados
		
	Endif//teste se há dados da query

	cChavePv := ""

	For nI := 1 To Len( _aDadosAux )
		
		If Empty( _aDadosAux[nI][1] )
		
			Loop
		
		Endif
		
		If cChavePV <> _aDadosAux[nI][1] + _aDadosAux[nI][2]

			AADD( _aPedidos, { _aDadosAux[nI][1], _aDadosAux[nI][2], _aDadosAux[nI][4], _aDadosAux[nI][5], _aDadosAux[nI][6], _aDadosAux[nI][7], _aDadosAux[nI][3] } )
			
			cNatureza := FBUSCACPO( "SF4", 1, xFilial( "SF4" ) + _aDadosAux[nI][16], "F4_CF" )
			
			AADD( _aItens, { _aDadosAux[nI][1], _aDadosAux[nI][8], _aDadosAux[nI][9], _aDadosAux[nI][10], _aDadosAux[nI][11], _aDadosAux[nI][12], _aDadosAux[nI][13], _aDadosAux[nI][14],_aDadosAux[nI][15], _aDadosAux[nI][2],  cNatureza } )			

			cChavePv := _aDadosAux[nI][1] + _aDadosAux[nI][2]
		
		Else
		
			cNatureza := FBUSCACPO( "SF4", 1, xFilial( "SF4" ) + _aDadosAux[nI][16], "F4_CF" )
		
			AADD( _aItens, { _aDadosAux[nI][1], _aDadosAux[nI][8], _aDadosAux[nI][9], _aDadosAux[nI][10], _aDadosAux[nI][11], _aDadosAux[nI][12], _aDadosAux[nI][13], _aDadosAux[nI][14],_aDadosAux[nI][15], _aDadosAux[nI][2], cNatureza } )
					
		Endif 	
	
	Next nI
	
	CURSORARROW()

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB503FAT
// Função   : fMediaSC6
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 13/07/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Calcula a média ponderada por item
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fMediaSC6()
	Local cQuery := ""
	Local nI := 0
	Local nPosValor := 0
	Local nPosLucro := 0
	Local nTotalSC6 := 0
	Local nMargem := 0
	
	_nTotal2 := 0
	_nTotal3 := 0
	
	nPosValor := 7//aScan( aHeader, {|x| x[02] == PADR( "C6_VALOR", 10, "" )  } )
	nPosLucro := 8//aScan( aHeader, {|x| x[02] == PADR( "C6_MPLUCRO", 10, "" ) } )

	For nI := 1 To Len( _aDados2 )
	
		_nTotal2 += _aDados2[nI][nPosValor]
	
	Next nI


	For nI := 1 To Len( _aDados2 )
	
		_nTotal3 += ( _aDados2[nI][nPosValor] / _nTotal2 ) * _aDados2[nI][nPosLucro]
	
	Next nI

	_oTotal:Refresh()
	_oTotal2:Refresh()
	_oTotal3:Refresh()

Return

Static Function fTotalSC6( cPedido, nOpcao )	
	Local cQuery := ""
	Local aSQL := {}
	
	Default cPedido := ""
	Default nOpcao := 0	
	
	_nTotal4 := 0 //soma dos itens do pedido
	//_nTotal6 := 0 //margem acumulada dos pedidos do status

	cQuery += " SELECT " + CRLF
	cQuery += " 	SC6.C6_VALOR, SC6.C6_MPLUCRO " + CRLF
	cQuery += " FROM SC6010 SC6 " + CRLF
	cQuery += " WHERE SC6.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 	AND SC6.C6_NUM = '" + cPedido + "' " + CRLF
	cQuery += " 	AND SC6.C6_BLQ <> 'R' " + CRLF

	aSQL := U_Qry2Array( cQuery )
	
	For nI := 1 To Len( aSQL )
	
		_nTotal4 += aSQL[nI][1]
	
		If nOpcao == 1
			_nTotal5 += aSQL[nI][1]
		Endif		
	
	Next nI

	For nI := 1 To Len( aSQL )
	
		_nTotal6 += ( aSQL[nI][1] / _nTotal5 ) * aSQL[nI][2]
	
	Next nI		

Return
