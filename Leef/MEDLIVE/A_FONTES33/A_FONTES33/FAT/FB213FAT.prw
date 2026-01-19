#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} FB213FAT
Tela de Verificacao dos Dados do Tracker
@author Claudio Henrique Ferreira	
@since 19/12/2016
@version 1.0
/*/

User Function FB213FAT()
	
	Local nRefreTela	:= 60	// Tempo de Refres em segundos
	Private lEnd 		:= .F.
	Private oMBrowse		:= FWMBrowse():New()
	Private cCadastro	:= "Tracker de Pedidos"
	
	INCLUI := .F.
	ALTERA := .F.
	RegToMemory( "ZA4", .F.  /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
	oMBrowse:SetMenuDef("FB213FAT")
	oMBrowse:SetAlias("ZA4")
	
	oMBrowse:SetDescription( cCadastro )
	oMBrowse:DisableDetails()
	
	
	oMBrowse:SetTimer( {|| oMBrowse:Refresh() }, nRefreTela * 1000 )
	
	oMBrowse:Activate()

Return

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar"		 ACTION 	"AxPesqui" 		OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar"		 ACTION 	"u_f213fat" 	OPERATION 2 ACCESS 0
	
Return aRotina


/*/{Protheus.doc} f213fat
Tela de Verificacao dos Dados do Tracker
@author Claudio Henrique Ferreira	
@since 19/12/2016
@version 1.0
/*/

User Function f213fat(cAliasCota, nRec, nOpc )
	Local cTitulo 	:= cCadastro
	Local bInit 	:= {|| }
	Local bValid 	:= {|| }
	Local aCoord 	:= {}
	Local aBntAdic  := {}
	Local aPrompts  := {"Itens da Cotação"}
	Local cDescBio	:= ""
	Local oOK 		:= LoadBitmap( GetResources(), "ENABLE" )
	Local oNO 		:= LoadBitmap( GetResources(), "DISABLE" )
	Local lLiber	:= .F.
	
	Local lContinua   := .T.
	Private oSize 	  := nil
	Private oDlg1 	  := nil
	Private oEnchBox  := nil
	Private oGetDados1:= nil
	Private oEnchoice := nil
	Private oFolder1  := nil
	Private oGridIt   := nil
	Private oGridProg := nil
	Private oTMltget1 := nil
	Private aHeadIt   := {}
	Private aColsit   := {}
	Private aHeadProg := {}
	Private aColsProg := {}
	Private aColsit   := {}
	Private aHeader   := {}
	Private aCols	  := {}
	Private aTrocaF3  := {}

	Private _aCpoOk   := {} // -- campos a serem apresentados em tela como enchoice
	Private _aAlterOk := {} // -- campos a serem alterados em tela como enchoice

	Private nStyle	  :=  0
				
	SC5->(dbGoTop())
	dbSetorder(1)
	
	IF nOpc == 3
		INCLUI := .T.
		ALTERA := .F.
	endif
	
	IF nOpc == 4
		INCLUI := .F.
		ALTERA := .T.
	endif

	
	// -- inicia variaveis de memoria
	RegToMemory( "SC5", .F.  /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
	
	dbselectarea("SC5")
	SC5->(Dbsetorder(1))
	SC5->(DBseek(xFilial("SC5") + ZA4->ZA4_PEDIDO))
	
	nStyle := GD_UPDATE
	
	// -- monta acols para geracao de grid
	aHeadIt   := aClone( fValidCPO(1,"SC5","ENCHOICE",nOpc))
	aHeadProg :=  aClone( fValidCPO(1,"ZA4","GETDADOS",nOpc))
	
	aHeadIt   := U_GeraHead( "SC5", .T., , aHeadIt )
	aHeadProg := U_GeraHead( "ZA4", .T., , aHeadProg )
	

	aColsit := U_GeraCols( 'ZA4', 1, xFilial( 'ZA4' ) + ZA4->ZA4_PEDIDO,;
		"ZA4->(ZA4_FILIAL+ZA4_PEDIDO) == '" + xFilial('ZA4') +ZA4->ZA4_PEDIDO + "'", aHeadProg, .F., .T., .F.)
		
	// -- calcula dimensoes para tela inteira
	oSize := FwDefSize():New( .T. /*lEnchoiceBar*/ , /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
	oSize:AddObject( "CABECALHO" /*cIdentificador*/, 100 /*nTamX*/, 30 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:AddObject( "GETDADOS" /*cIdentificador*/ , 100 /*nTamX*/, 50 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:AddObject( "RODAPE" /*cIdentificador*/   , 100 /*nTamX*/, 0 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:lProp := .T.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()
	
	// -- tela principal 
	oDlg1 := MsDialog():New( oSize:aWindSize[1] /*[nTop*/, oSize:aWindSize[2] /*nLeft*/, oSize:aWindSize[3] /*[nBottom*/,;
		oSize:aWindSize[4] /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,;
		/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK/*nClrText*/, CLR_WHITE/*nClrBack*/, /*uParam12*/, /*oWnd*/,;
		.T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )
	 	
	 	// -- tamanho para faixa de enchoice
		aCoord := { oSize:GetDimension( "CABECALHO", "LININI" ) /*nTop*/,;
					oSize:GetDimension( "CABECALHO", "COLINI" ) /*nLeft*/,;
					oSize:GetDimension( "CABECALHO", "LINEND" ) /*nBottom*/,;
					oSize:GetDimension( "CABECALHO", "COLEND" ) /*nRight*/ }
		//aCoord := {aCoord[1] , aCoord[2], aCoord[3]-aCoord[1], aCoord[4]-aCoord[2]}

		oEnchBox := Enchoice ( "SC5", nRec, nOpc,/* [ aCRA ]*/ ,/*[ cLetras ] */,/*[ cTexto ]*/, /*[ aAcho ]*/ ,aCoord ,/*[ aCpos ]*/, /*[ nModelo ]*/,;
		/* [ nColMens ]*/, /*[ cMensagem ]*/ ,/*[ cTudoOk ]*/ ,/*[ oWnd ]*/, /*[ lF3 ]*/, /*[ lMemoria ]*/,/* [ lColumn ]*/,/* [ caTela ]*/,/* [ lNoFolder ]*/ ,/*[ lProperty ]*/ ,/*[ aField ]*/,;
		 /* [ aFolder ]*/,/* [ lCreate ]*/,/* [ lNoMDIStrech ]*/ ,/*[ cTela ]*/ )

		aCoord := { oSize:GetDimension( "GETDADOS", "LININI" ) /*nTop*/,;
					oSize:GetDimension( "GETDADOS", "COLINI" ) /*nLeft*/,;
					oSize:GetDimension( "GETDADOS", "LINEND" ) /*nBottom*/,;
					oSize:GetDimension( "GETDADOS", "COLEND" ) /*nRight*/ }


		// -- gera grade de itens de cotacao
		oGridIt := MsNewGetDados():New( aCoord[1] , aCoord[2], aCoord[3], aCoord[4],;
		 /*[ nStyle]*/, "AllWaysTrue" /*[ cLinhaOk]*/, "AllWaysTrue" /*[ cTudoOk]*/, "" /*[ cIniCpos]*/, /*[ aAlter]*/, 0 /*[ nFreeze]*/, 9999 /*[ nMax]*/,;
		/*[ cFieldOk]*/, "AllWaysTrue" /*[ cSuperDel]*/, /*[ cDelOk]*/,	oDlg1 /*[ oWnd]*/, aHeadProg /*[ aPartHeader]*/, aColsit /*[ aParCols]*/,;
		/*[ uChange]*/, /*[ cTela]*/ )

		
		
		aCoord := { oSize:GetDimension( "RODAPE", "LININI" ) /*nTop*/,;
					oSize:GetDimension( "RODAPE", "COLINI" ) /*nLeft*/,;
					oSize:GetDimension( "RODAPE", "LINEND" ) /*nBottom*/,;
					oSize:GetDimension( "RODAPE", "COLEND" ) /*nRight*/ }
		
		
		// -- propriedades dos botoes e enchoice bar
		bConfirma := {|| oDlg1:End() } //-- botão confirma do EnchoiceBar
		bCancela := {|| oDlg1:End() } //-- botão cancela do Enchoicebar
		
		oEnchoice := EnchoiceBar( oDlg1 /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
		/*nRecno */, /*cAlias */) //-- cria o EnchoiceBar, Ações Relacionadas
	 	
	
	 	
	 	// -- ativa tela
	 	bValid := {|| .T.}
		
		oDlg1:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )



	// -- desbloqueia registro com semaforo
	if lContinua
		MsUnLockAll()
	endIf

Return nil

/*/{Protheus.doc} fValidCPO
Função para validar os campos disponíveis para o usuario
@author Claudio Henrique Ferreira	
@param 
//    1     | 0 - não valida e carrega todos os campos da SX3, 1 - Valida e carrega os campos para interface, 2 - Valida e Carrega os campos editáveis
//    2     | Tabela que buscará na SX3
//    3     | nome do objeto que o campo será inserido
//    4     | opção da transação
@since 19/12/2016
@version 1.0
/*/

Static Function fValidCPO( nTipo, cAlias, cObj, nOpc )
	Local aRet := {}

	dbSelectArea( "SX3" )
	SX3->( dbSetOrder(1) )
	dbSeek( cAlias )

	While !SX3->( EoF() ) .AND. ( SX3->X3_ARQUIVO == cAlias )
		If nTipo > 0

			// //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
			//-- para constituir pos campos que poderão ser editados
			//--
			// //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
			If nTipo == 2
				//-- campo não permite edição
				If cObj == "ENCHOICE"
					If "INCLUI" $ SX3->X3_WHEN
						SX3->( dbSkip() )
						Loop
					Endif
				Endif

				If SX3->X3_VISUAL <> "A"
					SX3->( dbSkip() )
					Loop
				Endif
			Endif
		Endif
		
		If nTipo > 0
			If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL //.AND. SX3->X3_CONTEXT == "R"
				AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
			Endif
		Else
			AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
		Endif
		SX3->( dbSkip() )
	End
Return aRet
