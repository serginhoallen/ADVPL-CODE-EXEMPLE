#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "Rwmake.ch"


User Function fb927fat()
	Local aTRB        := GetArea()
	Local aBntAdic    := {}
	Local aColsIt     := {}
	Local aHeadIt     := {}
	Local aCoord 	  := {}
	Local bInit 	  := {|| }
	Local bValid 	  := {|| }
	Local bConfirma   := {|| }
	Local bCancela 	  := {|| }
	Local cTitulo 	  := "Cancelamento Tudo Farma"
	Local cQuery	  :=  ''
	Local nStyle      := 0

	
    Private _cPedido    := space(TamSx3("UA_NUM")[1])
    Private _cMotCab    := space(2)
    Private _cMotCabGat := ""

    Private _cMotIt     := space(2)
    Private _cMotItGat  := ""
	Private oDlg  	    := Nil
	Private oSize 	    := Nil
	Private oEnchoice   := Nil
	

	 // Calcula dimensoes para tela inteira
	oSize := FwDefSize():New( .T. /*lEnchoiceBar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
	oSize:AddObject( "GETDADOS" /*cIdentificador*/,  100 /*nTamX*/, 70 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	//oSize:AddObject( "RODAPE" /*cIdentificador*/,  100 /*nTamX*/, 05 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:lProp := .T.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()

	// Construcao de tela principal
	oDlg := MsDialog():New( oSize:aWindSize[1] /*[nTop*/, oSize:aWindSize[2] /*nLeft*/, oSize:aWindSize[3]/2 /*[nBottom*/,;
		oSize:aWindSize[4]*0.25 /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8`*/,;
		/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK/*nClrText*/, CLR_WHITE/*nClrBack*/, /*uParam12*/, /*oWnd*/,;
		.T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )


	TSay():New(005,005,{||"Num. Orc.:" },oDlg,,,,,,.T.,CLR_BLUE,CLR_WHITE)
	oPedido := TGet():New(005,40,{|u| if( Pcount( )>0,_cPedido:=u, _cPedido )},oDlg,045,009,"@!",{||vldCampo(1)},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,/*"75"*/,"_cPedido",,,, )
	
	TSay():New(025,005,{||"Motivo Cab.:" },oDlg,,,,,,.T.,CLR_BLUE,CLR_WHITE)
	oCabec := TGet():New(025,40,{|u| if( Pcount( )>0,_cMotCab:=u, _cMotCab )},oDlg,045,009,"@!",{||vldCampo(2)},0,,,.F.,,.T.,,.F.,{|| gatMotivo()},.F.,.F.,,.F.,.F.,"ZX","_cMotCab",,,, )


	TSay():New(050,005,{||"Desc. Cab.:" },oDlg,,,,,,.T.,CLR_BLUE,CLR_WHITE)
	oCabecDesc := TGet():New(050,40,{|u| if( Pcount( )>0,_cMotCabGat:=u, _cMotCabGat )},oDlg,120,009,"@!",{||},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"","_cMotCabGat",,,, )
	oCabecDesc:disable()

	TSay():New(075,005,{||"Motivo Itens:" },oDlg,,,,,,.T.,CLR_BLUE,CLR_WHITE)
	oItem := TGet():New(075,40,{|u| if( Pcount( )>0,_cMotIt:=u, _cMotIt )},oDlg,045,009,"@!",{||vldCampo(3)},0,,,.F.,,.T.,,.F., {|| gatMotivo()} ,.F.,.F.,,.F.,.F.,"TG","_cMotIt",,,, )

	TSay():New(100,005,{||"Desc. Itens:" },oDlg,,,,,,.T.,CLR_BLUE,CLR_WHITE)
	oItemDesc := TGet():New(100,40,{|u| if( Pcount( )>0,_cMotItGat:=u, _cMotItGat )},oDlg,120,009,"@!",{||},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"","_cMotItGat",,,, )
	oItemDesc:disable()

	bConfirma := {|| fConfirma(), oDlg:End()}
	bCancela  := {|| oDlg:End() } // Botão cancela do Enchoicebar

	oEnchoice := EnchoiceBar( oDlg /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
	/*nRecno */, /*cAlias */) // Cria o EnchoiceBar, Ações Relacionadas

	// Ativa tela
 	bValid := {|| .T.}

	// Ativacoes de tela
	oDlg:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )

	SET FILTER TO
	
	RestArea(aTRB)  

Return Nil



Static Function fConfirma()

	processa({|| U_FB103EDI(xFilial("SC5"), _cPedido,_cMotCab,_cMotIt,.T.)}, "Gerando Arquivo Retorno ...")


Return Nil

Static Function gatMotivo()
	aTRB  := GetArea()
	
	SX5->(DbGoTop())

	if SX5->(msSeek(xFilial("SX5") + "ZX" + _cMotCab))
		_cMotCabGat := AllTrim(SX5->X5_DESCRI)
	else 

		_cMotCabGat := ""
	endif


	if SX5->(msSeek(xFilial("SX5") + "TG" + _cMotIt))
		_cMotItGat := AllTrim(SX5->X5_DESCRI)
	else 

		_cMotItGat := ""
	endif

	RestArea(aTRB)
Return Nil


Static Function vldCampo(nOpc)
	Local lReturn	:= .T.
	
	do case
		case nOpc == 1
			if !SUA->(msSeek(xFilial("SUA") + _cPedido))
				lReturn := .F.
				msginfo("Atendimento não existe! Favor preencher com número válido.")
			ENDIF
		case nOpc == 2
			if !SX5->(msSeek(xFilial("SX5") + "ZX" + _cMotCab))
				lReturn := .F.
				msginfo("Motivo de cabeçalho não existe! Favor preencher com número válido.")
			ENDIF
		case nOpc == 3
			if !SX5->(msSeek(xFilial("SX5") + "TG" + _cMotIt))
				lReturn := .F.
				msginfo("Motivo de produto não existe! Favor preencher com número válido.")
			ENDIF
	endcase

Return lReturn