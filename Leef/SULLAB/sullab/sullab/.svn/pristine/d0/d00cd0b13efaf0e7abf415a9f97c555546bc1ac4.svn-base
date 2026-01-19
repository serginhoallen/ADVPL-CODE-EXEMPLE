#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*/-----------------------------------------------------------------/
{Protheus.doc} SULW006
Rotina para impressão de etiquetas de identificação de produtos e
etiquetas avulsas

@type  User Function
@author Jean Rehermann - Solutio IT
@since 25/11/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
User Function SULW006()

	Local nOpc     := GD_UPDATE
	Local cNfe     := Space( 22 )
	Local cPrd1    := Space( 15 )
	Local cPrd2    := Space( 15 )
	Local nQtdAvul := 0
	Local nQtdProd := 0
	Local nRadio   := 1
	Local aHoBrw1  := {}
	Local aCoBrw1  := {}

	Private oDlg1,oGrp1,oSay1,oGet1,oSBtn1,oGrp2,oSay2,oSay3,oSay4,oGet2,oGet3,oGet4,oSBtn2
	Private oGrp3,oSay5,oGet5,oBtn1,oRRad1,oBrw1,oSBtn3,oSBtn4,GoRad1,oBrw1

	aAdd( aHoBrw1, { "Item"     , "D1_ITEM"   , "@!", 04, 0, "", "", "C", "", "" } )
	aAdd( aHoBrw1, { "Produto"  , "D1_COD"    , "@!", 15, 0, "", "", "C", "", "" } )
	aAdd( aHoBrw1, { "Descrição", "D1_DESC"   , "@!", 30, 0, "", "", "C", "", "" } )
	aAdd( aHoBrw1, { "Lote"     , "D1_LOTECTL", "@!", 10, 0, "", "", "C", "", "" } )
	aAdd( aHoBrw1, { "Validade" , "D1_DTVALID", "  ", 08, 0, "", "", "D", "", "" } )
	aAdd( aHoBrw1, { "Qtd.Etiq.", "QTDETIQ"   , "99", 02, 0, "", "", "N", "", "" } )

	aAdd( aCoBrw1, { "0001", Space(15), Space(30), Space(10), CtoD("//"), 1, .F. } )

	oDlg1  := MSDialog():New( 096,228,577,1048,"Etiquetas de Identificação de Produtos",,,.F.,,,,,,.T.,,,.T. )

	oGrp1  := TGroup():New( 004,004,040,348,"| Etiquetas Avulsas |",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay1  := TSay():New( 026,012,{||"Quantidade: "},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
	oGet1  := TGet():New( 024,044,{|u| If(PCount()>0,nQtdAvul:=u,nQtdAvul)},oGrp1,036,008,'999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nQtdAvul",,)
	oSBtn1 := TButton():New( 023,093,"Imprime",oGrp1,{|| Imprime( "A", Nil, Nil, nQtdAvul, Nil, Nil ) },028,012,,,,.T.,,"",,,,.F. )

	oGrp2  := TGroup():New( 048,004,084,400,"| Etiquetas de Identificação (apenas produto) |",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay2  := TSay():New( 070,252,{||"Quantidade: "},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
	oSay3  := TSay():New( 070,007,{||"Produto De: "},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,029,008)
	oSay4  := TSay():New( 070,118,{||"Produto Até: "},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,030,008)
	oGet2  := TGet():New( 068,038,{|u|If(PCount()>0,cPrd1:=u,cPrd1)},oGrp2,076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,{||cPrd2:=cPrd1,oGet3:Refresh()},.F.,.F.,"SB1","cPrd1",,)
	oGet3  := TGet():New( 068,151,{|u|If(PCount()>0,cPrd2:=u,cPrd2)}      ,oGrp2,076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cPrd2",,)
	oGet4  := TGet():New( 068,296,{|u|If(PCount()>0,nQtdProd:=u,nQtdProd)},oGrp2,036,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nQtdProd",,)
	oSBtn2 := TButton():New( 067,346,"Imprime",oGrp2,{|| Imprime( "I", cPrd1, cPrd2, nQtdProd, Nil, Nil ) },028,012,,,,.T.,,"",,,,.F. )

	oGrp3  := TGroup():New( 092,004,228,400,"| Documento de Entrada |",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay5  := TSay():New( 106,008,{||"Selecione o documento: "},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oGet5  := TGet():New( 104,072,{|u|If(PCount()>0,cNfe:=u,cNfe)},oGrp3,084,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,{|| FillItem(cNfe) },.F.,.F.,"SF1ETI","cNfe",,)
	GoRad1 := TGroup():New( 100,160,116,300,"",oGrp3,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oRRad1 := TRadMenu():New( 104,186,{"Com Lote","Sem Lote"},{|u| If(PCount()==0,nRadio,nRadio:=u)},oGrp3,,{||},CLR_BLACK,CLR_WHITE,"Com ou sem lote determina o tipo de etiqueta que será impressa",,,104,8,,,,.F.,.T.,.T. )
	oBtn1  := TButton():New( 102,312,"Zerar",oGrp3,{||Zerar()},028,012,,,,.T.,,"",,,,.F. )
	oSBtn3 := TButton():New( 102,346,"Imprime",oGrp3,{|| Imprime( "N", Nil, Nil, Nil, nRadio, oBrw1:aCols ) },028,012,,,,.T.,,"",,,,.F. )
	oBrw1  := MsNewGetDados():New(120,008,224,392,nOpc,'AllwaysTrue()','AllwaysTrue()','',{"QTDETIQ"},0,Len(aCoBrw1),'AllwaysTrue()','','AllwaysTrue()',oGrp3,aHoBrw1,aCoBrw1 )

	oSBtn4 := TButton():New( 016,364,"Sair",oDlg1,{|| oDlg1:End() },028,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} FillItem
Função que preenche o browse com os itens da nota fiscal selecionada
na consulta personalizada

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 02/12/2019
@version P12

@Param cNfe Caractere = Expressão será pesquisada NF+SERIE+FORN+LOJA

@return Nil
/-----------------------------------------------------------------/*/
Static Function FillItem(cNfe)

	Local cQuery := ""
	Local cAlias := ""
	Local aTemp  := {}
	Local aArea  := GetArea()

	Default cNfe := ""

	cQuery := "SELECT D1_ITEM, D1_COD, D1_LOTECTL, D1_DTVALID "
	cQuery += "FROM "+ RetSqlName("SD1")
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += "   AND D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA = '"+ AllTrim( cNfe ) +"' "
	cQuery += "ORDER BY D1_ITEM "

	TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

	While !(cAlias)->( Eof() )
		aAdd( aTemp, { (cAlias)->D1_ITEM, (cAlias)->D1_COD, Left( Posicione("SB1",1,xFilial("SB1")+(cAlias)->D1_COD,"B1_DESC"), 30 ), (cAlias)->D1_LOTECTL, StoD( (cAlias)->D1_DTVALID ), 1, .F. } )
		(cAlias)->( dbSkip() )
	End

	oBrw1:aCols := aTemp
	oBrw1:Refresh()

	(cAlias)->( DbCloseArea() )
	RestArea( aArea )

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} Zerar
Zera o campo de quantidade de etiquetas a imprimir de todos os itens

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 02/12/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
Static Function Zerar()

	Local nX := 0

	For nX := 1 To Len( oBrw1:aCols )
		oBrw1:aCols[ nX, 6 ] := 0
	Next

	oBrw1:Refresh()

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} SelDocSF1
Função utilizada na consulta específica do SXB - SF1ETI

@type  User Function
@author Jean Rehermann - Solutio IT
@since 03/12/2019
@version P12

@return .T. ou .F. = Se algum registro foi selecionado
/-----------------------------------------------------------------/*/
User Function SelDocSF1()

	Local   cCadastro  := "Documentos de Entrada"
	Local   aCampos   := {"F1_TIPO","F1_DOC","F1_SERIE","F1_FORNECE","F1_LOJA","F1_EMISSAO","F1_EST","F1_VALBRUT","F1_DTDIGIT","F1_ESPECIE","F1_CHVNFE"}
	Local   aIndexSF1  := {}
	Local   cFiltraSF1 := ''
	Local   bFiltraBrw := {}
	Private nOpcSel    := 0

	aRotina := {}
	AAdd( aRotina, { "&Confirmar" ,"U_SF1ConfSel",0,2,,,.T.} )

	SF1->(DbSetOrder(1))
	cFiltraSF1 := "F1_FILIAL == '"+ xFilial('SF1') +"' .And."
	cFiltraSF1 += "AllTrim(F1_ESPECIE) $ 'SPED/NFE'"
	bFiltraBrw := {|| FilBrowse("SF1",@aIndexSF1,@cFiltraSF1) }
	Eval(bFiltraBrw)

	MaWndBrowse(0,0,300,600,cCadastro,"SF1",aCampos,aRotina,,,,.T.)

	nRecnoSF1 := SF1->(Recno())

	EndFilBrw("SF1",aIndexSF1)

	SF1->(dbGoTo(nRecnoSF1))

Return( nOpcSel == 1 )

/*/-----------------------------------------------------------------/
{Protheus.doc} SF1ConfSel
Atualiza d variável quando o botão é pressionado no aRotina e encerra
a consulta fechando a janela

@type  User Function
@author Jean Rehermann - Solutio IT
@since 03/12/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
User Function SF1ConfSel()

	nOpcSel := 1

	If Type("oWind") == "O"
		&("oWind:End()")
	Else
		&("oWnd:End()")
	EndIf

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} Imprime
Inicia o processo de impressão das etiquetas

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 25/11/2019
@version P12

@param cTipo, Caractere, "A" ou "I" - Tipo: Avulsa ou Identificação
@param cPrd1, Caractere, Quando for identificação, o produto inicial
@param cPrd2, Caractere, Quando for identificação, o produto final
@param nQtd,  Numerico, A quantidade de etiquetas a imprimir
@param nLote, Numerico, Quando imprimir de nota, se com ou sem lote
@param aItens Array, Acols do objeto browse com os itens da nota

@return Nil
/-----------------------------------------------------------------/*/
Static Function Imprime( cTipo, cPrd1, cPrd2, nQtd, nLote, aItens )

	Local nX     := 0
	Local nY     := 0
	Local cEtiq  := ""
	Local cQuery := ""
	Local cAlias := ""
	Local aTemp  := {}

	Default cTipo  := "A"
	Default cPrd1  := ""
	Default cPrd2  := ""
	Default nQtd   := 0
	Default nLote  := 2
	Default aItens := {}

	If cTipo == "A" .And. nQtd > 0

		If !CB5SetImp("000001",,8)
			MsgAlert('Codigo do tipo de impressao invalido')
			Return
		EndIF

		DbSelectArea('CB0')

		For nX := 1 To nQtd

			While .T.

				cEtiq := Padr( CBProxCod('MV_CODCB0'), 10 )

				If ! CB0->( DbSeek( xFilial("CB0") + cEtiq ) )
					Exit
				EndIf

			EndDo

			PrintEti( cTipo, cEtiq, nX, nQtd )

		Next

		MSCBCLOSEPRINTER()

	ElseIf cTipo == "I" .And. !Empty( cPrd1 ) .And. !Empty( cPrd2 ) .And. nQtd > 0

		cQuery := "SELECT B1_COD FROM "+ RetSqlName("SB1") +" "
		cQuery += "WHERE D_E_L_E_T_ = ' ' "
		cQuery += "  AND B1_FILIAL = '"+ xFilial("SB1") +"' "
		cQuery += "  AND B1_COD BETWEEN '"+ cPrd1 +"' AND '"+ cPrd2 +"' "

		TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

		While !(cAlias)->( Eof() )
			For nX := 1 To nQtd
				aAdd( aTemp, (cAlias)->B1_COD )
			Next
			(cAlias)->( dbSkip() )
		End
		(cAlias)->( DbCloseArea() )

		If !CB5SetImp("000001",,8)
			MsgAlert('Codigo do tipo de impressao invalido')
			Return
		EndIF

		For nX := 1 To Len( aTemp )
			PrintEti( cTipo, aTemp[ nX ], nX, Len( aTemp ) )
		Next

		MSCBCLOSEPRINTER()

	ElseIf cTipo == "N" .And. Len( aItens ) > 0 .And. nLote == 2 // Tendo ou não LOTE escolhi imprimir sem

		cTipo := "I" // Altero o tipo para Identificação

		For nX := 1 To Len( aItens )

			nQtd := aItens[ nX, 6 ]

			For nY := 1 To nQtd
				aAdd( aTemp, aItens[ nX, 2 ] )
			Next nY

		Next nX

		If !CB5SetImp("000001",,8)
			MsgAlert('Codigo do tipo de impressao invalido')
			Return
		EndIF

		For nX := 1 To Len( aTemp )
			PrintEti( cTipo, aTemp[ nX ], nX, Len( aTemp ) )
		Next

		MSCBCLOSEPRINTER()

	ElseIf cTipo == "N" .And. Len( aItens ) > 0 .And. nLote == 1

		For nX := 1 To Len( aItens )

			nQtd := aItens[ nX, 6 ]

			For nY := 1 To nQtd
				aAdd( aTemp, { aItens[ nX, 2 ], aItens[ nX, 4 ], aItens[ nX, 5 ] } )
			Next nY

		Next nX

		If !CB5SetImp("000001",,8)
			MsgAlert('Codigo do tipo de impressao invalido')
			Return
		EndIF

		For nX := 1 To Len( aTemp )
			PrintEti( cTipo, aTemp[ nX, 1 ] +"#"+ aTemp[ nX, 2 ] +"#"+ DtoS( aTemp[ nX, 3 ] ), nX, Len( aTemp ) )
		Next

		MSCBCLOSEPRINTER()

	EndIf

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} PrintEti
Efetua a impressão individual da etiqueta

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 03/12/2019
@version P12

@param cTipEti, Caractere, "A"-Avulsa, ou "I"-Identificação, ou "L"-Lote
@param cValor , Caractere, Valor passado pra impressão
@param nLoop  , Numérico , Sequencia da impressão para definir o lado
@param nTotal , Numérico , Total de etiquetas a serem impressas

@return Nil
/-----------------------------------------------------------------/*/
Static Function PrintEti( cTipEti, cValor, nLoop, nTotal )

	Local cCodProd := ""
	Local cDescric := ""
	Local cCodLote := ""
	Local cVencLot := ""
	Local cCodBarr := ""
	Local cTipo    := ""
	Local aTmp     := {}

	Default cTipEti  := ""
	Default cValor := ""

	cTipo := cTipEti

	// Preparação dos dados para as variáveis utilizadas na impressão

	If cTipo == "I" // Etiqueta de identificação sem lote

		cCodProd := AllTrim( cValor )
		// Posiciona no cadastro de produtos
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek( xFilial("SB1") + cCodProd ) )

		cDescric := SB1->B1_DESC
		cCodBarr := Left( SB1->B1_CODBAR, 12 )

	ElseIf cTipo == "N" // Etiqueta de identificação com lote (nota fiscal)

		aTmp := Strtokarr2( AllTrim( cValor ), "#", .T. )

		cCodProd := AllTrim( aTmp[ 1 ] )
		cCodLote := AllTrim( aTmp[ 2 ] )
		cVencLot := AllTrim( aTmp[ 3 ] )

		// Tratamento para caso o vencimento do lote esteja vazio e o lote não
		If !Empty( cCodLote ) .And. Empty( cVencLot )
			cVencLot := DtoS( dDataBase )
		EndIf

		// Tratamento para a data no formato padrão 128 AAMMDD
		cVencLot := SubStr( cVencLot, 3 )

		// Posiciona no cadastro de produtos
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek( xFilial("SB1") + cCodProd ) )

		cDescric := SB1->B1_DESC
		cCodBarr := Left( SB1->B1_CODBAR, 12 )

		// Tratamento para quando o lote estiver vazio, imprimir a etiqueta de identificação ao invés
		// de imprimir a etiqueta de lote e validade
		If Empty( cCodLote )
			cTipo := "I"
		EndIf

	EndIf

	// Impressão das etiquetas

	If cTipo == "A" // Etiquetas Avulsas

		If !Empty( cValor )

			If Mod( nLoop, 2 ) <> 0 // Primeira coluna de etiquetas

				// Abre nova impressão ( Quantidade de etiquetas, Velocidade da impressão )
				MSCBBEGIN(1,6)
				// Início da etiqueta
				MSCBWrite("^XA")
				// Tamanho da fonte e texto do código da etiqueta avulsa
				MSCBWrite("^CF0,060")
				MSCBWrite("^FO050,040^FD"+ AllTrim( cValor ) +"^FS")
				//Tamanho da fonte e texto fixo
				MSCBWrite("^CF0,15")
				MSCBWrite("^FO230,110^FDQUANTIDADE^FS")
				// Box
				MSCBWrite("^FO015,020^GB370,210,3^FS")
				// Duas linhas horizontais
				MSCBWrite("^FO015,100^GB370,1,3^FS")
				MSCBWrite("^FO015,130^GB370,1,3^FS")
				// Linha vertical
				MSCBWrite("^FO112,130^GB000,100,3^FS")
				// QR CODE
				MSCBWrite("^FO023,129^BQN,2,4^FDQA,"+ AllTrim( cValor ) +"^FS")

				If nLoop == nTotal // Última etiqueta a ser impressa
					// Fim da etiqueta
					MSCBWrite("^XZ")
					MSCBEND()
				EndIf

			Else // Segunda coluna de etiquetas

				// Tamanho da fonte e texto do código da etiqueta avulsa
				MSCBWrite("^CF0,060")
				MSCBWrite("^FO460,040^FD"+ AllTrim( cValor ) +"^FS")
				//Tamanho da fonte e texto fixo
				MSCBWrite("^CF0,15")
				MSCBWrite("^FO640,110^FDQUANTIDADE^FS")
				// Box
				MSCBWrite("^FO425,020^GB370,210,3^FS")
				// Duas linhas horizontais
				MSCBWrite("^FO425,100^GB370,1,3^FS")
				MSCBWrite("^FO425,130^GB370,1,3^FS")
				// Linha vertical
				MSCBWrite("^FO524,130^GB000,100,3^FS")
				// QR CODE
				MSCBWrite("^FO435,129^BQN,2,4^FDQA,"+ AllTrim( cValor ) +"^FS")
				// Fim da etiqueta, como a segunda sempre será a última da linha, sempre finaliza
				MSCBWrite("^XZ")
				MSCBEND()

			EndIf

		EndIf

	ElseIf cTipo == "I" // Etiqueta de identificação sem lote

		If Mod( nLoop, 2 ) <> 0 // Primeira coluna de etiquetas

			// Abre nova impressão ( Quantidade de etiquetas, Velocidade da impressão )
			MSCBBEGIN(1,6)
			// Início da etiqueta
			MSCBWrite("^XA")
			// Box
			MSCBWrite("^FO015,020^GB370,210,3^FS")
			// Linha Horizontal
			MSCBWrite("^FO015,100^GB370,1,3^FS")
			// Fontes e texto da descrição (duas linhas)
			MSCBWrite("^CF0,020")
			MSCBWrite("^FO030,040^FD"+ SubStr( cDescric, 01, 31 ) +"^FS")
			MSCBWrite("^FO030,070^FD"+ SubStr( cDescric, 32, 31 ) +"^FS")
			// Fonte e texto do código e do GTIN
			MSCBWrite("^CF0,16")
			MSCBWrite("^FO030,120^FDCODIGO: "+ cCodProd +"^FS")
			MSCBWrite("^FO230,120^FDGTIN: "+ cCodBarr + GeraDVCB( cCodBarr ) +"^FS")
			// Código de Barras UPC
			MSCBWrite("^FO070,155^BY3,,100^BEN,40,Y,N^FD"+ cCodBarr +"^FS")

			If nLoop == nTotal // Última etiqueta a ser impressa
				// Fim da etiqueta
				MSCBWrite("^XZ")
				MSCBEND()
			EndIf

		Else // Segunda coluna de etiquetas

			// Box
			MSCBWrite("^FO425,020^GB370,210,3^FS")
			// Linha Horizontal
			MSCBWrite("^FO425,100^GB370,1,3^FS")
			// Fontes e texto da descrição (duas linhas)
			MSCBWrite("^CF0,020")
			MSCBWrite("^FO440,040^FD"+ SubStr( cDescric, 01, 31 ) +"^FS")
			MSCBWrite("^FO440,070^FD"+ SubStr( cDescric, 32, 31 ) +"^FS")
			// Fonte e texto do código e do GTIN
			MSCBWrite("^CF0,16")
			MSCBWrite("^FO440,120^FDCODIGO: "+ cCodProd +"^FS")
			MSCBWrite("^FO640,120^FDGTIN: "+ cCodBarr + GeraDVCB( cCodBarr ) +"^FS")
			// Código de Barras UPC
			MSCBWrite("^FO480,155^BY3,,100^BEN,40,Y,N^FD"+ cCodBarr +"^FS")
			// Fim da etiqueta, como a segunda sempre será a última da linha, sempre finaliza
			MSCBWrite("^XZ")
			MSCBEND()

		Endif

	ElseIf cTipo == "N" // Etiqueta de identificação com lote (nota fiscal)

		If AllTrim( cCodProd ) != AllTrim( cCodBarr )
			cCodBarr := "1" + cCodBarr + GeraDVCB( "1"+ cCodBarr )
		EndIf

		If Mod( nLoop, 2 ) <> 0 // Primeira coluna de etiquetas

			// Abre nova impressão ( Quantidade de etiquetas, Velocidade da impressão )
			MSCBBEGIN(1,6)
			// Início da etiqueta
			MSCBWrite("^XA")
			// Box
			MSCBWrite("^FO015,020^GB370,210,3^FS")
			// Linha Horizontal
			MSCBWrite("^FO015,100^GB370,1,3^FS")
			// Fontes e texto da descrição (duas linhas)
			MSCBWrite("^CF0,020")
			MSCBWrite("^FO030,040^FD"+ SubStr( cDescric, 01, 31 ) +"^FS")
			MSCBWrite("^FO030,070^FD"+ SubStr( cDescric, 32, 31 ) +"^FS")
			// Fonte e texto do CODIGO, GTIN, LOTE e VALIDADE
			MSCBWrite("^CF0,17")
			MSCBWrite("^FO140,120^FDCODIGO:       "+ cCodProd +"^FS")
			MSCBWrite("^FO140,145^FDGTIN:     (01)"+ cCodBarr +"^FS")
			MSCBWrite("^FO140,170^FDLOTE:     (10)"+ cCodLote +"^FS")
			MSCBWrite("^FO140,195^FDVALIDADE: (17)"+ DtoC( StoD( "20"+ cVencLot ) ) +"^FS")
			// QR CODE
			MSCBWrite("^FO023,101^BQN,2,3^FDQA,01"+ cCodBarr +"17"+ cVencLot +"10"+ cCodLote +"^FS")

			If nLoop == nTotal // Última etiqueta a ser impressa
				// Fim da etiqueta
				MSCBWrite("^XZ")
				MSCBEND()
			EndIf

		Else // Segunda coluna de etiquetas

			// Box
			MSCBWrite("^FO425,020^GB370,210,3^FS")
			// Linha Horizontal
			MSCBWrite("^FO425,100^GB370,1,3^FS")
			// Fontes e texto da descrição (duas linhas)
			MSCBWrite("^CF0,020")
			MSCBWrite("^FO440,040^FD"+ SubStr( cDescric, 01, 31 ) +"^FS")
			MSCBWrite("^FO440,070^FD"+ SubStr( cDescric, 32, 31 ) +"^FS")
			// Fonte e texto do CODIGO, GTIN, LOTE e VALIDADE
			MSCBWrite("^CF0,17")
			MSCBWrite("^FO550,120^FDCODIGO:       "+ cCodProd +"^FS")
			MSCBWrite("^FO550,145^FDGTIN:     (01)"+ cCodBarr +"^FS")
			MSCBWrite("^FO550,170^FDLOTE:     (10)"+ cCodLote +"^FS")
			MSCBWrite("^FO550,195^FDVALIDADE: (17)"+ DtoC( StoD( "20"+ cVencLot ) ) +"^FS")
			// QR CODE
			MSCBWrite("^FO435,101^BQN,2,3^FDQA,01"+ cCodBarr +"17"+ cVencLot +"10"+ cCodLote +"^FS")
			// Fim da etiqueta, como a segunda sempre será a última da linha, sempre finaliza
			MSCBWrite("^XZ")
			MSCBEND()

		Endif

	EndIf

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} GeraDVCB
Calcula o dígito verificador de um código GTIN

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 10/12/2019
@version P12

@param cCB, Caractere, Código GTIN sem DV e sem DL (em caso de GTIN-14)

@return _CBDV, Caractere, DV do GTIN
/-----------------------------------------------------------------/*/
Static Function GeraDVCB( cCB )

	Local _CBDV := AllTrim( cCB )
	Local _nX   := 1
	Local _nSum := 0
	Local _nDV  := 0

	For _nX := 1 To Len( _CBDV )
		_nSum += ( Val( SubStr( _CBDV, _nX, 1 ) ) * 3 ) / Iif( Mod( _nX, 2 ) == 0, 1, 3 )
	Next

	While Mod( _nSum + _nDV, 10 ) != 0
		_nDV++
	End

	_CBDV := cValToChar( _nDV )

Return( _CBDV )