#Include "Totvs.ch"                                 ``
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#Include "TbiConn.ch"

/*/{Protheus.doc} KLLR006
Etiqueta de Identificacao de Materiais em Processo (PI)

@type function
@author William Gasparetto
@since 16/12/2015
@version P12.1.17

@param cOp   - codigo da operacao
@param cProd - codigo do produto
@param cOper - numero da operacao

@return null
/*/

User Function KLLR006(cOp, cProd, cOper )

	Local cPerg			:= PadR("KLLR006",10)
	Local cFilePrint	:= "etiqueta_pi_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Local cPathInServer	:= "\spool\"
	Local cMsg			:= ""
	Local cSession		:= GetPrinterSession()
	Local aDevice		:= {}
	Local lOk			:= .T.
	Local lVal			:= .T.

	Private oFont6  := TFont():New('Arial',,6 ,.T.)
	Private oFont6n := TFont():New('Arial',,6 ,.T.,.T.)
	Private oPrint  := Nil
	Private oSetup  := Nil

	Private nLin    := 0
	Private nCol	:= 0
	Private nLinBar := 0
	Private nColBar := 0

	Private aExec   := { .F.,"" }

	If FunName() != "ACDV025"
		lVal := Pergunte(cPerg,.T.)
	EndIf

	If lVal

		aExec := R006Area(cOp, cProd, cOper) // Retorna a area da query

		If aExec[1]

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

					Processa( {|| lOk := R006Exec() }, "Imprimindo etiqueta" ,"Aguarde...." )

				If lOk
					oPrint:Preview() // Abre preview do PDF
				EndIf

			EndIf

			FreeObj( oPrint )
			FreeObj( oSetup )
			oPrint   := Nil
			oSetup   := Nil

		Else

			cMsg := "Não há etiqueta a ser impressa." + CRLF + CRLF
			cMsg += "Verifique os parâmetros de impressão e execute novamente a rotina."

			Aviso("Atenção!",cMsg,{"Ok"},1)

		EndIf

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R006Area ³ Autor ³William Gasparetto     ³ Data ³16/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta a area da query                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R006Area()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1:[1] Retorno logico se ha dados na query               ³±±
±±³          ³      [2] Area Temporaria da query                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R006Area(cOp, cProd, cOper)

	Local aRet		:= {.F.,""}
	Local cQuery		:= ""
	Local cAliasTmp	:= GetNextAlias()

	Local cPar01		:=""
	Local cPar02		:=""
	Local cPar03		:=""
	Local cPar04		:=""
	Local cPar05		:=""
	Local cPar06		:=""

	If FunName() == "ACDV025"

		cPar01 := cOp
		cPar02 := cOp
		cPar04 := dToS(dDatabase)
		cPar05 := cProd
		cPar06 := cProd

	Else

		cPar01 := MV_PAR01
		cPar02 := MV_PAR02
		cPar03 := dToS(MV_PAR03)
		cPar04 := dToS(MV_PAR04)
		cPar05 := MV_PAR05
		cPar06 := MV_PAR06

	EndIf

	cQuery := "     SELECT SH6.H6_PRODUTO,"
	cQuery += "            SB1.B1_DESC,"
	cQuery += "            SB1.B1_CODBAR,"
	cQuery += "            SB1.B1_MODETIQ,"
	cQuery += "            SH6.H6_QTDPROD,"
	cQuery += "            SH6.H6_LOTECTL,"
	cQuery += "            SH6.H6_OP"
	cQuery += "       FROM " + RetSqlName("SH6") + " SH6,"
	cQuery += "			"+ RetSqlName("SB1") + " SB1"
	cQuery += "         WHERE SH6.H6_PRODUTO  = SB1.B1_COD"
	cQuery += "        AND SH6.H6_FILIAL   = '" + xFilial("SH6") + "'"
	cQuery += "        AND SH6.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SB1.B1_FILIAL   = '" + xFilial("SB1") + "'"
	cQuery += "        AND SB1.D_E_L_E_T_ <> '*'"

	cQuery += "  AND SH6.H6_OP BETWEEN '" + cPar01 + "' AND '" + cPar02 + "'"

	If FunName() != "ACDV025"
   		cQuery += "        AND SH6.H6_DATAINI >= " + cPar03
	Else
		cQuery += "        AND SH6.H6_OPERAC = " + cOper
	EndIf

	cQuery += "        AND SH6.H6_DATAFIN <= " + cPar04
	cQuery += "  AND SH6.H6_PRODUTO BETWEEN '" + cPar05 + "' AND '" + cPar06 + "'"

	cQuery += "   ORDER BY SH6.H6_OP"
	cQuery := ChangeQuery( cQuery )

	memowrite ("cprova\KLLR006.SQL", cQuery )

	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T. )

	dbSelectArea( cAliasTmp )
	( cAliasTmp )->( dbGoTop() )

	If ( cAliasTmp )->( !EoF() )

		aRet[1] := .T.
		aRet[2] := cAliasTmp

	EndIf

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R006Exec ³ Autor ³William Gasparetto     ³ Data ³16/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a rotina de impressao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R006Exec()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Retorno logico da execucao da rotina                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R006Exec()

	Local cAliasTmp	:= aExec[2]
	Local lRet		:= .T.
	Local nLoop		:= 0
	Local nCont		:= 0

	While(( cAliasTmp )->( !EoF() ))

		If(( cAliasTmp )->B1_MODETIQ == '2')
			nLoop := ( cAliasTmp )->H6_QTDPROD
		Else
			nLoop := 1
		EndIf

		For nCont := 1 To nLoop

			If (( cAliasTmp )->( !EoF() ))

				nLin 	:= 018
				nCol	:= 012
				nLinBar := 4.11
				nColBar := 2.2

				oPrint:StartPage()

				R006Imp( ( cAliasTmp )->H6_PRODUTO,;
						  ( cAliasTmp )->B1_DESC,;
						  ( cAliasTmp )->H6_LOTECTL,;
						  ( cAliasTmp )->B1_CODBAR )

				oPrint:EndPage()

			Else
				lRet := .F.
			EndIf

		Next

		( cAliasTmp )->( dbSkip() )
	EndDo

	( cAliasTmp )->( dbCloseArea() )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R006Imp  ³ Autor ³William Gasparetto     ³ Data ³16/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime as informacoes a serem impressas na etiqueta        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R006Imp(ExpC1, ExpC2, ExpC3, ExpC4)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Produto                                    ³±±
±±³          ³ExpC2: Descricao do Produto                                 ³±±
±±³          ³ExpC3: Lote do Produto                                      ³±±
±±³          ³ExpC4: Codigo de Barras do Produto                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R006Imp( cCodProd, cDescProd, cLoteProd, cCodBar )

	nLin 	 	+= 0
	nCol		+= 020
	nLinBar 	+= 0
	nColBar 	+= 001.7

   	oPrint:Say( nLin	, nCol		, "COD. PRODUTO: "		, oFont6n )
  	oPrint:Say( nLin	, nCol+060 	, AllTrim(cCodProd)		, oFont6n)

 	oPrint:Say( nLin+7	, nCol 		, "DESCRICAO: "			, oFont6n )
  	oPrint:Say( nLin+7	, nCol+060 	, SubStr(AllTrim(cDescProd),1,24)	, oFont6n)

	//-- Cod. Barras
  	oPrint:Say( nLin+20	, nCol 		, "CODIGO: " + AllTrim(cCodBar)	, oFont6n )
	oPrint:FwMsBar("CODE128", nLinBar-0.8,nColBar-1,AllTrim(cCodBar)   ,oPrint,.F.,,,,0.7, , , , .F. )

 	oPrint:Say( nLin+55	, nCol		, "LOTE: " + AllTrim(cLoteProd)	, oFont6n )
	oPrint:FwMsBar("CODE128", nLinBar+2.3,nColBar-1,AllTrim(cLoteProd), oPrint,.F.,,,,0.7, , , , .F. )

 	oPrint:Say( nLin+105, nCol		 , "INDUSTRIA BRASILEIRA"	, oFont6n )


Return
