#Include 'Protheus.ch'

/*/{Protheus.doc} FB102FAT
Rotina para analise e liberação de vendas com bloqueios(Orçamentos e Pedidos de Venda)
@type function
@author Everson da Costa Almeida
@since 01/09/2016
@version 1.0
@return nil, nulo
/*/
User Function FB102FAT()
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
	Local aItens := { "3=Numero", "5=Produto", "6=Descricao", "7=Preco Lista", "8=Preco Venda", "9=Desconto", "10=Vendedor", "11=Nome" }
	Local cChave := Space( 100 )
	Local cTitulo := "Monitor de Analise"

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
	Private _lDir := IIF( __cUserID $ GetMV("MV_HUSCOM2"), .T.,.F.) 
	Private cPerg   := PADR("FB102FAT", Len(SX1->X1_GRUPO), " ")	
	 
	If ! __cUserID $ GetMV("MV_HUSCOM1") .And. ! __cUserID $ GetMV("MV_HUSCOM2")  	
		MsgInfo("Usuário sem permissão para acesso(MV_HUSCOM1/MV_HUSCOM2)", "Usuário Inválido!")
		Return
	Endif
	
	ValidPerg()
	If ! Pergunte(cPerg, .T.)
		Return
	EndIf	
				
	_oSize := FwDefSize():New( .T. /*lEnchoiceBar*/ )
	_oSize:AddObject( "HEAD" /*cIdentificador*/, 100 /*nTamX*/, 20 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:AddObject( "BODY" /*cIdentificador*/, 100 /*nTamX*/, 70 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:AddObject( "FOOT" /*cIdentificador*/, 100 /*nTamX*/, 10 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
	_oSize:lProp := .T.
	_oSize:lLateral := .F.
	_oSize:aMargins := { 3, 3, 3, 3 }
	_oSize:Process()

	_oTela := MsDialog():New( _oSize:aWindSize[1] /*nTop*/, _oSize:aWindSize[2] /*nLeft*/, _oSize:aWindSize[3] /*nBottom*/,;
		_oSize:aWindSize[4] /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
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

	 _oBtnMulti := TMultiBTN():New( 01, 01, "Vendas: ", _oHead, {|x,y| fBrowse( y ) }, 200, 150, "", 0, "Tipo Venda", 4 )
	 _oBtnMulti:SetFonts( "Tahoma", 16, "Tahoma", 10 )
	 _oBtnMulti:AddButton( "Orçamentos" )
	 _oBtnMulti:AddButton( "Pedidos de Venda" )
	
	_oGroup := TGroup():New( 0 /*nTop*/, aCoord[2] + 210 /*nLeft*/, ( aCoord[3] - ( aCoord[3] - aCoord[6] ) ) - 7 /*nBottom*/,;
		( aCoord[4] - ( aCoord[4] - aCoord[5] ) ) - 5  /*nRight*/, "    Pesquisa:    "/*cCaption*/,	_oHead /*oWnd*/, /*nClrText*/, /*nClrPane*/,;
		.T. /*lPixel*/, /*uParam10*/ )
		
	_oGroup:Align := CONTROL_ALIGN_RIGHT
	
	_oCombo := TComboBox():New( 9 /*nRow*/, aCoord[2] + 220 /*nCol*/, {|U| If( PCount() > 0, cCombo := U , cCombo ) } /*bSetGet*/,;
		aItens /*aItens*/, 100 /*nWidth*/, 50 /*nHeight*/, _oHead /*oWnd*/, /*uParam8*/, {|| fOrdena( cCombo ) } /*bChange*/, /*bValid*/,;
		/*nClrBack*/, /*nClrText*/, .T. /*lPixel*/, /*oFont*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
		/*uParam20*/, /*uParam21*/, /*cReadVar*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/ )

	_oCpoPesq := TGet():New( 25 /*nRow*/, aCoord[2] + 220 /*nCol*/, {|U| If( PCount() > 0, cChave := U, cChave ) } /*bSetGet*/,;
		_oHead /*oWnd*/, 100 /*nWidth*/, 12 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/,;
		/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .T.}/*bWhen*/, /*uParam18*/, /*uParam19*/,;
		{|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "cChave" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
		.F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, "Pesquisa..." /*cPlaceHold*/ )
		
	_oButton := TButton():New( 9 /*nRow*/, aCoord[2] + 325 /*nCol*/, "Pesquisar"/*cCaption*/, _oHead /*oWnd*/,;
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
	
	AADD( aBntAdic, { "" /*cBitmap*/, {|| fAtuItem(1) } /*bExec*/, "# Aprovar" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar	
	AADD( aBntAdic, { "" /*cBitmap*/, {|| fAtuItem(2) } /*bExec*/, "# Reprovar" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar	
	
	If ! _lDir	
		AADD( aBntAdic, { "" /*cBitmap*/, {|| fAtuItem(3) } /*bExec*/, "# Encaminhar a Direção" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar
	EndIf	
	
	AADD( aBntAdic, { "" /*cBitmap*/, {|| f102FatLeg() } /*bExec*/, "Legenda" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar	
	AADD( aBntAdic, { "" /*cBitmap*/, {|| f102Param()  } /*bExec*/, "Parâmetros" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar	
	AADD( aBntAdic, { "" /*cBitmap*/, {|| f102Atual()  } /*bExec*/, "Atualizar" /*cTitle*/ } ) //Adiciona opções para o enchoiceBar
	AADD( aBntAdic, { "" /*cBitmap*/, {|| fItVisual()  } /*bExec*/, "Visulizar Orc./Ped." /*cTitle*/ } ) //Adiciona opções para o enchoiceBar
				
	bConfirma := {|| _oTela:End() } //botão confirma do EnchoiceBar
	bCancela := {|| _oTela:End() } //botão cancela do Enchoicebar
	_oEnchoice := EnchoiceBar( _oTela /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
		/*nRecno */, /*cAlias */) //cria o EnchoiceBar, Ações Relacionadas

	bInit := {|| _oEnchoice }
	bValid := {|| .T. }

	_oTela:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )			

Return


/*/{Protheus.doc} fItVisual
Visualiza o pedido ou orcamento.
@type function
@author Bruno Silva	
@since 03/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fItVisual()
	
	Local cNumero   := _aDados[_oGrid:nAt][3]
	Local cItem     := _aDados[_oGrid:nAt][4] 
	Local cProduto  := _aDados[_oGrid:nAt][5]			
			
	If _nView == 1 //-- Orçamento	
		dbSelectArea("SCJ")		
		SET FILTER TO &("CJ_FILIAL == '"+xFilial("SCJ")+"' .and. CJ_NUM == '"+cNumero+"'")		
		MATA415()
		dbSelectArea("SCJ")
		SET FILTER TO 
	ELse // -- Pedido de Venda
		
		dbSelectArea("SC5")		
		SET FILTER TO &("C5_FILIAL == '"+xFilial("SC5")+"' .and. C5_NUM == '"+ cNumero +"'")		
		MATA410()
		dbSelectArea("SC5")
		SET FILTER TO ""		
	EndIf	
			
Return

/*/{Protheus.doc} fCriaGrid
 Destrói o objeto GRID para recriar ele de acordo com a seleção
@author Everson da Costa Almeida
@since 26/05/2016
@version 1.0
@param nOpcao, numérico, índice do botão selecionado
@return nil, nulo
/*/
Static Function fCriaGrid(nOpcao)
	Local aCoord := {}
	Local nI := 0		
	Local oCheck := LoadBitmap( GetResources(), "LBOK" )
	Local oUnCheck := LoadBitmap( GetResources(), "LBNO" )
	
	Local oSt1 := LoadBitmap( GetResources(), "BR_VERDE" ) // Liberado
	Local oSt2 := LoadBitmap( GetResources(), "BR_VERMELHO" ) // BLoqueado
	Local oSt3 := LoadBitmap( GetResources(), "BR_PRETO" ) // Reprovado
	Local oSt4 := LoadBitmap( GetResources(), "BR_AZUL" ) //  Aprovado
	Local oSt5 := LoadBitmap( GetResources(), "BR_LARANJA" ) // Enviado a Direcao
	
	Default nOpcao := 1

	aCoord := { _oSize:GetDimension( "BODY", "LININI" ),;
		_oSize:GetDimension( "BODY", "COLINI" ),;
		_oSize:GetDimension( "BODY", "LINEND" ),;
		_oSize:GetDimension( "BODY", "COLEND" ),;
		_oSize:GetDimension( "BODY", "XSIZE" ),;
		_oSize:GetDimension( "BODY", "YSIZE" ) }
	
	CURSORWAIT()
	
	_aDados := U_FB904FAT( nOpcao, _lDir )
	
	If Len( _aDados ) < 1
	
		AADD( _aDados, {;
			"X",;
			"S",;
			Space( TamSX3( "C6_NUM" )[1] ),;
			Space( TamSX3( "C6_ITEM" )[1] ),;
			Space( TamSX3( "C6_PRODUTO" )[1] ),;
			Space( TamSX3( "B1_DESC" )[1] ),;
			0,;//preço lista, tabela de preços C6_PRUNIT
		0,;//preço de venda C6_PRCVEN
		0,;//desconto C6_DESCONT
		Space( TamSX3( "C5_VEND1" )[1] ),;
			Space( TamSX3( "A3_NOME" )[1] ),;
			Space( TamSX3( "C5_VEND2" )[1] ),;
			Space( TamSX3( "A3_NOME" )[1] ),;
			Space( TamSX3( "C5_CLIENTE" )[1] ),;
			Space( TamSX3( "C5_LOJACLI" )[1] ),;
			Space( TamSX3( "A1_NOME" )[1] ),;
			dDataBase } )
		
	Endif
				
	CURSORARROW()

	_oGrid := TCBrowse():New( 5 /*nRow*/, 5 /*nCol*/, aCoord[5] - 13 /*nWidth*/, aCoord[6] - 13 /*nHeight*/, /*bLine*/, /*aHeaders*/,;
		/*aColSizes*/, _oBody /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/,;
		/*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/, /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/,;
		/*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )

	_oGrid:bLDblClick := {|| Iif( _aDados[_oGrid:nAt][1] == "X" .and. _aDados[_oGrid:nAt][2] != "1" , _aDados[_oGrid:nAt][1] := "", _aDados[_oGrid:nAt][1] := "X" ) }	

	//se houver mudança na ordem ou quantidade de campos, lembrar de ajustar em todos os locais necessários além da rotina FB904FAT
	_oGrid:AddColumn( TCColumn():New( "" /*cTitulo*/, {|| Iif( _aDados[_oGrid:nAt][1] == "X", oCheck, oUnCheck ) } /*bData*/, "@BMP" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "CENTER" /*cAlinhamento*/, 5 /*nLargura*/, .T. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)


	_oGrid:AddColumn( TCColumn():New( "" /*cTitulo*/, {|| IIf(_aDados[_oGrid:nAt][2]=="1",oSt1, IIF(_aDados[_oGrid:nAt][2]=="2",oSt2,IIF(_aDados[_oGrid:nAt][2]=="3",oSt3,IIF(_aDados[_oGrid:nAt][2]=="4",oSt4,oSt5)))) } /*bData*/, "@BMP" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "CENTER" /*cAlinhamento*/, 5 /*nLargura*/, .T. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	_oGrid:AddColumn( TCColumn():New( "Numero" /*cTitulo*/, {|| _aDados[_oGrid:nAt][3] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_NUM" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Item" /*cTitulo*/, {|| _aDados[_oGrid:nAt][4] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_ITEM" )[1] + 15 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	_oGrid:AddColumn( TCColumn():New( "Produto" /*cTitulo*/, {|| _aDados[_oGrid:nAt][5] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C6_PRODUTO" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Descricao" /*cTitulo*/, {|| _aDados[_oGrid:nAt][6] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "B1_DESC" )[1] + 100 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Preço Lista" /*cTitulo*/, {|| _aDados[_oGrid:nAt][7] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_PRUNIT" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Preço Venda" /*cTitulo*/, {|| _aDados[_oGrid:nAt][8] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_PRCVEN" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Desconto" /*cTitulo*/, {|| _aDados[_oGrid:nAt][9] } /*bData*/, "@E 999,999,999.99" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "RIGHT" /*cAlinhamento*/, TamSX3( "C6_DESCONT" )[1] + 50 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
	
	_oGrid:AddColumn( TCColumn():New( "Vendedor" /*cTitulo*/, {|| _aDados[_oGrid:nAt][10] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C5_VEND1" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| _aDados[_oGrid:nAt][11] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Gestor" /*cTitulo*/, {|| _aDados[_oGrid:nAt][12] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C5_VEND2" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| _aDados[_oGrid:nAt][13] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A3_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Cliente" /*cTitulo*/, {|| _aDados[_oGrid:nAt][14] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C5_CLIENTE" )[1] + 30 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Loja" /*cTitulo*/, {|| _aDados[_oGrid:nAt][15] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "C5_LOJACLI" )[1] + 15 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Nome" /*cTitulo*/, {|| _aDados[_oGrid:nAt][16] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "LEFT" /*cAlinhamento*/, TamSX3( "A1_NOME" )[1] + 60 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:AddColumn( TCColumn():New( "Emissão" /*cTitulo*/, {|| _aDados[_oGrid:nAt][17] } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,;
		/*uParam5*/, "CENTER" /*cAlinhamento*/, 50/*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,;
		/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)

	_oGrid:SetArray( _aDados )
	_oGrid:Refresh()		

Return

/*/{Protheus.doc} fBrowse
 Destrói o objeto GRID para recriar ele de acordo com a seleção
@author Everson da Costa Almeida
@since 14/09/2016
@version 1.0
@param nY, numérico, índice do botão selecionado
@return nil, nulo
/*/
Static Function fBrowse( nY )
	_oCombo:Select( 1 )
	If nY <> _nView	
		_nView := nY		
		_oGrid:Hide()		
		_oGrid := nil		
		fCriaGrid( nY )	
		_oTotal:Refresh()	
	Endif
Return

/*/{Protheus.doc} fOrdena
Realiza a ordenação de acordo com a seleção no combobox
podendo considerar os seguintes códigos : { "2=Numero", "4=Produto", "5=Descricao", "6=Preco Lista", "7=Preco Venda", "8=Desconto", "9=Vendedor", "10=Nome" }
@author Everson da Costa Almeida
@since 14/09/2016
@version 1.0
@param cTipo, Caractere, flag de índice do combo 
@return nil, nulo
/*/
Static Function fOrdena( cTipo )
	Local nColuna := Val( cTipo )

	If nColuna >= 6 .AND. nColuna <= 8
		
		_aDados := ASORT( _aDados, , ,{|X,Y| X[nColuna] > Y[nColuna] } )
		
	Else
	
		_aDados := ASORT( _aDados, , ,{|X,Y| X[nColuna] < Y[nColuna] } )
	
	Endif
	
	_oGrid:nAt := 1
	_oGrid:SetArray( _aDados )
	_oGrid:Refresh()
	
Return

/*/{Protheus.doc} fPosiciona
Pesquisa e posicionamento pela chave informada na coluna selecionada
{ "2=Numero", "4=Produto", "5=Descricao", "6=Preco Lista", "7=Preco Venda", "8=Desconto", "9=Vendedor", "10=Nome" }
@author Everson da Costa Almeida
@since 14/09/2016
@version 1.0
@param cTipo, Caractere, flag de índice do combo 
@param cChave, Caractere, valor do campo do tipo Get para buscar no array de dados 
@return nil, nulo
/*/
Static Function fPosiciona( cTipo, cChave )
	Local nColuna := Val( cTipo )
	Local nPos := 0
	
	If nColuna <= 5 .OR. nColuna >= 8		
		nPos := ASCAN( _aDados, {|X| AllTrim( cChave ) $ X[nColuna]  } )	
	Endif
	
	If nPos == 0		
		nPos := 1	
	Endif

	_oGrid:nAt := nPos
	_oGrid:Refresh()
Return

/*/{Protheus.doc} fAtuItem
Rotina para aprovar, recusar ou encaminhar a direcao pedidos/orçamentos bloqueados.
@type function
@author Bruno Silva
@since 28/09/2016
@version 1.0
@param nOpc, numérico, 1=Aprovar, 2=Recusar, 3=Encaminhar
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fAtuItem(nOpc)
	Local nPosLinha := 0 //linha do array
	Local aItemSel := {} //matriz com os dados que foram selecionados pelo usuário atraves da coluna de check
	Local nI := 0 // auxiliar do for
	Local cNumero := "" //Numero do Pedido ou do Orçamento
	Local cItem := "" //sequencia de itens
	Local nLimite := 0// limite de desconto para o gestor
	Local nDesconto := 0 //desconto do item
	Local cProduto := "" //codigo do produto
	Local cStatus := ""
	Local aDirAprov
	Local aDirOk
	Local lSelect := .F.
	Local lSair
	Local cMotivo := ""

	// procuro por itens selecionados
	While .T.			
		aItemSel := {}		
		nPosLinha := aScan( _aDados, {|X| X[1] == "X" } )		
		If nPosLinha > 0				
			AADD( aItemSel, _aDados[nPosLinha] )			
			//desmarco o item para não considerar na proxima pesquisa no array
			_aDados[nPosLinha][1] := ""	
			lSelect := .T.
		Else
			If ! lSelect	
				MsgAlert("Nenhum item foi selecionado.",)
			EndIf	
			Exit		
		Endif
		
		// se tiver dados 
		If Len( aItemSel ) > 0			
			dbSelectArea( "SZ1" )
			SZ1->( dbSetOrder( 1 ) )						
			If _nView == 1 //-- Orçamento			
				dbSelectArea( "SCJ" )
				SCJ->( dbSetOrder( 1 ) )
				dbSelectArea( "SCK" )
				SCK->( dbSetOrder( 1 ) )																			
				
				For nI := 1 To Len( aItemSel )				
					cNumero := aItemSel[nI][3]
					cItem := aItemSel[nI][4]
					cProduto := aItemSel[nI][5]
					nDesconto := aItemSel[nI][9]
					
					//1=Liberado; 2=Bloqueado; 3=Recusado; 4=Aprovado										
					If SCK->( MsSeek( xFilial( "SCK" ) + cNumero + cItem ) )
						
						// -- Acao de Aprovar			
						If nOpc == 1					
							If SCK->CK_XSTATUS $ "1,4" // Itens liberados ou aprovados não poder aprovados
								MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para aprovação.", "Atenção")
							Else																		
								//-- Diretor realizando sua aprovação
								If __cUserID $ GetMV("MV_HUSCOM2") .And. __cUserID $ Alltrim(SCK->CK_HDIRETS) .And. _lDir // é diretor
									If SCK->CK_HENVDIR != 'S' .Or. __cUserID $ SCK->CK_HDAPROV
										MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para aprovação.", "Atenção")					
									ELse
										cMotivo := fTelaMot(cItem,cNumero,nOpc)					
										RecLock( "SCK", .F. )							
										SCK->CK_HDAPROV := Alltrim(SCK->CK_HDAPROV) +  __cUserID + ";" // Adiciono o ID do usuario no campo dos que aprovaram.
										SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item Liberado após análise do Diretor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo
										SCK->(MsUnlock())
										
										// Verifica se todos os diretores aprovaram							
										aDirAprov := Separa(Alltrim(SCK->CK_HDIRETS), ';', .F.) // Lista dos diretores que devem aprovar o item
										aDirOk    := Separa(Alltrim(SCK->CK_HDAPROV), ';', .F.) // LIsta dos diretores que ja aprovaram																		
										
										// Se todos os diretores liberaram, o item é aprovado
										If Len(aDirAprov) == Len(aDirOk)  
											RecLock( "SCK", .F. )				
											SCK->CK_XSTATUS := "4" // Aprovado									
											//SCK->CK_HDTLIB := dDataBase
											SCK->CK_HDTAPR := dDataBase
											SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item Liberado por todos os Diretores na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"													
											SCK->( MsUnlock() )
										EndIf
									EndIf																					
													
								//-- Gestor realizando sua aprovação de Orçamento
								ElseIf __cUserID $ GetMV("MV_HUSCOM1") .And. SCK->CK_XSTATUS == "2" .And. !_lDir // nao é diretor
									/*
									nLimite := 0
									//testar se o gestor tem permissão para liberar						
									If SZ1->( MsSeek( xFilial("SZ1") + "2" ) ) // Tipo Gestor							
										While !SZ1->( EOF() ) .AND. SZ1->( Z1_FILIAL + Z1_TIPOREP ) == xFilial( "SZ1" ) + "2"								
											If Left( cProduto, 3 ) $ AllTrim( SZ1->Z1_LINPROD )	// .And. SZ1->Z1_FINCAD == "P"							
												nLimite := SZ1->Z1_PERDESF //limite estipulado para qual o Gestor poderá liberar um item bloqueado										
												Exit									
											Endif								
											SZ1->( dbSkip() )								
										EndDo							
									Endif
									*/
									// Retorna o limite que o gestor podera aprovar									
									nLimite := fLimite(cProduto)
									
									If nDesconto <= nLimite .AND. nLimite > 0			
										cMotivo := fTelaMot(cItem,cNumero,nOpc,.t.)				
										RecLock( "SCK", .F. )				
										SCK->CK_XSTATUS := "4"
										//SCK->CK_HRESPON := __cUserID
										SCK->CK_HDTAPR := dDataBase	
										SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item Liberado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo								
										SCK->( MsUnlock() )							
									Else							
										MsgAlert( "O item "+ cItem + " do Orçamento " + cNumero + " está com desconto superior ao permitido para aprovação do Gestor. Encaminhe para Direção!", "Atenção!" )							
									Endif							
								Endif	
							Endif
						
						// -- Acao de Reprovar Orçamento
						ELseIf nOpc == 2 						
							If SCK->CK_XSTATUS $ "1,4" // Itens liberados ou aprovados não poder ser recusados.
								MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para reprovar.", "Atenção")
							Else																		
								//-- Diretor Reprocando Orçamento
								If __cUserID $ GetMV("MV_HUSCOM2")  .And. __cUserID $ Alltrim(SCK->CK_HDIRETS) .And. _lDir // é diretor
									If SCK->CK_HENVDIR != 'S' .Or. __cUserID $ SCK->CK_HDRECUS
										MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para reprovar.", "Atenção")					
									Else							
										RecLock( "SCK", .F. )		
										cMotivo := fTelaMot(cItem,cNumero,nOpc,.F.)	
										SCK->CK_HDRECUS := Alltrim(SCK->CK_HDRECUS) +  __cUserID + ";" // Adiciono o ID do usuario no campo dos que aprovaram.
										SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item Reprovado após análise do Diretor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SCK->CK_XSTATUS := "3" // Recusado
										SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo	
										SCK->(MsUnlock())																			
									EndIf																					
													
								//-- Gestor Reprovando Orçamento
								ElseIf __cUserID $ GetMV( "MV_HUSCOM1" ) .And. SCK->CK_XSTATUS == "2" .And. !_lDir // nao é diretor
								
									cMotivo := fTelaMot(cItem,cNumero,nOpc,.T.)																											
									RecLock( "SCK", .F. )				
									SCK->CK_XSTATUS := "3" // Recusado																	
									SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item reprovado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
									SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo	
									SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo							
									SCK->( MsUnlock() )	
								
									/*
									//testar se o gestor tem permissão para recusar						
									If SZ1->( MsSeek( xFilial( "SZ1" ) + "2" ) ) // Tipo Gestor							
										While !SZ1->( EOF() ) .AND. SZ1->( Z1_FILIAL + Z1_TIPOREP ) == xFilial( "SZ1" ) + "2"								
											If Left( cProduto, 3 ) $ AllTrim( SZ1->Z1_LINPROD )	 // .And. SZ1->Z1_FINCAD == "P"									
												nLimite := SZ1->Z1_PERDESF //limite estipulado para qual o Gestor poderá liberar um item bloqueado																						
												Exit									
											Endif								
											SZ1->( dbSkip() )								
										EndDo							
									Endif
									If nLimite > 0
									//If nDesconto <= nLimite .AND. nLimite > 0	
										cMotivo := fTelaMot(cItem,cNumero,nOpc,.T.)																											
										RecLock( "SCK", .F. )				
										SCK->CK_XSTATUS := "3" // Recusado																	
										SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item reprovado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo	
										SCK->CK_HMOTANA := SCK->CK_HMOTANA + CRLF + cMotivo							
										SCK->( MsUnlock() )							
									Else							
										MsgAlert( "Item com bloqueio esta com desconto superior ao permitido para aprovação do Gestor. Encaminhe para Direção!", "Atenção!" )							
									Endif
									*/							
								Endif	
							Endif
							
						// -- Acao de Encaminhar para Direção Orçamento
						ElseIf nOpc == 3
							If SCK->CK_XSTATUS $ "1,3,4" // Itens liberados ou aprovados ou rejeitados não poder ser Encaminhados.
								MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para encaminhar à Direção.", "Atenção")
							Else							 											
								//-- Somente gestores poderao encaminhar
								If __cUserID $ GetMV("MV_HUSCOM1") .And. !_lDir // .And. __cUserID $ Alltrim(SCK->CK_HRESPON) // nao é diretor 								
									If SCK->CK_HENVDIR == 'S' .Or. __cUserID $ SCK->CK_HDRECUS
										MsgAlert("O item "+ cItem + " do Orçamento " + cNumero + " não está disponível para encaminhar à Direção.", "Atenção")					
									ELse							
										RecLock("SCK", .F.)
										SCK->CK_HENVDIR := "S"	
										SCK->CK_HDIRETS := Alltrim(GetMv("MV_HUSCOM2")) // Adiciona os diretores ao campo									
										SCK->CK_HHISTOR := SCK->CK_HHISTOR + CRLF + "Item Encaminhado a Direcao após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"										
										SCK->(MsUnlock())																			
									EndIf																																										
								EndIf	
							Endif	
						Endif	
					Endif
					
					// Atualiza o status do cabeçalho do orçamento
					lSair := .F.
					If SCK->( MsSeek( xFilial( "SCK" ) + cNumero ) )	.and. SCJ->( MsSeek( xFilial( "SCJ" ) + cNumero ) )					
						cStatus := "1"					
						While !SCK->( EOF() ) .AND. SCK->( CK_FILIAL + CK_NUM ) == xFilial( "SCK" ) + cNumero .And. ! lSair																							
							// Se o item estiver Recusado, grava "Recusado" no cabecalho e sai da rotina
							If SCK->CK_XSTATUS == "3" 
								cStatus := SCK->CK_XSTATUS
								RecLock("SCJ", .F.)	
								SCJ->CJ_XSTATU := cStatus	
								SCJ->( MsUnlock() )
								lSair := .T.
							ElseIf SCK->CK_XSTATUS == "2"
								cStatus := SCK->CK_XSTATUS
								RecLock("SCJ", .F.)	
								SCJ->CJ_XSTATU := cStatus	
								SCJ->( MsUnlock() )
							ElseIf SCK->CK_XSTATUS == "4" .And. ! cStatus $ "2,3" // Aprovado
								cStatus := SCK->CK_XSTATUS
								RecLock("SCJ", .F.)	
								SCJ->CJ_XSTATU := cStatus	
								SCJ->( MsUnlock() )
							ElseIf SCK->CK_XSTATUS == "1" .And. cStatus == "1" // Liberado
								cStatus := SCK->CK_XSTATUS
								RecLock("SCJ", .F.)	
								SCJ->CJ_XSTATU := cStatus	
								SCJ->( MsUnlock() )	
							EndIf									
							SCK->(dbSkip())							
						EndDo		
					EndIf	
					//RecLock( "SCJ", .F. )	
					//SCJ->CJ_XSTATU := cStatus	
					//SCJ->( MsUnlock() )				
				Next nI
			
			Else //-- Pedido de venda
						
				dbSelectArea("SC5")
				SC5->(dbSetOrder(1)) // C5_FILIAL+C5_NUM
				dbSelectArea("SC6") 
				SC6->(dbSetOrder(1)) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO																			
				
				For nI := 1 To Len( aItemSel )				
					cNumero := aItemSel[nI][3]
					cItem := aItemSel[nI][4]
					cProduto := aItemSel[nI][5]
					nDesconto := aItemSel[nI][9]
					
					//1=Liberado; 2=Bloqueado; 3=Recusado; 4=Aprovado
					If SC6->(MsSeek(xFilial("SC6") + cNumero + cItem))						
						// -- Acao de Aprovar Pedido de Venda	
						If nOpc == 1					
							If SC6->C6_XSTATUS $ "1,4" // Itens liberados ou aprovados não poder aprovados
								MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para aprovação.", "Atenção")
							Else																		
							/*	//-- Diretor realizando sua aprovação do Pedido
								If __cUserID $ GetMV("MV_HUSCOM2") .And. __cUserID $ Alltrim(SC6->C6_HDIRETS) .And. _lDir // é diretor
									If SC6->C6_HENVDIR != 'S' .Or. __cUserID $ SC6->C6_HDAPROV
										MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para aprovação.", "Atenção")					
									Else										
										cMotivo := fTelaMot(cItem,cNumero,nOpc)																																			
										RecLock( "SC6", .F. )							
										SC6->C6_HDAPROV := Alltrim(SC6->C6_HDAPROV) +  __cUserID + ";" // Adiciono o ID do usuario no campo dos que aprovaram.
										SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Liberado após análise do Diretor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SC6->C6_HMOTANA := SC6->C6_HMOTANA + CRLF + cMotivo
										SC6->(MsUnlock())
										
										// Verifica se todos os diretores aprovaram							
										aDirAprov := Separa(Alltrim(SC6->C6_HDIRETS), ';', .F.) // Lista dos diretores que devem aprovar o item
										aDirOk    := Separa(Alltrim(SC6->C6_HDAPROV), ';', .F.) // LIsta dos diretores que ja aprovaram																		
										
										// Se todos os diretores liberaram, o item é aprovado
										If Len(aDirAprov) == Len(aDirOk)  
											RecLock( "SC6", .F. )				
											SC6->C6_XSTATUS := "4" // Aprovado																				
											SC6->C6_HDTAPR := dDataBase				
											SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Liberado por todos os Diretores na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
											SC6->C6_HCTRPED := "01" // Atualiza campo de Sit. de Produção											
											SC6->( MsUnlock() )
										EndIf
									EndIf																					
													
								//-- Gestor realizando sua aprovação do Pedido
								ElseIf __cUserID $ GetMV("MV_HUSCOM1") .And. SC6->C6_XSTATUS == "2" //20190222 .And. !_lDir // nao é diretor
																	
									/*
									nLimite := 0
									//testar se o gestor tem permissão para Aprovar						
									If SZ1->( MsSeek( xFilial("SZ1") + "2" ) ) // Tipo Gestor							
										While !SZ1->( EOF() ) .AND. SZ1->( Z1_FILIAL + Z1_TIPOREP ) == xFilial( "SZ1" ) + "2"								
											If Left( cProduto, 3 ) $ AllTrim( SZ1->Z1_LINPROD )	 // .And. SZ1->Z1_FINCAD == "P"							
												nLimite := SZ1->Z1_PERDESF //limite estipulado para qual o Gestor poderá liberar um item bloqueado										
												Exit									
											Endif								
											SZ1->( dbSkip() )								
										EndDo							
									Endif
									*/
								//20190301
								If (__cUserID $ GetMV("MV_HUSCOM1") .OR. __cUserID $ GetMV("MV_HUSCOM2") ) .And. SC6->C6_XSTATUS == "2" //20190222 .And. !_lDir // nao é diretor
								
									// Retorna o limite que o gestor podera aprovar									
									nLimite := fLimite(cProduto)
									
									If .t. //20190222 - para Paola -  nDesconto <= nLimite .AND. nLimite > 0		
										cMotivo := fTelaMot(cItem,cNumero,nOpc)					
										RecLock("SC6", .F.)
										SC6->C6_XSTATUS := "4"										
										SC6->C6_HDTAPR := dDataBase	
										SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Liberado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SC6->C6_HMOTANA := SC6->C6_HMOTANA + CRLF + cMotivo								
										SC6->( MsUnlock() )							
									Else							
										MsgAlert( "O item "+ cItem + " do Pedido " + cNumero + " está com desconto superior ao permitido para aprovação do Gestor. Encaminhe para Direção!", "Atenção!" )							
									EndIf						
								EndIf	
							
							EndIf
						
						// -- Acao de Reprovar Pedido de Venda
						ElseIf nOpc == 2
						
							If SC6->C6_XSTATUS $ "1,4"  // Itens liberados ou aprovados não poder ser recusados.
								MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para reprovar.", "Atenção")
							Else																		
								//-- Diretor Reprovando Pedido
								If __cUserID $ GetMV("MV_HUSCOM2") .And. __cUserID $ Alltrim(SC6->C6_HDIRETS) .And. _lDir // é diretor
									If SC6->C6_HENVDIR != 'S' .Or. __cUserID $ SC6->C6_HDRECUS
										MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para reprovar.", "Atenção")					
									ELse		
										cMotivo := fTelaMot(cItem,cNumero,nOpc)						
										RecLock("SC6", .F.)					
										SC6->C6_HDRECUS := Alltrim(SC6->C6_HDRECUS) +  __cUserID + ";" // Adiciono o ID do usuario no campo dos que aprovaram.
										SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Reprovado após análise do Diretor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SC6->C6_HMOTANA := SC6->C6_HMOTANA + CRLF + cMotivo
										SC6->C6_XSTATUS := "3" // Recusado	
										SC6->(MsUnlock())
									EndIf																					
													
								//-- Gestor Reprovando Pedido
								ElseIf __cUserID $ GetMV( "MV_HUSCOM1" ) .And. SC6->C6_XSTATUS == "2" .And. !_lDir // nao é diretor
								
									cMotivo := fTelaMot(cItem,cNumero,nOpc,.T.)					
									RecLock( "SC6", .F. )				
									SC6->C6_XSTATUS := "3" // Reprovado																	
									SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Reprovado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
									SC6->C6_HMOTANA := SC6->C6_HMOTANA + CRLF + cMotivo								
									SC6->(MsUnlock())
									/*							
									//testar se o gestor tem permissão para recusar					
									If SZ1->( MsSeek( xFilial( "SZ1" ) + "2" ) ) // Tipo Gestor							
										While !SZ1->( EOF() ) .AND. SZ1->( Z1_FILIAL + Z1_TIPOREP ) == xFilial( "SZ1" ) + "2"								
											If Left( cProduto, 3 ) $ AllTrim( SZ1->Z1_LINPROD )	 // .And. SZ1->Z1_FINCAD == "P"							
												nLimite := SZ1->Z1_PERDESF //limite estipulado para qual o Gestor poderá liberar um item bloqueado																						
												Exit
											Endif								
											SZ1->(dbSkip())								
										EndDo							
									Endif
									If nLimite > 0
									//If nDesconto <= nLimite .AND. nLimite > 0		
										cMotivo := fTelaMot(cItem,cNumero,nOpc,.T.)					
										RecLock( "SC6", .F. )				
										SC6->C6_XSTATUS := "3" // Reprovado																	
										SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Reprovado após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
										SC6->C6_HMOTANA := SC6->C6_HMOTANA + CRLF + cMotivo								
										SC6->(MsUnlock())
									Else							
										MsgAlert( "Item com bloqueio esta com desconto superior ao permitido para aprovação do Gestor. Encaminhe para Direção!", "Atenção!" )							
									Endif	
									*/						
								Endif	
							Endif
						
						// -- Acao de Encaminha a Direcao Pedido de Venda
						ElseIf nOpc == 3						
							If SC6->C6_XSTATUS $ "1,3,4" // Itens liberados ou aprovados ou rejeitados não poder ser Encaminhados.
								MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para encaminhar à Direção.", "Atenção")
							Else							 											
								//-- Somente gestores poderao encaminhar
								If __cUserID $ GetMV("MV_HUSCOM1") .And. !_lDir // .And. __cUserID $ Alltrim(SCK->CK_HRESPON) // nao é diretor 								
									If SC6->C6_HENVDIR == 'S' .Or. __cUserID $ SC6->C6_HDRECUS
										MsgAlert("O item "+ cItem + " do Pedido " + cNumero + " não está disponível para encaminhar à Direção.", "Atenção")					
									ELse							
										RecLock("SC6", .F.)
										SC6->C6_HENVDIR := "S"	
										SC6->C6_HDIRETS := Alltrim(GetMv("MV_HUSCOM2")) // Adiciona os diretores ao campo									
										SC6->C6_HHISTOR := SC6->C6_HHISTOR + CRLF + "Item Encaminhado a Direcao após análise do Gestor('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"										
										SC6->(MsUnlock())																			
									EndIf																																										
								EndIf	
							Endif						
						EndIf
					EndIf	
				
					// Atualiza o status do cabeçalho do Pedido
					lSair := .F.
					If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )	.and. SC5->( MsSeek( xFilial( "SC5" ) + cNumero ) ) 					
						cStatus := "1"					
						While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cNumero .And. ! lSair																							
							// Se o item estiver Recusado, grava "Recusado" no cabecalho e sai da rotina
							If SC6->C6_XSTATUS == "3" 
								cStatus := SC6->C6_XSTATUS
								RecLock("SC5", .F.)	
								SC5->C5_XSTATU := cStatus	
								SC5->C5_HCTRPED := "00"
								SC5->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "00","Z4_DESCRIC")
								SC5->( MsUnlock() )
								lSair := .T.
							ElseIf SC6->C6_XSTATUS == "2"
								cStatus := SC6->C6_XSTATUS
								RecLock("SC5", .F.)	
								SC5->C5_XSTATU := cStatus
								SC5->C5_HCTRPED := "00"
								SC5->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "00","Z4_DESCRIC")	
								SC5->( MsUnlock() )
							ElseIf SC6->C6_XSTATUS == "4" .And. ! cStatus $ "2,3" // Aprovado
								cStatus := SC6->C6_XSTATUS
								RecLock("SC5", .F.)	
								SC5->C5_XSTATU := cStatus	
								SC5->C5_HCTRPED := "01"
								SC5->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "01","Z4_DESCRIC")
								SC5->( MsUnlock() )
							ElseIf SC6->C6_XSTATUS == "1" .And. cStatus == "1" // Liberado
								cStatus := SC6->C6_XSTATUS
								RecLock("SC5", .F.)	
								SC5->C5_XSTATU := cStatus	
								SC5->C5_HCTRPED := "01"
								SC5->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "01","Z4_DESCRIC")
								SC5->( MsUnlock() )	
							EndIf															
							SC6->(dbSkip())	
						EndDo		
					EndIf			
				Next Ni 
			Endif		
		Endif		
	EndDo

	nY := _nView
	_nView := 0
	
	fBrowse( nY )

Return

/*/{Protheus.doc} fLimite
Retorna o limite máximo de desconto que o Gestor poderá liberar um item de orçamento ou pedido de venda
@type function
@author Bruno Silva
@since 21/11/2016
@version 1.0
@param cProd, character, Código do produto
@return nLimite, limite estipulado para qual o Gestor poderá liberar um item bloqueado.
@example
(examples)
@see (links_or_references)
/*/
Static Function fLimite(cProd)
	Local nLimite := 0  			
	dbSelectArea("SZ1")
	SZ1->(dbSetOrder(1))						
	If SZ1->(MsSeek( xFilial("SZ1") + "2")) // Tipo Gestor							
		While !SZ1->(EOF()) .AND. SZ1->(Z1_FILIAL + Z1_TIPOREP) == xFilial("SZ1") + "2"								
			If Left(cProd, 3) $ AllTrim(SZ1->Z1_LINPROD) .And. SZ1->Z1_FINCAD == "P"							
				nLimite := SZ1->Z1_PERDESF //limite estipulado para qual o Gestor poderá liberar um item bloqueado										
				Exit									
			Endif								
		SZ1->(dbSkip())								
		EndDo							
	Endif
Return nLimite

/*/{Protheus.doc} fTelaMot
Apresenta tela para informar o motivo da Aprovação/Reprovação.
@type function
@author Bruno Silva
@since 24/10/2016
@version 1.0
@param cItem, character, Item do Orcamento/Pedido
@param cNumero, character, Numero do Orcamento/Pedido
@param nOpc, numérico, 1=Aprova; 2=Reprova
@param lGestor, ${param_type}, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fTelaMot(cItem,cNumero,nOpc,lGestor)	

	Local cJustif := Space(200)
	Local nLin
	Local cTexto := ""
 	Local _cTitle := ""
 	Local _cUsuario := IIF(lGestor,"Gestor","Diretor")
 	Local _oDlg
 	
 	If nOpc == 1 // Aprovacao
 		_cTitle := "Motivo da Aprovação" 
 		cTexto := "Motivo Aprovação do "+ _cUsuario +"('" + __cUserID + "') "+ DTOC( dDataBase ) + " "+ Time() + ": "
 	ElseIf nOpc == 2 // Reprovacao
 		_cTitle := "Motivo da Reprovação"
 		cTexto := "Motivo Rerpvação do "+ _cUsuario +"('" + __cUserID + "') "+ DTOC( dDataBase ) + " "+ Time() + ": "
 	EndIf 		
 
	DEFINE MSDIALOG _oDlg TITLE _cTitle STYLE DS_MODALFRAME FROM 000,000 TO 200,630 PIXEL	
	nLin := 15
	@ nLin,010 Say "Número: " + Alltrim(cNumero) + " - Item: "+ Alltrim(cItem) Size 280,008 PIXEL OF _oDlg
	nLin += 15
	@ nLin,010 Say "Informe o motivo: " Size 280,008 PIXEL OF _oDlg
	nLin += 11
	@ nlin,010 MSGET oEndEntr VAR cJustif  Size 300,010 PIXEL OF _oDlg VALID !Empty(cJustif)						
	nLin += 25							
	@ nlin,220 Button "Confirmar" Size 047,012 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )		
	ACTIVATE MSDIALOG _oDlg CENTERED	
				
Return cTexto+ cJustif


/*/{Protheus.doc} ValidPerg
Função auxiliar para tratamento de perguntas	com cópia de SX1
@type function
@author totvs.servico
@since 28/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	Local i
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME	
	AADD (_aRegs, {cPerg, "01"  , "Exite Apenas Itens "  , "", "",  "mv_ch1", "C", 1                       ,  0,    0,  "C", "" ,  "mv_par01",  "Pendentes",  "",     "",  "",  "",    "Aprovados",  "",      "",      "", "",      "Reprovados",   "",      "",  "",  "",     "Todos",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})		
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Filtra os itens Pendentes, Aprovados,   ", "Reprovados ou Todos.                    ", "                                        "}})	

	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return



/*/{Protheus.doc} f102FatLeg
Exibe legendas da rotina.
@type function
@author Bruno Silva
@since 03/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function f102FatLeg ()       	

    aLegenda := {{"BR_VERDE","Liberado"},;
    			   {"BR_VERMELHO","Bloqueado"},;
    			   {"BR_PRETO","Reprovado"},;
    			   {"BR_AZUL","Aprovado"},;
                 {"BR_LARANJA","Enviado à Direcao"}}                                         

	BrwLegenda("Situação dos Itens.","Legenda",aLegenda)
Return

/*/{Protheus.doc} f102Param
Chama tela de parametros.
@type function
@author Bruno Silva
@since 03/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function f102Param()    

	If Pergunte(cPerg, .T.)		
		Processa( {|| f102Atual() }, "Aguarde", "Atualizando...",.F.)	
	EndIf	
	
Return
	
/*/{Protheus.doc} f102Atual
Atualiza grid dos itens.
@type function
@author Bruno Silva
@since 03/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function f102Atual()    
	nY := _nView
	_nView := 0	
	fBrowse( nY )
Return





