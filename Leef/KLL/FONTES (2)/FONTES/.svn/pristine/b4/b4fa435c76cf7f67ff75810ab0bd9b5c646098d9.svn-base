#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "jpeg.ch"
#include "fileio.ch"
#INCLUDE "TbiConn.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"

// ##################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS                                                ##
// ------------------------------------------------------------------------------- ##
// Referencia: SOLTENVI.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 18/10/2018                                                          ##
// Objetivo..: Elaboração envio e Aviso de Embarque                                ##
// ##################################################################################

User Function SOLTENVI()

	Local cMemo1	 := ""
	Local oMemo1
	Local nContar

	Private cInicial  := Ctod("01/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
	Private cFinal    := Date()
	Private aClientes := {}
	Private aStatus   := {"0-Selecione", "1-Não Enviados", "2-Enviados","3-Ambos"}

	Private oGet1
	Private oGet2
	Private cComboBx1
	Private cComboBx2

	Private oOk       := LoadBitmap( GetResources(), "LBOK" )
	Private oNo       := LoadBitmap( GetResources(), "LBNO" )

	Private oVerde    := LoadBitmap(GetResources(),'br_verde')
	Private oVermelho := LoadBitmap(GetResources(),'br_vermelho')
	Private oAzul     := LoadBitmap(GetResources(),'br_azul')
	Private oAmarelo  := LoadBitmap(GetResources(),'br_amarelo')
	Private oPreto    := LoadBitmap(GetResources(),'br_preto')
	Private oLaranja  := LoadBitmap(GetResources(),'br_laranja')
	Private oCinza    := LoadBitmap(GetResources(),'br_cinza')
	Private oBranco   := LoadBitmap(GetResources(),'br_branco')
	Private oPink     := LoadBitmap(GetResources(),'br_pink')
	Private oCancel   := LoadBitmap(GetResources(),'br_cancel')
	Private oEncerra  := LoadBitmap(GetResources(),'br_marrom')

	Private aBrowse := {}
	Private oBrowse

	Private aLista  := {}
	Private oLista

	Private  _Clientes := ""

	Private oDlg

	// ##################################
	// Variáveis do Parametrizador EDI ##
	// ##################################
	Private xZPE_IPRO := Space(003)
	Private xZPE_VERS := Space(002)
	Private xZPE_CTRA := Space(005)
	Private xZPE_CTMI := Space(008)
	Private xZPE_NTMI := Space(025)
	Private xZPE_CREC := Space(008)
	Private xZPE_NREC := Space(025)
	Private xZPE_UPEC := Space(250)
	Private xZPE_UPED := Space(250)
	Private xZPE_UGER := Space(250)
	Private xZPE_UAPR := Space(250)
	Private xZPE_UREP := Space(250)
	Private xZPE_UEST := Space(250)
	Private xZPE_UTRA := Space(250)
	Private xZPE_CLIE := Space(250)
	Private xZPE_CPEC := Space(250)
	Private xZPE_CAVI := Space(250)
	Private xZPE_LPEC := Space(001)
	Private xZPE_LAVI := Space(001)
	Private xZPE_HPEC := Space(001)
	Private xZPE_HAVI := Space(001)

	// ################################################################################
	// Envia para a função que consiste e carrega as variáveis do parametrizador EDI ##
	// ################################################################################
	If CarregaParametros()
	Else
		Return(.T.)
	Endif

	// #############################################################################
	// Verifica se existe parametrização dos cóigos dos clientes envolvido no EDI ##
	// #############################################################################
	If Empty(Alltrim(T_PARAMETROS->ZPE_CLIE))
		MsgAlert("Atenção!"                                                   + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Clientes de EDI não configurados."                          + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Necessário configurar este parâmetro antes de prosseguir.")
		Return(.F.)
	Else
		xZPE_CLIE := T_PARAMETROS->ZPE_CLIE
	Endif

	// ###########################################
	// Carrega o combo de clientes para seleção ##
	// ###########################################
	aAdd(aClientes, "000000.00 - Selecione" )
	aAdd(aClientes, "999999.99 - Todos os Clientes" )

	For nContar = 1 to U_P_OCCURS(xZPE_CLIE, "|", 1)
		xxCodigo  := Substr(U_P_CORTA(xZPE_CLIE, "|", nContar),01,06)
		xxLoja    := Substr(U_P_CORTA(xZPE_CLIE, "|", nContar),07,02)
		xxNome    := POSICIONE("SA1",1,XFILIAL("SA1") + xxCodigo + xxLoja, "A1_NOME")
		_Clientes := _Clientes + "'" + xxCodigo + "." + xxLoja + "',"
		aAdd(aClientes, xxCodigo + "." + xxLoja + " - " + xxNome )
	Next nContar

	// ############################################
	// Elimina a última , da string dos clientes ##
	// ############################################
	_Clientes := Substr(_Clientes,01, Len(Alltrim(_Clientes)) -1)

	cComboBx1 := "999999.99 - Todos os Clientes"
	cComboBx2 := "1-Não Enviados"

	DEFINE MSDIALOG oDlg TITLE "Programação de Peças/Materiais - Envio de Aviso de Embarque" FROM C(183),C(002) TO C(618),C(1000) PIXEL

	@ C(002),C(002) Jpeg FILE "logocliente.png" Size C(114),C(034) PIXEL OF oDlg
	@ C(204),C(158) Jpeg FILE "br_verde.png"    Size C(009),C(009) PIXEL OF oDlg
	@ C(204),C(228) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL OF oDlg
	@ C(204),C(297) Jpeg FILE "br_preto.png"    Size C(009),C(009) PIXEL OF oDlg

	@ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlg

	@ C(039),C(005) Say "Data de Emissão"                  Size C(042),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(039),C(108) Say "Clientes"                         Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(039),C(250) Say "Status"                           Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(050),C(005) Say "De"                               Size C(007),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(050),C(054) Say "Até"                              Size C(008),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(205),C(171) Say "Documentos Enviados"              Size C(057),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(205),C(241) Say "Documentos a Enviar"              Size C(053),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(205),C(310) Say "Documentos Cancelado"             Size C(056),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(062),C(005) Say "Notas Fiscais pesquisadas"        Size C(053),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(125),C(005) Say "Itens da Nota Fiscal selecionada" Size C(150),C(008) COLOR CLR_BLACK PIXEL OF oDlg

	@ C(048),C(014) MsGet    oGet1     Var   cInicial  Size C(037),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(048),C(065) MsGet    oGet2     Var   cFinal    Size C(037),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(048),C(108) ComboBox cComboBx1 Items aClientes Size C(137),C(010)                              PIXEL OF oDlg
	@ C(048),C(250) ComboBox cComboBx2 Items aStatus   Size C(072),C(010)                              PIXEL OF oDlg

	@ C(046),C(327) Button "Pesquisar"       Size C(037),C(012) PIXEL OF oDlg ACTION( BuscaNotas() )
	@ C(203),C(005) Button "Marcar Todos"    Size C(054),C(012) PIXEL OF oDlg ACTION( MrcReg(1) )
	@ C(203),C(060) Button "Desmarcar Todos" Size C(054),C(012) PIXEL OF oDlg ACTION( MrcReg(2) )
	@ C(203),C(116) Button "Gerar Aviso"     Size C(037),C(012) PIXEL OF oDlg ACTION( GeraEnvio() )
	@ C(203),C(450) Button "Voltar"          Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

	aAdd( aBrowse, { .F.,"1","","","","","",""})

	oBrowse := TCBrowse():New( 090, 005, 631, 070,,{"Mrc", "LEG", "Emissão", "Nr Nota Fiscal", "Série", "Cliente", "Loja", "Nome" },;
		,oDlg,,,,{|| VeProdutos() },,,,,,,,.F.,,.T.,,.F.,,, )
	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {||{ Iif(aBrowse[oBrowse:nAt,01],oOk,oNo)         ,;
		If(aBrowse[oBrowse:nAt,02] == "1", oBranco   ,;
			If(aBrowse[oBrowse:nAt,02] == "2", oVerde    ,;
				If(aBrowse[oBrowse:nAt,02] == "3", oPink     ,;
					If(aBrowse[oBrowse:nAt,02] == "4", oAmarelo  ,;
						If(aBrowse[oBrowse:nAt,02] == "5", oAzul     ,;
							If(aBrowse[oBrowse:nAt,02] == "6", oLaranja  ,;
								If(aBrowse[oBrowse:nAt,02] == "7", oPreto    ,;
									If(aBrowse[oBrowse:nAt,02] == "8", oVermelho ,;
										If(aBrowse[oBrowse:nAt,02] == "9", oEncerra, ""))))))))),;
											aBrowse[oBrowse:nAt,03] ,;
											aBrowse[oBrowse:nAt,04] ,;
											aBrowse[oBrowse:nAt,05] ,;
											aBrowse[oBrowse:nAt,06] ,;
											aBrowse[oBrowse:nAt,07] ,;
											aBrowse[oBrowse:nAt,08] }}

										aAdd( aLista, { "", "", "", "", "", "", "", "", "" })

										// ##########################
										// Desenha o array aBrowse ##
										// ##########################
										@ 170,005 LISTBOX oLista FIELDS HEADER 'Nr Pedido'        ,;
											'nr OP'            ,;
											'Item'             ,;
											'Código'           ,;
											'Descrição Produto',;
											'UND'              ,;
											'Quantidade'       ,;
											'Unitário'         ,;
											'Total'             ;
											PIXEL SIZE 631,085 OF oDlg

										oLista:SetArray( aLista )

										oLista:bLine := {||{ aLista[oLista:nAt,01] ,;
											aLista[oLista:nAt,02] ,;
											aLista[oLista:nAt,03] ,;
											aLista[oLista:nAt,04] ,;
											aLista[oLista:nAt,05] ,;
											aLista[oLista:nAt,06] ,;
											aLista[oLista:nAt,07] ,;
											aLista[oLista:nAt,08] ,;
											aLista[oLista:nAt,09] }}

										oBrowse:bLDblClick := {|| ChekaMarca() }
										oBrowse:nAt := 1
										oBrowse:Refresh()

										ACTIVATE MSDIALOG oDlg CENTERED

										Return(.T.)

// ###############################################################
// Função que marca ou desmarca o check quando dado duplo click ##
// ###############################################################
Static Function ChekaMarca()

	Do Case
	Case aBrowse[oBrowse:nAt,02] == "2"
		If MsgYesNo("Arquivo já foi gerado para essa NF." +CRLF+CRLF+ "Confirma a geração de um novo arquivo ? " )
			aBrowse[oBrowse:nAt,01] := .T.
		EndIf
	Case aBrowse[oBrowse:nAt,02] == "7"
		aBrowse[oBrowse:nAt,01] := .F.
	Otherwise
		aBrowse[oBrowse:nAt,01] := .T.
	EndCase

	VeProdutos()

Return(.T.)

// #################################################################
// Função que pesquisa as notas fiscais conforme filtro informado ##
// #################################################################
Static Function BuscaNotas()

	Local cSql := ""

	If cInicial == Ctod("  /  /    ")
		MsgAlert("Atenção!"                               + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Data inicial de emissão não infromada." + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Verifique!")
		Return(.T.)
	Endif


	If cFinal == Ctod("  /  /    ")
		MsgAlert("Atenção!"                             + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Data final de emissão não infromada." + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Verifique!")
		Return(.T.)
	Endif

	// #########################################################
	// Inicializa o array aBrowse para receber nos resultados ##
	// #########################################################
	aBrowse := {}

	// ####################################################
	// Realiza a pesquisa conforme parâmetros informados ##
	// ####################################################

	cSql := "SELECT SF2.F2_EMISSAO,"
	cSql += "       SF2.F2_DOC    ,"
	cSql += "	   SF2.F2_SERIE  ,"
	cSql += "	   SF2.F2_CLIENTE,"
	cSql += "	   SF2.F2_LOJA   ,"
	cSql += "	   SA1.A1_NOME   ,"
	cSql += "	   SF2.D_E_L_E_T_ AS DELETADO,"
	cSql += "       SF2.F2_AEMB    "
	cSql += "  FROM " + RetSqlName("SF2") + " SF2, "
	cSql += "	   " + RetSqlName("SA1") + " SA1  "
	cSql += " WHERE SF2.F2_FILIAL   = '" + Alltrim(cFilAnt) + "'"
	cSql += "   AND SF2.F2_EMISSAO >= '" + Dtos(cInicial) + "'"
	cSql += "   AND SF2.F2_EMISSAO <= '" + Dtos(cFinal)   + "'"
	cSql += "   AND SA1.A1_COD      = SF2.F2_CLIENTE"
	cSql += "   AND SA1.A1_LOJA     = SF2.F2_LOJA   "
	cSql += "   AND SA1.D_E_L_E_T_  = ''"

	Do Case
	Case Substr(cComboBx2,01,01) == "1"
		cSql += " AND SF2.F2_AEMB = ''"
	Case Substr(cComboBx2,01,01) == "2"
		cSql += " AND SF2.F2_AEMB <> ''"
	EndCase

	If Substr(cComboBx1,01,09) == "999999.99"

		If TCGETDB() == "MSSQL"
			cSql += "  AND SF2.F2_CLIENTE + '.' + SF2.F2_LOJA IN (" + Alltrim(_clientes) + ")"
		Else
			cSql += "  AND SF2.F2_CLIENTE ||'.'|| SF2.F2_LOJA IN (" + Alltrim(_clientes) + ")"
		Endif
	Else
		cSql += "  AND SF2.F2_CLIENTE = '" + Substr(cComboBx1,01,06) + "'"
		cSql += "  AND SF2.F2_LOJA    = '" + Substr(cComboBx1,08,02) + "'"
	Endif

	cSql := ChangeQuery( cSql )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )

	TcSetField( "T_CONSULTA", "F2_EMISSAO" ,"D", 8, 0 )

	T_CONSULTA->( DbGoTop() )

	WHILE !T_CONSULTA->( EOF() )

		// #########################################
		// Especifica a legenda a ser apresentada ##
		// #########################################
		If Empty(Alltrim(T_CONSULTA->F2_AEMB))
			kLegenda := "8"
		Else
			kLegenda := "2"
		Endif

		If Alltrim(T_CONSULTA->DELETADO) == ""
		Else
			kLegenda := "7"
		Endif

		// ####################################################
		// Caerrega o array aBrowse para display da consulta ##
		// ####################################################
		aAdd( aBrowse, {.F.                                                ,; // 01
		kLegenda                                           ,; // 02
		Substr(DtoS(T_CONSULTA->F2_EMISSAO),07,02) + "/" + ;
			Substr(DtoS(T_CONSULTA->F2_EMISSAO),05,02) + "/" + ;
			Substr(DtoS(T_CONSULTA->F2_EMISSAO),01,04)               ,; // 03
		T_CONSULTA->F2_DOC                                 ,; // 04
		T_CONSULTA->F2_SERIE                               ,; // 05
		T_CONSULTA->F2_CLIENTE                             ,; // 06
		T_CONSULTA->F2_LOJA                                ,; // 07
		T_CONSULTA->A1_NOME                                }) // 08

		T_CONSULTA->( DbSkip() )

	ENDDO
	T_CONSULTA->( dbCloseArea() )

	If Len(aBrowse) == 0
		MsgAlert("Não existem dados a serem visualizados para esta pesquisa. Verifique!")
		aAdd( aBrowse, { .F.,"1","","","","","",""})
	Endif

	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {||{ Iif(aBrowse[oBrowse:nAt,01],oOk,oNo)         ,;
		If(aBrowse[oBrowse:nAt,02] == "1", oBranco   ,;
			If(aBrowse[oBrowse:nAt,02] == "2", oVerde    ,;
				If(aBrowse[oBrowse:nAt,02] == "3", oPink     ,;
					If(aBrowse[oBrowse:nAt,02] == "4", oAmarelo  ,;
						If(aBrowse[oBrowse:nAt,02] == "5", oAzul     ,;
							If(aBrowse[oBrowse:nAt,02] == "6", oLaranja  ,;
								If(aBrowse[oBrowse:nAt,02] == "7", oPreto    ,;
									If(aBrowse[oBrowse:nAt,02] == "8", oVermelho ,;
										If(aBrowse[oBrowse:nAt,02] == "9", oEncerra, ""))))))))),;
											aBrowse[oBrowse:nAt,03] ,;
											aBrowse[oBrowse:nAt,04] ,;
											aBrowse[oBrowse:nAt,05] ,;
											aBrowse[oBrowse:nAt,06] ,;
											aBrowse[oBrowse:nAt,07] ,;
											aBrowse[oBrowse:nAt,08] }}
										oBrowse:nAt := 1
										oBrowse:Refresh()

										// #############################################################################################
										// Envia para a função que pesquisa os produtos do primeiro documento pesquisado para display ##
										// #############################################################################################
										If Empty(Alltrim(aBrowse[oBrowse:nAt,03]))
										Else
											VeProdutos()
										Endif

										Return(.T.)

// #####################################################################
// Função que pesquisa os produtos da nota fiscal selecionada no grid ##
// #####################################################################
Static Function VeProdutos()

	Local cSql := ""

	aLista := {}

	If Empty(Alltrim(aBrowse[oBrowse:nAt,03]))

		aAdd( aLista, { "", "", "", "", "", "", "", "", "" })

		oLista:SetArray( aLista )

		oLista:bLine := {||{ aLista[oLista:nAt,01] ,;
			aLista[oLista:nAt,02] ,;
			aLista[oLista:nAt,03] ,;
			aLista[oLista:nAt,04] ,;
			aLista[oLista:nAt,05] ,;
			aLista[oLista:nAt,06] ,;
			aLista[oLista:nAt,07] ,;
			aLista[oLista:nAt,08] ,;
			aLista[oLista:nAt,09] }}
		oLista:nAt := 1
		oLista:Refresh()
		Return(.T.)

	Endif

	cSql := "SELECT SD2.D2_FILIAL ,"
	cSql += "	   SD2.D2_PEDIDO ,"
	cSql += "       SC6.C6_NUMOP  ,"
	cSql += "	   SD2.D2_ITEMPV ,"
	cSql += "	   SD2.D2_COD    ,"
	cSql += "	   SB1.B1_DESC   ,"
	cSql += "	   SB1.B1_UM     ,"
	cSql += "	   SD2.D2_QUANT  ,"
	cSql += "	   SD2.D2_PRCVEN ,"
	cSql += "	   SD2.D2_TOTAL   "
	cSql += "  FROM " + RetSqlName("SD2") + " SD2, "
	cSql += "       " + RetSqlName("SB1") + " SB1, "
	cSql += "       " + RetSqlName("SC6") + " SC6  "
	cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(cFilAnt)        + "'"
	cSql += "   AND SD2.D2_DOC      = '" + aBrowse[oBrowse:nAt,04] + "'"
	cSql += "   AND SD2.D2_SERIE    = '" + aBrowse[oBrowse:nAt,05] + "'"
	cSql += "   AND SD2.D2_CLIENTE  = '" + aBrowse[oBrowse:nAt,06] + "'"
	cSql += "   AND SD2.D2_LOJA     = '" + aBrowse[oBrowse:nAt,07] + "'"
	cSql += "   AND SB1.B1_COD      = SD2.D2_COD
	cSql += "   AND SB1.D_E_L_E_T_  = ''
	cSql += "   AND SC6.C6_FILIAL   = SD2.D2_FILIAL"
	cSql += "   AND SC6.C6_NUM      = SD2.D2_PEDIDO"
	cSql += "   AND SC6.C6_ITEM     = SD2.D2_ITEMPV"
	cSql += "   AND SC6.C6_PRODUTO  = SD2.D2_COD"
	cSql += "   AND SC6.D_E_L_E_T_  = ''"
	cSql += "ORDER BY SD2.D2_PEDIDO, SD2.D2_ITEMPV "

	cSql := ChangeQuery( cSql )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

	T_PRODUTOS->( EOF() )

	WHILE !T_PRODUTOS->( EOF() )

		aAdd( aLista, { T_PRODUTOS->D2_PEDIDO,;
			T_PRODUTOS->C6_NUMOP ,;
			T_PRODUTOS->D2_ITEMPV,;
			T_PRODUTOS->D2_COD   ,;
			T_PRODUTOS->B1_DESC  ,;
			T_PRODUTOS->B1_UM    ,;
			T_PRODUTOS->D2_QUANT ,;
			T_PRODUTOS->D2_PRCVEN,;
			T_PRODUTOS->D2_TOTAL })

		T_PRODUTOS->( DbSkip() )

	ENDDO
	T_PRODUTOS->( dbCloseArea() )

	If Len(aLista) == 0
		aAdd( aLista, { "", "", "", "", "", "", "", "", "" })
	Endif

	oLista:SetArray( aLista )

	oLista:bLine := {||{ aLista[oLista:nAt,01] ,;
		aLista[oLista:nAt,02] ,;
		aLista[oLista:nAt,03] ,;
		aLista[oLista:nAt,04] ,;
		aLista[oLista:nAt,05] ,;
		aLista[oLista:nAt,06] ,;
		aLista[oLista:nAt,07] ,;
		aLista[oLista:nAt,08] ,;
		aLista[oLista:nAt,09] }}
	oLista:nAt := 1
	oLista:Refresh()

Return(.T.)

// #########################################
// Função que marca/desmarca os registros ##
// #########################################
Static Function MrcReg(kTipo)

	Local nContar := 0

	For nContar = 1 to Len(aBrowse)
		aBrowse[nContar,01] := IIF(kTipo == 1, .T., .F.)
		If aBrowse[nContar,02] == "8"
		Else
			aBrowse[nContar,01] := .F.
		Endif
	Next nContar

Return(.T.)

// ##############################################################
// Função que gera o aviso de envio dos docuentos selecionados ##
// ##############################################################
Static Function GeraEnvio()

	If MsgYesNo("Confirma a geração do arquivo de Envio de Embarque dos registros selecionados?")
		MsgRun("Aguarde! Gerando Arquivo de Aviso de Embarque ....", "Programação Peças/Materiais",{|| xGeraEnvio() })
	Endif

Return(.T.)

// ##############################################################
// Função que gera o aviso de envio dos docuentos selecionados ##
// ##############################################################
Static Function xGeraEnvio()

	Local nContar   := 0
	Local lMarcados := .F.

	// ##########################################################################################
	// Verifica se houve marcação de algum registro para realizar o envio de Aviso de Embarque ##
	// ##########################################################################################
	For nContar = 1 to Len(aBrowse)
		If aBrowse[nContar,01] == .T.
			lMarcados := .T.
			Exit
		Endif
	Next nContar

	If lMarcados == .F.
		MsgAlert("Atenção!"                                                     + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Nenhum registro foi selecioando para gerar Aviso de Embrque." + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Verifique!")
		Return(.T.)
	Endif

	MsgRun("Aguarde! Gerando Arquivo Aviso de Embarque ...", "Aviso de Embarque",{|| xGeraLayout() })

Return(.T.)

// ################################################
// Função que gera o arquvo de aviso de embarque ##
// ################################################
Static Function xGeraLayout()

	Local nContar      := 0
	Local cSql         := ""
	Local SegITP       := ""
	Local SegAE1       := ""
	Local SegNF2       := ""
	Local SegNF3       := ""
	Local SegAE2       := ""
	Local SegAE4       := ""
	Local SegAE3       := ""
	Local SegTE1       := ""
	Local SegFTP       := ""
	Local cFilSE1      := xFilial("SE1")
	Local nPosicao     := 0
	Local nFTP         := 0
	Local lTransmitido := .F.
	Local lGeraNF2     := .F.
	Local aLibera      := {}
	Local aVenc        := {}
	Local nAtualiza
	Local i
	Local aContentSX5  := {}

	// ###############################################################################################
	// Início do processo de elaboração do arquivo de Aviso de Embarque dos documentos selecionados ##
	// ###############################################################################################
	For nContar = 1 to Len(aBrowse)

		// ##################################
		// Despreza registros não marcados ##
		// ##################################
		If aBrowse[nContar,01] == .F.
			Loop
		Endif

		// #################################
		// Despreza documentos cancelados ##
		// #################################
		If aBrowse[nContar,02] == "7"
			Loop
		Endif

		// #####################################################################
		// Inicializa as variáveis que gerarão o arquivo de Aviso de Embarque ##
		// #####################################################################
		SegITP := ""
		SegAE1 := ""
		SegNF2 := ""
		SegNF3 := ""
		SegAE2 := ""
		SegAE4 := ""
		SegAE3 := ""
		SegTE1 := ""
		SegFTP := ""
		lGeraNF2 := .F.

		// ##########################################################
		// Consulta os documenos para o código interno selecionado ##
		// ##########################################################
		cSql := "SELECT SD2.D2_FILIAL ," + CHR(13)
		cSql += "       SD2.D2_DOC    ," + CHR(13)
		cSql += "       SD2.D2_COD    ," + CHR(13)
		cSql += "       SD2.D2_EMISSAO," + CHR(13)
		cSql += "       SD2.D2_QUANT  ," + CHR(13)
		cSql += "       SD2.D2_CLIENTE," + CHR(13)
		cSql += "       SD2.D2_LOJA   ," + CHR(13)
		cSql += "       SD2.D2_CF     ," + CHR(13)
		cSql += "       SF2.F2_FORMUL ," + CHR(13)
		cSql += "       SF2.F2_TIPO   ," + CHR(13)
		cSql += "       SF2.F2_VALMERC," + CHR(13)
		cSql += "       SF2.F2_FRETE  ," + CHR(13)
		cSql += "       SF2.F2_DESCONT," + CHR(13)
		cSql += "       SF2.F2_SEGURO ," + CHR(13)
		cSql += "       SF2.F2_DESPESA," + CHR(13)
		cSql += "       SF2.F2_VALICM ," + CHR(13)
		cSql += "       SF2.F2_VALIPI ," + CHR(13)
		cSql += "       SF2.F2_BASEICM," + CHR(13)
		cSql += "       SB1.B1_PESO   ," + CHR(13)
		cSql += "       SB1.B1_POSIPI ," + CHR(13)
		cSql += "       SC5.C5_PBRUTO ," + CHR(13)
		cSql += "       SC5.C5_VOLUME1," + CHR(13)
		cSql += "       SC6.C6_DESCRI ," + CHR(13)
		cSql += "       SC6.C6_ENTREG ," + CHR(13)
		cSql += "       SD2.D2_SERIE  ," + CHR(13)
		cSql += "       SD2.D2_ITEM   ," + CHR(13)
		cSql += "       SD2.D2_TOTAL  ," + CHR(13)
		cSql += "       SD2.D2_TES    ," + CHR(13)
		cSql += "       SD2.D2_VALICM ," + CHR(13)
		cSql += "       SD2.D2_VALIPI ," + CHR(13)
		cSql += "       SD2.D2_UM     ," + CHR(13)
		cSql += "       SD2.D2_IPI    ," + CHR(13)
		cSql += "       SD2.D2_QUANT  ," + CHR(13)
		cSql += "       SD2.D2_PRCVEN ," + CHR(13)
		cSql += "       SD2.D2_PICM   ," + CHR(13)
		cSql += "       SD2.D2_BASEICM," + CHR(13)
		cSql += "       SD2.D2_DESC   ," + CHR(13)
		cSql += "       SD2.D2_DESCON ," + CHR(13)
		cSql += "       SA7.A7_CLIENTE," + CHR(13)
		cSql += "       SA7.A7_LOJA   ," + CHR(13)
		cSql += "       SA7.A7_PRODUTO," + CHR(13)
		cSql += "       SA7.A7_CODCLI, " + CHR(13)
		cSql += "       SC6.C6_PEDCLI  " + CHR(13)

		//Alteração para INNER JOIN - RAFAEL SCHEIBLER
		cSql += "  FROM "+RetSqlName("SD2")+" SD2 " + CHR(13)
		cSql += "  INNER JOIN "+RetSqlName("SF2")+" SF2 ON SF2.F2_FILIAL = SD2.D2_FILIAL AND SF2.F2_DOC = SD2.D2_DOC AND SF2.F2_SERIE = SD2.D2_SERIE AND SF2.F2_CLIENTE = SD2.D2_CLIENTE AND SF2.F2_LOJA = SD2.D2_LOJA " + CHR(13)
		cSql += "  INNER JOIN "+RetSqlName("SC6")+" SC6 ON SC6.C6_FILIAL = SD2.D2_FILIAL AND SC6.C6_NUM = SD2.D2_PEDIDO AND SC6.C6_ITEM = SD2.D2_ITEMPV " + CHR(13)
		cSql += "  INNER JOIN "+RetSqlName("SC5")+" SC5 ON SC5.C5_FILIAL = SC6.C6_FILIAL AND SC5.C5_NUM = SC6.C6_NUM " + CHR(13)
		cSql += "  INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD2.D2_COD " + CHR(13)
		cSql += "  INNER JOIN "+RetSqlName("SA7")+" SA7 ON SA7.A7_FILIAL = '"+xFilial("SA7")+"' AND SA7.A7_CLIENTE = SD2.D2_CLIENTE AND SA7.A7_LOJA = SD2.D2_LOJA AND SA7.A7_PRODUTO = SD2.D2_COD " + CHR(13)

		cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(cFilAnt)             + "'" + CHR(13)
		cSql += "   AND SD2.D2_DOC      = '" + Alltrim(aBrowse[nContar,04]) + "'" + CHR(13)
		cSql += "   AND SD2.D2_SERIE    = '" + Alltrim(aBrowse[nContar,05]) + "'" + CHR(13)
		cSql += "   AND SD2.D2_CLIENTE  = '" + Alltrim(aBrowse[nContar,06]) + "'" + CHR(13)
		cSql += "   AND SD2.D2_LOJA     = '" + Alltrim(aBrowse[nContar,07]) + "'" + CHR(13)

		cSql += "   AND SD2. D_E_L_E_T_ <> '*'"            + CHR(13)
		cSql += "   AND SC5. D_E_L_E_T_ <> '*'"            + CHR(13)
		cSql += "   AND SC6. D_E_L_E_T_ <> '*'"            + CHR(13)
		cSql += "   AND SB1. D_E_L_E_T_ <> '*'"            + CHR(13)
		cSql += "   AND SA7. D_E_L_E_T_ <> '*'"            + CHR(13)
		cSql += " ORDER BY SD2.D2_DOC ASC"                 + CHR(13)

		cSql := ChangeQuery( cSql )
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )

		T_CONSULTA->( DbGoTop() )

		If T_CONSULTA->( EOF() )
			Loop
		Endif

		// ###########################################################################
		// Cria o Segmento ITP - SEGMENTO INICIAL MENSAGEM                          ##
		// ------------------------------------------------------------------------ ##
		//  1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3  ##
		//  2  0033  Numero Mensagem Comunicacao     M    A       3    0    4    6  ##
		//  3  0034  Numero da Versao da Mensagem    M    N       2    0    7    8  ##
		//  4  0036  Numero de Controle Movimento    O    N       5    0    9   13  ##
		//  5  0035  Ident. Geracao Movimento        M    N      12    0   14   25  ##
		//  6  0037  Identificacao do Transmissor    M    N      14    0   26   39  ##
		//  7  0038  Identificacao do Receptor       M    N      14    0   40   53  ##
		//  8  0151  Codigo Interno Transmissor      O    A       8    0   54   61  ##
		//  9  0152  Codigo Interno Receptor         O    A       8    0   62   69  ##
		// 10  0243  Nome do Transmissor             O    A      25    0   70   94  ##
		// 11  0244  Nome do Receptor                O    A      25    0   95  119  ##
		// 12  9999  Espaco                          M    A       9    0  120  128  ##
		// ###########################################################################
		SegITP := ""
		SegITP := "ITP"
		SegITP += xZPE_IPRO
		SegITP += xZPE_VERS
		SegITP += xZPE_CTRA
		SegITP += Substr(Dtos(Date()),3,6) + "010101"
		SegITP += SM0->M0_CGC                                                                                     // CNPJ do Transmissor (SM0)
		SegITP += POSICIONE("SA1",1,XFILIAL("SA1") + aBrowse[oBrowse:nAt,06] + aBrowse[oBrowse:nAt,07], "A1_CGC") // CNPJ do receptor    (SA1)
		SegITP += xZPE_CTMI
		SegITP += xZPE_CREC
		SegITP += xZPE_NTMI
		SegITP += xZPE_NREC
		SegITP += Space(09)
		SegITP += Chr(13) + Chr(10)

		// ######################################
		// Controle de Quantidade de Segmentos ##
		// ######################################
		nFTP += 1

		T_CONSULTA->( DbGoTop() )

		WHILE !T_CONSULTA->( EOF() )

			// ##############################################
			// Pesquisa a quantidade de itens do documento ##
			// ##############################################
			If Select("T_QTDITEM") > 0
				T_QTDITEM->( dbCloseArea() )
			EndIf


			cSql := "SELECT COUNT(D2_ITEM) AS QTD_ITEM "
			cSql += "  FROM " + RetSqlName("SD2")
			cSql += " WHERE D2_FILIAL  = '" + Alltrim(T_CONSULTA->D2_FILIAL)  + "'"
			cSql += "   AND D2_DOC     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
			cSql += "   AND D2_SERIE   = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
			cSql += "   AND D2_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
			cSql += "   AND D2_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
			cSql += "   AND D_E_L_E_T_ = ''"

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_QTDITEM", .T., .T. )

			// #######################################
			// Pesquisa o vencimento da nota fiscal ##
			// #######################################
			If Select("T_VENCIMENTO") > 0
				T_VENCIMENTO->( dbCloseArea() )
			EndIf


			cSql := "SELECT E1_FILIAL ,"
			cSql += "       E1_NUM    ,"
			cSql += "       E1_CLIENTE,"
			cSql += "       E1_LOJA   ,"
			cSql += "       E1_VENCTO  "
			cSql += "   FROM " + RetSqlName("SE1")
			cSql += "  WHERE E1_FILIAL  = '" + cFilSE1  + "'"
			cSql += "    AND E1_NUM     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
			cSql += "    AND E1_PREFIXO = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
			cSql += "    AND E1_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
			cSql += "    AND E1_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
			cSql += "    AND D_E_L_E_T_ = ''"

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VENCIMENTO", .T., .T. )

			// Pesquisa descrição da natureza de operação
			// Alterada RAFAEL SCHEIBLER
			aContentSX5 := FWGetSX5( "13" )
			cNatOper := Space(20)

			For i:=1 to len(aContentSX5)

				if Alltrim(aContentSX5[i,3]) == AllTrim(T_CONSULTA->D2_CF)
					cNatOper := PadR( AllTrim(SubStr(aContentSX5[i,4],1,20)), 20 )
					Exit
				endif

			Next i


			// ###########################################################################
			// SEGMENTO AE1v2 - DADOS DA NOTA FISCAL                                    ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0080  NUMERO DA NF ORIGEM             M    N       6    0    4    9 ##
			//   3  N101  SERIE DA NOTA FISCAL ORIGEM     M    A       4    0   10   13 ##
			//   4  0133  DATA DA NOTA FISCAL             M    D       6    0   14   19 ##
			//   5  0070  QTDE ITENS POR NOTA FISCAL      M    N       3    0   20   22 ##
			//   6  0071  VALOR TOTAL DA NOTA FISCAL      M    N      17    2   23   39 ##
			//   7  0022  QUANTIDADE DE CASAS DECIMAIS    M    N       1    0   40   40 ##
			//   8  0093  CODIGO FISCAL DE OPERACAO       M    N       3    0   41   43 ##
			//   9  0380  VALOR TOTAL DO ICMS APLICADO    M    N      17    2   44   60 ##
			//  10  0085  DATA VENCIMENTO DO DOCUMENTO    M    D       6    0   61   66 ##
			//  11  0193  ESPECIE DA NOTA FISCAL          M    N       2    0   67   68 ##
			//  12  0277  VALOR IPI APLICADO              M    N      17    2   69   85 ##
			//  13  0002  CODIGO DA FABRICA ENTREGA       O    A       3    0   86   88 ##
			//  14  0276  DATA PREVISAO ENTREGA DA NF     O    D       6    0   89   94 ##
			//  15  0023  IDENT. DO PERIODO DE ENTREGA    O    N       4    0   95   98 ##
			//  16  0406  DESCRICAO DA NATUREZA OPERACAO  O    A      20    0   99  118 ##
			//  17  9999  Espaco                          M    A      10    0  119  128 ##
			// ###########################################################################

			SegAe1 += "AE1"
			SegAE1 += Strzero(INT(VAL(T_CONSULTA->D2_DOC)),6)
			SegAE1 += Alltrim(T_CONSULTA->D2_SERIE) + Space( 4 - Len(Alltrim(T_CONSULTA->D2_SERIE)))
			SegAE1 += Substr(T_CONSULTA->D2_EMISSAO,07,02) + Substr(T_CONSULTA->D2_EMISSAO,05,02) + Substr(T_CONSULTA->D2_EMISSAO,03,02)
			SegAE1 += Strzero(T_QTDITEM->QTD_ITEM,3)
			SegAE1 += Strzero(INT((T_CONSULTA->F2_VALMERC + T_CONSULTA->F2_FRETE - T_CONSULTA->F2_DESCONT + T_CONSULTA->F2_SEGURO - T_CONSULTA->F2_DESPESA) * 100),17)
			SegAE1 += "2"
			SegAE1 += SubStr(T_CONSULTA->D2_CF,2,3)
			SegAE1 += Strzero(INT(T_CONSULTA->F2_VALICM*100),17)
			SegAE1 += Substr(T_VENCIMENTO->E1_VENCTO,3,2) + Substr(T_VENCIMENTO->E1_VENCTO,5,4)
			SegAE1 += "02"
			SegAE1 += Strzero(INT(T_CONSULTA->F2_VALIPI*100),17)
			SegAE1 += "028"
			SegAE1 += Substr(T_CONSULTA->C6_ENTREG,07,02) + Substr(T_CONSULTA->C6_ENTREG,05,02) + Substr(T_CONSULTA->C6_ENTREG,03,02)
			SegAE1 += "1318"
			SegAE1 += cNatOper
			SegAE1 += Space(10)
			SegAe1 += Chr(13) + Chr(10)

			// ######################################
			// Controle de Quantidade de Segmentos ##
			// ######################################
			nFTP += 1

			// ###########################################################################
			// NF2 - Compemento Dados da Nota Fiscal                                    ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0094  VALOR DESPESAS ACESSORIAS       O    N      17    2    4   20 ##
			//   3  0278  VALOR DO FRETE                  O    N      17    2   21   37 ##
			//   4  0279  VALOR DO SEGURO                 O    N      17    2   38   54 ##
			//   5  0280  VALOR DO DESCONTO DA NF         O    N      17    2   55   71 ##
			//   6  9999  Espaco                          M    A      57    0   72  128 ##
			// ###########################################################################

			If .NOT. lGeraNF2
				SegNF2 += "NF2"
				SegNF2 += Strzero(INT(T_CONSULTA->F2_DESPESA*100),17)
				SegNF2 += Strzero(INT(T_CONSULTA->F2_FRETE*100),17)
				SegNF2 += Strzero(INT(T_CONSULTA->F2_SEGURO*100),17)
				SegNF2 += Strzero(INT(T_CONSULTA->F2_DESCONT*100),17)
				SegNF2 += Space(57)
				SegNF2 += Chr(13) + chr(10)

				lGeraNF2 := .T.

				// ######################################
				// Controle de Quantidade de Segmentos ##
				// ######################################
				nFTP += 1
			EndIf

			// ###########################################################################
			// NF3 - ALTERNATIVAS VCTO C/ DESC. NF                                      ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//  1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3  ##
			//  2  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0    4    9  ##
			//  3  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   10   13  ##
			//  4  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   14   19  ##
			//  5  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   20   23  ##
			//  6  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   24   29  ##
			//  7  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   30   33  ##
			//  8  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   34   39  ##
			//  9  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   40   43  ##
			// 10  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   44   49  ##
			// 11  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   50   53  ##
			// 12  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   54   59  ##
			// 13  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   60   63  ##
			// 14  9999  Espaco                          M    A      65    0   64  128  ##
			// ###########################################################################

			// #######################################
			// Pesquisa o vencimento da nota fiscal ##
			// #######################################
			If Select("T_VENCIMENTO") > 0
				T_VENCIMENTO->( dbCloseArea() )
			EndIf


			cSql := "SELECT E1_FILIAL ,"
			cSql += "       E1_NUM    ,"
			cSql += "       E1_CLIENTE,"
			cSql += "       E1_LOJA   ,"
			cSql += "       E1_VENCTO  "
			cSql += "   FROM " + RetSqlName("SE1")
			cSql += "  WHERE E1_FILIAL  = '" + cFilSE1  + "'"
			cSql += "    AND E1_NUM     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
			cSql += "    AND E1_PREFIXO = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
			cSql += "    AND E1_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
			cSql += "    AND E1_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
			cSql += "    AND D_E_L_E_T_ = ''"

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VENCIMENTO", .T., .T. )

			T_VENCIMENTO->( DbGoTop() )

			nPosicao  := 1
			aVenc := {{"", ""}, {"", ""}, {"", ""}, {"", ""}, {"", ""}, {"", ""}}

			WHILE !T_VENCIMENTO->( EOF() )
				aVenc[nPosicao,1] := Substr(T_VENCIMENTO->E1_VENCTO,3,2) + Substr(T_VENCIMENTO->E1_VENCTO,5,4)
				aVenc[nPosicao,2] := "0000"
				nPosicao := nPosicao + 1
				If nPosicao > 6 // No arquivo só tem 6 datas de Vencimento
					Exit
				EndIf
				T_VENCIMENTO->( DbSkip() )
			ENDDO

			SegNF3 += "NF3"
			For nPosicao := 1 To Len( aVenc )
				SegNF3 += PadR( aVenc[nPosicao,1], 6 ) + PadR( aVenc[nPosicao,2], 4 )
			Next
			SegNF3 += Space(65)
			SegNF3 += Chr(13) + Chr(10)

			// ######################################
			// Controle de Quantidade de Segmentos ##
			// ######################################
			nFTP += 1

			// ###########################################################################
			// SEGMENTO AE2v1 - DADOS DO ITEM                                           ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0073  NUMERO DO ITEM NA NOTA FISCAL   M    N       3    0    4    6 ##
			//   3  0009  NUMERO DO PEDIDO DE COMPRA      M    A      12    0    7   18 ##
			//   4  0354  CODIGO DO ITEM                  O    A      30    0   19   48 ##
			//   5  0122  QTDE ITEM UNIDADE NOTA FISCAL   M    N       9    0   49   57 ##
			//   6  0126  UNIDADE MEDIDA NOTA FISCAL      M    A       2    0   58   59 ##
			//   7  0098  CODIGO DE CLASSIFICACAO FISCAL  M    N      10    0   60   69 ##
			//   8  0099  ALIQUOTA IPI                    M    N       4    2   70   73 ##
			//   9  N100  VALOR DO ITEM                   M    N      12    5   74   85 ##
			//  10  0106  QTDE ITEM UNIDADE ESTOQUE       O    N       9    0   86   94 ##
			//  11  0110  UNIDADE MEDIDA ESTOQUE          O    A       2    0   95   96 ##
			//  12  0118  QTDE UNIDADE DE COMPRA          O    N       9    0   97  105 ##
			//  13  0121  UNIDADE MEDIDA COMPRA           O    A       2    0  106  107 ##
			//  14  0074  CODIGO DO TIPO DE FORNECIMENTO  O    A       1    0  108  108 ##
			//  15  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2  109  112 ##
			//  16  0283  VALOR TOTAL DESCONTO ITEM       O    N      11    2  113  123 ##
			//  17  9999  Espaco                          M    A       5    0  124  128 ##
			// ###########################################################################

			SegAE2 += "AE2"
			SegAE2 += Strzero(INT(VAL(T_CONSULTA->D2_ITEM)),3)
			SegAE2 += PadR( AllTrim( T_CONSULTA->C6_PEDCLI ), 12 ) // Nr Pedido de Compra do Fornecedor
			SegAE2 += PadR( AllTrim( T_CONSULTA->A7_CODCLI ), 30 )
			SegAE2 += Strzero(T_CONSULTA->D2_QUANT,9)
			SegAE2 += T_CONSULTA->D2_UM
			SegAE2 += T_CONSULTA->B1_POSIPI
			SegAE2 += Strzero((T_CONSULTA->D2_IPI),4)
			SegAE2 += Strzero((T_CONSULTA->D2_PRCVEN*100),12)
			SegAE2 += Strzero((T_CONSULTA->D2_QUANT*100),9)
			SegAE2 += T_CONSULTA->D2_UM
			SegAE2 += Strzero((T_CONSULTA->D2_QUANT*100),9) // Ver a quantidade do pedido de compra
			SegAE2 += T_CONSULTA->D2_UM  // Unidade de media do pedido de compras
			SegAE2 += "R"
			SegAE2 += "0000"
			SegAE2 += "00000000000"
			SegAE2 += Space(05)
			SegAE2 += Chr(13) + Chr(10)

			// ######################################
			// Controle de Quantidade de Segmentos ##
			// ######################################
			nFTP += 1

			// ###########################################################################
			// SEGMENTO AE4v1 - DADOS COMPLEMENTARES DO ITEM                            ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0095  ALIQUOTA ICMS                   M    N       4    2    4    7 ##
			//   3  0097  BASE DE CALCULO DO ICMS         M    N      17    2    8   24 ##
			//   4  0096  VALOR DO ICMS APLICADO          M    N      17    2   25   41 ##
			//   5  0369  VALOR DO IPI APLICADO           M    N      17    2   42   58 ##
			//   6  0381  CODIGO DE SITUACAO TRIBUTARIA   M    A       2    0   59   60 ##
			//   7  0124  NUMERO DESENHO DO ITEM          O    A      30    0   61   90 ##
			//   8  0125  DATA DE VALIDADE DESENHO        O    D       6    0   91   96 ##
			//   9  0409  PEDIDO DA REVENDA               O    A      13    0   97  109 ##
			//  10  9999  Espaco                          M    A      19    0  110  128 ##
			// ###########################################################################

			// ####################################################################################
			// ATENCAO: Segmento AE4 esta dentro da variavel AE2 pois AE4 eh complemento do AE2.
			// ####################################################################################
			SegAE2 += "AE4"
			SegAE2 += Strzero(T_CONSULTA->D2_PICM*100,4)
			SegAE2 += Strzero(INT(T_CONSULTA->D2_BASEICM*100),17)
			SegAE2 += Strzero(INT(T_CONSULTA->D2_VALICM*100),17)
			SegAE2 += Strzero(INT(T_CONSULTA->D2_VALIPI*100),17)
			SegAE2 += "00"
			SegAE2 += Space(30)
			SegAE2 += Space(06)
			SegAE2 += Space(13)
			SegAE2 += Space(19)
			SegAE2 += Chr(13) + Chr(10)

			// ######################################
			// Controle de Quantidade de Segmentos ##
			// ######################################
			nFTP += 1

			// ###########################################################################
			// SEGMENTO AE3v0 - DADOS ADICIONAIS DE COMERCIAL.                          ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0355  IDENT. LOCAL FATURAMENTO        M    N      14    0    4   17 ##
			//   3  0356  IDENT. DO LOCAL DE COBRANCA     M    N      14    0   18   31 ##
			//   4  0357  IDENT. LOCAL DE ENTREGA         M    A      14    0   32   45 ##
			//   5  9999  Espaco                          M    A      83    0   46  128 ##
			// ###########################################################################

			// ############################################################################
			// AE3 - DADOS ADICIONAIS DE COMERCIAL.                                      ##
			// ------------------------------------------------------------------------- ##
			// SEQ. ELEM   NOME DO ELEMENTO                USO  TIPO TAM. DEC. POSICAO   ##
			// ---- ----   ------------------------------  ---  ---- ---  ---  -------   ##
			//    1    1   IDENT. DO TIPO DE REGISTRO       M    A     3    0    1   3   ##
			//             Identificacao de um registro de uma determinada transacao de  ##
			//             comunicacao. Ex.: Registros ITP, PE1, AE2, EF1, etc.          ##
			//    2  355   IDENT. LOCAL FATURAMENTO         M    N    14    0    4  17   ##
			//             Identificacao do local do faturamento do cliente,             ##
			//             representado pelo seu CGC.                                    ##
			//    3  356   IDENT. DO LOCAL DE COBRANCA      M    M    14    0   18  31   ##
			//             Identificacao do local de cobranca do cliente,                ##
			//             representado pelo seu CGC.                                    ##
			//    4  357   IDENT. LOCAL DE ENTREGA          M    A    14    0   32  45   ##
			//             Identificacao do local de entrega.                            ##
			//    5  445   IDENT. TIPO DE TRANSPORTE        O    A     4    0   46  49   ##
			//             Codigo que identifica o tipo de transporte, se embarque MILK  ##
			//             RUN ou entrega pelo fornecedor, conforme dispon¡vel em banco  ##
			//             de dados do sistema ISP.                                      ##
			//    6  9999  ESPACO                           M    A    79    0   50 128   ##
			// ############################################################################

			// Segmento AE3 é opcional


			// ###########################################################################
			// SEGMENTO TE1v0 - TEXTO LIVRE                                             ##
			// ------------------------------------------------------------------------ ##
			// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
			// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
			//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
			//   2  0029  TEXTO LIVRE INFORMATIVO         M    A      40    0    4   43 ##
			//   3  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   44   83 ##
			//   4  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   84  123 ##
			//   5  9999  Espaco                          M    A       5    0  124  128 ##
			// ###########################################################################

			// ############################################################################
			// TE1 - TEXTO LIVRE                                                         ##
			// --------------------------------------------------------------------      ##
			//  SEQ. ELEM   NOME DO ELEMENTO                USO  TIPO TAM. DEC. POSICAO  ##
			// ---- ----   ------------------------------  ---  ---- ---  ---  -------   ##
			//    1    1    IDENT. DO TIPO DE REGISTRO       M    A     3    0    1   3  ##
			//              Identificacao de um registro de uma determinada transacao de ##
			//              comunicacao. Ex.: Registros ITP, PE1, AE2, EF1, etc.         ##
			//    2   29    TEXTO LIVRE INFORMATIVO          M    A    40    0    4  43  ##
			//               Mensagem em formato livre.                                  ##
			//    3   29    TEXTO LIVRE INFORMATIVO          O    A    40    0   44  83  ##
			//               Mensagem em formato livre.                                  ##
			//    4   29    TEXTO LIVRE INFORMATIVO          O    A    40    0   84 123  ##
			//               Mensagem em formato livre.                                  ##
			//    5  9999   ESPACO                           M    A     5    0  124 128  ##
			// ############################################################################

			// Segmento TE1 é opcional


			// ####################################################################################
			// Adiciona no array aLibera para no final atualizar que os ocumentos foram enviados ##
			// ####################################################################################
			aAdd( aLibera, {T_CONSULTA->D2_FILIAL ,;
				T_CONSULTA->D2_DOC    ,;
				T_CONSULTA->D2_SERIE  ,;
				T_CONSULTA->D2_CLIENTE,;
				T_CONSULTA->D2_LOJA   ,;
				T_CONSULTA->F2_FORMUL ,;
				T_CONSULTA->F2_TIPO   })

			T_CONSULTA->( DBSkip() )

		ENDDO
		T_CONSULTA->( dbCloseArea() )

		// ###########################################################################
		// SEGMENTO FTPv0 - Segmento Final Mensagem                                 ##
		// ------------------------------------------------------------------------ ##
		// Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
		// ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
		//   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
		//   2  0036  Numero de Controle Movimento    O    N       5    0    4    8 ##
		//   3  0039  Quantidade de Segmentos         M    N       9    0    9   17 ##
		//   4  0245  Numero Total de Valores         O    N      17    2   18   34 ##
		//   5  0201  Categoria da Operacao           O    A       1    0   35   35 ##
		//   6  9999  Espaco                          M    A      93    0   36  128 ##
		// ###########################################################################

		// ######################################
		// Controle de Quantidade de Segmentos ##
		// ######################################
		nFTP += 1

		// ###########################################
		// SEGMENTO FTPv0 - Segmento Final Mensagem ##
		// ###########################################
		SegFTP += "FTP"
		SegFTP += "00000"
		SegFTP += StrZero(nFTP,9)
		SegFTP += "00000000000000000"
		SegFTP += Space(01)  // Verificar d - Debito c - credito
		SegFTP += Space(93)
		SegFTP += Chr(13) + Chr(10)

		// ###################################################################
		// Cria o arquivo para o caminho identificado no parametrizador EDI ##
		// ###################################################################
		cString := SegITP + ;
			SegAE1 + ;
			SegNF2 + ;
			SegNF3 + ;
			SegAE2 + ;
			SegAE4 + ;
			SegAE3 + ;
			SegTE1 + ;
			SegFTP

		// ##########################################################
		// Grava o arquivo no dietório especificado nos parâmetros ##
		// ##########################################################
		kData    := Strzero(Day(date()),2) + Strzero(Month(date()),2) + Strzero(Year(date()),4)
		kHora    := Substr(Time(),01,02) + Substr(Time(),04,02) + Substr(Time(),07,02)
		cArquivo := Alltrim(xZPE_CAVI) + "AvisoEmbarque_" + kData + "_" + kHora + ".TXT"
		nHdl     := fCreate(Alltrim(cArquivo))
		fWrite (nHdl, cString )
		fClose(nHdl)
		__CopyFile( cArquivo, "\system\t-systems\saida\AvisoEmbarque_" + kData + "_" + kHora + ".TXT",,,.F.) 		// Por motivo de Monitoria: Copia arquivo para servidor do Protheus
		GrvLogEdi(nContar)

		lTransmitido := .T.

		// ####################################################
		// Altera o campo F2_AEMB para o documento carregado ##
		// ####################################################
		If Len(aLibera) <> 0

			For nAtualiza = 1 to Len(aLibera)

				dbSelectArea("SF2")
				dbSetOrder(1)
				If DbSeek(aLibera[nAtualiza,01] + ;
						aLibera[nAtualiza,02] + ;
						aLibera[nAtualiza,03] + ;
						aLibera[nAtualiza,04] + ;
						aLibera[nAtualiza,05] + ;
						aLibera[nAtualiza,06] + ;
						aLibera[nAtualiza,07])
					RecLock("SF2")
					SF2->F2_AEMB := "X"
					MsUnlock()
				Endif
			Next nAtualiza
		Endif

	Next nContar

	If lTransmitido == .T.
		MsgAlert("Arquivo: " + Alltrim(cArquivo) + " gerado com sucesso.")
	Else
		MsgAlert("Atenção!" + chr(13) + chr(10) + chr(13) + chr(10) + "Houve erro na geração do arquivo de Aviso de Embarque.")
	Endif

	// ########################################################
	// Limpa os grid da tela para liberar para nova pesquisa ##
	// ########################################################
	aBrowse := {}
	aAdd( aBrowse, { .F.,"1","","","","","",""})

	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {||{ Iif(aBrowse[oBrowse:nAt,01],oOk,oNo)         ,;
		If(aBrowse[oBrowse:nAt,02] == "1", oBranco   ,;
			If(aBrowse[oBrowse:nAt,02] == "2", oVerde    ,;
				If(aBrowse[oBrowse:nAt,02] == "3", oPink     ,;
					If(aBrowse[oBrowse:nAt,02] == "4", oAmarelo  ,;
						If(aBrowse[oBrowse:nAt,02] == "5", oAzul     ,;
							If(aBrowse[oBrowse:nAt,02] == "6", oLaranja  ,;
								If(aBrowse[oBrowse:nAt,02] == "7", oPreto    ,;
									If(aBrowse[oBrowse:nAt,02] == "8", oVermelho ,;
										If(aBrowse[oBrowse:nAt,02] == "9", oEncerra, ""))))))))),;
											aBrowse[oBrowse:nAt,03] ,;
											aBrowse[oBrowse:nAt,04] ,;
											aBrowse[oBrowse:nAt,05] ,;
											aBrowse[oBrowse:nAt,06] ,;
											aBrowse[oBrowse:nAt,07] ,;
											aBrowse[oBrowse:nAt,08] }}

										aLista := {}
										aAdd( aLista, { "", "", "", "", "", "", "", "", "" })

										oLista:SetArray( aLista )

										oLista:bLine := {||{ aLista[oLista:nAt,01] ,;
											aLista[oLista:nAt,02] ,;
											aLista[oLista:nAt,03] ,;
											aLista[oLista:nAt,04] ,;
											aLista[oLista:nAt,05] ,;
											aLista[oLista:nAt,06] ,;
											aLista[oLista:nAt,07] ,;
											aLista[oLista:nAt,08] ,;
											aLista[oLista:nAt,09] }}
										oLista:nAt := 1
										oLista:Refresh()

										Return(.T.)

// #####################################################
// Função que consiste e carrega os parâmetros do EDI ##
// #####################################################
Static Function CarregaParametros()

	Local cSql   := ""
	Local cMemo1	:= ""
	Local cMemo2	:= ""
	Local oMemo1
	Local oMemo2

	Local cErro01 := .F.
	Local cErro02 := .F.
	Local cErro03 := .F.
	Local cErro04 := .F.
	Local cErro05 := .F.
	Local cErro06 := .F.
	Local cErro07 := .F.
	Local cErro08 := .F.
	Local cErro09 := .F.

	Private oDlg

	// ##################################################################
	// Verifica se o paraetrizador do EDI está criado e ou configurado ##
	// ##################################################################
	If Select("T_PARAMETROS") > 0
		T_PARAMETROS->( dbCloseArea() )
	EndIf


	cSql := "SELECT ZPE_FILIAL,"
	cSql += "       ZPE_IPRO	 ,"
	cSql += "       ZPE_VERS	 ,"
	cSql += "       ZPE_CTRA	 ,"
	cSql += "       ZPE_CTMI	 ,"
	cSql += "       ZPE_NTMI	 ,"
	cSql += "       ZPE_CREC	 ,"
	cSql += "       ZPE_NREC	 ,"
	cSql += "       ZPE_UPEC	 ,"
	cSql += "       ZPE_UPED	 ,"
	cSql += "       ZPE_UGER	 ,"
	cSql += "       ZPE_UAPR	 ,"
	cSql += "       ZPE_UREP	 ,"
	cSql += "       ZPE_UEST	 ,"
	cSql += "       ZPE_UTRA	 ,"
	cSql += "       ZPE_CLIE  ,"
	cSql += "       ZPE_CPEC	 ,"
	cSql += "       ZPE_CAVI	 ,"
	cSql += "       ZPE_LPEC	 ,"
	cSql += "       ZPE_LAVI	 ,"
	cSql += "       ZPE_HPEC	 ,"
	cSql += "       ZPE_HAVI   "
	cSql += "  FROM " + retSqlName("ZPE")
	cSql += " WHERE ZPE_FILIAL = '" + Alltrim(cFilAnt) + "'"
	cSql += "   AND D_E_L_E_T_ = ''"

	cSql := ChangeQuery( cSql )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PARAMETROS", .T., .T. )

	If T_PARAMETROS->( EOF() )
		MsgAlert("Atenção!"                                              + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Parâmetros de EDI não configurados."                   + chr(13) + chr(10) + chr(13) + chr(10) + ;
			"Necessário configurar parâmetros antes de prosseguir.")
		Return(.F.)
	Endif

	xZPE_IPRO := T_PARAMETROS->ZPE_IPRO // Identificação do prcesso
	xZPE_VERS := T_PARAMETROS->ZPE_VERS // Nr da versão
	xZPE_CTRA := T_PARAMETROS->ZPE_CTRA // Nr controle de transmissão
	xZPE_CTMI := T_PARAMETROS->ZPE_CTMI // Código interno da Transmissão
	xZPE_NTMI := T_PARAMETROS->ZPE_NTMI // Nome do Transmissor
	xZPE_CREC := T_PARAMETROS->ZPE_CREC // Código interno do receptor
	xZPE_NREC := T_PARAMETROS->ZPE_NREC // Nome do receptor
	xZPE_UPEC := T_PARAMETROS->ZPE_UPEC // Usuários autorizados a receber o programa de peçãs/materiais
	xZPE_UPED := T_PARAMETROS->ZPE_UPED // Usuários autorizados a Gerar Pedidos de venda da programação de peças/materiais
	xZPE_UGER := T_PARAMETROS->ZPE_UGER // Usuários autorizados a acessar o Aviso de Embarque
	xZPE_UAPR := T_PARAMETROS->ZPE_UAPR // Usuários autorizados a Aprovar Aviso de Embarque
	xZPE_UREP := T_PARAMETROS->ZPE_UREP // Usuários autorizados a Reprovar Aviso de Embarque
	xZPE_UEST := T_PARAMETROS->ZPE_UEST // Usuários autorizados a Estornar Aviso de Embarque
	xZPE_UTRA := T_PARAMETROS->ZPE_UTRA // Usuários autorizados a Transmitir Aviso de Embarque
	xZPE_CLIE := T_PARAMETROS->ZPE_CLIE // Código e Loja dos Clientes que receberão o Arquivo de Aviso de Embarque
	xZPE_CPEC := T_PARAMETROS->ZPE_CPEC // Caminho de leitura do arquivo de Programação de peças/materiais
	xZPE_CAVI := T_PARAMETROS->ZPE_CAVI // Caminho de geração do arquvo de Aviso de embarque
	xZPE_LPEC := T_PARAMETROS->ZPE_LPEC // Indica se o programa de Programação de Peças/materiais está habilitado a ser utilizado
	xZPE_LAVI := T_PARAMETROS->ZPE_LAVI // Indica se o programa de Aviso de embarque está habilitado a ser utilizado
	xZPE_HPEC := T_PARAMETROS->ZPE_HPEC // Indica se o Scheduler de programação de peças/materiais está habilitado
	xZPE_HAVI := T_PARAMETROS->ZPE_HAVI // Indica se o Scheduler de Aviso de embarque está habilitado

	If Empty(Alltrim(xZPE_IPRO))
		cErro01 := .T.
	Endif

	If Empty(Alltrim(xZPE_VERS))
		cErro02 := .T.
	Endif

	If Empty(Alltrim(xZPE_CTRA))
		cErro03 := .T.
	Endif

	If Empty(Alltrim(xZPE_CTMI))
		cErro04 := .T.
	Endif

	If Empty(Alltrim(xZPE_NTMI))
		cErro05 := .T.
	Endif

	If Empty(Alltrim(xZPE_CREC))
		cErro06 := .T.
	Endif

	If Empty(Alltrim(xZPE_NREC))
		cErro07 := .T.
	Endif

	If Empty(Alltrim(xZPE_CAVI))
		cErro08 := .T.
	Endif

	If Empty(Alltrim(xZPE_CLIE))
		cErro09 := .T.
	Endif

	If cErro01 == .F. .And. ;
			cErro02 == .F. .And. ;
			cErro03 == .F. .And. ;
			cErro04 == .F. .And. ;
			cErro05 == .F. .And. ;
			cErro06 == .F. .And. ;
			cErro07 == .F. .And. ;
			cErro08 == .F. .And. ;
			cErro09 == .F.
		Return(.T.)
	Endif

	DEFINE MSDIALOG oDlg TITLE "EDI - Aviso de Embarque - Parametrizador" FROM C(178),C(181) TO C(608),C(590) PIXEL

	@ C(002),C(002) Jpeg FILE "logocliente.png" Size C(102),C(026) PIXEL NOBORDER OF oDlg

	@ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(197),C(001) PIXEL OF oDlg
	@ C(184),C(003) GET oMemo2 Var cMemo2 MEMO Size C(197),C(001) PIXEL OF oDlg

	@ C(036),C(005) Say "ATENÇÃO!" Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(046),C(005) Say "Foi encontrado inconsistência nos parâmetros do EDI conforme dados abaixo." Size C(186),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(055),C(005) Say "Corrija os parâmetros para prosseguir com o processo de Aviso de Embarque." Size C(184),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(069),C(027) Say "Nr de Identificação do processo"                                            Size C(079),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(082),C(027) Say "Nr da Versão da transação"                                                  Size C(081),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(095),C(027) Say "Nr de Controle da transmissão"                                              Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(108),C(027) Say "Código Interno do Transmissor"                                              Size C(078),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(121),C(027) Say "Nome do Transmissor"                                                        Size C(083),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(134),C(027) Say "Código Interno do Receptor"                                                 Size C(073),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(147),C(027) Say "Nome do Receptor"                                                           Size C(055),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(160),C(027) Say "Caminho de geração do arquivo de Aviso de Embarque"                         Size C(134),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(172),C(027) Say "Clientes que receberão Aviso de Embarque"                                   Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlg

	@ C(189),C(018) Say "Parâmetros Consistentes"                                                    Size C(064),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(203),C(018) Say "Parâmetros Inconsistentes"                                                  Size C(064),C(008) COLOR CLR_BLACK PIXEL OF oDlg

	@ C(067),C(014) Jpeg FILE IIF(cErro01 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(080),C(014) Jpeg FILE IIF(cErro02 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(093),C(014) Jpeg FILE IIF(cErro03 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(106),C(014) Jpeg FILE IIF(cErro04 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(119),C(014) Jpeg FILE IIF(cErro05 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(132),C(014) Jpeg FILE IIF(cErro06 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(145),C(014) Jpeg FILE IIF(cErro07 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(158),C(014) Jpeg FILE IIF(cErro08 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(172),C(014) Jpeg FILE IIF(cErro09 == .T., "BR_VERMELHO.PNG", "BR_VERDE.PNG") Size C(009),C(009) PIXEL NOBORDER OF oDlg

	@ C(189),C(005) Jpeg FILE "BR_VERDE.PNG"    Size C(009),C(009) PIXEL NOBORDER OF oDlg
	@ C(202),C(005) Jpeg FILE "BR_VERMELHO.PNG" Size C(009),C(009) PIXEL NOBORDER OF oDlg

	If Upper(Alltrim(cUserName)) == "ADMINISTRADOR"
		@ C(193),C(124) Button "Parâmetros" Size C(037),C(012) PIXEL OF oDlg ACTION( U_SOLTPEDI() )
	Endif

	@ C(193),C(163) Button "Voltar"     Size C(037),C(012) PIXEL OF oDlg ACTION( Odlg:End() )

	ACTIVATE MSDIALOG oDlg CENTERED

Return(.F.)

// #######################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS                                                     ##
// ------------------------------------------------------------------------------------ ##
// Referencia: P_OCCURS.PRW                                                             ##
// Parâmetros: Nenhum                                                                   ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                          ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Harald Hans Löschenkohl                                                  ##
// Data......: 20/08/2018                                                               ##
// Objetivo..: Pesquisar em uma string um determinado conteúdo.                         ##
// Parâmetros: String   - String a ser pesquisada										##
//             Caracter - Caracteres a serem pesquisados								##
//             Tipo     - Indica o tipo de retorno sendo:								##
//						  1 - Retorna a quantidade de ocorrências encontradas na String ##
// 						  2 - Retorna as posições do caracter parssado na String	    ##
// #######################################################################################

User Function P_OCCURS(cString, cCaracter, cTipo)

	LOCAL cPesquisa := ""
	LOCAL nContar   := 0
	LOCAL nQuant    := 0
	LOCAL cPosicao  := ""

	IF EMPTY(cString)
		IF cTipo == 1
			RETURN nQuant
		ELSE
			RETURN cPosicao
		ENDIF
	ENDIF

	IF EMPTY(cCaracter)
		IF cTipo == 1
			RETURN nQuant
		ELSE
			RETURN cPosicao
		ENDIF
	ENDIF

	cPesquisa = ALLTRIM(cString)

	FOR nContar = 1 TO LEN(ALLTRIM(cString))
		IF SUBSTR(cPesquisa, nContar, LEN(cCaracter)) = ALLTRIM(cCaracter)
			nQuant   := nQuant + 1
			cPosicao := cPosicao + ALLTRIM(STR(nContar)) + "|"
		ENDIF
	NEXT nContar

	IF cTipo == 1
		RETURN nQuant
	ELSE
		IF nQuant == 1
			RETURN SUBSTR(cPosicao, 1, LEN(cPosicao) - 1)
		ELSE
			RETURN cPosicao
		ENDIF
	ENDIF

RETURN .t.


// ##########################################################################################
// Processo  : P_CORTA(String, Caracter, Tipo)											   ##
// Parâmetros: String   - String a ser pesquisada										   ##
//             Caracter - Caracter que indica o separador de corte						   ##
//             Nr do separador a ser cortado											   ##
//						  Se nr a ser cortado for = a 0, o retorno será no formato de      ##
//					      um array														   ##
// 						  Se nr a ser cortado for = 1, retorna somente o resultado do      ##
//                        corte solicitado                                                 ##
// --------------------------------------------------------------------------------------- ##
// Criado em 20/08/2018 - Harald Hans Löschenkohl										   ##
// ##########################################################################################
User Function P_CORTA(cString, cCorte, nPosicao)

	Local nContar   := 0
	Local cSeparado := ""
	Local cRetorno  := ""
	Local aResumo   := {}

	// ####################################
	// Se cString = branco, não processa ##
	// ####################################
	IF EMPTY(cString)
		RETURN ""
	ENDIF

	// ##############################################
	// Se caracter de corte = branco, não processa ##
	// ##############################################
	IF EMPTY(cCorte)
		RETURN ""
	ENDIF

	// #####################################################################
	// Verifica se o último caracter é o separador passado no parâmetro.  ##
	// Caso não for, adiciona o separador no final para que o laço abaixo ##
	// não dê problemas.                                                  ##
	// #####################################################################
	IF SUBSTR(cString, LEN(cString), 1) <> cCorte
		cString := cString + cCorte
	ENDIF

	cSeparado := ""
	nElemento := 1

	FOR nContar = 1 TO LEN(cString)
		IF SUBSTR(cString, nContar, 1) == cCorte
			aAdd( aResumo, { cSeparado } )
			nElemento := nElemento + 1
			cSeparado := ""
			LOOP
		ELSE
			cSeparado := cSeparado + SUBSTR(cString, nContar, 1)
		ENDIF
	NEXT nContar

	// Inclui no array a última pesquisa
	IF !EMPTY(cSeparado)
		aAdd( aResumo, { cSeparado } )
	ENDIF

	IF Len(aResumo) > 0
		IF nPosicao == 0
			cRetorno := aResumo
		ELSE
			IF Len(aResumo) >= nPosicao
				cRetorno := aResumo[nPosicao,01]
			ELSE
				cRetorno := ""
			ENDIF
		ENDIF
	ELSE
		cRetorno := ""
	ENDIF

RETURN cRetorno

/*
Grava log da geração do arquivo na Tabela ZZ2
*/
Static Function GrvLogEdi(nContar)

	RecLock("ZZ2",.T.)

	ZZ2->ZZ2_FILIAL := xFilial("ZZ2")
	ZZ2->ZZ2_DATA   := dDataBase
	ZZ2->ZZ2_HORA   := Time()
	ZZ2->ZZ2_USER   := UsrRetName( RetCodUsr() )
	ZZ2->ZZ2_DOC    := Alltrim(aBrowse[nContar,04]) + Alltrim(aBrowse[nContar,05])
	ZZ2->ZZ2_CODCLI := Alltrim(aBrowse[nContar,06]) + Alltrim(aBrowse[nContar,07])
	ZZ2->ZZ2_FILE   := cArquivo

	MsUnlock()

Return
