#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#Include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLR001  ³ Autor ³Giovanni Melo          ³ Data ³17/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Impressao de Etiquetas de Recebimento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³u_KllR001()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico KLL                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paola       ³04/04/17³Não validar se a quantidade for igual a zero     ³±±
±±³            ³04/04/17³imprimir somente qtds maior que zero.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KLLR001( cAlias, nReg, nOpc )

	Local cPerg			:= PadR("KLLR001",10)
	Local cFilePrint	:= "etiqueta_recebimento_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Local cPathInServer	:= "\spool\"
	Local cSession		:= GetPrinterSession()
	Local aDevice		:= {}
	Local lOk			:= .F.
	Local lExec			:= .F.

	Private oPrint  := Nil
	Private oSetup  := Nil
	Private oFont10N:= TFont():New('Arial',,10,.T.,.T.)
	Private oFont14N:= TFont():New('Arial',,14,.T.,.T.)
	Private oFont16N:= TFont():New('Arial',,16,.T.,.T.)

	Private nLin    	:= 0
	Private nLinBar 	:= 0

	Private lRefresh := .T.
	Private aHeader  := {}
	Private aCols 	 := {}
	Private aRotina  := {}

	If Pergunte(cPerg,.T.)

		Private cDoc  	:= MV_PAR01
		Private cSerie	:= MV_PAR02
		Private cFornec	:= MV_PAR03
		Private cLoja	:= MV_PAR04

		lOk := R001List()

	EndIf

	If lOk


		aAdd(aDevice,"DISCO") // 1
		aAdd(aDevice,"SPOOL") // 2
		aAdd(aDevice,"EMAIL") // 3
		aAdd(aDevice,"EXCEL") // 4
		aAdd(aDevice,"HTML" ) // 5
		aAdd(aDevice,"PDF"  ) // 6

		nLocal       	:= If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
		nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
		cDevice     	:= 		GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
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

		oPrint := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

		If oSetup:Activate() == PD_OK // PD_OK =1

			// ----------------------------------------------
			// Salva os Parametros no Profile
			// ----------------------------------------------
			WriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION) == 1 ,"SERVER"    ,"CLIENT"    ), .T. )
			WriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)   == 1 ,"SPOOL"     ,"PDF"       ), .T. )
			WriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION) == 1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )

			// ----------------------------------------------
			// Define saida de impressão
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

			Processa( {|| lExec := R001Exec() }, "Imprimindo etiquetas" ,"Aguarde...." )

			If lExec
				oPrint:Preview() // Abre preview do PDF
			EndIf

		EndIf

		FreeObj( oPrint )
		FreeObj( oSetup )
		oPrint   := Nil
		oSetup   := Nil

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R001Exec ³ Autor ³Giovanni Melo          ³ Data ³17/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a rotina de impressao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R001Exec()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Retorno logico da execucao da rotina                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R001Exec()

	Local nEtq		:= 0
	Local nPrd		:= 0

	ProcRegua( Len( aCols ) )

	For nPrd := 1 To Len( aCols )

		 If  aCols[nPrd][6] > 0 //Somente  imprime se a quantidade for maior que zero.

			For nEtq := 1 To aCols[nPrd][6]

				IncProc()

				nLin 	:= 018
				nCol	:= 012
				nLinBar := 4.11
				nColBar := 2.20

				oPrint:StartPage()

				R001Imp( aCols[nPrd][1], aCols[nPrd][2], aCols[nPrd][3], aCols[nPrd][5] )

				oPrint:EndPage()

			Next nEtq

		 Endif
	Next nPrd

Return( Len( aCols ) > 0 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R001List ³ Autor ³Giovanni Melo          ³ Data ³23/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Lista os produtos da nota fiscal informada nos parametros   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R001List()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R001List()

	Local oDlg
	Local oGetDados
	Local lRet		:= .T.
	Local nI		:= 0
	Local cQuery	:= ""
	Local cAliasTmp	:= GetNextAlias()
	Local aCampos	:= {"D1_COD","B1_DESC","D1_LOTECTL","D1_QUANT","B1_CODBAR"}
	Local aButtons	:= {}
	Local bOk		:= {||}
	Local bCancel	:= {||}

	Private cAliasX3 := GetNextAlias()

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(2))

	For nI := 1 To Len( aCampos )

		dbSeek( aCampos[nI] )

		aAdd(aHeader,{(cAliasX3)->X3_TITULO,;
						(cAliasX3)->X3_CAMPO,;
						(cAliasX3)->X3_PICTURE,;
						(cAliasX3)->X3_TAMANHO,;
						(cAliasX3)->X3_DECIMAL,;
						(cAliasX3)->X3_VALID,;
						"",;
						(cAliasX3)->X3_TIPO,;
						"",;
						"" })

	Next nI

	aAdd( aHeader, { "Qdte. Etiquetas","QTDE_ETQ","999",3,0, ,"","N","","" } )

	cQuery := " SELECT SD1.D1_COD, SD1.D1_LOTECTL, SD1.D1_QUANT "
	cQuery += "   FROM " + RetSqlName("SD1") + " SD1, "
	cQuery +=   		   RetSqlName("SF1") + " SF1 "
	cQuery += "  WHERE SD1.D1_DOC      = SF1.F1_DOC "
	cQuery += "    AND SD1.D1_SERIE    = SF1.F1_SERIE "
	cQuery += "    AND SD1.D1_FORNECE  = SF1.F1_FORNECE "
	cQuery += "    AND SD1.D1_LOJA     = SF1.F1_LOJA "
	cQuery += "    AND SD1.D1_TIPO     = SF1.F1_TIPO "
	cQuery += "    AND SD1.D1_FILIAL   = SF1.F1_FILIAL "
	cQuery += "    AND SD1.D1_DOC      = '" + cDoc     + "'"
	cQuery += "    AND SD1.D1_SERIE    = '" + cSerie   + "'"
	cQuery += "    AND SD1.D1_FORNECE  = '" + cFornec  + "'"
	cQuery += "    AND SD1.D1_LOJA     = '" + cLoja    + "'"
	cQuery += "    AND SD1.D1_FILIAL   = '" + xFilial("SD1") + "'"
	cQuery += "    AND SD1.D_E_L_E_T_ <> '*'"
	cQuery += "    AND SF1.F1_FILIAL   = '" + xFilial("SF1") + "'"
	cQuery += "    AND SF1.D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T. )

	dbSelectArea( cAliasTmp )
	( cAliasTmp )->( dbGoTop() )

	If ( cAliasTmp )->( !EoF() )

		While ( cAliasTmp )->( !EoF() )

			SB1->( dbSeek( xFilial("SB1") + ( cAliasTmp )->D1_COD ) )

			aAdd( aCols, { ( cAliasTmp )->D1_COD,;
							 SB1->B1_DESC,;
							 ( cAliasTmp )->D1_LOTECTL,;
							 ( cAliasTmp )->D1_QUANT,;
							 SB1->B1_CODBAR,;
							 0, .F.} )


			( cAliasTmp )->( dbSkip() )

		EndDo

		//bOk     := {|| Iif( R001TdOk(oGetDados:aCols), oDlg:End(), MsgAlert("Existem produtos sem quantidade informada","Atenção") ), lOk := .T. }

		bOk     := {|| oDlg:End(), lOk  := .T. }
		bCancel := {|| oDlg:End(), lRet := .F. }

		DEFINE MSDIALOG oDlg TITLE "Listagem de Produtos" FROM 000,000 TO 400,745 PIXEL

			oGetDados := MsNewGetDados():New(030, 000, 188, 375, GD_UPDATE, "AllwaysTrue", "AllwaysTrue",;
			"",{"QTDE_ETQ"}, 0, , "AllwaysTrue", "AllwaysTrue", "AllwaysFalse", oDlg, aHeader, aCols)

		ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar( oDlg,bOk, bCancel, ,aButtons ) ) CENTERED

		aCols := oGetDados:aCols

	Else

		lRet := .F.

	EndIf

	( cAliasTmp )->( dbCloseArea() )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R001TdOk ³ Autor ³Giovanni Melo          ³ Data ³23/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se todos os produtos possuem qtd de etiquetas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R001TdOk( ExpA1 )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array contendo as informacoes do aCols               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Retorno logico da validacao                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R001TdOk( aCols )

	Local lRet	:= .T.
	Local nP	:=	0

	For nP := 1 To Len( aCols )

		If aCols[nP][6] <= 0
			lRet := .F.
		EndIf

	Next nP

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R001Imp  ³ Autor ³Giovanni Melo          ³ Data ³17/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime as informacoes a serem impressas na etiqueta        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R001Imp(ExpC1, ExpCE2, ExpC3)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Produto                                    ³±±
±±³          ³ExpC2: Descricao do Produto                                 ³±±
±±³          ³ExpC3: Lote do Produto                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R001Imp( cCodProd, cDescProd, cLoteProd, cCodBar )

    nCol 	+= 35
    nLin 	+= 0
    nLinBar += 0
    nColBar += 0

   	oPrint:Say( nLin+60	, nCol		, "COD. PRODUTO: "		, oFont10N)
  	oPrint:Say( nLin+60	, nCol+070 	, AllTrim(cCodProd)		, oFont16N)

 	oPrint:Say( nLin+87	, nCol 		, "DESCRICAO: "			, oFont10N )
  	oPrint:Say( nLin+87	, nCol+050 	, SubStr(AllTrim(cDescProd),1,24)	, oFont10N)
	oPrint:Say( nLin+97 , nCol  	, SubStr(AllTrim(cDescProd),25,34)	, oFont10N)
	oPrint:Say( nLin+107, nCol  	, SubStr(AllTrim(cDescProd),59,34)	, oFont10N)

	//-- Cod. Barras
  	oPrint:Say( nLin+150	, nCol 		, "CODIGO: " + AllTrim(cCodBar)	, oFont14N )
  	oPrint:FwMsBar("CODE128", nLinBar+11,nColBar+2,AllTrim(cCodBar)   ,oPrint,.F.,,,,0.7, , , , .F. )

 	oPrint:Say( nLin+215	, nCol		, "LOTE: " + AllTrim(cLoteProd)	, oFont14N )
   	oPrint:FwMsBar("CODE128", nLinBar+17,nColBar+2,AllTrim(cLoteProd), oPrint,.F.,,,,0.7, , , , .F. )


Return
