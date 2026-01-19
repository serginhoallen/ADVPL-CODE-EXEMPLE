#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"

#DEFINE TXTIDLOG "ID LOG."
#DEFINE TXTEAN13 "EAN 13"
#DEFINE TXTEAN14 "EAN 14"

#DEFINE BRW2LEG 1
#DEFINE BRW2PED 2
#DEFINE BRW2CLI 3
#DEFINE BRW2TRA 4
#DEFINE BRW2MUN 5

#DEFINE BRW3ITM 1
#DEFINE BRW3COD 2
#DEFINE BRW3DES 3
#DEFINE BRW3QTD 4
#DEFINE BRW3LID 5
#DEFINE BRW3RES 6
#DEFINE BRW3REC 7
#DEFINE BRW3EMB 8
#DEFINE BRW3DCF 9
#DEFINE BRW3QVA 10

#DEFINE TELAPRD 1
#DEFINE TELADES 2
#DEFINE TELAQTD 3
#DEFINE TELAQTL 4
#DEFINE TELAQTR 5
#DEFINE TELAQTE 6
#DEFINE TELAQVA 7

/*/-----------------------------------------------------------------/
{Protheus.doc} SULW002
Rotina para conferência de separação para a expedição

@type  User Function
@author Jean Rehermann - Solutio IT
@since 08/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/

User Function SULW002()

	Local _cEstrMesa := GetMv("SUL_ESTMES") // Estrutura física das mesas

	Private _lSaiu    := .F.
	Private _cEndMesa := "" // SelecMesa( _cEstrMesa ) // Endereço da mesa
	Private cStatExec := SuperGetMV('MV_RFSTEXE', .F., '1') //-- DB_STATUS indincando Atividade Executada
	Private cStatProb := SuperGetMV('MV_RFSTPRO', .F., '2') //-- DB_STATUS indincando Atividade com Problemas
	Private cStatInte := SuperGetMV('MV_RFSTINT', .F., '3') //-- DB_STATUS indincando Atividade Interrompida (Em Execução)
	Private cStatAExe := SuperGetMV('MV_RFSTAEX', .F., '4') //-- DB_STATUS indincando Atividade A Executar
	Private cStatAuto := SuperGetMV('MV_RFSTAUT', .F., 'A') //-- DB_STATUS indincando Atividade Automatica
	Private cStatManu := SuperGetMV('MV_RFSTMAN', .F., 'M') //-- DB_STATUS indincando Atividade Manual
	Private _cCodServ := '001' // Código do serviço de conferência de separação
	Private _cCodTare := '003' // Código da tarefa de conferência de separação
	Private _cCodAtiv := '022' // Código da atividade de conferência de separação
	Private oDlgCon

    zPutSX1("SULW002","01","Imp. Etiq. Volume   ?","MV_PAR01","MV_CH0","N",1,0,"C","","","","Sim","Não",""        ,"","","")
    zPutSX1("SULW002","02","Finaliza Automatico ?","MV_PAR02","MV_CH1","N",1,0,"C","","","","Sim","Não","Pergunta","","","")

	Pergunte("SULW002",.F.)

	While !_lSaiu

		_cEndMesa := SelecMesa( _cEstrMesa )

		If Empty( _cEndMesa )
			If !_lSaiu
				MsgAlert("Mesa não selecionada!")
			EndIf
			Return
		EndIf

		MsAguarde( {|| PedConf() }, "Verificando atividades..." ) // Escolher o pedido para conferir

		_cEndMesa := ""

    End

Return


// Tela para seleção do endereço da mesa de separação
Static Function SelecMesa( cEstrMesa )

	Local _cQuery   := ""
	Local _cAlias   := ""
	Local _aEditCpo := {}
	Local oSBtn1, oSBtn2
	Local _oFont1   := TFont():New( "Arial",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )

	Private oSay1, oBrwEnd
	Private _cEndMesa := ""
	Private _aHeader  := {}
	Private _aCols    := {}

	aAdd( _aHeader, { "..."      , "MARCA", "@!", 001, 0 , "" , "" , "C" , ""})
	aAdd( _aHeader, { "Endereço ", "ENDER", "@!", TamSx3('BE_LOCALIZ')[01], 0 , "" , "" , "C" , ""})
	aAdd( _aHeader, { "Descrição", "DESCR", "@!", TamSx3('BE_DESCRIC')[01], 0 , "" , "" , "C" , ""})

	aAdd( _aEditCpo, "MARCA" )

	_cQuery := "SELECT DISTINCT(BE_LOCALIZ), BE_DESCRIC"
	_cQuery += " FROM "+ RetSqlName("SBE")
	_cQuery += " WHERE BE_ESTFIS = '"+ cEstrMesa +"'" // Estrutura física das mesas - Parâmetro SUL_ESTMES
	_cQuery += " AND BE_FILIAL = '"+ xFilial("SBE") +"'"
	_cQuery += " AND D_E_L_E_T_ = ' '"
	_cQuery += " ORDER BY BE_LOCALIZ ASC "

	TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )

	While !(_cAlias)->( Eof() )

		aAdd( _aCols, { Space(5), (_cAlias)->BE_LOCALIZ, (_cAlias)->BE_DESCRIC, .F. } )

		(_cAlias)->( dbSkip() )
	End

	(_cAlias)->( dbCloseArea() )

	If Len( _aCols ) == 0
		aAdd( _aCols, { Space(5), " ", " ", .F. } )
	EndIf

	DEFINE MSDIALOG oDlg TITLE "Selecionar Mesa de Conferência" From 190,318 To 378,826 COLORS 0, 16777215 of oMainWnd PIXEL STYLE 128

		oBrwEnd := MsNewGetDados():New(004,004,065,248,GD_UPDATE,'AllwaysTrue()','AllwaysTrue()','',_aEditCpo,1,999,,'','', oDlg, _aHeader, _aCols )
		oBrwEnd:oBrowse:bLDblClick := {|| DbClick(oSBtn1), oBrwEnd:oBrowse:Refresh() }
		oSay1  := TSay():New( 070,004,{||""},oDlg,,_oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,108,016)
		oSBtn1 := SButton():New( 075,180,1,{|| Iif( !Empty( _cEndMesa ), oDlg:End(), MsgAlert("Mesa de conferência não selecionada!") ) },oDlg,,"", )
		oSBtn2 := SButton():New( 075,212,2,{|| _cEndMesa:="",_lSaiu:=.T., oDlg:End() },oDlg,,"", )

	ACTIVATE MSDIALOG oDlg CENTERED

Return _cEndMesa


// Atualiza a marca no browse dos endereços
Static Function DbClick(o)

	Local nPMarca := Ascan(oBrwEnd:aHeader,{|X| AllTrim(x[2]) == "MARCA"})
	Local nPEnder := Ascan(oBrwEnd:aHeader,{|X| AllTrim(x[2]) == "ENDER"})
	Local nPDescr := Ascan(oBrwEnd:aHeader,{|X| AllTrim(x[2]) == "DESCR"})
	Local nJaMarc := Ascan(oBrwEnd:aCols,  {|X| X[nPMarca]    == "  X  "})

	If nJaMarc > 0
		oBrwEnd:aCols[nJaMarc][nPMarca] := ''
	EndIf

	oBrwEnd:aCols[oBrwEnd:nAT][nPMarca] := Iif( Empty( oBrwEnd:aCols[oBrwEnd:nAT][nPMarca] ), "  X  ", "     " )
	oSay1:SetText(oBrwEnd:aCols[oBrwEnd:nAT][nPDescr])
	oSay1:Refresh()

	_cEndMesa := oBrwEnd:aCols[oBrwEnd:nAT][nPEnder]
	o:SetFocus()

Return()


// Função para selecionar o pedido que será conferido
Static Function PedConf()

	Local _cAliasSDB := RodaSDB(1) // Verifica todos os pedidos com atividade de conferencia de separação

	Private oBrwPed
	Private _nLidos := 0
	Private _cIdDCF := "" // IdDCF mestre utilizado para gravar o CB0_IDMVTO para controlar as etiquetas já lidas
	Private _aCols  := {}
	Private aEtiq   := {} // Array com as etiquetas lidas
	Private aLeitur := {} // Array com a informação da leitura que foi realizada
	Private aQtDist := {} // Array com a distribuição das quantidades nos itens

	SetKey( VK_F5 , {|| MsAguarde( {|| Atualista() }, "Atualizando..." ) } ) // F5 ->
	SetKey( VK_F12, {|| Pergunte("SULW002",.T.) } )

	// Avaliar se existem as tabelas dos volumes
	If Select("DCT") == 0
		X31UpdTable("DCT")
	EndIf
	If Select("DCU") == 0
		X31UpdTable("DCU")
	EndIf
	If Select("DCV") == 0
		X31UpdTable("DCV")
	EndIf
	If Select("D00") == 0
		X31UpdTable("D00")
	EndIf

	AvaliaPV(_cAliasSDB) // Avalia os pedidos que estão aptos a serem conferidos

	oDlg  := MSDialog():New( 169,247,480,1054,"Pedidos a Conferir - "+ _cEndMesa,,,.F.,,,,,,.T.,,,.T. )
	oBtn1 := TButton():New( 140,356,"&Sair",oDlg,{||oDlg:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2 := TButton():New( 140,268,"&Atualiza [F5]",oDlg,{|| MsAguarde( {|| Atualista() }, "Atualizando..." )},037,012,,,,.T.,,"",,,,.F. )
	oBtn3 := TButton():New( 140,312,"&Conferir",oDlg,{|| ChkPedCnf() },037,012,,,,.T.,,"",,,,.F. )

	aColuna := {" ","Pedido","Cliente","Transportadora","Município"}
	oBrwPed := TCBrowse():New(004,004,392,128,,aColuna,,oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
	If Empty( _aCols )
		aAdd( _aCols, {"","","","","",.T.} )
	EndIf
	AtuBrw(.T.)
	oBrwPed:bLDblClick := {|| ChkPedCnf() }

	oDlg:Activate(,,,.T.,,,{|| oBrwPed:SetFocus() })

	SetKey( VK_F5 , Nil )
	SetKey( VK_F12, Nil )

Return()

// Função que executa a query no SDB
Static Function RodaSDB( nTipo, cPedido )

	Local _cQuery    := ""
	Local _cAliasSDB := GetNextAlias()
	Local _cPedido   := Iif( cPedido == Nil .Or. Empty( cPedido ), "", cPedido )
	Local cRecHVazio := Space(TamSX3('DB_RECHUM')[1])


	If nTipo == 1
		_cQuery := "SELECT DISTINCT( DB_DOC ), DB_RECHUM, DB_PRIORI, R_E_C_N_O_"
	ElseIf nTipo == 2
		_cQuery := "SELECT DB_DOC, DB_SERIE, DB_PRODUTO, DB_QUANT, DB_QTDLID, R_E_C_N_O_, DB_IDDCF"
	EndIf
	_cQuery += " FROM "+ RetSqlName('SDB') +" SDB"
	_cQuery += " WHERE DB_FILIAL  = '"+ xFilial("SDB") +"'"
	_cQuery += " AND DB_ESTORNO = ' '"
	_cQuery += " AND DB_SERVIC  = '"+ _cCodServ +"'"
	_cQuery += " AND DB_TAREFA  = '"+ _cCodTare +"'"
	_cQuery += " AND DB_ATIVID  = '"+ _cCodAtiv +"'"
	_cQuery += " AND DB_ORIGEM = 'SC9' "
	If !Empty( _cPedido )
		_cQuery += " AND DB_DOC = '"+ _cPedido +"' "
	EndIf
	If nTipo == 1
		_cQuery += " AND (DB_RECHUM = '"+ __cUserID +"' OR DB_RECHUM = '"+ cRecHVazio +"')"
		_cQuery += " AND DB_STATUS IN ('"+ cStatAExe +"','"+ cStatInte +"','"+ cStatProb +"')"
		_cQuery += " AND ( SELECT COUNT (*) "
		_cQuery += "        FROM "+ RetSqlName("SDB") +" SDBD "
		_cQuery += "        WHERE SDBD.DB_FILIAL  = SDB.DB_FILIAL "
		_cQuery += "          AND SDBD.DB_DOC     = SDB.DB_DOC "
		_cQuery += "          AND ((SDBD.DB_STATUS = '"+ cStatProb +"' OR SDBD.DB_STATUS = '"+ cStatInte +"' OR SDBD.DB_STATUS = '"+ cStatAExe +"' ) AND SDBD.DB_ATIVID  = '015' ) "
		_cQuery += "          AND D_E_L_E_T_      = ' ' AND SDBD.DB_ESTORNO = ' ') = 0 "
	EndIf
	_cQuery += " AND DB_LOCALIZ = '"+ _cEndMesa +"'"
	_cQuery += " AND D_E_L_E_T_ = ' '"
	If nTipo == 1
		_cQuery += " ORDER BY DB_RECHUM DESC, DB_PRIORI ASC " // Respeita a prioridade
	EndIf

	dbUseArea(.T.,'TOPCONN',TcGenQry(,,_cQuery),_cAliasSDB,.F.,.T.)

	If nTipo == 2
		TCSetField(_cAliasSDB,'DB_QUANT' ,'N',TamSx3('DB_QUANT')[1] , TamSx3('DB_QUANT')[2] )
		TCSetField(_cAliasSDB,'DB_QTDLID','N',TamSx3('DB_QTDLID')[1], TamSx3('DB_QTDLID')[2])
	EndIf

Return( _cAliasSDB )

// Função que faz a atualização do bLine do browse
Static Function AtuBrw(lRefresh)

	Local oCn := LoadBitMap( GetResources(), "LBOK" )
	Local oRt := LoadBitMap( GetResources(), "BR_CANCEL" )

	oBrwPed:SetArray( _aCols )

	oBrwPed:bLine := { ||{	Iif( _aCols[ oBrwPed:nAt, BRW2LEG ]=="P", oCn, Iif( _aCols[ oBrwPed:nAt, BRW2LEG ]=="R", oRt, " " ) ),;
							_aCols[ oBrwPed:nAt, BRW2PED ],;
							_aCols[ oBrwPed:nAt, BRW2CLI ],;
							_aCols[ oBrwPed:nAt, BRW2TRA ],;
							_aCols[ oBrwPed:nAt, BRW2MUN ] } }

	If lRefresh
		oBrwPed:Refresh()
	EndIf

Return

// Avalia os pedidos de venda quanto à disponibilidade para conferência
Static Function AvaliaPV(_cAliasSDB)

	Local nErrosDCF  := 0
	Local _cQuery    := ""
	Local cAliasNew  := ""
	Local _aProblema := {}

	// Isto é para carregar a área em memória
	dbSelectArea("SDB")
	SDB->( DbGoTop() )

	If Len( _aCols ) == 1 .And. Empty( _aCols[ 1, BRW2PED ] )
		_aCols := {}
	EndIf

	While (_cAliasSDB)->( !Eof() )

		If aScan( _aCols, {|o| AllTrim( o[BRW2PED] ) == AllTrim( (_cAliasSDB)->DB_DOC ) } ) == 0

			// Se já foi avaliado pedido com item pendente de execução já pula o registro
			If aScan( _aProblema, {|o| AllTrim( o ) == AllTrim( (_cAliasSDB)->DB_DOC ) } ) > 0
				(_cAliasSDB)->( DbSkip() )
				Loop
			Else
                nErrosDCF := 0

                // Faz a avaliação dos serviços do pedido se foram todos executados (DCF)
				cAliasNew := GetNextAlias()
				_cQuery := " SELECT COUNT(*) ERROS "
				_cQuery += " FROM "+ RetSqlName("DCF")
				_cQuery += " WHERE  DCF_DOCTO = '"+ AllTrim( (_cAliasSDB)->DB_DOC ) +"' "
				_cQuery += "    AND DCF_FILIAL  = '"+ xFilial("DCF") +"' "
				_cQuery += "    AND DCF_SERVIC  = '001' "
				_cQuery += "    AND DCF_ORIGEM  = 'SC9' "
				_cQuery += "    AND DCF_STSERV  <> '3' " // Diferente de "Executado com Sucesso"
				_cQuery += "    AND D_E_L_E_T_  = ' ' "

				_cQuery := ChangeQuery(_cQuery)
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,_cQuery),cAliasNew,.F.,.T.)
				nErrosDCF := (cAliasNew)->ERROS
				(cAliasNew)->( dbCloseArea() )

				// Se algum item ficou pra trás na execução, armazeno no array de problemas (pra não precisar avaliar novamente) e pulo o registro
				If nErrosDCF > 0
					aAdd( _aProblema, AllTrim( (_cAliasSDB)->DB_DOC ) )
					(_cAliasSDB)->( DbSkip() )
					Loop
				EndIf

			EndIf

			SDB->( dbGoTo( (_cAliasSDB)->R_E_C_N_O_ ) )

			If HasPrdSep( SDB->DB_SERVIC, SDB->DB_ORDTARE, SDB->DB_DOC )

				SC5->( dbSetOrder(1) )
				SC5->( MsSeek( xFilial("SC5") + (_cAliasSDB)->DB_DOC ) )

				SA1->( dbSetOrder(1) )
				SA1->( MsSeek( xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )

				aAdd( _aCols, { "P",;
								SC5->C5_NUM,;
								AllTrim( SA1->A1_NREDUZ ),;
								AllTrim( Posicione("SA4", 1, xFilial("SA4") + SC5->C5_TRANSP, "A4_NREDUZ") ),;
								AllTrim( SA1->A1_MUN ) +"/"+ SA1->A1_EST } )

			EndIf

		EndIf

		(_cAliasSDB)->( DbSkip() )
	EndDo

	(_cAliasSDB)->( DbCloseArea() )

	aSort( _aCols,,, { |x, y| x[ 2 ] + x[ 1 ] < y[ 2 ] + y[ 1 ] } )

Return

//-----------------------------------------------------------------------------
//Verifica quantidade do produto que está empenhada (já separada)
//Somente permite iniciar a conferência, caso alguma atividade de separação
//tenha sido executada, disponiblizando assim itens para conferência
//-----------------------------------------------------------------------------
Static Function HasPrdSep( cServico, cOrdTar, cPedido )

	Local aAreaAnt   := GetArea()
	Local aAreaDC5   := DC5->( GetArea() )
	Local lRet       := .F.
	Local cQuery     := ""
	Local cAliasQry  := GetNextAlias()
	Local cOrdSep    := "01"

	DC5->( DbSetOrder(1) )
	If DC5->( MsSeek( xFilial("DC5") + cServico + cOrdTar ) )
		DC5->( DbSkip(-1) )
		If DC5->DC5_SERVIC == cServico
			cOrdSep := DC5->DC5_ORDEM
		EndIf
	EndIf

	cQuery := "SELECT DISTINCT 1"
	cQuery +=  " FROM "+ RetSqlName('SDB') +" SDB"
	cQuery += " WHERE SDB.DB_FILIAL  = '"+xFilial("SDB")+"'"
	cQuery +=   " AND SDB.DB_ESTORNO = ' '"
	cQuery +=   " AND SDB.DB_ATUEST  = 'N'"
	cQuery +=   " AND SDB.DB_SERVIC  = '"+ cServico +"'"
	cQuery +=   " AND SDB.DB_ORDTARE = '"+ cOrdSep  +"'"
	cQuery +=   " AND SDB.DB_DOC     = '"+ cPedido  +"'"
	cQuery +=   " AND SDB.DB_STATUS IN ('1','M')"
	cQuery +=   " AND SDB.D_E_L_E_T_ = ' '"
	cQuery +=   " AND SDB.DB_ORDATIV = (SELECT MAX(DB_ORDATIV)"+;
                                     " FROM "+ RetSqlName("SDB") +" SDBM"+;
                                     " WHERE SDBM.DB_FILIAL  = SDB.DB_FILIAL"+;
                                      " AND SDBM.DB_PRODUTO = SDB.DB_PRODUTO"+;
                                      " AND SDBM.DB_DOC     = SDB.DB_DOC"+;
                                      " AND SDBM.DB_SERIE   = SDB.DB_SERIE"+;
                                      " AND SDBM.DB_CLIFOR  = SDB.DB_CLIFOR"+;
                                      " AND SDBM.DB_LOJA    = SDB.DB_LOJA"+;
                                      " AND SDBM.DB_SERVIC  = SDB.DB_SERVIC"+;
                                      " AND SDBM.DB_TAREFA  = SDB.DB_TAREFA"+;
                                      " AND SDBM.DB_IDMOVTO = SDB.DB_IDMOVTO"+;
                                      " AND SDBM.DB_ESTORNO = ' '"+;
                                      " AND SDBM.DB_ATUEST  = 'N'"+;
                                      " AND SDBM.D_E_L_E_T_ = ' ' )"

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	lRet := (cAliasQry)->(!Eof())
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaDC5)
	RestArea(aAreaAnt)

Return lRet


// Atualiza a lista de pedidos com as conferências
Static Function Atualista()

	Local cAliSDB := ""

	_aCols := {}

	cAliSDB := RodaSDB(1) // Seleciona os registros de atividade de conferência

	AvaliaPV(cAliSDB) // Avalia os pedidos que estão aptos a serem conferidos

	If Empty( _aCols )
		aAdd( _aCols, {"","","","","",.T.} )
	EndIf

	AtuBrw(.T.)

Return

// Faz a conferência do pedido selecionado
Static Function LerConf( nLin )

	Local aCoors   := FWGetDialogSize( oMainWnd )
	Local oFont1   := TFont():New( "Arial",,-14,,.T.,,,,,.F.,.F. )
	Local oFont2   := TFont():New( "Arial",,-10,,.T.,,,,,.F.,.F. )
	Local oFontB   := TFont():New( "Arial",,-13,,.T.,,,,,.F.,.F. )
	Local bIniDlg  := {|| oGet4:SetFocus(), oItens:nAt := 1, oItens:Refresh() }
	Local _cPedido := ""
	Local _cTransp := ""
	Local _cMunici := ""
	Local _cObs    := ""
	Local aRetorno := {}

	Private _cCodVol := ""
	Private aItens   := {}
	Private aTela    := {}
	Private cLeitura := Space(14)
	Private cCarga   := Space( TamSX3("DCT_CARGA")[1] ) // Carga sempre será branco
	Private lAltQtd  := SuperGetMV("SUL_ALTQCO", .F., .F.) // Permite alterar a quantidade na leitura do EAN13
	Private oSayP
	Private oSayQ

	If Empty( _aCols )
		Return
	EndIf

	aLeitur := {} // Apago as leituras realizadas anteriormente
	aQtDist := {} // Apago as leituras realizadas anteriormente

	_cPedido := _aCols[ nLin, BRW2PED ]
	_cTransp := _aCols[ nLin, BRW2TRA ]
	_cMunici := _aCols[ nLin, BRW2MUN ]
	_cObs    := ""// Posicione("SUA",1,xFilial("SUA")+_aCols[ nLin, BRW2ATE ],"UA_OBSEXP")

	_cCodVol := VerifVol( _cPedido, .F. )

	aRetorno := GetItens( _cPedido, _cCodVol )
	aItens := aRetorno[ 1 ]
	aTela  := aRetorno[ 2 ]

	If Len( aItens ) == 0 .Or. ( Len( aItens ) == 1 .And. Empty( aItens[ 1, BRW3ITM ] ) )
		MsgAlert("Nenhum item encontrado!")
		Return
	EndIf

	// Posiciono em cada registro do SDB e atualizo as tabelas DCS e DCT de volumes
	DCS->( dbSetOrder(2) ) //DCS_FILIAL+DCS_CARGA+DCS_PEDIDO
	If !DCS->( MsSeek( xFilial("DCS") + cCarga + _cPedido ) )
		For _nX := 1 To Len( aItens )
			If !Empty( aItens[ _nX, BRW3ITM ] )
				SDB->( dbGoTo( aItens[ _nX, BRW3REC ] ) )
				// Função identica ao wmsvolemb padrão da versão 11
				SulVolEmb( SDB->DB_CARGA, SDB->DB_DOC, SDB->DB_PRODUTO, SDB->DB_LOTECTL, SDB->DB_NUMLOTE, SDB->DB_IDDCF, SDB->DB_QUANT )
			EndIf
		Next
	EndIf

	oDlgCon  := MSDialog():New( 2, 2, aCoors[3], aCoors[4],"",,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T.,,,,.F.)
	oDlgCon:lEscClose := .T.
	SetKey( VK_F5, Nil )

	oSay1 := TSay():New( 004,004,{||"Pedido de Venda"}    ,oDlgCon,,,.F.,.F.,.F.,.T.,CLR_BLUE,CLR_WHITE,041,008)
	oSay2 := TSay():New( 020,004,{||"Transportadora"}     ,oDlgCon,,,.F.,.F.,.F.,.T.,CLR_BLUE,CLR_WHITE,041,008)
	oSay3 := TSay():New( 036,004,{||"Município"}          ,oDlgCon,,,.F.,.F.,.F.,.T.,CLR_BLUE,CLR_WHITE,041,008)
	oSay5 := TSay():New( 062,220,{||"Digita Quantidade: "},oDlgCon,,,.F.,.F.,.F.,.T.,CLR_BLUE,CLR_WHITE,080,008)

	oSayQ := TSay():New( 062,350,{||Iif( lAltQtd, "Sim", "Não" )},oDlgCon,,oFontb,.F.,.F.,.F.,.T.,Iif( lAltQtd, CLR_GREEN, CLR_RED ),CLR_WHITE,041,008)

	oGet1 := TGet():New( 004,051,{||_cPedido},oDlgCon,060,008,'',,CLR_WHITE,CLR_GRAY ,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_cPedido",,)
	oGet1:SetContentAlign(0)
	oGet1:lCanGotFocus := .F.
	oGet2 := TGet():New( 020,051,{||_cTransp},oDlgCon,060,008,'',,CLR_WHITE,CLR_GRAY ,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_cTransp",,)
	oGet2:SetContentAlign(0)
	oGet2:lCanGotFocus := .F.
	oGet3 := TGet():New( 036,051,{||_cMunici},oDlgCon,060,008,'',,CLR_WHITE,CLR_GRAY ,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_cMunici",,)
	oGet3:SetContentAlign(0)
	oGet3:lCanGotFocus := .F.

	oMGet := TMultiGet():New( 008,120,{||_cObs},oDlgCon,256,035,oFont2,,,CLR_WHITE,,.T.,,,{||},,,.T.,{||},,,.F.,.T.,"Observações",1,,CLR_BLUE)

	oGetV := TGet():New( 052,120,{|u| Iif(PCount()>0,_cCodVol:=u,_cCodVol)},oDlgCon,060,008,'@!',{||.T.},CLR_WHITE,CLR_GRAY,/*oFont*/,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_cCodVol",,,,.F.,.F.,,"Volume em montagem",1,,CLR_BLUE)
	oGetV:SetContentAlign(0)
	oGetV:lCanGotFocus := .F.

    //" [F3] Paletizar | [F4] Digita Quantidade | [F7] Ver Volumes | [F8] Fecha Volume | [F9] Desfazer Último | [F12] Parâmetros "
	oTMsgBar := TMsgBar():New(oDlgCon,"",,,,,CLR_GRAY,,oFont2)
	oTMsgItem1 := TMsgItem():New( oTMsgBar,'[F12] Parâmetros'      , 120,,,,.T., {||} )
	oTMsgItem2 := TMsgItem():New( oTMsgBar,'[F9] Desfazer Último'  , 120,,,,.T., {||} )
	oTMsgItem3 := TMsgItem():New( oTMsgBar,'[F8] Fecha Volume'     , 120,,,,.T., {||} )
	oTMsgItem4 := TMsgItem():New( oTMsgBar,'[F7] Ver Volumes '     , 120,,,,.T., {||} )
	oTMsgItem5 := TMsgItem():New( oTMsgBar,'[F4] Digita Quantidade', 120,,,,.T., {||} )
	//oTMsgItem6 := TMsgItem():New( oTMsgBar,'[F3] Paletizar'        , 120,,,,.T., {||} )

	oItens := TcBrowse():New(076,004,aCoors[4]/2.1,aCoors[3]/3,,,,oDlgCon,,,,,,,oFontB,,,,,.f.,,.t.,,.f.,,,,)

	oItens:AddColumn( TcColumn():New( "Código Produto",{ || aTela[oItens:nAt,TELAPRD]}, "@!"           ,,,"LEFT"  ,070,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Descrição     ",{ || aTela[oItens:nAt,TELADES]}, "@!"           ,,,"LEFT"  ,160,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Qtd.Total Item",{ || aTela[oItens:nAt,TELAQTD]}, "@E 999,999.99",,,"RIGHT" ,050,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Qtd.Conferida ",{ || aTela[oItens:nAt,TELAQTL]}, "@E 999,999.99",,,"RIGHT" ,050,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Qtd.Restante  ",{ || aTela[oItens:nAt,TELAQTR]}, "@E 999,999.99",,,"RIGHT" ,050,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Qtd.Embalada  ",{ || aTela[oItens:nAt,TELAQTE]}, "@E 999,999.99",,,"RIGHT" ,050,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( "Qtd.Vol.Atual ",{ || aTela[oItens:nAt,TELAQVA]}, "@E 999,999.99",,,"RIGHT" ,050,.f.,.f.) )
	oItens:AddColumn( TcColumn():New( ""              ,{ ||                           },"@!"           ,,,"CENTER",001,.f.,.f.) )

	oItens:lUseDefaultColors := .F.
	oItens:lCanGotFocus := .F.
	oItens:lReadOnly := .T.
	oItens:SetBlkBackColor( {|| GetFundoLinha( oItens:nAT ) } )
	oItens:SetBlkColor( {|| GetCorLetra( oItens:nAT ) } )
	oItens:SetArray( aTela )

	oGet4 := TGet():New( 051,008,{|u| Iif(PCount()>0,cLeitura:=u,cLeitura)},oDlgCon,100,012,'@!',{|| Iif( !Empty(cLeitura), VldCB(_cPedido), .T.) },CLR_WHITE,CLR_BLACK,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLeitura",,,,.F.,.F.,,"Código de Barras:",1,,CLR_BLUE)
	oGet4:SetContentAlign(0)

	SetaFk( _cPedido ) // Atribui funções às teclas de atalho

	oDlgCon:Activate(,,,.T.,{|| PausaConf() },,bIniDlg)

	SetKey( VK_F5, {|| MsAguarde( {|| Atualista() }, "Atualizando..." ) } )

Return


// Apenas sai da tela, toda a conferência já está gravada
Static Function PausaConf( lFecha )

	Local _lRet := .T.

	ClearfK()

Return( _lRet )


// Define a cor da linha do browse
Static Function GetFundoLinha( nLinha )

	Local nRet := 0

	If aTela[nLinha,TELAQTL] == 0
		nRet := CLR_BLUE
	ElseIf aTela[nLinha,TELAQTL] == aTela[nLinha,TELAQTD]
		nRet := CLR_GREEN
	Else
		nRet := CLR_YELLOW
	Endif

	oItens:nClrBackFocus := nRet

Return( nRet )


// Define a cor da letra na linha do browse
Static Function GetCorLetra( nLinha )

	Local nRet := 0

	If aTela[nLinha,TELAQTL] == 0
		nRet := CLR_YELLOW
	ElseIf aTela[nLinha,TELAQTL] == aTela[nLinha,TELAQTD]
		nRet := CLR_YELLOW
	Else
		nRet := CLR_BLACK
	Endif

Return( nRet )


// Busca os itens do pedido para o browse de leitura
Static Function GetItens( cPedido, cVolAtu )

	Local _aRet      := {}
	Local _aTela     := {}
	Local _nQtdEmb   := 0
	Local _nQtdAtu   := 0
	Local _nPosPro   := 0
	Local _cAliasSDB := RodaSDB( 2, cPedido ) // Executa a query e retorna o Alias

	While (_cAliasSDB)->( !Eof() )

		aAdd( _aRet, { (_cAliasSDB)->DB_SERIE,;
						(_cAliasSDB)->DB_PRODUTO,;
						AllTrim( Posicione("SB1",1,xFilial("SB1")+(_cAliasSDB)->DB_PRODUTO,"B1_DESC") ),;
						(_cAliasSDB)->DB_QUANT,;
						(_cAliasSDB)->DB_QTDLID,;
						(_cAliasSDB)->DB_QUANT - (_cAliasSDB)->DB_QTDLID,;
						(_cAliasSDB)->R_E_C_N_O_,;
						0,;
						(_cAliasSDB)->DB_IDDCF,;
						0 } )

		_nPosPro := aScan( _aTela, {|o| o[TELAPRD] == (_cAliasSDB)->DB_PRODUTO } )

		If _nPosPro == 0

			_nQtdEmb := QtdEmbVol( cPedido, (_cAliasSDB)->DB_PRODUTO, cVolAtu ) // Quantidade já embalada (volumes fechados)

			aAdd( _aTela, { (_cAliasSDB)->DB_PRODUTO,;
							AllTrim( Posicione("SB1",1,xFilial("SB1")+(_cAliasSDB)->DB_PRODUTO,"B1_DESC") ),;
							(_cAliasSDB)->DB_QUANT,;
							(_cAliasSDB)->DB_QTDLID,;
							(_cAliasSDB)->DB_QUANT - (_cAliasSDB)->DB_QTDLID,;
							_nQtdEmb,;
							Max( (_cAliasSDB)->DB_QTDLID - _nQtdEmb, 0 ) } )
		Else
			_aTela[ _nPosPro, TELAQTD ] += (_cAliasSDB)->DB_QUANT
			_aTela[ _nPosPro, TELAQTL ] += (_cAliasSDB)->DB_QTDLID
			_aTela[ _nPosPro, TELAQTR ] += (_cAliasSDB)->DB_QUANT - (_cAliasSDB)->DB_QTDLID
			_aTela[ _nPosPro, TELAQVA ] := Max( _aTela[ _nPosPro, TELAQTL ] - _nQtdEmb, 0 )
		EndIf

		(_cAliasSDB)->( DbSkip() )
	EndDo
	(_cAliasSDB)->( DbCloseArea() )

	_cIdDCF := _aRet[ Len( _aRet ), BRW3DCF ] // IdDCF Mestre para controle das etiquetas lidas (CB0_IDMVTO)

	_aRet := Organiza( _aRet, .F. )
	_aTela := Organiza( _aTela, .T. )

Return( { _aRet, _aTela } )


// Organiza as linhas do array de acordo com o saldo a ser lido
Static Function Organiza( aRet, lTela )

	Local _nX    := 0
	Local _aRet  := {}
	Local _aTmp1 := aRet
	Local _aTmp2 := {} // Conterá registros que não começaram a ser conferidos
	Local _aTmp3 := {} // Conterá registros que já foram conferidos totalmente

	If lTela
		aAdd( _aRet, {"","",0,0,0,0,0} ) // Item vazio para ficar com o background de perda de foco
	Else
		aAdd( _aRet, {"","","",0,0,0,0,0,"",0} ) // Item vazio para ficar com o background de perda de foco
	EndIf

	For _nX := 1 To Len( _aTmp1 )
		If !Empty( _aTmp1[ _nX, Iif(lTela,TELAPRD,BRW3ITM) ] ) // Desconsidero o Item vazio pois irei incluir um novo no retorno
			If _aTmp1[ _nX, Iif(lTela,TELAQTL,BRW3LID) ] == 0 // Não iniciou conferência deste item (prioridade 2)
				aAdd( _aTmp2, _aTmp1[ _nX ] )
			ElseIf _aTmp1[ _nX, Iif(lTela,TELAQTL,BRW3LID) ] == _aTmp1[ _nX, Iif(lTela,TELAQTD,BRW3QTD) ] // Já finalizou conferência deste item (prioridade 3)
				aAdd( _aTmp3, _aTmp1[ _nX ] )
			Else // Já iniciou conferência do item e não está concluída (prioridade 1)
				aAdd( _aRet, _aTmp1[ _nX ] )
			EndIf
		EndIf
	Next

	If Len( _aTmp2 ) > 0
	     For _nX := 1 To Len( _aTmp2 )
	     	aAdd( _aRet, _aTmp2[ _nX ] )
	     Next
	EndIf

	If Len( _aTmp3 ) > 0
	     For _nX := 1 To Len( _aTmp3 )
	     	aAdd( _aRet, _aTmp3[ _nX ] )
	     Next
	EndIf

Return( _aRet )

// Faz a validação da leitura do CB
Static Function VldCB(cPedido)

	Local _lRet := .F.
	Local _cEan := AllTrim( oGet4:cText )
	Local _cP14 := Iif( Len( _cEan ) == 14, Left( _cEan, 1 ), "" )
	Local _nFim := 0

	Private _cTipo := ""

	ClearFk()
	oItens:lReadOnly := .F.

	If Len( _cEan ) <= TamSX3("B1_COD")[1]

		// Primeiro procuro pelo código do produto no SB1
		SB1->( DbSetOrder(1) )
		If SB1->( MsSeek( xFilial('SB1') + _cEan ) )
			// Verifico se código de produto consta no Browse, senão pode ser que seja ID de Logística
			If ( _nPos := aScan( aItens, {|o| AllTrim( o[ BRW3COD ] ) == _cEan } ) ) > 0
				// Recupero o código de barras para fazer o mesmo tratamento paraEAN13 repetidos
				_cEan := AllTrim( SB1->B1_CODBAR )
				_lRet := BuscaB1( _cEan, _cP14, 0 )
			Else
				// Id de Logística
				If Len( _cEan ) == 10
					_lRet := BuscaCB0( _cEan )
				Else
					Tone()
					MsgAlert("Produto digitado não pertence a este pedido!")
				EndIf
			Endif
		Else
			// Caso não seja código de produto verifico o EAN
			If Len( _cEan ) == 13 .Or. Len( _cEan ) == 12 .Or. Len( _cEan ) == 14

				_cEan := Iif( Len( _cEan ) == 14, SubStr( _cEan, 2, 12 ), _cEan )
				_lRet := BuscaB1( _cEan, _cP14, 0 )

			ElseIf Len( _cEan ) == 10
				_lRet := BuscaCB0( _cEan )
			Else
				Tone()
				MsgAlert("Leitura de código de barras inválida!")
			EndIf

		EndIf

	Else
		Tone()
		MsgAlert("Leitura de código de barras inválida!")
	EndIf

	If _lRet
		// Reorganiza os itens na tela de acordo com o status da conferência
		aTela := Organiza( aTela, .T. )
		aItens := Organiza( aItens, .F. )
		oItens:nAt := 1
		oItens:Refresh()
		// Atualiza a quantidade conferida no SDB
		AtuSDB(.F.)
	EndIf

	// Soma o restante para verificar se encerrou a conferência
	aEval( aItens,{ |X| _nFim += X[BRW3RES] } )

	If _nFim > 0
		oGet4:cText := Space(14)
		oGet4:SetContentAlign(0)
		oGet4:CtrlRefresh()
		oGet4:SetFocus()
	ElseIf _lRet
		If mv_par02 == 1 .Or. ( mv_par02 == 3 .And. MsgYesNo("Finaliza conferência? (Gerará volume e etiqueta com o último item lido)") )
			MsAguarde( {|| ConfVol( cPedido, .T. ) }, "Gravando Volume e finalizando conferência..." )
		Else
			oGet4:cText := Space(14)
			oGet4:SetContentAlign(0)
			oGet4:CtrlRefresh()
			oGet4:SetFocus()
		EndIf
	EndIf

	SetaFk( cPedido )
	oItens:lReadOnly := .T.

Return( .T. )


// Utiliza o código lido para buscar a quantidade na etiqueta CB0
Static Function BuscaCB0( cEan )

	Local _aArea := GetArea()
	Local _nQtEt := 0
	Local _nPos  := 0
	Local _cCodB := ""
	Local _lRet  := .F.

	Private _cCB0 := AllTrim( cEan )

	dbSelectArea("CB0")
	dbSetOrder(1)

	If !dbSeek( xFilial("CB0") + _cCB0 )
		Tone()
		MsgAlert("Etiqueta não localizada!")
	Else

		_nPos := aScan( aItens, {|o| AllTrim( o[ BRW3COD ] ) == AllTrim( CB0->CB0_CODPRO ) } )

		If _nPos == 0
			Tone()
			MsgAlert("O produto lido nesta etiqueta, não está neste pedido! "+ CB0->CB0_CODPRO )
		Else

			_nPos := aScan( aEtiq, {|o| AllTrim( o ) == _cCB0 } )

			If _nPos > 0
				Tone()
				MsgAlert("Etiqueta já foi lida nesta conferência!")
			Else
				_nQtEt := CB0->CB0_QTDE
				_cCodB := AllTrim( Posicione("SB1", 1, xFilial("SB1") + CB0->CB0_CODPRO, "B1_CODBAR") )

				If !Empty( _cCodB )
					_lRet  := BuscaB1( _cCodB, "", 0, _nQtEt )
					aAdd( aEtiq, _cCB0 )
					CB0->( dbSetOrder(1) )
					CB0->( dbSeek( xFilial("CB0") + _cCB0 ) )
					CB0->( RecLock("CB0",.F.) )
						CB0->CB0_IDMVTO := _cIdDCF
					CB0->( MsUnLock() )
				Else
					Tone()
					MsgAlert("Não é possível determinar o código EAN13 deste produto! Verificar cadastro!")
				EndIf
			EndIf
		EndIf

	EndIf

	RestArea( _aArea )

Return( _lRet )


// Utiliza o código lido para buscar a quantidade a conferir
Static Function BuscaB1( cCodEan, cP14, nLin, nQtdID )

	Local _aB1     := {}
	Local _aPosEAN := {}
	Local _lRet    := .F.
	Local _nPosItm := 0
	Local _nQtdOri := 0
	Local _nQtdLid := 0
	Local _nSaldo  := 0
	Local _nItem   := 0
	Local _nPE13   := 0
	Local _nQtdSum := 1
	Local _nQtdID  := Iif( nQtdID != Nil, nQtdID, 0 )
	Local _cQuery  := ""
	Local _cAlias  := ""
	Local _nLinha  := nLin
	Local _cCodEAN := cCodEan
	Local _nPsTela := 0
	Local _lUMDec  := .F.
	Local _aUMDec  := {"AR","CC","CM","CT","DZ","G","GL","KG","LB","M2","M3","ML","MM","MT","PL","TL"}

	_cQuery := "SELECT B1_COD "
	_cQuery += " FROM "+ RetSqlName("SB1")
	_cQuery += " WHERE B1_FILIAL = '"+ xFilial("SB1") +"'"
	If !Empty( cP14 ) // EAN14
		_cQuery += " AND SUBSTR(B1_CODBAR,1,12) = '"+ _cCodEan +"'"
	Else
		_cQuery += " AND B1_CODBAR = '"+ _cCodEan +"'"
	EndIf
	_cQuery += " AND D_E_L_E_T_ = ' '"
	_cQuery += " AND B1_MSBLQL <> '1'"
	_cQuery += " ORDER BY B1_COD ASC "

	TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )
	While !(_cAlias)->( Eof() )

		aAdd( _aB1, (_cAlias)->B1_COD ) // Produtos com mesmo EAN13

		(_cAlias)->( dbSkip() )
	End

	(_cAlias)->( dbCloseArea() )

	If Len( _aB1 ) == 0
		Tone()
		MsgAlert("EAN13 não localizado no cadastro de produtos!")
	Else

		_lUMDec  := .F. // Unidade de medida que aceita decimal, se estiver como "Não Digita Quantidade", força para digitar

		For _nX := 1 To Len( _aB1 )

			While ( _nPosItm := aScan( aItens, {|o| AllTrim( o[ BRW3COD ] ) == AllTrim( _aB1[ _nX ] ) }, _nPosItm + 1 ) ) > 0

				If !_lUMDec
					_lUMDec := aScan( _aUMDec, {|o| o == AllTrim( Posicione("SB1",1,xFilial("SB1")+AllTrim( _aB1[ _nX ] ),"B1_UM") ) } ) > 0
				EndIf

				aAdd( _aPosEAN, { AllTrim( _aB1[ _nX ] ), aItens[ _nPosItm, BRW3REC ] } ) // Produto encontrado, armazeno o código e o RECNO da linha

			End

		Next

		If Len( _aPosEAN ) == 0
			Tone()
			MsgAlert("O produto lido não está neste pedido!")
		Else

			// GetCB14 retorna a quantidade EAN14 no SB5
			// GetCB13 permite digitar a quantidade para EAN13 na leitura e também verifica se é leitura de ID de logística
			If Empty( cP14 ) // Não é EAN14

				If _nQtdID > 0 // Leitura de ID de logística
					_cTipo   := TXTIDLOG
					_cCodEan := _cCB0
					_nQtdSum := _nQtdID
				Else
					If lAltQtd .Or. _lUMDec
						_nQtdSum := GetCB13(_aPosEAN,_cCodEan,_nLinha, .F.)
					Else
						_nQtdSum := 1
					Endif
					_cTipo := TXTEAN13
				EndIf
			Else // É EAN14
				_cTipo := TXTEAN14
				_nQtdSum := GetCB14( _aB1[ 1 ], cP14 )
			Endif

			If _nQtdSum == 0 // So sera 0 quando for EAN14 e nao encontrar a quantidade
				Tone()
				MsgAlert("Não foi possível encontrar a configuração EAN14 para o produto!")
				Return
			EndIf

			For _nX := 1 To Len( _aPosEAN )

				_nPosRec := aScan( aItens, {|o| o[BRW3REC] == _aPosEAN[ _nX, 2 ] } )
				_nPsTela := aScan( aTela , {|o| o[TELAPRD] == aItens[ _nPosRec, BRW3COD ] } )
				_nQtdOri := aItens[ _nPosRec, BRW3QTD ]
				_nQtdLid := aItens[ _nPosRec, BRW3LID ]

				// A partir daqui faco a distribuicao da quantidade pelos itens encontrados no browse
				// Posso ter varios produtos com mesmo EAN13 no mesmo pedido, porem a quantidade tem que ser considerada a total para o EAN13
				// Entao para que nao gere divergencia preciso, a cada leitura, avaliar as quantidades de todos os itens deste mesmo EAN13

				If Len( _aPosEAN ) == 1 // Produto nao tem EAN13 repetido neste pedido, entao a quantidade vai toda para este item
					If ( _nQtdLid + _nQtdSum ) <= _nQtdOri
						aItens[ _nPosRec, BRW3LID ] += _nQtdSum
						aItens[ _nPosRec, BRW3QVA ] += _nQtdSum
						aItens[ _nPosRec, BRW3RES ] -= _nQtdSum

						_lRet := .T.
						_nLidos++
						aAdd( aLeitur, { _nLidos, cP14 + _cCodEan, _cTipo, _nQtdSum } ) // Sequencia, CB Lido, , Tipo de CB, Qtd. Lida
						aAdd( aQtDist, { _nLidos, _aPosEAN[ _nX, 2 ], _nQtdSum } ) // Sequencia, RECNO, Qtd. Lida

						aTela[ _nPsTela, TELAQTL ] += _nQtdSum
						aTela[ _nPsTela, TELAQVA ] += _nQtdSum
						aTela[ _nPsTela, TELAQTR ] -= _nQtdSum
					Else
						Tone()
						MsgAlert("Quantidade lida supera a quantidade total do item!")
					EndIf

					Exit

				Else // Produto tem EAN13 repetidos, preciso tratar os itens

					// Validar a quantidade digitada pelos totais dos produtos de mesmo EAN antes de distribuir
					_nPosLi1 := 0
					_nQtFal1 := 0

					For _nOK := 1 To Len( _aPosEAN )
						_nPosLi1 := aScan( aItens, {|o| o[BRW3REC] == _aPosEAN[ _nOK, 2 ] } )
						If _nPosLi1 > 0
							_nQtFal1 += aItens[ _nPosLi1, BRW3RES ]
						EndIf
					Next

					If _nQtdSum > _nQtFal1
						Tone()
						MsgAlert("Quantidade lida supera a quantidade total após a distribuição nos itens!")
						Exit
					EndIf
					// Fim validacao

					If Len( _aPosEAN ) == _nX // Estou na última ocorrência dos produtos com mesmo EAN13, portanto somo a quantidade total neste item

						If ( _nQtdLid + _nQtdSum ) <= _nQtdOri
							aItens[ _nPosRec, BRW3LID ] += _nQtdSum
							aItens[ _nPosRec, BRW3QVA ] += _nQtdSum
							aItens[ _nPosRec, BRW3RES ] -= _nQtdSum

							_lRet := .T.
							_nLidos++
							aAdd( aLeitur, { _nLidos, cP14 + _cCodEan, _cTipo, _nQtdSum } ) // Sequencia, CB Lido, , Tipo de CB, Qtd. Lida
							aAdd( aQtDist, { _nLidos, _aPosEAN[ _nX, 2 ], _nQtdSum } ) // Sequencia, RECNO, Qtd. Lida

							aTela[ _nPsTela, TELAQTL ] += _nQtdSum
							aTela[ _nPsTela, TELAQVA ] += _nQtdSum
							aTela[ _nPsTela, TELAQTR ] -= _nQtdSum
						Else
							Tone()
							MsgAlert("Quantidade lida supera a quantidade total do item!")
						EndIf

						Exit

					Else // Não estou na última ocorrência dos produtos com mesmo EAN13, sei que tenho o PRÓXIMO item no array

						If _nQtdLid == _nQtdOri // Item ja conferido na sua totalidade, vou pulando para o proximo
							Loop // Vou para o próximo
						Else
							If ( _nQtdLid + _nQtdSum ) > _nQtdOri // Se a qtd ja conferida somada à qtd da leitura atual for maior que qtd do item

								_nSaldo := _nQtdSum // Quantidade da ultima leitura
								_nItem  := _nX      // Item atual do array de produtos com EAN13 repetidos (_aPosEAN)
								_nPosRec := aScan( aItens, {|o| o[BRW3REC] == _aPosEAN[ _nItem, 2 ] } )
								_nPsTela := aScan( aTela , {|o| o[TELAPRD] == aItens[ _nPosRec, BRW3COD ] } )

								_nLidos++
								aAdd( aLeitur, { _nLidos, cP14 + _cCodEan, _cTipo, _nQtdSum } ) // Sequencia, CB Lido, , Tipo de CB, Qtd. Lida

								While _nSaldo > 0 // Trabalho com o saldo item a item

									_nQtdTmp := _nQtdOri - _nQtdLid // O quanto eu consigo colocar neste item
									aItens[ _nPosRec, BRW3LID ] += _nQtdTmp // Somo a quantidade obtida acima, neste item atual
									aItens[ _nPosRec, BRW3QVA ] += _nQtdTmp // Somo a quantidade obtida acima, neste item atual
									aItens[ _nPosRec, BRW3RES ] -= _nQtdTmp

									_nSaldo -= _nQtdTmp // Diminuo do saldo a quantidade somada acima
									aAdd( aQtDist, { _nLidos, _aPosEAN[ _nX, 2 ], _nQtdTmp } ) // Sequencia, RECNO, Qtd. Lida

									aTela[ _nPsTela, TELAQTL ] += _nQtdTmp
									aTela[ _nPsTela, TELAQVA ] += _nQtdTmp
									aTela[ _nPsTela, TELAQTR ] -= _nQtdTmp

									If _nSaldo > 0 // Caso ainda sobre algum saldo para o próximo item

										_nItem++ // Acumulo a variável temporária do item
                                        _nPosRec := aScan( aItens, {|o| o[BRW3REC] == _aPosEAN[ _nItem, 2 ] } )
										_nPsTela := aScan( aTela , {|o| o[TELAPRD] == aItens[ _nPosRec, BRW3COD ] } )

										If _nItem == Len( _aPosEAN ) // Caso já tenha chego no último item
											aItens[ _nPosRec, BRW3LID ] += _nSaldo // Armazeno o saldo restante independente sem validar
											aItens[ _nPosRec, BRW3QVA ] += _nSaldo // Quantidade no volume atual
											aItens[ _nPosRec, BRW3RES ] -= _nSaldo

											aTela[ _nPsTela, TELAQTL ] += _nSaldo
											aTela[ _nPsTela, TELAQVA ] += _nSaldo
											aTela[ _nPsTela, TELAQTR ] -= _nSaldo

											aAdd( aQtDist, { _nLidos, _aPosEAN[ _nX, 2 ], _nSaldo } ) // Sequencia, RECNO, Qtd. Lida
											_nSaldo := 0 // Fará sair do while pois terminei de distribuir o saldo da quantidade lida
											_lRet := .T.

										Else // Ainda não cheguei ao final e tenho saldo, atualizo a qtd original e a qtd lida do item atual
											_nQtdOri := aItens[ _nPosRec, BRW3QTD ]
											_nQtdLid := aItens[ _nPosRec, BRW3LID ]
										EndIf
									Else
										_lRet := .T.
									EndIf

								End // While _nSaldo > 0

								Exit

							Else // Caso contrario, posso somar toda a quantidade da ultima leitura
								If _nQtdLid < _nQtdOri
									aItens[ _nPosRec, BRW3LID ] += _nQtdSum
									aItens[ _nPosRec, BRW3QVA ] += _nQtdSum
									aItens[ _nPosRec, BRW3RES ] -= _nQtdSum

									_nLidos++
									aAdd( aLeitur, { _nLidos, cP14 + _cCodEan, _cTipo, _nQtdSum } ) // Sequencia, CB Lido, , Tipo de CB, Qtd. Lida
									aAdd( aQtDist, { _nLidos, _aPosEAN[ _nX, 2 ], _nQtdSum } ) // Sequencia, RECNO, Qtd. Lida
									_lRet := .T.

									aTela[ _nPsTela, TELAQTL ] += _nQtdSum
									aTela[ _nPsTela, TELAQVA ] += _nQtdSum
									aTela[ _nPsTela, TELAQTR ] -= _nQtdSum
								Else
									Tone()
									MsgAlert("Quantidade lida supera a quantidade total do item!")
								EndIf

								Exit
							EndIf

						EndIf
					EndIf
				Endif
			Next
		EndIf
	EndIf

Return( _lRet )


// Função que busca a quantidade corresponde ao código EAN14
Static Function GetCB14( cCodB1, cP14 )

	Local _nQtd := 0

	dbSelectArea("SB5")
	dbSetOrder(1)
	If dbSeek( xFilial("SB5") + cCodB1 )
		If FieldPos("B5_EAN14"+cP14) > 0
			_nQtd := &("B5_EAN14"+cP14)
		EndIf
	EndIf

Return _nQtd


// Função que permite digitar a quantidade para EAN13
Static Function GetCB13(aEan,cEan,nLinha)

	Local _aEan  := aEan
	Local _cEan  := cEan
	Local _nQtd  := Iif( nLinha == 0, 1, 0 )
	Local _nCon  := 0
	Local _cTit  := Iif( nLinha == 0, "Quantidade a Somar ao conferido", "Alterar quantidade do item")
	Local oFont1 := TFont():New( "Arial",0,-14,,.T.,0,,700,.F.,.F.,,,,,, )
	Local oDlg1  := MSDialog():New( 225,463,361,749,_cTit,,,.F.,Nil,,,,,.T.,,,.T. )
	Local oSay1, oSay2,oGet1,oGet2,oGet3

	oGet3  := TGet():New( 040,004,{|u| Iif(PCount()>0,_nQtd:=u,_nQtd)},oDlg1,060,014,'@E 999,999.99',{||_nQtd>0,IIF(_nQtd>0,oDlg1:End(),.F.)},CLR_BLUE,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_nQtd",,,,.F.,.F.,,"Quantidade:  ",2)
	oSay1  := TSay():New( 004,004,{||"EAN13"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
	oGet1  := TGet():New( 003,038,{||_cEan},oDlg1,068,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_cEan",,,,.F.,.F.)

	oSay2  := TSay():New( 020,004,{||"Conferido"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
	oGet2  := TGet():New( 017,038,{||_nCon},oDlg1,048,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","",,)

	For _nX := 1 To Len( _aEan )
		_nCon += aItens[ aScan( aItens, {|o| o[BRW3REC] == _aEan[ _nX, 2 ] } ), BRW3LID ]
	Next

	oGet3:SetFocus()
	oDlg1:lEscClose := .F.
	oDlg1:Activate(,,,.T.)

Return(_nQtd)


// Atualiza a quantidade conferida no SDB
Static Function AtuSDB(_lDel)

	Local _nX   := 0
	Local _nRec := 0
	Local _nQtL := 0

	dbSelectArea("SDB")

	For _nX := 1 To Len( aItens )

		If !Empty( aItens[ _nX, BRW3ITM ] )

			_nRec := aItens[ _nX, BRW3REC ] // RECNO
			_nQtL := aItens[ _nX, BRW3LID ] // Quantidade Lida

			SDB->( DbGoTop() )
			SDB->( dbGoTo( _nRec ) )

			If !SDB->( Eof() )

				If SDB->DB_QTDLID != _nQtL
					RecLock("SDB",.F.)
						SDB->DB_QTDLID := _nQtL
						If !_lDel .And. _nQtL == SDB->DB_QUANT .And. SDB->DB_STATUS != cStatExec // Quantidade já conferida e status em execução

							SDB->DB_STATUS  := cStatExec // Executado
							SDB->DB_DATAFIM := dDataBase
							SDB->DB_HRFIM   := Left( Time(), 5 )

						ElseIf !_lDel .And. _nQtL > 0 .And. _nQtL < SDB->DB_QUANT .And. ( SDB->DB_STATUS == cStatAExe .Or. SDB->DB_STATUS == cStatProb ) // Em conferência e status a Executar

							SDB->DB_STATUS := cStatInte // Em execução ou Interrompido
							SDB->DB_HRINI  := Left( Time(), 5 )
							SDB->DB_RECHUM := __cUserID // Usuário atual

						ElseIf _lDel .And. SDB->DB_STATUS == cStatExec .And. _nQtL != SDB->DB_QUANT .And. _nQtL > 0 // Deletando leitura e reabrindo status

							SDB->DB_STATUS  := cStatInte // Em execução ou Interrompido
							SDB->DB_DATAFIM := CtoD("")
							SDB->DB_HRFIM   := Space(5)

						ElseIf _lDel .And. _nQtL == 0

							SDB->DB_STATUS  := cStatAExe // A executar
							SDB->DB_DATAFIM := CtoD("")
							SDB->DB_HRFIM   := Space(5)

						EndIf
					SDB->( MsUnLock() )
				EndIf

			EndIf
		EndIf
	Next

Return


// Carrega em um array os produtos, quantidades e a descrição dos produtos contidos em um volume
Static Function GetPrdVol( cVol )

	Local aLbx2 := {}

	DCV->( DbSetOrder(1) )
	DCV->( DbSeek( xFilial('DCV') + cVol ) )

	While DCV->( !Eof() ) .And. ( DCV->( DCV_FILIAL + DCV_CODVOL ) == xFilial('DCV') + cVol )
		SB1->( DbSeek( xFilial('SB1') + DCV->DCV_CODPRO ) )
		DCV->( aAdd( aLbx2, { DCV_CODPRO, DCV_QUANT, SB1->B1_DESC } ) )
		DCV->( DbSkip() )
	EndDo

Return ( aLbx2 )


// Retorna o código do volume que está sendo gerado
Static Function VerifVol( cPedido, lCria )

	Local cVolume := ""
	Local lVolNew := lCria

	If !lCria
		// Verifico na tabela de volumes se existe algum volume em montagem
		DCU->( DbSetOrder(2) )
		If DCU->( !DbSeek( xFilial('DCU') + cCarga + cPedido ) ) // Não existe volume para o pedido
			lVolNew := .T.
		Else // Existe volume para o pedido, verifico se tem algum em montagem ainda
			While !DCU->( Eof() ) .And. xFilial('DCU') + cCarga + cPedido == DCU->DCU_FILIAL + DCU->DCU_CARGA + DCU->DCU_PEDIDO
				If DCU->DCU_STCONF == "1" // Volume em montagem, utilizo este
					cVolume := DCU->DCU_CODVOL
					lVolNew := .F.
					Exit
				Else // Nenhum volume em montagem deverá iniciar outro volume
					lVolNew := .T.
				EndIf
				DCU->( dbSkip() )
			End

		EndIf
	EndIf

	// Crio o volume no sistema
	If lVolNew

		cVolume := PadL( CBProxCod('MV_WMSNVOL'), 10, '0' )

		RecLock('DCU',.T.)
			DCU->DCU_FILIAL := xFilial('DCU')
			DCU->DCU_PEDIDO := cPedido
			DCU->DCU_CODVOL := cVolume
			DCU->DCU_OPERAD := __CUSERID
			DCU->DCU_IMPETI := '0'
			DCU->DCU_STCONF := '1' // Em Montagem
			If DCU->( FieldPos("DCU_DATA") ) > 0
				DCU->DCU_DATA := dDataBase
				DCU->DCU_HORA := SubStr( Time(), 1, 5 )
			EndIf
		DCU->( MsUnLock() )

	EndIf

Return( cVolume )


// Função que libera todas as teclas de função com codeblock atribuído
Static Function ClearFk()

	//SetKey( VK_F3, Nil )
	SetKey( VK_F4, Nil )
	SetKey( VK_F7, Nil )
	SetKey( VK_F8, Nil )
	SetKey( VK_F9, Nil )

Return


// Função que atribui funções às teclas de atalho
Static Function SetaFk( cPedido )

	//SetKey( VK_F3, {|| Pallet( cPedido ) } ) // F3 ->
	SetKey( VK_F4, {|| DgtQuant() } ) // F4 ->
	SetKey( VK_F7, {|| MsAguarde( {|| VolView( cPedido ) }, "Selecionando Volumes..." ) } ) // F7 ->
	SetKey( VK_F8, {|| MsAguarde( {|| ConfVol( cPedido, .F. ) }, "Gravando Volume..." ) } ) // F8 ->
	SetKey( VK_F9, {|| CtrlZ(cPedido) } ) // F9 ->

Return


// Função que exibe os volumes já embalados nesta conferência
Static Function VolView( cPedido )

	Local nOpc := 0
	Local nOpc := GD_UPDATE
	Local aCoBrw1 := {}
	Local aCoBrw2 := {}
	Local aHoBrw1 := {}
	Local aHoBrw2 := {}
	Local noBrw1  := 0
	Local noBrw2  := 0
	SetPrvt("oDlg1","oSay1","oSay2","oBtn1","oBtn2","oBrw1","oBrw2")

	ClearFk()

	aAdd( aHoBrw1, {"Volume","VOLUME","@!"           ,10,0,"","","C","","" } )
	aAdd( aHoBrw1, {"Itens" ,"NITENS","@E 999"       ,03,0,"","","N","","" } )
	aAdd( aHoBrw1, {"Peças" ,"NPECAS","@E 999,999.99",10,0,"","","N","","" } )
	noBrw1 := Len( aHoBrw1 )

	aAdd( aHoBrw2, {"Quantidade","NQUANT","@E 999,999.99",10,0,"","","N","","" } )
	aAdd( aHoBrw2, {"Produto"   ,"CODPRO","@!"           ,20,0,"","","C","","" } )
	aAdd( aHoBrw2, {"Descrição" ,"DESCRI","@!"           ,50,0,"","","C","","" } )
	noBrw2 := Len( aHoBrw2 )

	oDlg1 := MSDialog():New( 115,240,489,892,"Volumes já Finalizados",,,.F.,,,,,,.T.,,,.T. )
	oSay1 := TSay():New( 005,004,{|| "Pedido: "+ cPedido },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,200,008)
	oBtn1 := TButton():New( 164,280,"Fechar",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2 := TButton():New( 164,004,"Imprimir Etiqueta",oDlg1,,068,012,,,,.T.,,"",,,,.F. )

	If Len( aCoBrw1 ) == 0
		aAdd( aCoBrw1, { " ", 0, 0, .F. } )
	EndIf

	If Len( aCoBrw2 ) == 0
		aAdd( aCoBrw2, { 0, " ", " ", .F. } )
	EndIf

	oBrw1 := MsNewGetDados():New(020,004,088,316,nOpc,'AllwaysTrue()','AllwaysTrue()','',,1,999,,'','',oDlg1,aHoBrw1,aCoBrw1 )
	oBrw2 := MsNewGetDados():New(092,004,160,316,nOpc,'AllwaysTrue()','AllwaysTrue()','',,1,999,,'','',oDlg1,aHoBrw2,aCoBrw2 )

	oDlg1:Activate(,,,.T.)

	SetaFk( cPedido )

	oGet4:cText := Space(14)
	oGet4:SetContentAlign(0)
	oGet4:CtrlRefresh()
	oGet4:SetFocus()

Return


// Função que prepara os dados para envio da função que atualiza todos os dados do volume e imprime a etiqueta
Static Function ConfVol( cPedido, lFinal )

	Local _aProds := {}
	Local _lRet   := .F.
	Local _lCria  := .F.
	Local _nFim   := 0
	Local _aArea  := GetArea()
	Local _nQtVAT := 0

	ClearFk() // Libera as funções das teclas de atalho

	// Verificar se existe pelo menos uma quantidade no volume
	aEval( aTela, {|o| _nQtVAT += o[ TELAQVA ] } )

	// Se nenhuma quantidade foi lida então não faz nada
	If _nQtVAT == 0
		SetaFk( cPedido ) // Reatribui os valores às teclas de atalho, pois continua a conferência
		Return
	EndIf

	For _nX := 1 To Len( aTela )

		If !Empty( aTela[ _nX, TELAPRD ] )

			If aTela[ _nX, TELAQVA ] > 0 // Caso alguma quantidade deste item já tenha sido conferida/embalada no volume aberto

				aAdd( _aProds, { aTela[ _nX, TELAPRD ], , , , aTela[ _nX, TELAQVA ] } )

				If aTela[ _nX, TELAQTR ] > 0 // Se neste item ainda tiver saldo a conferir, vai pra outro volume
					_lCria := .T.
				EndIf

			Else // Se neste item nada ainda foi lido, quando for lido irá para outro item
				_lCria := .T.
			EndIf
		EndIf
    Next

	// Grava ou atualiza o Volume (DCU), os Itens do Volume (DCV), atualiza Quantidades e Status na DCS e DCT
	_lRet := WMAVolGrv( cPedido, _cCodVol, _aProds )

	// Se conseguiu finalizar o volume atualiza o status
	If _lRet
		dbSelectArea("DCU")
		dbSetOrder(1)
		dbSeek( xFilial("DCU") + _cCodVol )
		RecLock("DCU",.F.)
			DCU->DCU_STCONF := "2" // Volume finalizado
		DCU->( MsUnLock() )
	EndIf

	// Se conseguiu finalizar o volume, verifica se faz a impressão das etiquetas
	If _lRet .And. mv_par01 == 1
		U_WMSR410A( _cCodVol )
	EndIf

	// Se conseguiu finalizar o volume e ainda tem saldo para novo volume, cria o novo volume ou usa o que está em aberto
	If _lRet .And. _lCria .And. !lFinal
		_cCodVol := VerifVol( cPedido, .T. )
	EndIf

	// Se conseguiu finalizar o volume, atualiza a quantidade de produtos embalados no array dos itens a conferir
	If _lRet
		For _nX := 1 To Len( aItens )
			aItens[ _nX, BRW3EMB ] += aItens[ _nX, BRW3QVA ]
			aItens[ _nX, BRW3QVA ] := 0
	    Next

		For _nX := 1 To Len( aTela )
			aTela[ _nX, TELAQTE ] += aTela[ _nX, TELAQVA ]
			aTela[ _nX, TELAQVA ] := 0
	    Next

	EndIf

	// Se conseguiu finalizar o volume, verifica se é o volume que encerra a conferencia automaticamente
	If _lRet

		If lFinal

			ConWmsEst() // Atualiza o estoque e registra movimentação automática no SDB

			WmsC9Lib(cPedido,.T.) // Faz a liberação de WMS dos itens

			oItens:nAt := 1
			oItens:Refresh()
			oGet4:cText := Space(14)
			oGet4:SetContentAlign(0)
			oGet4:CtrlRefresh()
			oGet4:SetFocus()

			oDlgCon:End()         // Fecha a tela de conferência

		Else // Parametro não encerra automatico, verifico se este volume manual [F8] deixa saldo a conferir zerado

			// Soma o restante para verificar se encerrou a conferência
			aEval( aItens,{ |X| _nFim += X[BRW3RES] } )

			If _nFim > 0
				SetaFk( cPedido )    // Reatribui os valores às teclas de atalho, pois continua a conferência
			Else

				ConWmsEst()          // Atualiza o estoque e registra movimentação automática no SDB

				WmsC9Lib(cPedido,.T.) // Faz a liberação de WMS dos itens

				oItens:nAt := 1
				oItens:Refresh()
				oGet4:cText := Space(14)
				oGet4:SetContentAlign(0)
				oGet4:CtrlRefresh()
				oGet4:SetFocus()

				oDlgCon:End()         // Fecha a tela de conferência

			EndiF

		EndIf
	Else
		SetaFk( cPedido ) // Reatribui os valores às teclas de atalho, pois continua a conferência
	EndIf

	RestArea( _aArea )

Return

// Prepara a impressão da etiqueta de volume
User Function WMSR410A( cCodVol, lFlag, oObj )

	Local aDCUArea := DCU->(GetArea())
	Local cVolume  := Iif( cCodVol == Nil, "", cCodVol )
	Local cLocImp  := SuperGetMV('MV_WMSLOCI',.F.,'      ')
	Local lLocImp  := .T.
	Local nView    := 0
	Local nPosView := 0
	Local cPedido  := ""
	Local cNumLot  := ""
	Local cValLot  := ""
	Local cDetProd := ""
	Local oGetLI, oDlgLI, oView

	If Empty( cVolume ) .And. oObj != Nil

		// Quando estou no monitor de volumes, preciso buscar o número do volume posicionado no objeto da tela
		If ValType( oObj:AVIEWS ) == "A"
			nView := aScan( oObj:AVIEWS, {|o| AllTrim( o[ 1 ] ) == "VIEW_DCU" } )
		EndIf

		If nView == 0
			Tone()
			MsgAlert("Não foi possível encontrar o volume!")
			Return
		EndIf

		// Recebe o Objeto que contemo Browse para a View selecionada
		oView := oObj:AVIEWS[ nView, 3 ]

		If ValType(oView) == Nil
			Tone()
			MsgAlert("Não foi possível encontrar o volume!")
			Return
		EndIf

		aView := oView:OBROWSE:ODATA:ASHOW
		nPosView := oView:OBROWSE:nAt

		If Type("aView") != "A" .Or. nPosView == 0
			Tone()
			MsgAlert("Não foi possível encontrar o volume!")
			Return
		EndIf

		nView := aScan( oView:OBROWSE:ACOLUMNS, {|o| AllTrim( o:CID ) == "DCU_CODVOL" } )

		If nView == 0 .Or. Empty( aView[ nPosView, nView ] )
			Tone()
			MsgAlert("Não foi possível encontrar o volume!")
			Return
		Else
			cVolume := aView[ nPosView, nView ]
		EndIf

	EndIf

	If Empty( cLocImp )
		DEFINE MSDIALOG oDlgLI TITLE "Informe local da impressão" From 50,50 to 120,280 PIXEL
			@ 06,05 SAY "Local de Impressão:" SIZE 50,8 OF oDlgLI PIXEL
			@ 05,60 MSGET oGetLI VAR cLocImp F3 'CB5' SIZE 50,06 WHEN .T. PICTURE '@!' OF oDlgLI PIXEL
			DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION ( oDlgLI:End() ) ENABLE Of oDlgLI
		ACTIVATE DIALOG oDlgLI CENTERED
	EndIf

	If !CB5SetImp( cLocImp,,8 )
      //CB5SetImp(cLocImp,lVerServer,nDensidade,nTam,cPorta)
		Tone()
		Alert("Local de impressao invalido!","Aviso",.t.,3000,2)
		lLocImp := .F.
	EndIf

	dbSelectArea("DCU")
	DCU->( dbSetOrder(1) ) //DCU_FILIAL+DCU_CODVOL
	If DCU->( dbSeek( xFilial("DCU") + cVolume ) ) .And. lLocImp

		cPedido := DCU->DCU_PEDIDO

		dbSelectArea("SC5")
		dbSetOrder(1)
		dbSeek( xFilial("SC5") + cPedido )

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek( xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI )

		dbSelectArea("SA4")
		dbSetOrder(1)
		dbSeek( xFilial("SA4") + SC5->C5_TRANSP )

		cPedido += " - "+ AllTrim( SA1->A1_NOME )

		dbSelectArea("DCV")
		DCV->( dbSetOrder(4) )
		dbSeek( xFilial("DCV") + DCU->DCU_CODVOL )
		While !DCV->( Eof() ) .And. DCV->DCV_FILIAL == xFilial("DCV") .And. DCV->DCV_CODVOL == DCU->DCU_CODVOL

			cNumLot := "-"
			cValLot := "-"
			If !Empty( DCV->DCV_LOTE )
				SB8->( dbSetOrder(5) ) // B8_FILIAL+B8_PRODUTO+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
				If SB8->( dbSeek( xFilial("SB8") + DCV->DCV_CODPRO + DCV->DCV_LOTE ) )
					cNumLot := AllTrim(SB8->B8_LOTECTL)
					cValLot := DtoS(SB8->B8_DTVALID)
				EndIf
			EndIf

			cDetProd += AllTrim(DCV->DCV_CODPRO) +";"+ cValToChar(DCV->DCV_QUANT) +";"
			cDetProd += cNumLot +";"+ cValLot

			DCV->( dbSkip() )
		EndDo

		// Atualiza campo DCU_IMPETI (Flag de Impressao)
		dbSelectArea("DCU")
		RecLock("DCU",.F.)
			DCU->DCU_IMPETI := '1'
		DCU->( MsUnlock() )

		MsCbBegin(1,6)

		MsCbWrite("^XA")
		MsCbWrite("^CF0,012")
		MsCbWrite("^FO040,030^FDVOLUME^FS")
		MsCbWrite("^FO040,190^FDPEDIDO^FS")
		MsCbWrite("^FO040,280^FDCLIENTE^FS")
		MsCbWrite("^FO040,330^FDTRANSPORTADORA^FS")
		MsCbWrite("^FO040,380^FDVOLUME GERADO EM "+ DtoC( dDataBase ) +" "+ Left( Time(), 5 ) +" - "+ AllTrim( UsrRetName( __cUserID ) ) +"^FS")
		MsCbWrite("^CF0,018")
		MsCbWrite("^FO040,300^FD"+ SA1->A1_COD +"-"+ SA1->A1_NREDUZ +"^FS")
		MsCbWrite("^FO040,350^FD"+ SA4->A4_NREDUZ +"^FS")
		MsCbWrite("^CF0,060")
		MsCbWrite("^FO040,050^FD"+ cVolume +"^FS")
		MsCbWrite("^FO040,210^FD"+ cPedido +"^FS")
		MsCbWrite("^FO040,110^BCN,50,N,N,N,N^FD0000000145^FS")
		MsCbWrite("^FO025,020^GB765,380,3^FS")
		MsCbWrite("^FO390,020^GB000,380,3^FS")
		MsCbWrite("^FO025,180^GB365,001,3^FS")
		MsCbWrite("^FO025,270^GB365,001,3^FS")
		MsCbWrite("^FO430,040^BXN,5,200,,,6,,1^FD^"+ cDetProd +"FS")
		MsCbWrite("^XZ")

		MsCbEnd()				// fim da imagem da etiqueta
		MsCbClosePrinter()

	EndIf

	RestArea( aDCUArea )

Return ( Nil )


// Função que verifica a quantidade que já está embalada em volumes para mostrar nos itens da conferência
Static Function QtdEmbVol( cPedido, cProduto, cVolAtu )

	Local _nQtdVol  := 0
	Local cQuery    := ""
	Local cAliasDCV := ""

	// Quantidade embalada em volumes anteriores
	cQuery := "SELECT SUM(DCV_QUANT) AS SOMADCV"
	cQuery += " FROM "+ RetSqlName('DCV') +" DCV"
	cQuery += " WHERE DCV_FILIAL = '"+ xFilial('DCV') +"'"
	cQuery +=   " AND DCV_CODPRO = '"+ cProduto +"'"
	cQuery +=   " AND DCV_CODVOL IN (SELECT DCU_CODVOL "
	cQuery +=   "                      FROM "+ RetSqlName("DCU")
	cQuery +=   "                      WHERE DCU_FILIAL = '"+ xFilial("DCU") +"' "
	cQuery +=   "                        AND DCU_PEDIDO = '"+ cPedido +"' "
	cQuery +=   "                        AND DCU_STCONF = '2' "
	cQuery +=   "                        AND D_E_L_E_T_ = ' ')"
	cQuery +=   " AND D_E_L_E_T_ = ' '"

	cAliasDCV := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)

	_nQtdVol += (cAliasDCV)->SOMADCV

	(cAliasDCV)->( dbCloseArea() )

Return _nQtdVol


// Grava o Volume, os Itens do Volume, atualiza Quantidades e Status na DCS e libera as quantidades no SC9
Static Function WMAVolGrv( cPedido, cVolume, aProdutos )

	Local nX          := 0
	Local nY          := 0
	Local lRet        := .T.
	Local nQtdEmb     := 0 // Quantidade que será embalada no DCV corrente
	Local nQtdTotEmb  := 0
	Local aAreaAnt    := GetArea()
	Local cCarga      := Space(6)
	Local cQuery      := ""
	Local cAlias      := ""
	Local nTot        := 0

	DCS->(DbSetOrder(2)) //DCS_FILIAL+DCS_CARGA+DCS_PEDIDO+DTOS(DCS_DATA)+DCS_HORA
	DCT->(DbSetOrder(1)) //DCT_FILIAL+DCT_CARGA+DCT+DCT+DCT+DCT+DCT_IDDCF
	DCV->(DbSetOrder(2)) //DCV_FILIAL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN

	Begin Transaction

		cQuery := "SELECT COUNT(*) TOTAL"
		cQuery += " FROM "+ RetSqlName("DCU")
		cQuery += " WHERE DCU_FILIAL = '"+ xFilial("DCU") +"'"
		cQuery += "   AND DCU_CARGA  = '"+ cCarga +"'"
		cQuery += "   AND DCU_PEDIDO = '"+ cPedido +"'"
		cQuery += "   AND DCU_CODVOL = '"+ cVolume +"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"

		TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
		nTot :=(cAlias)->TOTAL
		(cAlias)->( dbCloseArea() )

		If nTot == 0

			RecLock('DCU',.T.)
				DCU->DCU_FILIAL := xFilial('DCU')
				DCU->DCU_CARGA  := cCarga
				DCU->DCU_PEDIDO := cPedido
				DCU->DCU_CODVOL := cVolume
				DCU->DCU_OPERAD := __CUSERID
				DCU->DCU_IMPETI := '0'
				DCU->DCU_STCONF := '1'
			DCU->(MsUnLock())

		EndIf

		D00->(DbSetOrder(4)) // D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL
		// Jean Rehermann - Solutio IT - 19/09/2017 - Alteração para contemplar o embarque e a conferência dos volumes (gravação da tabela D00)
		RecLock("D00",D00->( !DbSeek( xFilial('D00') + cCarga + cPedido + Padr("DOCAEXP",TamSX3("D00_CODEND")[1]) + cVolume ) ) )
			D00->D00_FILIAL	:= xFilial("D00")
			D00->D00_CARGA	:= cCarga
			D00->D00_PEDIDO	:= cPedido
			D00->D00_CODEND	:= "DOCAEXP"
			D00->D00_OPEEND	:= __CUSERID
			D00->D00_DATEND	:= dDataBase
			D00->D00_HOREND	:= Time()
			D00->D00_CODDOC	:= "DOCAEXP"
			D00->D00_OPEDOC := __CUSERID
			D00->D00_DATDOC	:= dDataBase
			D00->D00_HORDOC	:= Time()
			If D00->(FieldPos("D00_CODVOL")) > 0
				D00->D00_CODVOL	:= cVolume
			EndIf
			If D00->(FieldPos("D00_TIPEMB")) > 0
				D00->D00_TIPEMB	:= '0'
			EndIf
		D00->(MsUnLock())

		For nY := 1 To Len( aProdutos )

			nQtdEmb  := aProdutos[ nY, 5 ]

			cQuery := "SELECT COUNT(*) TOTAL"
			cQuery += " FROM "+ RetSqlName("DCV")
			cQuery += " WHERE DCV_FILIAL = '"+ xFilial("DCV") +"'"
			cQuery += "   AND DCV_CODPRO = '"+ aProdutos[ nY, 1 ] +"'"
			cQuery += "   AND DCV_CODVOL = '"+ cVolume +"'"
			cQuery += "   AND D_E_L_E_T_ = ' '"

			TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
			nTot :=(cAlias)->TOTAL
			(cAlias)->( dbCloseArea() )

			If nTot == 0
				RecLock('DCV',.T.)
					DCV->DCV_FILIAL := xFilial('DCV')
					DCV->DCV_CODVOL := cVolume
					DCV->DCV_CODPRO := aProdutos[ nY, 1 ]
					DCV->DCV_SEQUEN := "01"
					DCV->DCV_QUANT  := nQtdEmb
					DCV->DCV_STATUS := '0' //Não Liberado
				DCV->(MsUnlock())
			EndIf

			DCT->( DbSetOrder(1) ) // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
			If DCT->( DbSeek( xFilial('DCT') + Space( TamSX3("DCT_CODMNT")[1] ) + cCarga + cPedido + Space( TamSX3("DCT_PRDORI")[1] ) + aProdutos[ nY, 1 ] ) )
				RecLock('DCT',.F.)
					DCT->DCT_QTEMBA += nQtdEmb
				DCT->(MsUnlock())
			EndIf

			nQtdTotEmb += nQtdEmb

		Next

		If DCS->( DbSeek( xFilial('DCS') + Space( TamSX3("DCT_CODMNT")[1] ) + cCarga + cPedido ) )
			RecLock('DCS',.F.)
				DCS->DCS_QTEMBA += nQtdTotEmb
				If DCS->DCS_QTEMBA == DCS->DCS_QTSEPA
					DCS->DCS_STATUS := '3' //Finalizado
				Else
					DCS->DCS_STATUS := '2' //Em Andamento
				EndIf
			DCS->(MsUnlock())
		EndIf

		//Atualização do Status da DCV para Liberado
		If DCS->DCS_STATUS == '3'

			DCU->( DbSetOrder(2) )
			If DCU->( DbSeek( xFilial('DCU') + cCarga + cPedido ) )

				While DCU->(!Eof()) .And. (DCU->(DCU_FILIAL+DCU_CARGA+DCU_PEDIDO == xFilial("DCU")+cCarga+cPedido))
					DCV->(DbSetOrder(1))
					If DCV->(DbSeek(xFilial('DCV')+Space( TamSX3("DCT_CODMNT")[1] )+DCU->DCU_CODVOL))
						While DCV->(!Eof()) .And. (DCV->DCV_FILIAL+DCV->DCV_CODVOL  == xFilial("DCV")+DCU->DCU_CODVOL)
							RecLock('DCV',.F.)
								DCV->DCV_STATUS := '1' //Liberado
							DCV->(MsUnlock())
							DCV->(DbSkip())
						EndDo
					EndIf
					DCU->(DbSkip())
				EndDo

				DCT->(DbSetOrder(1))
				If DCT->( DbSeek( xFilial('DCT') + Space( TamSX3("DCT_CODMNT")[1] ) + cCarga + cPedido ) )
					While DCT->(!Eof()) .And. DCT->DCT_FILIAL+DCT->DCT_CARGA+DCT->DCT_PEDIDO == xFilial('DCT')+cCarga+cPedido
						RecLock('DCT',.F.)
							DCT->DCT_QTLIBE := DCT->DCT_QTEMBA
							DCT->DCT_STATUS := '3' //Finalizado
						DCT->(MsUnlock())
						DCT->(DbSkip())
					EndDo
				EndIf

			EndIf

		EndIf

	End Transaction

	RestArea(aAreaAnt)

Return lRet


// Esta função desfaz a última leitura, caso o item lido não caiba no volume
Static Function CtrlZ(cPedido)

	Local aLer := {}
	Local aDis := {}
	Local nSeq := 0
	Local nPos := 0
	Local _lOK := .T.
	Local _lErase := .T.

	If Len( aLeitur ) == 0
		Tone()
		MsgAlert("Não há nenhum registro de leitura de conferência!")
		Return
	EndIf

	ClearfK()
	aLer := aTail( aLeitur ) // Sequencia, CB Lido, , Tipo de CB, Qtd. Lida

	If !MsgYesNo("Desfazer a última leitura? ["+ AllTrim( aLer[ 2 ] ) +" | "+ AllTrim( aLer[ 3 ] )  +"] - Quantidade ["+ cValToChar( aLer[ 4 ] ) +"]")
		Return
	EndIf

	nSeq := aLer[ 1 ]

	While _lOK

		If Len( aQtDist ) > 0
			If !aQtDist[ Len( aQtDist ), 1 ] == nSeq
				_lOK := .F.
				Loop
			EndIf
		Else
			_lOK := .F.
			Loop
		EndIf

		aDis := aQtDist[ Len( aQtDist ) ] // Sequencia, RECNO, Qtd. Lida
		nPos := aScan( aItens, {|o| o[BRW3REC] == aDis[ 2 ] } ) // Linha dos itens que corresponde ao RECNO do SDB da quantidade a ser subtraída

		If aDis[ 3 ] <= aItens[ nPos, BRW3QVA ] // Verifico se a quantidade a excluir pertence ao volume aberto

			aDel( aQtDist, Len( aQtDist ) ) // Apaga o último item do array
			aSize( aQtDist, Len( aQtDist ) - 1 ) // Exclui fisicamente o registro do array

			aItens[ nPos, BRW3LID ] -= aDis[ 3 ]
			aItens[ nPos, BRW3QVA ] -= aDis[ 3 ]
			aItens[ nPos, BRW3RES ] += aDis[ 3 ]

			_nPsTela := aScan( aTela , {|o| o[TELAPRD] == aItens[ nPos, BRW3COD ] } )

			aTela[ _nPsTela, TELAQTL ] -= aDis[ 3 ]
			aTela[ _nPsTela, TELAQVA ] -= aDis[ 3 ]
			aTela[ _nPsTela, TELAQTR ] += aDis[ 3 ]

			_lErase := .T.
		Else
			Tone()
			MsgAlert("Quantidade pertence a volume já fechado!")
			_lOK := .F.
		EndIf

	End

	If _lErase // Apagou pelo menos uma linha do array das quantidades distribuidas

		// Quando for a leitura de uma etiqueta que eu estou desfazendo, retiro ela do array de controle de leitura de etiquetas
		If aLer[ 3 ] == TXTIDLOG

			nPos := aScan( aEtiq, {|o| AllTrim( o ) == AllTrim( aLer[ 2 ] ) } )

			If nPos > 0
				aDel( aEtiq, nPos ) // Apaga o último item do array
				aSize( aEtiq, nPos - 1 ) // Exclui fisicamente o registro do array
				CB0->( dbSetOrder(1) )
				CB0->( dbSeek( xFilial("CB0") + AllTrim( aLer[ 2 ] ) ) )
				CB0->( RecLock("CB0",.F.) )
					If CB0->CB0_IDMVTO == _cIdDCF
						CB0->CB0_IDMVTO := Space( Len( CB0->CB0_IDMVTO ) )
					EndIf
				CB0->( MsUnLock() )
			EndIf

		EndIf

		aDel( aLeitur, Len( aLeitur ) ) // Apaga o último item do array
		aSize( aLeitur, Len( aLeitur ) - 1 ) // Exclui fisicamente o registro do array
		aItens := Organiza( aItens, .F. ) // Reordena os itens de acordo com as leituras
		aTela := Organiza( aTela, .T. ) // Reordena os itens de acordo com as leituras
		oItens:nAt := 1  // Mantenho o foco no item vazio
		oItens:Refresh() // Atualiza o Browse na tela
		AtuSDB(.T.) // Atualiza os registros no SDB

	EndIf

	SetaFk( cPedido )

Return

// Função que grava no SDB o registro de movimentação de estoque e realiza a movimentação de endereços (da MESA para a DOCA)
Static Function ConWmsEst()

	Local _nX       := 0
	Local _nRecSDB  := 0
	Local cQuery    := ""
	Local cAliasQry := ""

	Private aParam150  := Array(34)

	dbSelectArea("SDB")

	For _nX := 1 To Len( aItens )

		If !Empty( aItens[ _nX, BRW3ITM ] )

			_nRecSDB := aItens[ _nX, BRW3REC ]

			SDB->( DbGoTop() )
			SDB->( dbGoTo( _nRecSDB ) )

			If !SDB->( Eof() )

				cQuery := "SELECT DCF.R_E_C_N_O_ DCFRECNO "
				cQuery += "  FROM "+ RetSqlName('DCF') +" DCF "
				cQuery += " WHERE DCF.DCF_FILIAL = '"+ xFilial("DCF") +"'"
				cQuery += "   AND DCF.DCF_NUMSEQ = '"+ SDB->DB_NUMSEQ +"'"
				cQuery += "   AND DCF.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery( cQuery )
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),(cAliasQry := GetNextAlias()),.F.,.T.)
				If (cAliasQry)->( !Eof() )
					DCF->( dbGoTo( (cAliasQry)->DCFRECNO ) )//Posicionar no DCF selecionado
				EndIf
				(cAliasQry)->( dbCloseArea() )

				aParam150[01]  := SDB->DB_PRODUTO //-- Produto
				aParam150[02]  := SDB->DB_LOCAL   //-- Almoxarifado
				aParam150[03]  := SDB->DB_DOC     //-- Documento
				aParam150[04]  := SDB->DB_SERIE   //-- Serie
				aParam150[05]  := DCF->DCF_NUMSEQ
				aParam150[06]  := SDB->DB_QUANT   //-- Quantidade a ser movimentada
				aParam150[07]  := SDB->DB_DATA    //-- Data da Movimentacao
				aParam150[08]  := Time()          //-- Hora da Movimentacao
				aParam150[09]  := SDB->DB_SERVIC  //-- Servico
				aParam150[10]  := SDB->DB_TAREFA  //-- Tarefa
				aParam150[11]  := SDB->DB_ATIVID  //-- Atividade
				aParam150[12]  := SDB->DB_CLIFOR  //-- Cliente/Fornecedor
				aParam150[13]  := SDB->DB_LOJA    //-- Loja
				aParam150[14]  := ''              //-- Tipo da Nota Fiscal
				aParam150[15]  := '01'            //-- Item da Nota Fiscal
				aParam150[16]  := ''              //-- Tipo de Movimentacao
				aParam150[17]  := SDB->DB_ORIGEM  //-- Origem de Movimentacao
				aParam150[18]  := SDB->DB_LOTECTL //-- Lote
				aParam150[19]  := SDB->DB_NUMLOTE //-- Sub-Lote
				aParam150[20]  := SDB->DB_LOCALIZ //-- Endereco
				aParam150[21]  := SDB->DB_ESTFIS  //-- Estrutura Fisica
				aParam150[22]  := 0               //-- Regra de Apanhe (1=LOTE/2=NUMERO DE SERIE/3=DATA.SEQ.ABAST/4=DATA)
				aParam150[23]  := SDB->DB_CARGA   //-- Carga
				aParam150[24]  := SDB->DB_UNITIZ  //-- Nr. do Pallet
				aParam150[25]  := SDB->DB_LOCAL   //-- Centro de Distribuicao Destino
				aParam150[26]  := SDB->DB_ENDDES  //-- Endereco Destino
				aParam150[27]  := SDB->DB_ESTDES  //-- Estrutura Fisica Destino
				aParam150[28]  := SDB->DB_ORDTARE //-- Ordem da Tarefa
				aParam150[29]  := SDB->DB_ORDATIV //-- Ordem da Atividade
				aParam150[30]  := SDB->DB_RHFUNC  //-- Funcao do Recurso Humano
				aParam150[31]  := SDB->DB_RECFIS  //-- Recurso Fisico
				aParam150[32]  := SDB->DB_IDDCF   //-- Identificador do DCF DCF_ID
				aParam150[34]  := SDB->DB_IDMOVTO //-- Identificador exclusivo do Movimento no SDB

				Begin Transaction

					//WmsRemSBF() // Remove o empenho do SBF para poder fazer a liberação

					_lRet := WmsMovEst( aParam150 ) // Realiza a movimentação do saldo para o endereço DOCA

					If _lRet

						// Grava o empenho do SDB na DOCA para faturamento
						//WmsSBFEmp( aParam150[06] )

						// Atualiza SDC da MESA para a DOCA - Produto/Local/Doc/Serie/quantidade/endereço/destino/IDDCF
						U_SulAtuSDC("SC6",aParam150[01],aParam150[02],aParam150[03],aParam150[04],aParam150[06],aParam150[20],aParam150[26],aParam150[32])

						// Realiza a atualização do status no SDB com a movimentação de estoque automática
						DLVStAuto( aParam150[09], aParam150[28], aParam150[10] )

					Else
						DisarmTransaction()
					EndIf

				End Transaction

			EndIf
		EndIf
	Next

Return( _lRet )

// Remover o empenho do SBF para ter saldo de movimentação na liberação
Static Function WmsRemSBF()

	Local _aArea := GetArea()

	dbSelectArea("SBF")
	dbSetOrder(1)

	If dbSeek( xFilial("SBF") + SDB->DB_LOCAL + SDB->DB_LOCALIZ + SDB->DB_PRODUTO )
		If SBF->BF_EMPENHO > 0
			RecLock("SBF",.F.)
				SBF->BF_EMPENHO := Max( SBF->BF_EMPENHO - SDB->DB_QUANT, 0 )
			MsUnLock()
		EndIf
	EndIf

	RestArea( _aArea )

Return

// Ativar ou desativar digitação da quantidade na conferência
Static Function DgtQuant()
	lAltQtd := !lAltQtd
	oSayQ:SetText( Iif( lAltQtd, "Sim", "Não" ) )
	oSayQ:nClrText := Iif( lAltQtd, CLR_GREEN, CLR_RED )
	oSayQ:Refresh()
	If Type("oBrwItm") == "O"
		BrwItVol( .F., 1 )
	EndIf
Return

// Faz a liberação de WMS dos itens
Static Function WmsC9Lib( cNumSC5, lChkRet )

	Local cQuery := ""

	cQuery := " UPDATE "+RetSqlName("SC9")+" SC9 "
	cQuery += " SET C9_BLWMS = '05'"
	cQuery += " WHERE C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery += "   AND C9_PEDIDO  = '"+ cNumSC5 +"'"
	cQuery += "   AND C9_BLWMS   = '01'"
	cQuery += "   AND C9_BLEST   = '  '"
	cQuery += "   AND C9_BLCRED  = '  '"
	cQuery += "   AND D_E_L_E_T_ = ' ' "

	TcSqlExec( cQuery )
	TcSqlExec( 'COMMIT' )

Return

// Seleciona o pedido para conferência ou retirada, realizando algumas validações
Static Function ChkPedCnf()

	If !Empty(_aCols) .And. !( Len(_aCols)==1 .And. Empty(_aCols[1,BRW2PED]) )

		If _aCols[oBrwPed:nAt,BRW2LEG]=="P"
			LerConf( oBrwPed:nAt )
		Else
			If aScan( _aCols, { |b| b[BRW2LEG] == "P" .And. b[BRW2PED] == _aCols[ oBrwPed:nAt, BRW2PED ] } ) == 0
				LerRetVol( _aCols[oBrwPed:nAt,BRW2PED] )
			Else
				MsgAlert("Existe conferência pendente para este pedido, faça primeiro a conferência!")
			EndIf
		EndIf

		MsAguarde( {|| Atualista() }, "Atualizando..." )

	EndIf

Return

// Grava o empenho do SDB na DOCA para faturamento
Static Function WmsSBFEmp( nQtdEmp )

	Local _aArea := GetArea()

	dbSelectArea("SBF")
	dbSetOrder(1)

	If dbSeek( xFilial("SBF") + SDB->DB_LOCAL + PadR( "DOCAEXP", Len( SDB->DB_LOCALIZ ) ) + SDB->DB_PRODUTO )
		RecLock("SBF",.F.)
			SBF->BF_EMPENHO += nQtdEmp
		MsUnLock()
	EndIf

	RestArea( _aArea )

Return


// Atualiza SDC da origem para o destino na movimentação - Produto/Local/Doc/Item/quantidade/endereço/destino/IDDCF
User Function SulAtuSDC( cOrig, cProd, cLocal, cDoc, cItem, nQuant, cLocaliz, cDest, cIDDCF )

	Local aArea := GetArea()
	Local cQuery    := ""
	Local cAliasQry := ""

	cQuery := "SELECT SDC.R_E_C_N_O_ SDCRECNO "
	cQuery += "  FROM "+ RetSqlName('SDC') +" SDC "
	cQuery += " WHERE SDC.DC_FILIAL  = '"+ xFilial("SDC") +"'"
	cQuery += "   AND SDC.DC_PRODUTO = '"+ cProd +"'"
	cQuery += "   AND SDC.DC_LOCAL   = '"+ cLocal +"'"
	cQuery += "   AND SDC.DC_ORIGEM  = '"+ cOrig +"'"
	cQuery += "   AND SDC.DC_PEDIDO  = '"+ AllTrim( cDoc ) +"'"
	cQuery += "   AND SDC.DC_ITEM    = '"+ cItem +"'"
	cQuery += "   AND SDC.DC_LOCALIZ = '"+ cLocaliz +"'"
	cQuery += "   AND SDC.DC_IDDCF   = '"+ cIDDCF +"'"
	cQuery += "   AND SDC.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )

	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),(cAliasQry := GetNextAlias()),.F.,.T.)
	If (cAliasQry)->( !Eof() )
		SDC->( dbGoTo( (cAliasQry)->SDCRECNO ) )//Posicionar no SDC correspondente
		SDC->( RecLock("SDC",.F.) )
			SDC->DC_LOCALIZ := cDest
			SDC->DC_QUANT   := nQuant
			SDC->DC_QTDORIG := nQuant
		SDC->( MsUnLock() )
	Else
		SDC->( RecLock("SDC",.T.) )
			SDC->DC_FILIAL  := xFilial("SDC")
			SDC->DC_ORIGEM  := cOrig
			SDC->DC_PRODUTO := cProd
			SDC->DC_LOCAL   := cLocal
			SDC->DC_LOCALIZ := cDest
			SDC->DC_QUANT   := nQuant
			SDC->DC_TRT     := "01"
			SDC->DC_PEDIDO  := AllTrim( cDoc )
			SDC->DC_ITEM    := cItem
			SDC->DC_QTDORIG := nQuant
			SDC->DC_SEQ     := "01"
			SDC->DC_IDDCF   := cIDDCF
		SDC->( MsUnLock() )
	EndIf
	(cAliasQry)->( dbCloseArea() )

	RestArea( aArea )

Return


// Preenche tabela de Volumes DCS e DCT
Static Function SulVolEmb(cCarga,cPedido,cProduto,cLote,cSubLote,cIdDCF,nQtdSepa)

	Default cProduto  := ''
	Default cPedido   := Space( Len( DCS->DCS_PEDIDO ) )
	Default cCarga    := Space( Len( DCS->DCS_CARGA ) )
	Default cIdDCF    := ''
	Default nQtdSepa  := 0
	Default cLote     := ''
	Default cSubLote  := ''

	cCarga  := PadR( cCarga, Len( DCS->DCS_CARGA ) )
	cPedido := PadR( cPedido, Len( DCS->DCS_PEDIDO ) )

	Begin Transaction

		DCS->( DbSetOrder(2) ) //DCS_FILIAL+DCS_CARGA+DCS_PEDIDO
		If !DCS->( MsSeek( xFilial("DCS") + cCarga + cPedido ) )
			RecLock('DCS',.T.)
			DCS->DCS_FILIAL   := xFilial("DCS")
			DCS->DCS_CARGA    := cCarga
			DCS->DCS_PEDIDO   := cPedido
			DCS->DCS_STATUS   := "1"
			DCS->DCS_QTSEPA   := nQtdSepa
			DCS->DCS_QTEMBA   := 0
			DCS->DCS_DATA     := dDataBase
			DCS->DCS_HORA     := Left( StrTran( Time(), ":", "" ), 4 )
			DCS->(MsUnLock())
		ELse
			RecLock('DCS',.F.)
				DCS->DCS_QTSEPA += nQtdSepa
			MsUnLock()
		EndIf

		DbSelectArea("DCT")
		DCT->(DbSetOrder(1)) //DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF
		If !DCT->(MsSeek( xFilial('DCT') + Space( TamSX3("DCT_CODMNT")[1] ) + cCarga + cPedido + Space( TamSX3("DCT_PRDORI")[1] ) + cProduto ) )
			Reclock('DCT',.T.)
			DCT->DCT_Filial := xFilial("DCT")
			DCT->DCT_CARGA  := cCarga
			DCT->DCT_PEDIDO := cPedido
			DCT->DCT_STATUS := "1"
			DCT->DCT_CODPRO := cProduto
			DCT->DCT_QTSEPA := nQtdSepa
			DCT->DCT_QTEMBA := 0
			DCT->(MsUnLock())
		Else
			RecLock('DCT',.F.)
				DCT->DCT_QTSEPA += nQtdSepa
			MsUnLock()
		EndIf

	End Transaction

Return

/*/{Protheus.doc} zPutSX1
Função para criar Grupo de Perguntas
@author Atilio
@since 09/06/2017
@version 1.0
@type function
    @param cGrupo,    characters, Grupo de Perguntas       (ex.: X_TESTE)
    @param cOrdem,    characters, Ordem da Pergunta        (ex.: 01, 02, 03, ...)
    @param cTexto,    characters, Texto da Pergunta        (ex.: Produto De, Produto Até, Data De, ...)
    @param cMVPar,    characters, MV_PAR?? da Pergunta     (ex.: MV_PAR01, MV_PAR02, MV_PAR03, ...)
    @param cVariavel, characters, Variável da Pergunta     (ex.: MV_CH0, MV_CH1, MV_CH2, ...)
    @param cTipoCamp, characters, Tipo do Campo            (C = Caracter, N = Numérico, D = Data)
    @param nTamanho,  numeric,    Tamanho da Pergunta      (Máximo de 60)
    @param nDecimal,  numeric,    Tamanho de Decimais      (Máximo de 9)
    @param cTipoPar,  characters, Tipo do Parâmetro        (G = Get, C = Combo, F = Escolha de Arquivos, K = Check Box)
    @param cValid,    characters, Validação da Pergunta    (ex.: Positivo(), u_SuaFuncao(), ...)
    @param cF3,       characters, Consulta F3 da Pergunta  (ex.: SB1, SA1, ...)
    @param cPicture,  characters, Máscara do Parâmetro     (ex.: @!, @E 999.99, ...)
    @param cDef01,    characters, Primeira opção do combo
    @param cDef02,    characters, Segunda opção do combo
    @param cDef03,    characters, Terceira opção do combo
    @param cDef04,    characters, Quarta opção do combo
    @param cDef05,    characters, Quinta opção do combo
    @param cHelp,     characters, Texto de Help do parâmetro
    @obs Função foi criada, pois a partir de algumas versões do Protheus 12, a função padrão PutSX1 não funciona (por medidas de segurança)
    @example Abaixo um exemplo de como criar um grupo de perguntas

    cPerg    := "X_TST"

    cValid   := ""
    cF3      := ""
    cPicture := ""
    cDef01   := ""
    cDef02   := ""
    cDef03   := ""
    cDef04   := ""
    cDef05   := ""

    zPutSX1(cPerg, "01", "Produto De?",       "MV_PAR01", "MV_CH0", "C", TamSX3('B1_COD')[01], 0, "G", cValid,       "SB1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o produto inicial")
    zPutSX1(cPerg, "02", "Produto Até?",      "MV_PAR02", "MV_CH1", "C", TamSX3('B1_COD')[01], 0, "G", cValid,       "SB1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o produto final")
    zPutSX1(cPerg, "03", "A partir da Data?", "MV_PAR03", "MV_CH2", "D", 08,                   0, "G", cValid,       cF3,   cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a data inicial a ser considerada")
    zPutSX1(cPerg, "04", "Média maior que?",  "MV_PAR04", "MV_CH3", "N", 09,                   2, "G", "Positivo()", cF3,   "@E 999,999.99", cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a média de atraso que será considerada")
    zPutSX1(cPerg, "05", "Tipo de Saldos?",   "MV_PAR05", "MV_CH4", "N", 01,                   0, "C", cValid,       cF3,   cPicture,        "Todos", "Maior que 0", "Menor que 0", "Zerados", cDef05, "Informe o tipo de saldo a ser considerado")
    zPutSX1(cPerg, "06", "Tipos de Produto?", "MV_PAR06", "MV_CH5", "C", 60,                   0, "K", cValid,       cF3,   cPicture,        "PA",    "PI",          "MP",          cDef04,    cDef05, "Informe os tipos de produto que serão considerados")
    zPutSX1(cPerg, "07", "Caminho de Log?",   "MV_PAR07", "MV_CH6", "C", 60,                   0, "F", cValid,       cF3,   cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o caminho para geração do log")
/*/

Static Function zPutSX1(cGrupo, cOrdem, cTexto, cMVPar, cVariavel, cTipoCamp, nTamanho, nDecimal, cTipoPar, cValid, cF3, cPicture, cDef01, cDef02, cDef03, cDef04, cDef05, cHelp)

    Local aArea       := GetArea()
    Local cChaveHelp  := ""
    Local nPreSel     := 0
    Default cGrupo    := Space(10)
    Default cOrdem    := Space(02)
    Default cTexto    := Space(30)
    Default cMVPar    := Space(15)
    Default cVariavel := Space(6)
    Default cTipoCamp := Space(1)
    Default nTamanho  := 0
    Default nDecimal  := 0
    Default cTipoPar  := "G"
    Default cValid    := Space(60)
    Default cF3       := Space(6)
    Default cPicture  := Space(40)
    Default cDef01    := Space(15)
    Default cDef02    := Space(15)
    Default cDef03    := Space(15)
    Default cDef04    := Space(15)
    Default cDef05    := Space(15)
    Default cHelp     := ""

    //Se tiver Grupo, Ordem, Texto, Parâmetro, Variável, Tipo e Tamanho, continua para a criação do parâmetro
    If !Empty(cGrupo) .And. !Empty(cOrdem) .And. !Empty(cTexto) .And. !Empty(cMVPar) .And. !Empty(cVariavel) .And. !Empty(cTipoCamp) .And. nTamanho != 0

        //Definição de variáveis
        cGrupo     := PadR(cGrupo, Len(SX1->X1_GRUPO), " ")           //Adiciona espaços a direita para utilização no DbSeek
        cChaveHelp := "P." + AllTrim(cGrupo) + AllTrim(cOrdem) + "."  //Define o nome da pergunta
        cMVPar     := Upper(cMVPar)                                   //Deixa o MV_PAR tudo em maiúsculo
        nPreSel    := Iif(cTipoPar == "C", 1, 0)                      //Se for Combo, o pré-selecionado será o Primeiro
        cDef01     := Iif(cTipoPar == "F", "56", cDef01)              //Se for File, muda a definição para ser tanto Servidor quanto Local
        nTamanho   := Iif(nTamanho > 60, 60, nTamanho)                //Se o tamanho for maior que 60, volta para 60 - Limitação do Protheus
        nDecimal   := Iif(nDecimal > 9,  9,  nDecimal)                //Se o decimal for maior que 9, volta para 9
        nDecimal   := Iif(cTipoPar == "N", nDecimal, 0)               //Se não for parâmetro do tipo numérico, será 0 o Decimal
        cTipoCamp  := Upper(cTipoCamp)                                //Deixa o tipo do Campo em maiúsculo
        cTipoCamp  := Iif(! cTipoCamp $ 'C;D;N;', 'C', cTipoCamp)     //Se o tipo do Campo não estiver entre Caracter / Data / Numérico, será Caracter
        cTipoPar   := Upper(cTipoPar)                                 //Deixa o tipo do Parâmetro em maiúsculo
        cTipoPar   := Iif(Empty(cTipoPar), 'G', cTipoPar)             //Se o tipo do Parâmetro estiver em branco, será um Get
        nTamanho   := Iif(cTipoPar == "C", 1, nTamanho)               //Se for Combo, o tamanho será 1

        DbSelectArea('SX1')
        SX1->(DbSetOrder(1)) // Grupo + Ordem

        //Se não conseguir posicionar, a pergunta será criada
        If ! SX1->(DbSeek(cGrupo + cOrdem))
            RecLock('SX1', .T.)
                X1_GRUPO   := cGrupo
                X1_ORDEM   := cOrdem
                X1_PERGUNT := cTexto
                X1_PERSPA  := cTexto
                X1_PERENG  := cTexto
                X1_VAR01   := cMVPar
                X1_VARIAVL := cVariavel
                X1_TIPO    := cTipoCamp
                X1_TAMANHO := nTamanho
                X1_DECIMAL := nDecimal
                X1_GSC     := cTipoPar
                X1_VALID   := cValid
                X1_F3      := cF3
                X1_PICTURE := cPicture
                X1_DEF01   := cDef01
                X1_DEFSPA1 := cDef01
                X1_DEFENG1 := cDef01
                X1_DEF02   := cDef02
                X1_DEFSPA2 := cDef02
                X1_DEFENG2 := cDef02
                X1_DEF03   := cDef03
                X1_DEFSPA3 := cDef03
                X1_DEFENG3 := cDef03
                X1_DEF04   := cDef04
                X1_DEFSPA4 := cDef04
                X1_DEFENG4 := cDef04
                X1_DEF05   := cDef05
                X1_DEFSPA5 := cDef05
                X1_DEFENG5 := cDef05
                X1_PRESEL  := nPreSel

                //Se tiver Help da Pergunta
                If !Empty(cHelp)
                    X1_HELP    := ""
                    fPutHelp(cChaveHelp, cHelp)
                EndIf
            SX1->(MsUnlock())
        EndIf
    EndIf

    RestArea(aArea)
Return

/*---------------------------------------------------*
 | Função: fPutHelp                                  |
 | Desc:   Função que insere o Help do Parametro     |
 *---------------------------------------------------*/
Static Function fPutHelp(cKey, cHelp, lUpdate)

    Local cFilePor  := "SIGAHLP.HLP"
    Local cFileEng  := "SIGAHLE.HLE"
    Local cFileSpa  := "SIGAHLS.HLS"
    Local nRet      := 0
    Default cKey    := ""
    Default cHelp   := ""
    Default lUpdate := .F.

    //Se a Chave ou o Help estiverem em branco
    If Empty(cKey) .Or. Empty(cHelp)
        Return
    EndIf

    //**************************** Português
    nRet := SPF_SEEK(cFilePor, cKey, 1)

    //Se não encontrar, será inclusão
    If nRet < 0
        SPF_INSERT(cFilePor, cKey, , , cHelp)

    //Senão, será atualização
    Else
        If lUpdate
            SPF_UPDATE(cFilePor, nRet, cKey, , , cHelp)
        EndIf
    EndIf

    //**************************** Inglês
    nRet := SPF_SEEK(cFileEng, cKey, 1)

    //Se não encontrar, será inclusão
    If nRet < 0
        SPF_INSERT(cFileEng, cKey, , , cHelp)

    //Senão, será atualização
    Else
        If lUpdate
            SPF_UPDATE(cFileEng, nRet, cKey, , , cHelp)
        EndIf
    EndIf

    //**************************** Espanhol
    nRet := SPF_SEEK(cFileSpa, cKey, 1)

    //Se não encontrar, será inclusão
    If nRet < 0
        SPF_INSERT(cFileSpa, cKey, , , cHelp)

    //Senão, será atualização
    Else
        If lUpdate
            SPF_UPDATE(cFileSpa, nRet, cKey, , , cHelp)
        EndIf
    EndIf

Return
