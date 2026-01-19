//{IX} ================================================================================
//{IX} 000032 = User Function FB501TMK()
//{IX} 000440 = Static Function fOperador( cCodVen, cNomeVen, cCodOper, cNomeOper  )
//{IX} 000464 = Static Function fValCli( cCodCli, cLojaCli, cNomeCli, cUF, _cChave )
//{IX} 000500 = Static Function fValVend( cCodVen, cNomeVen )
//{IX} 000524 = Static Function fValOper( cCodOper, cNomeOper )
//{IX} 000548 = Static Function fValCond( cCodCond, cNomeCond )
//{IX} 000571 = Static Function fPesquisa( _cChave )
//{IX} 000602 = Static Function fSelectSB1( cProduto, _cChave, cCodCli, cLojaCli, lPromo )
//{IX} 000707 = Static Function fTabPreco( cProduto, cCodCli, cLojaCli )
//{IX} 000745 = Static Function fLimpa( _cChave, lTudo )
//{IX} 000789 = Static Function fMargem(cCodTes)
//{IX} 000808 = Static Function fBuscaPromo()
//{IX} 000839 = Static Function fOrcamento( cCodCli, cLojaCli, cCodVen, cCodOper, cCodCond, cObs )
//{IX} 000880 = Static Function fChangeSB1( cProduto, cCodCli, cLojaCli )
//{IX} 000895 = Static Function fFecha()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*{Protheus.doc} FB501TMK
////tela para consulta de produtos de acordo com a classe/subclasse
////@type functionadmin
////@author Everson da Costa Almeida
////@since 02/08/2017
////@version 1.0
////@return ${return}, ${return_description}
////@example
////(examples)
////@see
////(links_or_references)
////@obs
//*/
User Function FB501TMK()
   Local aHEAD01  := {} //guarda as posições e dimensões dos objetos
   Local aFOOT01  := {} //guarda as posições e dimensões dos objetos
   Local cTitulo  := "Pesquisa Produtos"
   Local cCSSCombo := ""
   Local cCSSGet := " QLineEdit { border: 2px solid gray; border-radius: 10px; padding: 0 8px; background: white; selection-background-color: darkgray; } "
   Local cCodCli := Space( TAMSX3("A1_COD")[1] )
   Local cLojaCli := Space( TAMSX3("A1_LOJA")[1] )
   Local cNomeCli := Space( TAMSX3("A1_NOME")[1] )
   Local cCodVen := Space( TAMSX3("A3_COD")[1] )
   Local cNomeVen := Space( TAMSX3("A3_NOME")[1] )
   Local cCodOper := Space( TAMSX3("A3_COD")[1] )
   Local cNomeOper := Space( TAMSX3("A3_NOME")[1] )
   Local cCodCond := Space( TAMSX3( "C5_CONDPAG" )[1] )
   Local cNomeCond := Space( TAMSX3( "E4_DESCRI" )[1] )
   Local cTipo := ""
   Local cTabela := ""
   Local cUF := ""
   Local aCamposSUB := {}
   Local aHeadSUB := {}
   Local aColsSUB := {}
   Local aItens := { "Planilha - A", "Planilha - B", "Planilha - C", "Planilha - D", "Planilha - E" }
   Local aSZJ := {}
   Local cMemo := Space( 250 )
   Private _oSize := nil
   Private _oHead := nil
   Private _oCodCli := nil
   Private _oLojaCli := nil
   Private _oNomeCli := nil
   Private _oCodVen := nil
   Private _oNomeVen := nil
   Private _oCodOper := nil
   Private _oNomeOper := nil
   Private _oCodCond := nil
   Private _oNomeCond := nil
   Private _oUF := nil
   Private _oFoot := nil
   Private _oFoot02 := nil
   Private _oPesquisa := nil
   Private _oTipo := nil
   Private _oConfirma := nil
   Private _oGdSUB := nil
   Private _oGdSB1 := nil
   Private _oBody := nil
   Private _oBtFim := nil
   Private _nPreco := 0
   Private _nTotal := 0
   Private _oGdSZJ := nil
   Private _oTotal := nil
   Private _cChave := Space( 254 )
   Private _nRecno := 0
   SB1->( dbSetOrder( 1 ) )
   cCSSCombo += " QComboBox { "
   cCSSCombo += "     border: 1px solid gray; "
   cCSSCombo += "     border-radius: 3px; "
   cCSSCombo += "     padding: 1px 18px 1px 3px; "
   cCSSCombo += "     min-width: 6em; "
   cCSSCombo += " } "
   cCSSCombo += " QComboBox::drop-down { "
   cCSSCombo += "     subcontrol-origin: padding; "
   cCSSCombo += "     subcontrol-position: top right; "
   cCSSCombo += "     width: 15px; "
   cCSSCombo += "     border-left-width: 1px; "
   cCSSCombo += "     border-left-color: darkgray; "
   cCSSCombo += "     border-left-style: solid; " //just a single line "
   cCSSCombo += "     border-top-right-radius: 3px; " //same radius as the QComboBox
   cCSSCombo += "     border-bottom-right-radius: 3px; "
   cCSSCombo += " } "
   //atualiza os campos com os valores referentes ao usuário logado
   fOperador( @cCodVen, @cNomeVen, @cCodOper, @cNomeOper)
   cCodCond := "001"
   cNomeCond := "ORCAMENTO"
   _oSize := FwDefSize():New( .F. /*lEnchoiceBar*/ )
   _oSize:AddObject( "HEAD01" /*cIdentificador*/, 100 /*nTamX*/, 40 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
   _oSize:AddObject( "BODY01" /*cIdentificador*/, 100 /*nTamX*/, 05 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
   _oSize:AddObject( "FOOT01" /*cIdentificador*/, 100 /*nTamX*/, 55 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/, .T. /*lProporcao*/ )
   _oSize:lProp := .T.
   _oSize:lLateral := .F.
   _oSize:aMargins := { 3, 3, 3, 3 }
   _oSize:Process()
   aHEAD01 := {;
   _oSize:GetDimension( "HEAD01", "LININI" ),;
   _oSize:GetDimension( "HEAD01", "COLINI" ),;
   _oSize:GetDimension( "HEAD01", "LINEND" ),;
   _oSize:GetDimension( "HEAD01", "COLEND" ),;
   _oSize:GetDimension( "HEAD01", "XSIZE" ),;
   _oSize:GetDimension( "HEAD01", "YSIZE" ) }
   aBODY01 := {;
   _oSize:GetDimension( "BODY01", "LININI" ),;
   _oSize:GetDimension( "BODY01", "COLINI" ),;
   _oSize:GetDimension( "BODY01", "LINEND" ),;
   _oSize:GetDimension( "BODY01", "COLEND" ),;
   _oSize:GetDimension( "BODY01", "XSIZE" ),;
   _oSize:GetDimension( "BODY01", "YSIZE" ) }
   aFOOT01 := {;
   _oSize:GetDimension( "FOOT01", "LININI" ),;
   _oSize:GetDimension( "FOOT01", "COLINI" ),;
   _oSize:GetDimension( "FOOT01", "LINEND" ),;
   _oSize:GetDimension( "FOOT01", "COLEND" ),;
   _oSize:GetDimension( "FOOT01", "XSIZE" ),;
   _oSize:GetDimension( "FOOT01", "YSIZE" ) }
   //montagem da tela principal
   _oTela := MsDialog():New( _oSize:aWindSize[1] /*nTop*/, _oSize:aWindSize[2] /*nLeft*/, _oSize:aWindSize[3] /*nBottom*/,;
   _oSize:aWindSize[4] /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
   nOr(WS_VISIBLE,WS_POPUP) /*uParam9*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, /*uParam12*/, /*oWnd*/, .T. /*lPixel*/,/*uParam15*/, /*uParam16*/, /*uParam17*/, /*lTransparent*/ )
   //monta 3 paineis horizontais principais
   _oHead   := TPanel():New( aHEAD01[1] /*nRow*/, aHEAD01[2] /*nCol*/, "" /*cText*/, _oTela /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, aHEAD01[5] /*nWidth*/, aHEAD01[6] /*nHeight*/, /*lLowered*/, /*lRaised*/ )
   _oBody  := TPanel():New( aBODY01[1] /*nRow*/, aBODY01[2] /*nCol*/, "MEDLIVE - CALLCENTER" /*cText*/, _oTela /*oWnd*/, TFont():New( "Arial",,18,,.T.,,,,,.f. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, aBODY01[5] /*nWidth*/, aBODY01[6] /*nHeight*/, /*lLowered*/, /*lRaised*/ )
   _oFoot   := TPanel():New( aFOOT01[1] /*nRow*/, aFOOT01[2] /*nCol*/, "" /*cText*/, _oTela /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, aFOOT01[5] /*nWidth*/, aFOOT01[6] /*nHeight*/, /*lLowered*/, /*lRaised*/ )
   //
   //
   //
   //
   //
   //painel superior
   //quebro o painel horizontal superior em dois outros paineis verticais
   _oScroll01  := TScrollArea():New( _oHead /*oWnd*/, 0 /*nRow*/, 0 /*nCol*/, 0 /*nHeight*/, aHEAD01[5] / 3 /*nWidth*/ )
   _oScroll01:Align := CONTROL_ALIGN_LEFT
   //
   _oCodCli  := TGet():New( 3 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cCodCli := U, cCodCli ) }/*bSetGet*/,;
   _oScroll01 /*oWnd*/, 60 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| fValCli( @cCodCli, @cLojaCli, @cNomeCli, @cUF, @_cChave ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "SA1" /*F3*/, "" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .T. /*lHasButton*/, .F. /*lNoButton*/, /*uParam30*/, "Cliente"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, ""/*cPlaceHold*/ )
   _oLojaCli  := TGet():New( 3 /*nRow*/, 65 /*nCol*/, {|U| If( PCount() > 0, cLojaCli := U, cLojaCli ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 25 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| fValCli( @cCodCli, @cLojaCli, @cNomeCli, @cUF, @_cChave ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cLojaCli" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Loja"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oNomeCli  := TGet():New( 3 /*nRow*/, 95 /*nCol*/, {|U| If( PCount() > 0, cNomeCli := U, cNomeCli ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 90 /*nWidth*/, 15 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .F.} /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cNomeCli" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Nome"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oUF  := TGet():New( 3 /*nRow*/, 192 /*nCol*/, {|U| If( PCount() > 0, cUF := U, cUF ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 20 /*nWidth*/, 15 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .F.} /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cUF" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "UF"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   //
   _oCodVen  := TGet():New( 28 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cCodVen := U, cCodVen ) }/*bSetGet*/,;
   _oScroll01 /*oWnd*/, 60 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| fValVend( @cCodVen, @cNomeVen ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "SA3" /*F3*/, "cCodVen" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .T. /*lHasButton*/, .F. /*lNoButton*/, /*uParam30*/, "Vendedor"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oNomeVen  := TGet():New( 28 /*nRow*/, 65 /*nCol*/, {|U| If( PCount() > 0, cNomeVen := U, cNomeVen ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 90 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .F.} /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cNomeVen" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Nome"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   //
   _oCodOper  := TGet():New( 53 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cCodOper := U, cCodOper ) }/*bSetGet*/,;
   _oScroll01 /*oWnd*/, 60 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| fValOper( @cCodOper, @cNomeOper ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "SU7" /*F3*/, "cCodOper" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .T. /*lHasButton*/, .F. /*lNoButton*/, /*uParam30*/, "Operador"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oNomeOper  := TGet():New( 53 /*nRow*/, 65 /*nCol*/, {|U| If( PCount() > 0, cNomeOper := U, cNomeOper ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 90 /*nWidth*/, 15 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .F.} /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cNomeOper" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Nome"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   //
   _oCodCond  := TGet():New( 78 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cCodCond := U, cCodCond ) }/*bSetGet*/,;
   _oScroll01 /*oWnd*/, 60 /*nWidth*/, 15 /*nHeight*/, /*cPict*/, {|| fValCond( @cCodCond, @cNomeCond ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "SE4" /*F3*/, "cCodCond" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .T. /*lHasButton*/, .F. /*lNoButton*/, /*uParam30*/, "Condição"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oNomeCond  := TGet():New( 78 /*nRow*/, 65 /*nCol*/, {|U| If( PCount() > 0, cNomeCond := U, cNomeCond ) } /*bSetGet*/,;
   _oScroll01 /*oWnd*/, 90 /*nWidth*/, 15 /*nHeight*/, "@!" /*cPict*/, {|| .T. } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, {|| .F.} /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, "" /*F3*/, "cNomeCond" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "Descrição"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   //
   _oCodCli:SetCss( cCSSGet )
   _oLojaCli:SetCss( cCSSGet )
   _oNomeCli:SetCss( cCSSGet )
   _oUF:SetCss( cCSSGet )
   _oCodVen:SetCss( cCSSGet )
   _oNomeVen:SetCss( cCSSGet )
   _oCodOper:SetCss( cCSSGet )
   _oNomeOper:SetCss( cCSSGet )
   _oCodCond:SetCss( cCSSGet )
   _oNomeCond:SetCss( cCSSGet )
   //
   //montagem da grade de dados para produtos que serão incluídos no orçamento
   aCamposSUB  := { "UBITEM", "UBPRODUTO", "UBDESCRI", "UBQUANT", "UBVRUNIT", "UBMPLUCRO", "UBOPER", "UBTES", "UBVLRITEM", "UBPROMO", "UBLOTE" }
   //
   SX3->( dbSetOrder( 2 ) )
   //
   SX3->( MsSeek( "UB_ITEM" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBITEM" /*2*/, SX3->X3_PICTURE /*3*/, SX3->X3_TAMANHO /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_PRODUTO" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBPRODUTO" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "U_FB910TMK( 'UBPRODUTO', 2, .F. ) .AND. U_FB910TMK( 'UBPRODUTO', 1, .F. )" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_DESCRI" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBDESCRI" /*2*/, SX3->X3_PICTURE /*3*/, 30 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_QUANT" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBQUANT" /*2*/, SX3->X3_PICTURE /*3*/, 10/*4*/, SX3->X3_DECIMAL /*5*/,;
   "U_FB910TMK( 'UBQUANT', 2, .F. ) .AND. U_FB910TMK( 'UBQUANT', 1, .F. )" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_VRUNIT" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBVRUNIT" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "U_FB910TMK( 'UBVRUNIT', 1, .F. )" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_MPLUCRO" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBMPLUCRO" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_OPER" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBOPER" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "U_FB910TMK( 'UBPRODUTO', 2, .F. ) .AND. U_FB910TMK( 'UBPRODUTO', 1, .F. )" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_TES" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBTES" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_VLRITEM" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBVLRITEM" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, .F. /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_PROMO" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBPROMO" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, /*SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, .F. /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   SX3->( MsSeek( "UB_LOTE" ) )
   AADD( aHeadSUB, { TRIM( SX3->X3_TITULO ) /*1*/, "UBLOTE" /*2*/, SX3->X3_PICTURE /*3*/, 10 /*4*/, SX3->X3_DECIMAL /*5*/,;
   "" /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, /*SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
   SX3->X3_RELACAO /*12*/, .F. /*13*/, SX3->X3_VISUAL /*14*/, /*SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
   //
   //
   _oGdSUB  := MsNewGetDados():New( 0 /*nTop*/, 0 /*nLeft*/, 0 /*nBottom*/, 0 /*nRight*/, GD_INSERT + GD_UPDATE + GD_DELETE /*nStyle*/,;
   "U_FB910TMK( , ,  .F. )" /*cLinhaOk*/, "AllWaysTrue" /*cTudoOk*/, "+++UBITEM" /*cIniCpos*/, aCamposSUB /*aAlter*/, 0 /*nFreeze*/, 9999 /*nMax*/, /*cFieldOk*/,;
   "AllWaysTrue" /*cSuperDel*/, " U_FB910TMK( ,, .T. )" /*cDelOk*/, _oHead /*oWnd*/, aHeadSUB /*Header*/, aColsSUB /*aCols*/, /*uChange*/, /*cTela*/ )
   _oGdSUB:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   //_oGdSUB:oBrowse:SetCss( cCSSGrid )
   //
   //
   //grande espaço em branco para encontrar melhor a divisão entre norte e sul
   //
   //
   //       N
   // L  +  O
   //   S
   //
   //
   //painel central
   _oBtFim  := TButton():New( 0 /*nRow*/, 0 /*nCol*/, "GERAR ORÇAMENTO" /*cCaption*/, _oBody /*oWnd*/, {|| fOrcamento( cCodCli, cLojaCli, cCodVen, cCodOper, cCodCond, cMemo ) } /*bAction*/, 100 /*nWidth*/,;
   0 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
   _oBtFim:Align := CONTROL_ALIGN_LEFT
   _oBtFim:SetCss( 'QPushButton{ font-family: Arial; color: #ffffff; padding: 6px; background: red; } QPushButton:hover { background: red; text-decoration: none;}' )
   _oBtFecha  := TButton():New( 0 /*nRow*/, 0 /*nCol*/, " X " /*cCaption*/, _oBody /*oWnd*/, {|| fFecha() }/*bAction*/, 25 /*nWidth*/,;
   0 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
   _oBtFecha:Align := CONTROL_ALIGN_RIGHT
   _oBtFecha:SetCss( 'QPushButton{ font-family: Arial; color: #ffffff; padding: 6px; background: red; } QPushButton:hover { background: red; text-decoration: none;}' )
   _oTotal := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/,;
   TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/,;
   0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
   _oTotal:Align := CONTROL_ALIGN_RIGHT
   //
   //
   //
   //grande espaço em branco para encontrar melhor a divisão entre norte e sul
   //
   //
   //
   //painel inferior
   //quebro o painel inferior em dois paineis verticais
   _oFoot02  := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "" /*cText*/, _oFoot /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_HGRAY /*nClrBack*/, ( aHEAD01[5] * 60 ) / 100 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
   _oFoot02:Align := CONTROL_ALIGN_LEFT
   _oFoot03  := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "" /*cText*/, _oFoot /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_HGRAY /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
   _oFoot03:Align := CONTROL_ALIGN_ALLCLIENT
   //painel de pesquisa
   _oPesquisa := TPanel():New( 2 /*nRow*/, 2 /*nCol*/, "" /*cText*/, _oFoot02 /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0/*nWidth*/, ( aFOOT01[6] * 45 ) / 100 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
   _oPesquisa:Align := CONTROL_ALIGN_TOP
   _oParam := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "" /*cText*/, _oPesquisa /*oWnd*/, nil /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 180 /*nWidth*/, 0 /*nHeight*/,  /*lLowered*/, /*lRaised*/ )
   _oParam:Align := CONTROL_ALIGN_LEFT
   _oGet := TGet():New( 3 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, _cChave := U, _cChave ) } /*bSetGet*/,;
   _oParam /*oWnd*/, 170 /*nWidth*/, 15 /*nHeight*/, "@!"/*cPict*/, {|| fPesquisa( @_cChave ) } /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "_cChave" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, ""/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, " Digite sua Pesquisa"/*cPlaceHold*/ )
   _oGet:SetCss( cCSSGet )
   //
   _oTipo := TComboBox():New( 24 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cTipo := U, cTipo ) }  /*bSetGet*/, {"Classe/SubClasse", "Descrição", "Produto"} /*nItens*/,;
   80 /*nWidth*/, 60 /*nHeight*/, _oParam /*oWnd*/, /*uParam8*/, {|| fLimpa( @_cChave, .F. ) } /*bChange*/, /*bValid*/, /*nClrBack*/, /*nClrText*/, ;
   .T. /*lPixel*/,/*oFont*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/, /*uParam20*/, /*uParam21*/, "cTipo" /*cReadVar*/,/*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/  )
   _oTipo:SetCss( cCSSCombo )
   //
   _oTabela := TComboBox():New( 24 /*nRow*/, 94 /*nCol*/, {|U| If( PCount() > 0, cTabela := U, cTabela ) } /*bSetGet*/, aItens /*nItens*/,;
   80 /*nWidth*/, 60 /*nHeight*/, _oParam /*oWnd*/, /*uParam8*/, /*bChange*/, /*bValid*/, /*nClrBack*/, /*nClrText*/, ;
   .T. /*lPixel*/, /*oFont*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/, /*uParam20*/, /*uParam21*/, "cTabela" /*cReadVar*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/  )
   _oTabela:SetCss( cCSSCombo )
   //não alterar o nome das variáveis, pois são usadas no FB107FAT
   nICMS := 0
   nIPI := 0
   nCofins := 0
   _oICMS := TGet():New( 40 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, nICMS := U, nICMS ) } /*bSetGet*/,;
   _oParam /*oWnd*/, 40 /*nWidth*/, 15 /*nHeight*/, "@E 99.999"/*cPict*/, /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/, /*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "nICMS" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "%ICMS"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oICMS:SetCss( cCSSGet )
   _oIPI := TGet():New( 40 /*nRow*/, 55 /*nCol*/, {|U| If( PCount() > 0, nIPI := U, nIPI ) } /*bSetGet*/,;
   _oParam /*oWnd*/, 40 /*nWidth*/, 15 /*nHeight*/, "@E 99.999"/*cPict*/, /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/, /*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "nIPI" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "%IPI"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oIPI:SetCss( cCSSGet )
   _oCOFINS := TGet():New( 40 /*nRow*/, 107 /*nCol*/, {|U| If( PCount() > 0, nCOFINS := U, nCOFINS ) } /*bSetGet*/,;
   _oParam /*oWnd*/, 40 /*nWidth*/, 15 /*nHeight*/, "@E 99.999"/*cPict*/, /*bValid*/, CLR_BLACK /*nClrFore*/, ;
   CLR_WHITE /*nClrBack*/,/*oFont*/, /*uParam12*/, /*uParam13*/, .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,/*bChange*/, .T. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "nCOFINS" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .T. /*lNoButton*/, /*uParam30*/, "%COFINS"/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, /*cPlaceHold*/ )
   _oCOFINS:SetCss( cCSSGet )
   _oParam2 := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "R$" + Transform( _nPreco, "@E 99,999,999.99999" ) /*cText*/, _oPesquisa /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, .T. /*lRaised*/ )
   _oParam2:Align := CONTROL_ALIGN_ALLCLIENT
   _oBtPreco  := TButton():New( 0 /*nRow*/, 3 /*nCol*/, "VER PREÇO" /*cCaption*/, _oParam2 /*oWnd*/, {|| fTabPreco( SB1->B1_COD, cCodCli, cLojaCli ) } /*bAction*/, 0 /*nWidth*/,;
   15 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
   _oBtPreco:Align := CONTROL_ALIGN_BOTTOM
   //grade inferior esquerda para produtos
   _oGdSB1 := TCBrowse():New( 0 /*nRow*/, 0 /*nCol*/, 0 /*nWidth*/, 0 /*nHeight*/, /*bLine*/, /*aHeaders*/,/*aColSizes*/,;
   _oFoot02 /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/,;
   "SB1" /*cAlias*/, .T. /*lPixel*/,/*bWhen*/, /*Param24*/, /*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )
   _oGdSB1:AddColumn( TCColumn():New( "Descrição" /*cTitulo*/, {|| SB1->B1_DESC } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "UB_VRUNIT" )[1] + 60 /*nLargura*/, .F. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   //
   _oGdSB1:AddColumn( TCColumn():New( "Produto" /*cTitulo*/, {|| SB1->B1_COD } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "B1_COD" )[1] /*nLargura*/, .F. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSB1:AddColumn( TCColumn():New( "Saldo" /*cTitulo*/, {|| ( SB2->( MsSeek( xFilial( "SB2" ) + SB1->( B1_COD + B1_LOCPAD ) ) ), SALDOSB2() ) } /*bData*/,;
   X3PICTURE( "UB_QUANT" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/, TamSX3( "UB_QUANT" )[1]  + 10 /*nLargura*/, .F. /*uImagem*/,;
   .F. /*lEdit*/, /*uParam10*/, /*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSB1:AddColumn( TCColumn():New( "Classe" /*cTitulo*/, {|| SB1->B1_MDESCCL } /*bData*/, "@!" /*cPicture*/, /*uParam4*/, /*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "B1_MDESCCL" )[1]  + 20 /*nLargura*/, .F. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/, /*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSB1:AddColumn( TCColumn():New( "SubClasse" /*cTitulo*/, {|| SB1->B1_DESCSCL } /*bData*/, "@!" /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "B1_DESCSCL" )[1]  + 20 /*nLargura*/, .F. /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSB1:Align := CONTROL_ALIGN_ALLCLIENT
   _oGdSB1:bLDblClick := {|| fSelectSB1( SB1->B1_COD, _cChave, cCodCli, cLojaCli, .F. ) }
   _oGdSB1:bChange := {|| fChangeSB1( SB1->B1_COD, cCodCli, cLojaCli )}
   //grade de produtos promocionais
   _oGdSZJ := TCBrowse():New( 0 /*nRow*/, 0 /*nCol*/, 0 /*nWidth*/, 0 /*nHeight*/, /*bLine*/, /*aHeaders*/, /*aColSizes*/,;
   _oFoot03 /*oWnd*/, /*cField*/, /*uValue1*/, /*uValue2*/, /*bChange*/, /*bLDblClick*/, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nClrFore*/, /*nClrBack*/, /*cMsg*/, /*Param20*/,;
   "" /*cAlias*/, .T. /*lPixel*/, /*bWhen*/, /*Param24*/, /*bValid*/, .T. /*lHScroll*/, .T. /*lVScroll*/ )
   _oGdSZJ:Align := CONTROL_ALIGN_ALLCLIENT
   _oGdSZJ:bLDblClick := {|| fSelectSB1( aSZJ[_oGdSZJ:nAt][2], _cChave, cCodCli, cLojaCli, .T. ) }
   //
   _oGdSZJ:AddColumn( TCColumn():New( "Promoção" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][1] } /*bData*/, X3PICTURE( "ZJ_PROMO" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_PROMO" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/, /*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Produto" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][2] } /*bData*/, X3PICTURE( "ZJ_PRODUTO" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_PRODUTO" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Descrição" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][3] } /*bData*/, X3PICTURE( "B1_DESC" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "B1_DESC" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Quantidade" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][4] } /*bData*/, X3PICTURE( "ZJ_QUANT" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_QUANT" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Valor Unit." /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][5] } /*bData*/, X3PICTURE( "ZJ_PRECO" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_PRECO" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Desconto" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][6] } /*bData*/, X3PICTURE( "ZJ_DESCONT" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_DESCONT" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Lote" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][7] } /*bData*/, X3PICTURE( "ZJ_LOTECTL" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_LOTECTL" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Data Valid." /*cTitulo*/, {|| SToD(aSZJ[_oGdSZJ:nAt][8]) } /*bData*/,;
   X3PICTURE( "ZJ_DTVALID" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_DTVALID" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Data Ini." /*cTitulo*/, {|| SToD(aSZJ[_oGdSZJ:nAt][9]) } /*bData*/, X3PICTURE( "ZJ_DTINI" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_DTINI" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Data Fim" /*cTitulo*/, {|| SToD(aSZJ[_oGdSZJ:nAt][10]) } /*bData*/, X3PICTURE( "ZJ_DTFIM" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_DTFIM" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   _oGdSZJ:AddColumn( TCColumn():New( "Observação" /*cTitulo*/, {|| aSZJ[_oGdSZJ:nAt][11] } /*bData*/, X3PICTURE( "ZJ_OBS" ) /*cPicture*/, /*uParam4*/,/*uParam5*/, /*cAlinhamento*/,;
   TamSX3( "ZJ_OBS" )[1] + 10 /*nLargura*/, /*uImagem*/, .F. /*lEdit*/, /*uParam10*/,/*bValid*/, /*uParam12*/, /*uParam13*/, /*uParam14*/ ) /*oObjeto*/)
   //aSZJ := fBuscaPromo()
   _oGdSZJ:SetArray( aSZJ )
   _oMemo  := TGet():New( 3 /*nRow*/, 3 /*nCol*/, {|U| If( PCount() > 0, cMemo := U, cMemo ) }/*bSetGet*/,;
   _oFoot03 /*oWnd*/, 60 /*nWidth*/, 15 /*nHeight*/, /*cPict*/,  /*bValid*/, CLR_BLACK /*nClrFore*/, CLR_WHITE /*nClrBack*/, /*oFont*/, /*uParam12*/, /*uParam13*/,;
   .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*bWhen*/, /*uParam18*/, /*uParam19*/,;
   {|| }/*bChange*/, .F. /*lReadOnly*/, .F. /*lPassword*/, /*F3*/, "cMemo" /*cReadVar*/, /*uParam25*/, /*uParam26*/, /*uParam27*/,;
   .F. /*lHasButton*/, .F. /*lNoButton*/, /*uParam30*/, ""/*cLabelText*/, 1 /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/, ""/*cPlaceHold*/ )
   _oMemo:SetCss( cCSSGet )
   _oMemo:Align := CONTROL_ALIGN_BOTTOM
   SA1->( dbSetOrder( 1 ) )
   Pergunte( "MTC010", .F. )
   _oCodCli:SetFocus()
   // -- atalho para ultimo preco
   SetKey( VK_F9, {|| u_FB001TMK("" ,cCodCli ,cLojaCli ,"" ,"") } )
   _oTela:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, /*bValid*/, /*uParam6*/, /*bInit*/, /*uParam8*/, /*uParam9*/ )
Return
//
///*{Protheus.doc} fOperador
//Atualiza os campos conforme dados do usuário logado.
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fOperador( cCodVen, cNomeVen, cCodOper, cNomeOper  )
   Local cIDUsuario := RetCodUsr()
   SU7->( dbSetOrder( 4 ) )
   If SU7->( MsSeek( xFilial( "SU7" ) + cIDUsuario ) )
      cCodOper := SU7->U7_COD
      cNomeOper := SU7->U7_NOME
   Else
      MsgAlert( "Atenção! Usuário não possui cadastro relacionado a operadores.", "Atenção!" )
   Endif
   //o vendedor deverá ser atrelado ao cliente, não ao usuário
Return
///*{Protheus.doc} fValCli
//Valida o campo cliente/loja e preenche os outros campos
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return lRetorno, lógico identificando que está válido
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fValCli( cCodCli, cLojaCli, cNomeCli, cUF, _cChave )
   Local lRet := .T.
   Default _cChave := ""
   fLimpa( _cChave, .T. ) //limpa todos os dados da tela
   If !Empty( cLojaCli ) .AND. !Empty( cCodCli )
      SA1->( dbSetOrder( 1 ) )
      If SA1->( MsSeek( FWxFilial( "SA1" ) + cCodCli + cLojaCli ) )
         SA3->( dbSetOrder( 1 ) )
         If SA3->( MsSeek( FWxFilial( "SA3" ) + SA1->A1_VEND ) )
            _oCodVen:cText  := SA3->A3_COD
            _oNomeVen:cText := SA3->A3_NOME
         EndIf
         cUF := SA1->A1_EST
         cNomeCli := SA1->A1_NREDUZ
         If Empty(  cLojaCli )
            cLojaCli := SA1->A1_LOJA
         Endif
      Else
         lRet := .F.
      Endif
   Endif
   //_oGet:SetFocus()
Return lRet
///*{Protheus.doc} fValVend
//Valida o campo vendedor e preenche os outros campos
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return lRetorno, lógico identificando que está válido
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fValVend( cCodVen, cNomeVen )
   Local lRet := .T.
   If !Empty( cCodVen )
      SA3->( dbSetOrder( 1 ) )
      If SA3->( MsSeek( xFilial( "SA3" ) + cCodVen ) )
         cNomeVen := SA3->A3_NOME
      Else
         lRet := .F.
      Endif
   Endif
Return lRet
///*{Protheus.doc} fValOper
//Valida o campo operador e preenche os outros campos
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return lRetorno, lógico identificando que está válido
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fValOper( cCodOper, cNomeOper )
   Local lRet := .T.
   If !Empty( cCodOper )
      SU7->( dbSetOrder( 1 ) )
      If SU7->( MsSeek( xFilial( "SU7" ) + cCodOper ) )
         cNomeOper := SU7->U7_NOME
      Else
         lRet := .F.
      Endif
   Endif
Return lRet
///*{Protheus.doc} fValCond
//Valida o campo condição de pagamento e preenche os outros campos
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return lRetorno, lógico identificando que está válido
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fValCond( cCodCond, cNomeCond )
   Local lRet := .T.
   If !Empty( cCodCond )
      SE4->( dbSetOrder( 1 ) )
      If SE4->( MsSeek( xFilial( "SE4" ) + cCodCond ) )
         cNomeCond := SE4->E4_DESCRI
      Else
         lRet := .F.
      Endif
   Endif
Return lRet
///*{Protheus.doc} fPesquisa
//Pesquisa para busca de produtos e classe/subclasse
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//(links_or_references)
//@obs
//*/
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
///*{Protheus.doc} fSelectSB1
//Inclui o produto da SB1 para a SUB(Grade Superior)
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fSelectSB1( cProduto, _cChave, cCodCli, cLojaCli, lPromo )
   Local nLinha  := Len( _oGdSUB:aCols )
   Local aProduto  := {}
   Local nPreco  := 0
   Local nPosSB1  := _oGDSB1:nAt
   Local cTES   := ""
   Local cPromo  := ""
   Local cLote  := ""
   _nRecno := SB1->( RECNO() )
   Default cProduto  := SB1->B1_COD
   Default lPromo   := .F.
   If Empty( cProduto )
      Return
   Endif
   If !Empty( GDFieldGet( "UBPRODUTO", nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols ) )
      U_FB910TMK()
      fPesquisa( _cChave )
      SB1->( dbGoTo( _nRecno ) )
      _oGdSUB:AddLine( .T., .T. )
      _oGdSUB:oBrowse:Refresh( .T. )
      nLinha ++
   Endif
   If Empty( cCodCli ) .OR. Empty( cLojaCli )
      MsgAlert( "Informe Cliente + Loja válidos!" )
      Return
   Endif
   If !lPromo
      If _oTipo:nAt == 1 //para classe e subclasse busca o produto com melhor preço e quantidade em estoque que pertence a classe/subclasse
         aProduto := U_FB107FAT( SB1->B1_MCLASSE, SB1->B1_MSUBCLA, SB1->B1_QE, SA1->A1_CGC)
         If Len( aProduto ) > 0
            SB1->( MsSeek( FWxFilial( "SB1" ) + aProduto[1] ) )
            nPreco := aProduto[4]
         Else
            SB1->( dbSetOrder( 1 ) ) // é necessário, não remover devido as outras rotinas que movem o cursor na tabela. e tenho dito
            SB1->( MsSeek( FWxFilial( "SB1" ) + cProduto ) )
            MsgInfo( "Melhor preço não identificado! Informe o preço no produto.", "Atenção!" )
         Endif
      Else
         //--------------------------------------
         //nPreco := U_geraPrc()  // SUBSTITUIDO PELO CALCVALS EM 13/07/20 - MACHADO
         // -- busca dados do cliente
         _lProspect:= SZ7->Z7_TPCLIEN == "P"
         _cCliPrc  := SZ7->Z7_CLIENTE
         _cLojPrc  := SZ7->Z7_LOJA
         nPreco:=u_calcvals(.t.,.f., sb1->b1_cod, _cCliPrc, _cLojPrc)[1]
         //--------------------------------------
         _oParam2 := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "R$" + Transform( nPreco, "@E 99,999,999.99999" ) /*cText*/, _oPesquisa /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
         CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, .T. /*lRaised*/ )
         _oParam2:Align := CONTROL_ALIGN_ALLCLIENT
         _oBtPreco  := TButton():New( 0 /*nRow*/, 3 /*nCol*/, "VER PREÇO" /*cCaption*/, _oParam2 /*oWnd*/, {|| fTabPreco( SB1->B1_COD, cCodCli, cLojaCli ) } /*bAction*/, 0 /*nWidth*/,;
         15 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
         _oBtPreco:Align := CONTROL_ALIGN_BOTTOM
      Endif
   Else
      If lPromo
         fPesquisa( "" )
         SB1->( dbSetOrder( 1 ) )
         SB1->( MsSeek( xFilial( "SB1" ) + PadR( cProduto, TamSX3( "B1_COD" )[1] ) ) )
         nPreco  := _oGdSZJ:aArray[_oGdSZJ:nAT][5]
         cPromo  := _oGdSZJ:aArray[_oGdSZJ:nAT][1]
         cLote  := _oGdSZJ:aArray[_oGdSZJ:nAT][7]
      EndIf
   Endif
   cTES := MaTesInt( 2, "01", cCodCli, cLojaCli, "C", SB1->B1_COD )
   GdFieldPut( "UBPRODUTO", SB1->B1_COD      , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBDESCRI",  SB1->B1_DESC     , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBQUANT",  SB1->B1_QE      , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBVRUNIT",  nPreco       , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBMPLUCRO", Iif( lPromo, 0, fMargem(cTES) ) , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBOPER",  "01"       , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBTES",  cTES       , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBVLRITEM", SB1->B1_QE * nPreco    , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBPROMO",  cPromo       , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   GdFieldPut( "UBLOTE",  cLote       , nLinha, _oGdSUB:aHeader, _oGdSUB:aCols )
   if gdDeleted(nLinha, _oGdSUB:aHeader, _oGdSUB:aCols)
      //alert("subtraindo")
      _nTotal -= ( SB1->B1_QE * nPreco )
   else
      //alert("somando")
      _nTotal += ( SB1->B1_QE * nPreco )
   endif
   FreeObj( _oTotal )
   _oTotal := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
   _oTotal:Align := CONTROL_ALIGN_RIGHT
   _oGdSUB:AddLine( .T., .T. )
   _oGdSUB:oBrowse:Refresh( .T. )
   fPesquisa( _cChave )
   SB1->( dbGoTo( _nRecno ) )
   //_oGdSB1:DrawSelect()
   _oGdSB1:Refresh()
Return
///*{Protheus.doc} fTabPreco
//Calcula o preço pela planilha de tabela de preços
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fTabPreco( cProduto, cCodCli, cLojaCli )
   Local lMaFis   := .F.
   Local cTexto   := ""
   If Empty( cProduto )
      Return
   Endif
   If Empty( cCodCli ) .OR. Empty( cLojaCli )
      MsgAlert( "Informe Cliente + Loja válidos!" )
      Return
   Endif
   SB1->( dbSetOrder( 1 ) )
   SB1->( MsSeek( xFilial( "SB1" ) + cProduto ) )
   // _nPreco := U_geraPrc()  // substituido pelo calcvals em 13/07/20 - machado
   _nPreco := u_calcvals(.t.,.f., sb1->b1_cod, cCodCli, cLojaCli)[1]
   cTexto := Transform( _nPreco, "@E 99,999,999.99999" )
   _oParam2 := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "R$" + cTexto /*cText*/, _oPesquisa /*oWnd*/, TFont():New( "Arial Black",,30,,.T.,,,,,.f. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
   _oParam2:Align := CONTROL_ALIGN_ALLCLIENT
   _oBtPreco  := TButton():New( 0 /*nRow*/, 3 /*nCol*/, "VER PREÇO" /*cCaption*/, _oParam2 /*oWnd*/, {|| fTabPreco( SB1->B1_COD, cCodCli, cLojaCli ) } /*bAction*/, 0 /*nWidth*/,;
   15 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
   _oBtPreco:Align := CONTROL_ALIGN_BOTTOM
   If lMafis
      MaFisRestore()
   Endif
Return
///*{Protheus.doc} fLimpa
//Limpa o campo de pesquisa e atualiza a grade inferior
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fLimpa( _cChave, lTudo )
   Local cTexto := ""
   Local cCodCli := _oCodCli:cText
   Local cLojaCli := _oLojaCli:cText
   Default lTudo := .F.
   If !Empty( _cChave )
      _cChave := Space( 254 )
      fPesquisa( _cChave )
   Endif
   cTexto := Transform( 0, "@E 99,999,999.99999" )
   _oParam2 := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "R$" + cTexto /*cText*/, _oPesquisa /*oWnd*/, TFont():New( "Arial Black",,30,,.T.,,,,,.f. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
   CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
   _oParam2:Align := CONTROL_ALIGN_ALLCLIENT
   _oBtPreco  := TButton():New( 0 /*nRow*/, 3 /*nCol*/, "VER PREÇO" /*cCaption*/, _oParam2 /*oWnd*/, {|| fTabPreco( SB1->B1_COD, cCodCli, cLojaCli ) } /*bAction*/, 0 /*nWidth*/,;
   15 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
   _oBtPreco:Align := CONTROL_ALIGN_BOTTOM
   //_oBtPreco:SetCss( 'QPushButton{ font-family: Arial; color: #ffffff; padding: 6px; background: red; } QPushButton:hover { background: red; text-decoration: none;}' )
   If lTudo
      _oGdSUB:aCols := {}
      _oGdSUB:AddLine( .T., .T. )
      _oGdSUB:oBrowse:Refresh( .T. )
      _oGet:cText  := Space( 254 )
      _oMemo:cText := Space( 254 )
      fPesquisa( "" )
      _oGDSB1:nAt := 1
      _oGdSZJ:SetArray( fBuscaPromo() )
      _nTotal := 0
      FreeObj( _oTotal )
      _oTotal := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "TOTAL: R$" + Transform( _nTotal, X3PICTURE( "UB_VLRITEM" ) ) /*cText*/, _oBody /*oWnd*/, TFont():New( "Arial Black", , 30, ,.T. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
      CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 200 /*nWidth*/, 0 /*nHeight*/, .F. /*lLowered*/, .F. /*lRaised*/ )
      _oTotal:Align := CONTROL_ALIGN_RIGHT
   Endif
Return
///*{Protheus.doc} fMargem
//(long_description)
//@type function
//@author everson.totvs
//@since 24/08/2017
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
//*/
Static Function fMargem(cCodTes)
   Local nLinha := _oGdSUB:nAT
   Local cCodCli := _oCodCli:cText
   Local cLojaCli := _oLojaCli:cText
   Local nMargem := 0
   nMargem := U_FB904TMK( "FB501TMK", "1", nLinha, _oGdSUB:aCols[nLinha][2], _oGdSUB:aCols[nLinha][5], _oGdSUB:aCols[nLinha][4], cCodTes,;
   dDataBase, cCodCli, cLojaCli )
Return nMargem
///*{Protheus.doc} fBuscaPromo
//(long_description)
//@type function
//@author Rhyan Macedo
//@since 25/08/2017
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
//*/
Static Function fBuscaPromo()
   Local cQuery := ''
   Local aPromo := {}
   cQuery := " SELECT SZJ.ZJ_PROMO AS PROMO, SZJ.ZJ_PRODUTO AS PROD, SB1.B1_DESC AS DESCRI, SZJ.ZJ_QUANT AS QUANT, SZJ.ZJ_PRECO AS PRECO, "
   cQuery += " SZJ.ZJ_DESCONT AS DESCONT, SZJ.ZJ_LOTECTL AS LOTE, SZJ.ZJ_DTVALID AS DTVALIDADE, SZJ.ZJ_DTINI AS DTINICIO, SZJ.ZJ_DTFIM AS DTFINAL, "
   cQuery += " SZJ.ZJ_OBS AS OBSER "
   cQuery += " FROM " + RetSqlName('SZJ') + " SZJ "
   cQuery += " INNER JOIN " + RetSqlName('SB1') + " SB1 "
   cQuery += " ON SB1.B1_COD = SZJ.ZJ_PRODUTO "
   cQuery += " WHERE " + RetSqlCond('SZJ')
   cQuery += " AND  " + RetSqlCond('SB1')
   cQuery += " AND '" + DTOS(MsDate()) + "' BETWEEN SZJ.ZJ_DTINI AND SZJ.ZJ_DTFIM"
   //MemoWrite( "C:\Temp\query_fb501tmk_promo.txt", cQuery )
   aPromo := U_Qry2Array(cQuery)
   If Len( aPromo ) == 0
      AADD( aPromo, { Space( 6 ), Space( 15 ), Space( 50 ), 0, 0, 0, Space( 6 ), "", "", "", Space( 100 ) } )
   Endif
Return aPromo
///*{Protheus.doc} fOrcamento
//Agrupa as informações para a chamada da rotina que executará o ExecAuto
//@type function
//@author Everson da Costa Almeida
//@since 14/08/2017
//@version 1.0
//@return nil, nulo
//@example
//(examples)
//@see
//(links_or_references)
//@obs
//*/
Static Function fOrcamento( cCodCli, cLojaCli, cCodVen, cCodOper, cCodCond, cObs )
   Local aParCab := {}
   Local aParIte := {}
   Local nI := 0
   CURSORWAIT()
   SB1->(DBClearFilter())
   SB1->(DbGotop())
   SA3->( dbSetOrder( 1 ) )
   SA3->( FWxFilial( "SA3" ) + cCodVen )
   SA1->( dbSetOrder( 1 ) )
   SA1->( FWxFilial( "SA1" ) + cCodCli + cLojaCli )
   aParCab := { cCodCli, cLojaCli, cCodOper, cCodVen, cCodCond, cObs }
   For nI := 1 To Len( _oGdSUB:aCols )
      If !_oGdSUB:aCols[nI][12]
         If  !Empty( _oGdSUB:aCols[nI][2] ) .AND. _oGdSUB:aCols[nI][5] > 0  .AND. !Empty( _oGdSUB:aCols[nI][8] )
            AADD( aParIte, { _oGdSUB:aCols[nI][2] /*produto*/, _oGdSUB:aCols[nI][4] /*quantidade*/, _oGdSUB:aCols[nI][5] /*preço*/,;
            _oGdSUB:aCols[nI][4] * _oGdSUB:aCols[nI][5] /*total*/, _oGdSUB:aCols[nI][7] /*Operaca*/, _oGdSUB:aCols[nI][8] /*Operaca*/,;
            _oGdSUB:aCols[nI][10] /*promocao*/, _oGdSUB:aCols[nI][11] /*lote*/, _oGdSUB:aCols[nI][6] /*margem*/ } )
         Else
            MsgAlert( "Operação cancelada. O item: " + cValToChar( nI ) + " - " + AllTrim( _oGdSUB:aCols[nI][2] ) + " contém erro e precisa ser corrigido!!", "Atenção!" )
            CURSORARROW()
            Return
         Endif
      Endif
   Next nI
   If U_FB115FAT (aParCab, aParIte)
      _oGdSUB:aCols := {}
      _oGdSUB:AddLine( .T., .T. )
      _oGdSUB:oBrowse:Refresh( .T. )
      _oGet:cText  := Space( 254 )
      _oCodCli:cText  := Space( TAMSX3("A1_COD")[1] )
      _oLojaCli:cText := Space( TAMSX3("A1_LOJA")[1] )
      _oNomeCli:cText := Space( TAMSX3("A1_NOME")[1] )
      _oUF:cText   := Space( 2 )
      _oMemo:cText := Space( 254 )
      //fPesquisa( "" )
      _oGDSB1:nAt := 1
      _oGdSZJ:SetArray( fBuscaPromo() )
   Endif
   CURSORARROW()
Return
Static Function fChangeSB1( cProduto, cCodCli, cLojaCli )
   Local nLinha := Len( _oGdSUB:aCols )
   If nLinha > 0
      If cProduto <> _oGdSUB:aCols[nLinha][2]
         FreeObj( _oParam2  )
         FreeObj( _oBtPreco )
         _oParam2 := TPanel():New( 0 /*nRow*/, 0 /*nCol*/, "R$" + Transform( 0, "@E 99,999,999.99999" ) /*cText*/, _oPesquisa /*oWnd*/, TFont():New( "Arial Black",,30,,.T.,,,,,.f. ) /*oFont*/, .T. /*lCentered*/, /*uParam7*/,;
         CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/, 0 /*nWidth*/, 0 /*nHeight*/, .T. /*lLowered*/, /*lRaised*/ )
         _oParam2:Align := CONTROL_ALIGN_ALLCLIENT
         _oBtPreco  := TButton():New( 0 /*nRow*/, 3 /*nCol*/, "VER PREÇO" /*cCaption*/, _oParam2 /*oWnd*/, {|| fTabPreco( SB1->B1_COD, cCodCli, cLojaCli ) } /*bAction*/, 0 /*nWidth*/,;
         15 /*nHeight*/, /*uParam8*/, /*oFont*/, /*uParam10*/, .T. /*lPixel*/, /*uParam12*/, /*uParam13*/, /*uParam14*/, /*bWhen*/, /*uParam16*/, /*uParam17*/ )
         _oBtPreco:Align := CONTROL_ALIGN_BOTTOM
      Endif
   Endif
Return
Static Function fFecha()
   //dbCloseAll()
   SetKey( VK_F9, {|| } )
   _oTela:End()
Return
