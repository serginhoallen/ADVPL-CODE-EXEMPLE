#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "SIGAWIN.CH"
/*/-----------------------------------------------------------------/
{Protheus.doc} KLLE016
Rotina para geração de volumes de embarque

@type  User Function
@author Jean Rehermann - Solutio IT
@since 13/02/2020
@version P12.25

@return Nil
/-----------------------------------------------------------------/*/
User Function KLLE016()

	Local nOpc    := 0
	Local cTitulo := "** Manutenção de Volumes **"
	Local cTexto  := "Informe o Pedido"

	Private cPedido := Space(6)

	Define MSDIALOG oDlg Title cTitulo From 000,000 To 100,300 Pixel

		@005,005 TO 045,145 OF oDlg PIXEL
		@015,020 SAY cTexto SIZE 060,007 OF oDlg PIXEL
		@012,075 MSGET cPedido SIZE 030,011 OF oDlg PIXEL PICTURE "@!" VALID ValPV() F3 "SC5"

		Define SBUTTON From 030,110 TYPE 1 ACTION ( nOpc := 1, oDlg:End() ) ENABLE OF oDlg
		Define SBUTTON From 030,080 TYPE 2 ACTION ( nOpc := 0, oDlg:End() ) ENABLE OF oDlg

	Activate MSDIALOG oDlg Centered

	If nOpc == 1
		ManutVol()
	EndIf

Return

/*/-----------------------------------------------------------------/
{Protheus.doc} ValPv
Valida o pedido informado

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 13/02/2020
@version P12.25

@return lOk - .T. ou .F.
/-----------------------------------------------------------------/*/
Static Function ValPv()

	Local lOk := .T.

	If Empty( cPedido )
		lOk := .F.
	Else
		lOk := ExistCPO("SC5")
	EndIf

Return( lOk )

/*/-----------------------------------------------------------------/
{Protheus.doc} ManutVol
Faz a análise dos volumes

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 13/02/2020
@version P12.25

@return Nil
/-----------------------------------------------------------------/*/
Static Function ManutVol()

	Local cAlias  := ""
	Local _cQuery := ""
	Local lVolOK  := ChkVolPv() // Verificar se tem volumes sem OP

	Private oDlg
	Private lChk	:= .F.
	Private _aVetor := {}
	Private oLbx	:= Nil
	Private oOk		:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED
	Private oNo		:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED
	Private oFont1	:= TFont():New("MS Sans Serif",,018,,.T.,,,,,.F.,.F.)

	CriaVolPv(lVolOK) // Cria os volumes para os itens do pedido

	_cQuery := " SELECT DCU_CODVOL, DCU_CODMNT, DCU_PEDIDO, DCU_STCONF, "
	_cQuery += " DCU_DATINI, DCU_HORINI, DCU_DATFIM, DCU_HORFIM "
	_cQuery += " FROM " + RetSqlName("DCU") + " "
	_cQuery += " WHERE D_E_L_E_T_ <> '*' "
	_cQuery += "   AND DCU_PEDIDO = '" + cPedido + "' "
	_cQuery += "   AND DCU_FILIAL = '"+ xFilial("DCU") +"' "
	_cQuery += "   AND DCU_KLL    = '1' "
	_cQuery += " ORDER BY DCU_CODMNT, DCU_CODVOL  "

	TcQuery _cQuery New Alias ( cAlias := GetNextAlias() )

	If !(cAlias)->( Eof() )

		While !(cAlias)->( Eof() )

			aAdd( _aVetor, {.F.,;
							(cAlias)->DCU_CODVOL,;
							(cAlias)->DCU_CODMNT,;
							(cAlias)->DCU_PEDIDO,;
							(cAlias)->DCU_STCONF,;
							DtoC( StoD( (cAlias)->DCU_DATINI ) ),;
							(cAlias)->DCU_HORINI,;
							DtoC( StoD( (cAlias)->DCU_DATFIM ) ),;
							(cAlias)->DCU_HORFIM } )

			(cAlias)->( dbSkip() )

		End

		(cAlias)->( dbCloseArea() )

		DEFINE MSDIALOG oDlg TITLE "Volumes do Pedido de venda: " + cPedido  FROM 0,0 TO 530,900 PIXEL

			@ 014,010 LISTBOX oLbx VAR cVar	FIELDS HEADER  "","Volume","Cod.Montagem","Pedido","Status","Data inicio","Hora inicio","Data fim","Hora fim" SIZE 435,215 OF oDlg PIXEL;
			ON dblClick(_aVetor[oLbx:nAt,1] := !_aVetor[oLbx:nAt,1],oLbx:Refresh())
			@ 234,010 CHECKBOX oChk VAR lChk PROMPT "Marca / Desmarca - Todos" SIZE 90,007 PIXEL OF oDlg ON CLICK( aEval( _aVetor, { |x| x[1] := lChk } ), oLbx:Refresh() )
			@ 247,020 Button "Reimpressão" Size 046,014 PIXEL OF oDlg ACTION( PreImp(_aVetor) )
			@ 247,100 Button "Novo Volume" Size 046,014 PIXEL OF oDlg ACTION( xGeraDCU(_aVetor), oLbx:Refresh() )
			@ 247,180 Button "Excluir Vol." Size 046,014 PIXEL OF oDlg ACTION( xExcluDCU(_aVetor), oLbx:Refresh() )
			@ 247,260 Button "Sair" Size 045,014 PIXEL OF oDlg ACTION(oDlg:End())

			oLbx:SetArray( _aVetor )
			oLbx:bLine := {|| {Iif( _aVetor[oLbx:nAt,1],oOk,oNo),;
									_aVetor[oLbx:nAt,2],;
									_aVetor[oLbx:nAt,3],;
									_aVetor[oLbx:nAt,4],;
									_aVetor[oLbx:nAt,5],;
									_aVetor[oLbx:nAt,6],;
									_aVetor[oLbx:nAt,7],;
									_aVetor[oLbx:nAt,8],;
									_aVetor[oLbx:nAt,9] } }

		ACTIVATE MSDIALOG oDlg CENTERED

	Else
		MsgAlert("Não há volumes para exibir.")
	EndIf


Return

/*/-----------------------------------------------------------------/
{Protheus.doc} ChkVolPv
Verifica se os volumes para esse pedido já foram criados no modo
KLL considerando a OP e os empenhos apenas quando não tem OP, pois
quando existe OP essa validação se dará em outro momento

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 13/02/2020
@version P12.25

@return lExist = .T. ou .F. caso exista ou não exista
/-----------------------------------------------------------------/*/
Static Function ChkVolPv()

	Local lExist := .F.
	Local cQuery := ""
	Local cAlias := ""

	cQuery := " SELECT COUNT(*) TOTAL "
	cQuery += " FROM "+ RetSqlName("DCT")
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += "   AND DCT_KLL <> ' ' "
	cQuery += "   AND DCT_PEDIDO = '"+ cPedido +"' "
	cQuery += "   AND DCT_FILIAL = '"+ xFilial("DCT") +"'"
	cQuery += "   AND DCT_XOP    = ' ' "

	TcQuery cQuery New Alias ( cAlias := GetNextAlias() )

	lExist := (cAlias)->TOTAL > 0

	(cAlias)->( DbCloseArea() )

Return( lExist )

/*/-----------------------------------------------------------------/
{Protheus.doc} CriaVolPv
Cria os volumes para os itens do pedido

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 18/02/2020
@version P12.25
@param lVolSOP - Lógico - Indica se tem volume criado sem OP

@return Nil
/-----------------------------------------------------------------/*/
Static Function CriaVolPv(lVolSOP)

	Local cQuery  := ""
	Local cAlias1 := ""
	Local cAlias2 := ""
	Local cOP     := ""
	Local cOpInt  := ""
	Local cCodVol := ""
	Local cCODMNT := ""
	Local nPos    := 0
	Local nDCS    := 0
	Local nDCT    := 0
	Local nOPInt  := 0
	Local nSeqOp  := 0
	Local aDCS    := {}
	Local aDCT    := {}
	Local aImp    := {}
	Local aOp     := {}
	Local lChkOP  := .F.
	Local lConfOp := .F.
	Local oSelOp  := Nil
	Local oChkOp  := Nil
	Local oDlgOp  := Nil

	Local _cEndSep := Alltrim( GetMV("ES_ENDSEP") )

	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek( xFilial("SC6") + cPedido )

	While !SC6->( Eof() ) .And. xFilial("SC6") + cPedido == SC6->C6_FILIAL + SC6->C6_NUM

		// Apenas quando o Tipo de Saída atualizar estoque
		If Posicione("SF4",1,xFilial("SF4")+SC6->C6_TES,"SF4->F4_ESTOQUE") != "S"
			SC6->( dbSkip() )
			Loop
		EndIf

		// Para cada item do pedido tenho que verificar se tem mais de uma OP
		aOp := {}

		cQuery := "SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, C2_LOCAL, C2_QUANT, "
  		cQuery += " ( SELECT COUNT(*) FROM "+ RetSqlName("DCU")
		cQuery += "   WHERE DCU_XOP = C2_NUM||C2_ITEM||C2_SEQUEN AND D_E_L_E_T_ = ' ' AND DCU_KLL = '1' AND DCU_PEDIDO = '"+ SC6->C6_NUM +"') VOLUMES "
		cQuery += " FROM "+ RetSqlName("SC2") +" "
		cQuery += " WHERE C2_PEDIDO  = '"+ SC6->C6_NUM +"' "
		cQuery += "   AND C2_ITEMPV  = '"+ SC6->C6_ITEM +"' "
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		cQuery += "   AND C2_FILIAL  = '"+ xFilial("SC2") +"' "

		TcQuery cQuery New Alias ( cAlias1 := GetNextAlias() )

		If !(cAlias1)->( Eof() ) // Item possui OP vinculada

			While !(cAlias1)->( Eof() )
				aAdd( aOP, {.F.,;
							(cAlias1)->C2_NUM + (cAlias1)->C2_ITEM + (cAlias1)->C2_SEQUEN,;
							(cAlias1)->C2_PRODUTO,;
							(cAlias1)->C2_LOCAL,;
							(cAlias1)->C2_QUANT,;
							(cAlias1)->VOLUMES } )
				(cAlias1)->( DbSkip() )
			End

			If Len( aOp ) > 1

				DEFINE MSDIALOG oDlgOp TITLE "Ordens de Produção - Pedido de venda: "+ SC6->C6_NUM +" / "+ SC6->C6_ITEM  FROM 0,0 TO 330,530 PIXEL

					@ 005,005 LISTBOX oSelOp VAR cVar	FIELDS HEADER  "","Ordem De Produção","Produto","Quantidade","Local","Volumes" SIZE 260,115 OF oDlgOp PIXEL;
					ON dblClick(aOP[oSelOp:nAt,1] := Iif( aOP[oSelOp:nAt,6]==0, !aOP[oSelOp:nAt,1],.F.),oSelOp:Refresh())
					@ 140,010 CHECKBOX oChkOp VAR lChkOP PROMPT "Marca / Desmarca - Todos" SIZE 90,007 PIXEL OF oDlgOp ON CLICK( aEval( aOP, { |x| Iif( x[6]==0,x[1]:=lChkOP,x[1]:=.F.) } ), oSelOp:Refresh() )
					@ 135,200 Button "Confirma" Size 045,014 PIXEL OF oDlgOp ACTION(lConfOp:=.T.,oDlgOp:End())

					oSelOp:SetArray( aOP )
					oSelOp:bLine := {|| {Iif( aOP[oSelOp:nAt,1],oOk,oNo),;
											aOP[oSelOp:nAt,2],;
											aOP[oSelOp:nAt,3],;
											aOP[oSelOp:nAt,5],;
											aOP[oSelOp:nAt,4],;
											aOP[oSelOp:nAt,6] } }

				ACTIVATE MSDIALOG oDlgOp CENTERED

			ElseIf Len( aOp ) == 1
				// Quando for apenas uma OP avalia se já não foi criado volume para a mesma
				aOp[ 1, 1 ] := ( aOp[ 1, 6 ] == 0 )
				lConfOp := .T.
			EndIf

			// Percorre o array de OPs criando os volumes apenas para aquelas que forem selecionadas
			For nSeqOp := 1 To Len( aOp )

				// Apenas cria volume para a OP quando estiver marcada no browse e/ou quantidade de volumes for ZERO
				If aOp[ nSeqOp, 1 ] .And. lConfOp .And. aOp[ nSeqOp, 6 ] == 0

					cOP := aOp[ nSeqOp, 2 ]

					// Verificar se existem OPs intermediárias
					aPrdComOP := ProdComOP( cOP, aOp[ nSeqOp, 4 ] ) // { OP, PRODUTO, CODIGO, LOTE, QUANTIDADE }

					// Buscar os produtos da SD4 (empenhos da OP)
					cQuery := "SELECT D4_COD, D4_LOTECTL, SUM(D4_QTDEORI) D4_QTDEORI "
					cQuery += " FROM "+ RetSqlName("SD4") +" "
					cQuery += " WHERE D_E_L_E_T_ = ' ' "
					cQuery += "   AND D4_FILIAL  = '"+ xFilial("SD4") +"' "
					cQuery += "   AND D4_OP      = '"+ cOP +"' "
					cQuery += "   AND D4_PRODUTO = '"+ aOp[ nSeqOp, 3 ] +"'"
					cQuery += "   AND D4_LOCAL   = '"+ aOp[ nSeqOp, 4 ] +"' "
					cQuery += " GROUP BY D4_COD, D4_LOTECTL"

					TcQuery cQuery New Alias ( cAlias2 := GetNextAlias() )

					While !(cAlias2)->( Eof() )

						nOPInt := aScan( aPrdComOP, {|o| o[2] == (cAlias2)->D4_COD } )

						If nOpInt > 0 // Produto da estrutura tem OP intermediária

							cOpInt := aPrdComOP[ nOPInt, 1 ] // Pego a OP intermediária

							// Percorre o array dos empenhos de OPs intermediárias
							For nOPInt := 1 To Len( aPrdComOP )

								If aPrdComOP[ nOPInt, 1 ] == cOpInt

									// Montagem da DCT
									nPos := aScan( aDCT, {|o| o[1] + o[2] + o[4] == aPrdComOP[ nOPInt, 3 ] + aPrdComOP[ nOPInt, 4 ] + cOP } )

									If nPos > 0
										aDCT[ nPos, 3 ] += aPrdComOP[ nOPInt, 5 ]
									Else
										aAdd( aDCT, { aPrdComOP[ nOPInt, 3 ],;
													aPrdComOP[ nOPInt, 4 ],;
													aPrdComOP[ nOPInt, 5 ],;
													cOP } )
									EndIf

									// Montagem da DCS
									nPos := aScan( aDCS, {|o| o[1] == cOP } )

									If nPos > 0
										aDCS[ nPos, 2 ] += aPrdComOP[ nOPInt, 5 ]
									Else
										aAdd( aDCS, { cOP, aPrdComOP[ nOPInt, 5 ] } )
									EndIf

								EndIf

							Next

						Else

							// Montagem da DCT
							nPos := aScan( aDCT, {|o| o[1] + o[2] + o[4] == (cAlias2)->D4_COD + (cAlias2)->D4_LOTECTL + cOP } )

							If nPos > 0
								aDCT[ nPos, 3 ] += (cAlias2)->D4_QTDEORI
							Else
								aAdd( aDCT, { (cAlias2)->D4_COD,;
											(cAlias2)->D4_LOTECTL,;
											(cAlias2)->D4_QTDEORI ,;
											cOP } )
							EndIf

							// Montagem da DCS
							nPos := aScan( aDCS, {|o| o[1] == cOP } )

							If nPos > 0
								aDCS[ nPos, 2 ] += (cAlias2)->D4_QTDEORI
							Else
								aAdd( aDCS, { cOP, (cAlias2)->D4_QTDEORI } )
							EndIf

						EndIf

						(cAlias2)->( dbSkip() )
					End

					(cAlias2)->( DbCloseArea() )

				EndIf

			Next

		Else
			If !lVolSOP // Se for a primeira vez e ainda não tem volume criado para item sem OP amarrada

				// Montagem da DCS
				nPos := aScan( aDCS, {|o| o[1] == "" } )
				If nPos > 0
					aDCS[ nPos, 2 ] += SC6->C6_QTDVEN
				Else
					aAdd( aDCS, { "", SC6->C6_QTDVEN } )
				EndIf

				// Montagem da DCT
				nPos := aScan( aDCT, {|o| o[1] + AllTrim(o[2]) == SC6->C6_PRODUTO } )
				If nPos > 0
					aDCT[ nPos, 3 ] += SC6->C6_QTDVEN
				Else
					aAdd( aDCT, { SC6->C6_PRODUTO, SC6->C6_LOTECTL, SC6->C6_QTDVEN, "" } )
				EndIf

			EndIf

		EndIf

		(cAlias1)->( DbCloseArea() )

		SC6->( dbSkip() )

	End

	If Len( aDCS ) > 0

		// Exclui qualquer registro DCS e DCT existente que não tenha sido criado por esta rotina
		cQuery := "UPDATE "+ RetSqlName("DCS")
		cQuery += " SET D_E_L_E_T_ = '*' "
		cQuery += " WHERE DCS_FILIAL = '"+ xFilial("DCS") +"' "
		cQuery += "   AND DCS_PEDIDO = '"+ cPedido +"' "
		cQuery += "   AND DCS_KLL <> '1' "
		cQuery += "   AND D_E_L_E_T_ = ' '"

		TcSqlExec( cQuery )
		TcSqlExec("COMMIT")

		cQuery := "UPDATE "+ RetSqlName("DCT")
		cQuery += " SET D_E_L_E_T_ = '*' "
		cQuery += " WHERE DCT_FILIAL = '"+ xFilial("DCT") +"' "
		cQuery += "   AND DCT_PEDIDO = '"+ cPedido +"' "
		cQuery += "   AND DCT_KLL = ' ' "
		cQuery += "   AND D_E_L_E_T_ = ' '"

		TcSqlExec( cQuery )
		TcSqlExec("COMMIT")

		For nDCS := 1 To Len( aDCS )

			cOP := aDCS[ nDCS, 1 ]

			// Determina o código da montagem, chave que amarrará o item do pedido aos volumes
			cCodMnt := GetSX8Num("DCS","DCS_CODMNT")
			ConfirmSX8()

			dbSelectArea("DCS")
				RecLock("DCS", .T.)
				DCS->DCS_FILIAL := xFilial("DCS")
				DCS->DCS_STATUS := "1"
				DCS->DCS_ORIGEM := "1"
				DCS->DCS_DATA   := dDataBase
				DCS->DCS_HORA   := Time()
				DCS->DCS_PEDIDO := cPedido
				DCS->DCS_XOP    := cOP
				DCS->DCS_CODMNT := cCodMnt
				DCS->DCS_QTORIG := aDCS[ nDCS, 2 ]
				DCS->DCS_QTSEPA := aDCS[ nDCS, 2 ]
				DCS->DCS_LIBEST	:= "1" // liberacao estorno - sim
				DCS->DCS_LIBPED := "4" // por pedido
				DCS->DCS_MNTEXC := "2" // pedido
				DCS->DCS_KLL    := '1' // Flag da montagem customizada
			DCS->( MsUnLock() )

			For nDCT := 1 To Len( aDCT )

				If AllTrim( aDCT[ nDCT, 4 ] ) == cOP

					dbSelectArea("DCT")
					Reclock("DCT", .T.)
						DCT->DCT_FILIAL := xFilial("DCT")
						DCT->DCT_STATUS := "1"
						DCT->DCT_ORIGEM := "1"
						DCT->DCT_CODPRO := aDCT[ nDCT, 1 ]
						DCT->DCT_LOTE   := aDCT[ nDCT, 2 ]
						DCT->DCT_QTORIG := aDCT[ nDCT, 3 ]
						DCT->DCT_QTSEPA := aDCT[ nDCT, 3 ]
						DCT->DCT_PEDIDO := cPedido
						DCT->DCT_XOP    := cOP
						DCT->DCT_CODMNT := cCodMnt
						DCT->DCT_PRDORI := aDCT[ nDCT, 1 ]
						DCT->DCT_DATA   := dDataBase
						DCT->DCT_HORA   := Time()
						DCT->DCT_KLL    := Iif( !Empty( aDCT[ nDCT, 2 ] ), "L", "A" )
					DCT->(MsUnlock())

				EndIf

			Next

			// Proximo numero sequencial das etiquetas de volumes
			cCodVol := xNextSeq()

			dbSelectArea("DCU")
			RecLock("DCU", .T.)
				DCU->DCU_FILIAL	:= xFilial("DCU")
				DCU->DCU_CODVOL := cCodVol
				DCU->DCU_IMPETI := "S"
				DCU->DCU_PEDIDO := cPedido
				DCU->DCU_XOP    := cOp
				DCU->DCU_STCONF := '1'
				DCU->DCU_CODMNT := cCodMnt
				DCU->DCU_DATINI := dDataBase
				DCU->DCU_HORINI := Time()
				DCU->DCU_KLL    := '1'
			DCU->( MsUnlock() )

			aAdd( aImp, { .T., DCU->DCU_CODVOL, DCU->DCU_CODMNT, DCU->DCU_PEDIDO, DCU->DCU_XOP, DCU->DCU_STCONF } )

			// Gera item de carga para embarque
			dbSelectArea("D00")
			RecLock("D00", .T.)
				D00->D00_FILIAL := xFilial("D00")
				D00->D00_CARGA  := DCU->DCU_CARGA
				D00->D00_PEDIDO := DCU->DCU_PEDIDO
				D00->D00_CODVOL := cCodVol
				D00->D00_CODEND := _cEndSep
				D00->D00_LIBEST := "1"
				D00->D00_DATEND := dDataBase
				D00->D00_HOREND := TIME()
				D00->D00_TIPEMB := "0"
				D00->D00_DTENDF := dDataBase
				D00->D00_HRENDF := TIME()
				D00->D00_OPEEMB := __cUserID
			D00->(MsUnlock())

		Next

	EndIf

	If Len( aImp ) > 0
		xImp( aImp )
	EndIf

Return

/*/{Protheus.doc} xImp()
//Impressao etiqueta de volume
@author Celso Rene
@since 12/07/2019
@version 1.0
@type function
/*/
Static Function xImp( _aImpVol )

	Local _x        := 0
	Local _lImpres  := .F.

	Private _aItens := _aImpVol

	// Processamento de impressao, caso exista etiquetas a imprirmir
	If Len( _aItens ) > 0

		For _x := 1 To Len(_aItens)

			If _aItens[_x][1] // Verifica itens selecionados
				_lImpres := .T.
				_x := Len(_aItens) + 1
			EndIf

		Next _x

		If _lImpres
			ProcesImp() // Rotina - gera impressao das etiquetas
		EndIf

	EndIf

Return()


/*/{Protheus.doc} ProcesImp
//Processamento de impressao de etiquetas - preparando objetos para impressao
//de etiquetas modelo grafico
@author Celso Rene
@since 12/07/2019
@version 1.0
@type function
/*/
Static Function ProcesImp()

	Private cFilePrint		:= "etiqueta_volume_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .F.
	Private lExec			:= .F.

	Private oPrint	  		:= Nil
	Private oSetup  		:= Nil
	Private oFont10N		:= TFont():New('Arial',,10,.T.,.T.)
	Private oFont14N		:= TFont():New('Arial',,14,.T.,.T.)
	Private oFont16N		:= TFont():New('Arial',,16,.T.,.T.)
	Private oFont22N		:= TFont():New('Arial',,22,.T.,.T.)
	Private oFont25N		:= TFont():New('Arial',,25,.T.,.T.)
	Private oFont30N		:= TFont():New('Arial',,30,.T.,.T.)

	Private nLin    		:= 0
	Private nLinBar 		:= 0
	Private nCol 			:= 0
	Private nColBar 		:= 0

	Private lRefresh 		:= .T.

	aAdd(aDevice,"DISCO") // 1
	aAdd(aDevice,"SPOOL") // 2
	aAdd(aDevice,"EMAIL") // 3
	aAdd(aDevice,"EXCEL") // 4
	aAdd(aDevice,"HTML" ) // 5
	aAdd(aDevice,"PDF"  ) // 6

	nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 6)

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	oPrint := FWMSPrinter():New( cFilePrint, IMP_SPOOL, lAdjustToLegacy, cPathInServer, lDisableSetup,, oSetup,,, lPdfAsPng,, lViewPDF )

	If oSetup:Activate() == PD_OK // PD_OK =1

		// ----------------------------------------------
		// Define saida de impress?o
		// ----------------------------------------------
		oPrint:SetPortrait()
		oPrint:SetMargin( 0,0,0,0 ) //nEsquerda, nSuperior, nDireita, nInferior

		If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL

			//oPrint:SetPaperSize(27)
			oPrint:nDevice := IMP_SPOOL
			// ----------------------------------------------
			// Salva impressora selecionada
			// ----------------------------------------------
			fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
			oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]

		ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF

			//oPrint:SetPaperSize(0,80,50)
			oPrint:nDevice := IMP_PDF
			// ----------------------------------------------
			// Define para salvar o PDF
			// ----------------------------------------------
			oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]

		EndIf

		Processa( {|| lExec := xImpEtiq() }, "Imprimindo etiquetas" ,"Aguarde...." )

		If lExec
			oPrint:Preview() // Abre preview
		EndIf

	EndIf

	FreeObj( oPrint )
	FreeObj( oSetup )
	oPrint   := Nil
	oSetup   := Nil


Return()


/*/{Protheus.doc} xImpEtiq
//Impressao de etiquetas -  volumes
@author Celso Rene
@since 12/07/2019
@version 1.0
@type function
/*/
Static Function xImpEtiq()


	Local 	_lRet  := .F.
	Local _z

	nCol 	+= 4 //35
	nLin 	+= 10
	nLinBar += 0
	nColBar += 0


	For _z:= 1 to Len( _aItens )

		If _aItens[_z][1]

			dbSelectArea("SC5")
			dbSetOrder(1)
			dbSeek(xFilial("SC5") + _aItens[_z][4])

			If SC5->C5_TIPO == "B" //Beneficiamento
				_cCliente	:= Posicione("SA2",1,xFilial("SA2") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A2_NOME")
			Else
				_cCliente	:= Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A1_NOME")
			EndIf

			oPrint:StartPage()

			nLL1 := 90
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPORCAO

			nLin := 001
			nCol := 188

			oPrint:SayBitmap(nLin,nCol,"\logos\logo_kllsaf.bmp",nLL1,nAL1) //logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			nCol := 004

			oPrint:Say( nLin + 15			, nCol				, "CLIENTE: "		  					, oFont16N)
			oPrint:Say( nLin + 40			, nCol		 		, Left(_cCliente,23)  					, oFont22N)
			oPrint:Say( nLin + 60			, nCol		 		, Substring(_cCliente,24,23)  			, oFont22N)

			nLin := nLin + 60 + 10
			nCol := 080

			//Codigo de barras PEDIDO DE VENDAS
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 110

			oPrint:Code128( nLin ,nCol , _aItens[_z][4] , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)
			nLin := nLin + 45
			oPrint:Say( nLin , nCol - 022 , "PEDIDO : " + _aItens[_z][4] 	, oFont25N)

			nLin := nLin + 008
			nCol := 070

			//Codigo de barras VOLUME
			nTotalWidth := 120

			oPrint:Code128( nLin ,nCol , _aItens[_z][2] , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			nLin := nLin + 45
			oPrint:Say( nLin			, nCol - 040		, "I.D. VOLUME: " + _aItens[_z][2]		, oFont22N)

			oPrint:EndPage()

			_lRet := .T.

		EndIf

	Next _z

Return( _lRet )


/*/{Protheus.doc} xExcluDCU
//Exclusao de volume - DCU
@author Celso Rene
@since 08/10/2019
@version 1.0
@type function
/*/
Static Function xExcluDCU( aBrw )

	Local nXDel      := 0
	Local aBack      := {}
	Local _cCarga    := ""
	Local _cPedido   := ""
	Local _cEndereco := ""
	Local _cVolume   := ""
	Local _cCodMnt   := ""

	For nXDel:= 1 To Len( aBrw )

		If aBrw[ nXDel, 1 ]

			_cCarga    := Space( TamSX3("D00_CARGA")[1] )
			_cPedido   := PadR( aBrw[ nXDel, 4 ]  , TamSX3("D00_PEDIDO")[1] )
			_cEndereco := PadR( _cEndSep, TamSX3("D00_CODEND")[1] )
			_cVolume   := PadR( aBrw[ nXDel, 2 ]  , TamSX3("D00_CODVOL")[1] )
			_cCodMnt   := AllTrim( aBrw[ nXDel, 3 ] )

			// Verificar se é o último volume do código de montagem
			If !IsLastVol(_cPedido,_cVolume,_cCodMnt)

				dbSelectArea("DCV")
				dbSetOrder(1) //DCV_FILIAL+DCV_CODVOL
				If !dbSeek( xFilial("DCV") + _cVolume )

					//Exclusão do Endereçamento D00
					dbSelectArea("D00")
					dbSetOrder(1) //D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL
					If dbSeek( xFilial("D00") + _cCarga + _cPedido + _cEndereco + _cVolume )

						RecLock("D00",.F.)
							D00->( dbDelete() )
						D00->( MsUnLock() )

						// Após excluir a D00 posiciona na DCU
						dbSelectArea("DCU")
						dbSetOrder(1)
						If dbSeek( xFilial("DCU") + _cVolume )

							RecLock("DCU", .F.)
								DCU->( dbDelete() )
							DCU->( MsUnLock() )

							MsgInfo("Deletado volume: "+ _cVolume +".","# Volume deletado!")

						Else
							// Retorna o registro D00 deletado anteriormente
							RecLock("D00",.F.)
								D00->( dbRecall() )
							D00->( MsUnLock() )

							aAdd( aBack, aBrw[ nXDel ] )

							MsgInfo("Volume não encontrado na DCU", "# Volume não deletado!")
						EndIf

					Else
						MsgInfo("Volume não encontrado no D00", "# Volume não deletado!")
					EndIf

				Else
					MsgInfo("Volume: "+ _cVolume +" já possui itens e não pode ser deletado.","# Volume não deletado!")
					aAdd( aBack, aBrw[ nXDel ] )
				EndIf

			Else
				MsgInfo("Não pode ser deletado o último volume do código de montagem","# Volume não deletado!")
				aAdd( aBack, aBrw[ nXDel ] )
			EndIf

		Else
			aAdd( aBack, aBrw[ nXDel ] )
		EndIf

	Next

	// Reordena e atualiza o browse
	_aVetor := aBack
	aSort( _aVetor, , , {|a,b| a[3] + a[2] < b[3] + b[2] } )

	oLbx:SetArray( _aVetor )
	oLbx:bLine := {|| {Iif( _aVetor[oLbx:nAt,1],oOk,oNo),;
							_aVetor[oLbx:nAt,2],;
							_aVetor[oLbx:nAt,3],;
							_aVetor[oLbx:nAt,4],;
							_aVetor[oLbx:nAt,5],;
							_aVetor[oLbx:nAt,6],;
							_aVetor[oLbx:nAt,7],;
							_aVetor[oLbx:nAt,8],;
							_aVetor[oLbx:nAt,9] } }

Return()

/*/-----------------------------------------------------------------/
{Protheus.doc} IsLastVol
Na deleção de um volume, verifica se é o último do código de montagem

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 20/05/2020
@param _cPedido = Número do pedido de vendas
       _cVolume = Código do volume a ser excluído
	   _cCodMnt = Código de montagem do volume a ser excluído

@return lRet = .T. quando for o último, .F. quando não for o último
/-----------------------------------------------------------------/*/
Static Function IsLastVol( _cPedido, _cVolume, _cCodMnt )

	Local cQuery := ""
	Local cAlias := ""
	Local lRet   := .F.

	cQuery := " SELECT COALESCE( COUNT(*), 0 ) CONTAR "
	cQuery += " FROM "+ RetSqlName("DCU")
	cQuery += " WHERE D_E_L_E_T_  = ' ' "
	cQuery += "   AND DCU_PEDIDO  = '"+ _cPedido +"' "
	cQuery += "   AND DCU_CODMNT  = '"+ _cCodMnt +"' "
	cQuery += "   AND DCU_CODVOL <> '"+ _cVolume +"' "
	cQuery += "   AND DCU_KLL     = '1' "

	TcQuery cQuery New Alias ( cAlias := GetNextAlias() )

	lRet := (cAlias)->CONTAR == 0

	(cAlias)->( dbCloseArea() )

Return( lRet )

/*/-----------------------------------------------------------------/
{Protheus.doc} PreImp
Prepara os dados para a impressão das etiquetas selecionadas no browse

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 03/03/2020

@return Nil
/-----------------------------------------------------------------/*/
Static Function PreImp( aVolImp )

	Local aImp := {}
	Local nX   := 0

	dbSelectArea("DCU")
	dbSetOrder(1)

	For nX := 1 To Len( aVolImp )
		If dbSeek( xFilial("DCU") + aVolImp[ nX, 2 ] )
			aAdd( aImp,{ aVolImp[ nX, 1 ], DCU->DCU_CODVOL, DCU->DCU_CODMNT, DCU->DCU_PEDIDO, DCU->DCU_XOP, DCU->DCU_STCONF })
		EndIf
	Next

	If ( Len( aImp ) > 0 )
		xImp( aImp )
	EndIf

Return( Nil )


/*/-----------------------------------------------------------------/
{Protheus.doc} xGeraDCU
Cria um novo volume para o código de montagem do volume já posicionado

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 03/03/2020
@param aBrw = Array - Contém todas as linhas do Browse

@return Nil
/-----------------------------------------------------------------/*/
Static Function xGeraDCU( aBrw )

	Local nVol    := 0
	Local nQtV    := 0
	Local nOk     := 0
	Local nLinMrk := 0
	Local cCodVol := ""
	Local cVolAtu := ""
	Local cOp     := ""
	Local cCodMnt := ""
	Local aImp    := {}
	Local nQtdEtq := 1
	Local oDlgQtE, oSay1, oPanel1, oSBtn1, oSBtn2, oGet1

	aEval( aBrw, { |x| nLinMrk += IIf( x[1], 1, 0 ) } )

	If nLinMrk > 0

		// Selecionar a quantidade de volumes a criar PARA CADA UMA DAS LINHAS SELECIONADAS NO BROWSE
		oDlgQtE := MSDialog():New( 092,232,225,522,"Criar Volumes - Quantidade",,,.F.,,,,,,.T.,,,.T. )
		oSay1   := TSay():New( 004,004,{||"Será criada a quantidade informada para cada um dos itens marcados no browse! CUIDADO!"},oDlgQtE,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,132,016)
		oPanel1 := TPanel():New( 024,004,"",oDlgQtE,,.F.,.F.,,,132,032,.T.,.F. )
		oGet1   := TGet():New( 008,012,{|u| If(Pcount()>0,nQtdEtq:=u,nQtdEtq)},oPanel1,044,014,"@!",{|| nQtdEtq > 0 },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nQtdEtq",,,,.F.,.F.)
		oSBtn2  := SButton():New( 012,064,1,{||nOk:=1,oDlgQtE:End()},oPanel1,,"Fecha a janela e gera a quantidade informada de volumes para cada item marcado no browse", )
		oSBtn1  := SButton():New( 012,096,2,{||nOk:=0,oDlgQtE:End()},oPanel1,,"Fecha a janela e não gera nenhum volume", )
		oDlgQtE:Activate(,,,.T.)

		If nOk == 1

			nQtdEtq := Iif( nQtdEtq < 1, 1, nQtdEtq )

			For nVol := 1 To Len( aBrw )

				If aBrw[ nVol, 1 ]

					cVolAtu := aBrw[ nVol, 2 ]

					// Busco a OP e o Código de Montagem do volume posicionado no browse
					dbSelectArea("DCU")
					dbSetOrder(1)
					If dbSeek( xFilial("DCU") + cVolAtu )
						cOp     := DCU->DCU_XOP
						cCodMnt := DCU->DCU_CODMNT
					EndIf

					For nQtV := 1 To nQtdEtq

						// Proximo numero sequencial das etiquetas de volumes
						cCodVol := xNextSeq()

						// Criação do volume
						dbSelectArea("DCU")
						RecLock("DCU", .T.)
							DCU->DCU_FILIAL	:= xFilial("DCU")
							DCU->DCU_CODVOL := cCodVol
							DCU->DCU_IMPETI := "S"
							DCU->DCU_PEDIDO := cPedido
							DCU->DCU_XOP    := cOp
							DCU->DCU_STCONF := '1'
							DCU->DCU_CODMNT := cCodMnt
							DCU->DCU_DATINI := dDataBase
							DCU->DCU_HORINI := Time()
							DCU->DCU_KLL    := '1'
						DCU->( MsUnlock() )

						// Incluir no array para a impressão da etiqueta
						aAdd( aImp, { .T., DCU->DCU_CODVOL, DCU->DCU_CODMNT, DCU->DCU_PEDIDO, DCU->DCU_XOP, DCU->DCU_STCONF } )
						// Incluir no array dos itens do browse para atualizar
						aAdd( _aVetor, { .F., DCU->DCU_CODVOL, DCU->DCU_CODMNT, DCU->DCU_PEDIDO, DCU->DCU_STCONF, dDataBase, Time(), CtoD("//"), "" } )

						// Gera item de carga para embarque
						dbSelectArea("D00")
						RecLock("D00", .T.)
							D00->D00_FILIAL := xFilial("D00")
							D00->D00_CARGA  := DCU->DCU_CARGA
							D00->D00_PEDIDO := DCU->DCU_PEDIDO
							D00->D00_CODVOL := DCU->DCU_CODVOL
							D00->D00_CODEND := _cEndSep
							D00->D00_LIBEST := "1"
							D00->D00_DATEND := dDataBase
							D00->D00_HOREND := TIME()
							D00->D00_TIPEMB := "0"
							D00->D00_DTENDF := dDataBase
							D00->D00_HRENDF := TIME()
							D00->D00_OPEEMB := __cUserID
						D00->(MsUnlock())

					Next nQtV

					aBrw[ nVol, 1 ] := .F.

				EndIf

			Next

			// Envia para impressão
			If Len( aImp ) > 0
				xImp( aImp )
			EndIf

			// Reordena o browse
			aSort( _aVetor, , , {|a,b| a[3] + a[2] < b[3] + b[2] } )

		EndIf

	Else
		MsgAlert("Nenhuma linha selecionada no browse!")
	EndIf

Return( Nil )

/*/-----------------------------------------------------------------/
{Protheus.doc} ProdComOP
Seleciona todos os empenhos das OPs intermediárias, ordenado por
OP, PRODUTO, CODIGO, LOTE, QUANTIDADE

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 24/03/2020
@param cNumOP = Caractere - Número da OP completa (11 dígitos)
       cLocOP = Caractere - Local da OP

@return aRet = Vetor com os empenhos com a seguinte estrutura:
               { OP, PRODUTO, CODIGO, LOTE, QUANTIDADE }
/-----------------------------------------------------------------/*/
Static Function ProdComOP( cNumOP, cLocOP )

	Local aRet := {}
	Local cQuery := ""
	Local cAlias := ""

	// Buscar os produtos da SD4 (empenhos da OP)
	cQuery := "SELECT D4_OP, D4_PRODUTO, D4_COD, D4_LOTECTL, SUM(D4_QTDEORI) D4_QTDEORI "
	cQuery += " FROM "+ RetSqlName("SD4") +" "
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += "   AND D4_FILIAL  = '"+ xFilial("SD4") +"' "
	cQuery += "   AND SUBSTR( D4_OP, 1, 6 ) = '"+ Left( cNumOP, 6 ) +"' "
	cQuery += "   AND D4_OP <> '"+ cNumOP +"' "
	cQuery += "   AND D4_LOCAL   = '"+ cLocOP +"' "
	cQuery += " GROUP BY D4_OP, D4_PRODUTO, D4_COD, D4_LOTECTL "
	cQuery += " ORDER BY D4_OP, D4_PRODUTO, D4_COD, D4_LOTECTL"

	TcQuery cQuery New Alias ( cAlias := GetNextAlias() )

	While !(cAlias)->( Eof() )
		aAdd( aRet, { (cAlias)->D4_OP, (cAlias)->D4_PRODUTO, (cAlias)->D4_COD, (cAlias)->D4_LOTECTL, (cAlias)->D4_QTDEORI } )
		(cAlias)->( dbSkip() )
	End

	(cAlias)->( dbCloseArea() )

Return( aRet ) // { OP, PRODUTO, CODIGO, LOTE, QUANTIDADE }


//Proximo Sequencial
Static Function xNextSeq()

Local cRet := Alltrim( GetMv("MV_WMSNVOL"))

	PutMV( "MV_WMSNVOL", Soma1( cRet ) )

Return cRet
