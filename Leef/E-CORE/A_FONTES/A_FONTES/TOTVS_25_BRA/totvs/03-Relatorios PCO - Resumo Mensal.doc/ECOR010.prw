#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#Include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOR010  ³ Autor ³Leonir Donatti         ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Relatório PCO - Orçado x Realizado YTD                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_ECOR010()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico E-CORE                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOR010()

	Private cPerg			:= PadR("ECOR010",Len(SX1->X1_GRUPO))
	Private cFilePrint		:= "relatorio_PCO"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cMsg				:= ""
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .T.

	Private oFont14N := TFont():New('Arial',,14,.T.,.T.)
	Private oFont12  := TFont():New('Arial',,12,.T.)
	Private oFont20N:= TFont():New('Arial',,20,.T.,.T.)
	Private oFont26N:= TFont():New('Arial',,26,.T.,.T.)

	Private oPrint  := Nil
	Private oSetup  := Nil

	Private nLin	:= 003
	Private nCol	:= 000

	Private aExec   := { .F.,"" }

	CriaSX1( cPerg )

	If Pergunte(cPerg,.T.)
		R010EXEC ()
	Else
		Aviso("Atenção!", "Preencha os parametros",{"Ok"},1)
	EndIf
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R010EXEC ³ Autor ³Leonir Donatti         ³ Data ³24/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta os dados da impressão                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 	R010EXEC()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R010EXEC( )

		aExec := R010Area( ) // Retorna a area da query

		If aExec[1]

			aAdd(aDevice,"DISCO") // 1
			aAdd(aDevice,"SPOOL") // 2
			aAdd(aDevice,"EMAIL") // 3
			aAdd(aDevice,"EXCEL") // 4
			aAdd(aDevice,"HTML" ) // 5
			aAdd(aDevice,"PDF"  ) // 6

			nLocal       	:= If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
			nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
			cDevice     	:=		GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
			nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

			nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN + PD_DISABLEORIENTATION
			oSetup := FWPrintSetup():New( nFlags , cFilePrint )

			oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
			oSetup:SetPropert(PD_ORIENTATION , 2)
			oSetup:SetPropert(PD_DESTINATION , nLocal)
			oSetup:SetPropert(PD_MARGIN      , {5,5,5,5})
			oSetup:SetPropert(PD_PAPERSIZE   , 2)

			lAdjustToLegacy := .F.
			lDisableSetup   := .T.
			lViewPDF        := .T.
			lPdfAsPng       := .T.

			oPrint := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

			If oSetup:Activate() == PD_OK // PD_OK =1

				// ----------------------------------------------
				// Salva os Parametros no Profile
				// ----------------------------------------------
				//WriteProfString( cSession, "LOCAL"			, If(oSetup:GetProperty(PD_DESTINATION) == 1 ,"SERVER"    ,"CLIENT"    ), .T. )
				//WriteProfString( cSession, "PRINTTYPE"		, If(oSetup:GetProperty(PD_PRINTTYPE)   == 1 ,"SPOOL"     ,"PDF"       ), .T. )
				//WriteProfString( cSession, "ORIENTATION"	, If(oSetup:GetProperty(PD_ORIENTATION) == 1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )

				// ----------------------------------------------
				// Define saida de impressão
				// ----------------------------------------------
				oPrint:SetLandscape()
				oPrint:SetMargin( 10,0,10,0 ) //nEsquerda, nSuperior, nDireita, nInferior

				If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL

					oPrint:SetPaperSize(27)
					oPrint:nDevice := IMP_SPOOL
					// ----------------------------------------------
					// Salva impressora selecionada
					// ----------------------------------------------
					fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
					oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]

				ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF

					oPrint:SetPaperSize(0, 100, 200)
					oPrint:nDevice := IMP_PDF
					// ----------------------------------------------
					// Define para salvar o PDF
					// ----------------------------------------------
					oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]

				EndIf

				Processa( {|| lOk := R005Exec() }, "Aguarde! ","Imprimindo etiqueta")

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

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R010Area ³ Autor ³Leonir Donatti         ³ Data ³24/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta a area da query                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R010Area()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1:[1] Retorno logico se ha dados na query               ³±±
±±³          ³      [2] Area Temporaria da query                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R010Area()

	Local aRet			:= {.F.,""}
	Local cQuery		:= ""
	Local cAliasTmp	:= GetNextAlias()

	cQuery := "            SELECT   AK5.AK5_CODIGO,"
	cQuery += "                     AK5.AK5_DESCRI,"
	cQuery += "                     AKD.AKD_CO,"
	cQuery += "                     AKD.AKD_VALOR1,"
	cQuery += "                     AKD.AKD_DATA,"
	cQuery += "                     AKD.AKD_TPSALDO"
	cQuery += "            FROM " + RetSqlName("AK5") + " AK5 "
	cQuery += "            INNER JOIN " + RetSqlName("AKD") + " AKD"
	cQuery += "            ON       AK5.AK5_CODIGO = AKD.AKD_CO "
	cQuery += "            WHERE    AKD.AKD_FILIAL = '" + xFilial("AKD")  + "'"
	cQuery += "            AND      AKD.AKD_DATA = '"    + MV_PAR01 + "' "
	cQuery += "            AND      AKD.AKD_CO = '"  + Alltrim(cSerie) + "'"
	cQuery += "            AND      SD2.D_E_L_E_T_ <> '*'"
	cQuery += "            AND      SB1.D_E_L_E_T_ <> '*'"
	cQuery += "            AND      SA7.D_E_L_E_T_ <> '*'"
	cQuery += "            AND      SF2.D_E_L_E_T_ <> '*'"
	cQuery += "            AND      SA1.D_E_L_E_T_ <> '*'"
	cQuery += "            ORDER BY SD2.D2_DOC"
	cQuery := ChangeQuery( cQuery )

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
±±³Funcao    ³ R005Exec ³ Autor ³Leonir Donatti         ³ Data ³14/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a rotina de impressao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R005Exec()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Retorno logico da execucao da rotina                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R005Exec()

	Local cAliasTmp	:= aExec[2]
	Local lRet		:= .T.

	While ( cAliasTmp )->( !EoF() )

		oPrint:StartPage()

		R005Imp( 	( cAliasTmp )->A1_NOME,;
		  			( cAliasTmp )->A1_END,;
		  			( cAliasTmp )->A7_CODCLI,;
		  			( cAliasTmp )->D2_QUANT,;
		  			( cAliasTmp )->B1_DESC,;
		 			( cAliasTmp )->D2_DOC,;
		 			( cAliasTmp )->D2_PEDIDO,;
		  			( cAliasTmp )->F2_VOLUME1,;
		  			( cAliasTMP )->D2_COD,;
		  			( cAliasTmp )->D2_EMISSAO )

		oPrint:EndPage()
		( cAliasTmp )->( dbSkip() )

	EndDo

		( cAliasTmp )->( dbCloseArea() )

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R005Imp  ³ Autor ³Leonir Donatti         ³ Data ³14/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime as informacoes na etiqueta                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R005Imp(cNomeCli, cEndCli, cCodCli, nQuant, cDescProd       ³±±
±±³          ³cNumDoc, cPedido, nVolume, cCodDoc, dEmissao )              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cNomeCli: Nome Destinatário; cEndCli: Endereço Destinatário ³±±
±±³          ³cCodCli: Código Produto/Cliente; nQuant: Quantidade Produto ³±±
±±³          ³cDescProd: Descrição Produto; cNumDoc: Nº Nota Fiscal       ³±±
±±³          ³cPedido: Nº Pedido Venda; nVolume: Nº Volumes;              ³±±
±±³          ³cCodDoc: Código do Produto; nEmissão: Data Emissão NF;      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R005Imp( cNomeCli, cEndCli, cCodCli, nQuant, cDescProd, cNumDoc, cPedido, nVolume, cCodDoc, dEmissao )

	dbSelectArea("SM0")
	dbSeek( cEmpAnt + cFilAnt )

	oPrint:Line( nLin+040, nCol+400, nLin+200, nCol+400) // Linha vertical esquerda
	oPrint:Line( nLin+040, nCol+830, nLin+200, nCol+830) // Linha vertical direita

	oPrint:Say( nLin+050, nCol+410, "Destinatário / Receiver ", oFont12 )
	oPrint:Say( nLin+060, nCol+410, AllTrim(cNomeCli), oFont14N )
	oPrint:Say( nLin+070, nCol+410, AllTrim(cEndCli), oFont14N )

	oPrint:Line( nLin+080, nCol+400, nLin+080, nCol+830) // Linha horizontal divide ( destinatário de fornecedor )
	oPrint:Line( nLin+080, nCol+550, nLin+110, nCol+500) // Lina verical divide (fornecedor de endereço fornecedor)

	oPrint:Say( nLin+090, nCol+410, "Fornecedor / Supplier ", oFont12 )
	oPrint:Say( nLin+100, nCol+410, AllTrim(SM0->M0_NOME), oFont14N )

	oPrint:Say( nLin+090, nCol+560, "Endereço Fornecedor / Supplier Address", oFont12 )
	oPrint:Say( nLin+100, nCol+560, AllTrim(SM0->M0_ENDCOB), oFont14N )

	oPrint:Line( nLin+110, nCol+400, nLin+110, nCol+830) // Linha horizontal divide ( fornecedor de referência)

	oPrint:Say( nLin+120, nCol+410, "Referência / Part NBR(P)", oFont12 )
	oPrint:Say( nLin+130, nCol+520, AllTrim(cCodCli), oFont14N )
	oPrint:Say( nLin+130, nCol+660, " KLL (" + AllTrim(cCodDoc) + ")", oFont14N )

	oPrint:Line( nLin+140, nCol+400, nLin+140, nCol+830) // Linha horizontal divide ( referência de quantidade )
	oPrint:Line( nLin+140, nCol+550, nLin+200, nCol+550) // Linha vertical divide ( quantidade de descrição )

	oPrint:Say( nLin+150, nCol+410, "Quantidade / Quantity", oFont12 )
	oPrint:Say( nLin+160, nCol+520, cValToChar(nQuant), oFont14N )

	oPrint:Say( nLin+150, nCol+560, "Descrição / Description", oFont12 )
	oPrint:Say( nLin+160, nCol+560, AllTrim(cDescProd), oFont14N )

	oPrint:Line( nLin+170, nCol+400, nLin+170, nCol+830) // Linha horizontal divide ( quantidade de nº documento)
	oPrint:Line( nLin+170, nCol+640, nLin+200, +nCol+640) // Linha vertical divide ( nº pedido de data )

	oPrint:Say( nLin+180, nCol+410, "Nº Documento / Advice Note", oFont12 )
	oPrint:Say( nLin+190, nCol+410, AllTrim(cNumDoc), oFont26N )

	oPrint:Say( nLin+180, nCol+560, "Nº Pedido", oFont12 )
	oPrint:Say( nLin+190, nCol+560, AllTrim(cPedido), oFont20N )

	oPrint:Say( nLin+180, nCol+650, "Data / Date", oFont12 )
	oPrint:Say( nLin+190, nCol+650, "VOL:" + cValToChar(nQuant) + "/" + cValToChar(nVolume), oFont20N )
	oPrint:Say( nLin+190, nCol+720, DtoC(sToD(dEmissao)), oFont20N )

	oPrint:Line( nLin+200, nCol+400, nLin+200, nCol+830) // Linha horizontal inferior
	oPrint:Say( nLin+210, nCol+650, "Indústria Brasileira", oFont12 )
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaSx1   ³ Autor ³Leonir Donatti         ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criacao do grupo de perguntas                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CriaSx1(ExpC1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSx1( cPerg )

	Local aP      := {}
	Local aHelp   := {}
	Local nI      := 0
	Local cSeq    := ""
	Local cMvCh   := ""
	Local cMvPar  := ""

	//			Texto Pergunta	       					Tipo 					Tam 					Dec						G=get ou C=Choice  	Val		F3		Def01	Def02	Def03	Def04	Def05
	aAdd( aP,{	"Data Referência (mês/ano)?",			"C",					6,						00,						"G",				"",		"",		"",		"",		"",		"",		""})
	aAdd( aP,{	"Conta Orçamentária de?"	,			TamSX3("AKD_CO")[3],	TamSX3("AKD_CO")[1]		,TamSX3("AKD_CO")[2],	"G",				"",		"AK5",	"",		"",		"",		"",		""})
	aAdd( aP,{	"Conta Orçamentária até?"	,			TamSX3("AKD_CO")[3],	TamSX3("AKD_CO")[1]		,TamSX3("AKD_CO")[2],	"G",				"",		"AK5",	"",		"",		"",		"",		""})
	aAdd( aP,{	"Centro de Custo de?"		, 			TamSX3("AKD_CC")[3],	TamSX3("AKD_CC")[1]		,TamSX3("AKD_CC")[2],	"G",				"",		"CTT",		   "",		 "",		"",		"",		""})
 	aAdd( aP,{	"Centro de Custo até?"		, 			TamSX3("AKD_CC")[3],	TamSX3("AKD_CC")[1]		,TamSX3("AKD_CC")[2],	"G",				"",		"CTT",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Item Contábil de?"			, 			TamSX3("AKD_ITCTB")[3],	TamSX3("AKD_ITCTB")[1]	,TamSX3("AKD_ITCTB")[2],	"G",				"",		"CTD",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Item Contábil até?"		, 			TamSX3("AKD_ITCTB")[3],	TamSX3("AKD_ITCTB")[1]	,TamSX3("AKD_ITCTB")[2],	"G",				"",		"CTD",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Region de?"				, 			TamSX3("AKD_EC06")[3],	TamSX3("AKD_EC06")[1]	,TamSX3("AKD_EC06")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Region até?"				, 			TamSX3("AKD_EC06")[3],	TamSX3("AKD_EC06")[1]	,TamSX3("AKD_EC06")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Role de?"					, 			TamSX3("AKD_EC07")[3],	TamSX3("AKD_EC07")[1]	,TamSX3("AKD_EC07")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Role até?"					, 			TamSX3("AKD_EC07")[3],	TamSX3("AKD_EC07")[1]	,TamSX3("AKD_EC07")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Employee de?"				, 			TamSX3("AKD_EC08")[3],	TamSX3("AKD_EC08")[1]	,TamSX3("AKD_EC08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Employee até?"				, 			TamSX3("AKD_EC08")[3],	TamSX3("AKD_EC08")[1]	,TamSX3("AKD_EC08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Account ID de?"			, 			TamSX3("AKD_EC08")[3],	TamSX3("AKD_EC08")[1]	,TamSX3("AKD_EC08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Account ID até?"			, 			TamSX3("AKD_EC08")[3],	TamSX3("AKD_EC08")[1]	,TamSX3("AKD_EC08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Planilha Orçamentária?"	, 			TamSX3("AKD_CODPLA")[3],TamSX3("AKD_CODPLA")[1]	,TamSX3("AKD_CODPLA")[2],"G",				"",		"AK1",		   "",		 "",		"",		"",		""})
    
    //           012345678912345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
    //                    1         2         3         4         5         6         7         8         9        10        11        12
	aAdd( aHelp,{"Mês e Ano "})  										// MV_PAR01
	aAdd( aHelp,{"Conta Orçamentária de? "})							// MV_PAR02
	aAdd( aHelp,{"Conta Orçamentária até? "})  							// MV_PAR03
	aAdd( aHelp,{"Informe o código do centro de custo inicial? "})		// MV_PAR04
	aAdd( aHelp,{"Informe o código do centro de custo final? "}) 		// MV_PAR05 
	aAdd( aHelp,{"Informe o item contábil inicial? "})			 		// MV_PAR06 
	aAdd( aHelp,{"Informe o item contábil final? "})			 		// MV_PAR07 
	aAdd( aHelp,{"Informe region inicial? "})					 		// MV_PAR08
	aAdd( aHelp,{"Informe region final? "})						 		// MV_PAR09	
	aAdd( aHelp,{"Informe role inicial? "})						 		// MV_PAR10
	aAdd( aHelp,{"Informe role final? "})						 		// MV_PAR11
	aAdd( aHelp,{"Informe employee inicial? "})					 		// MV_PAR12
	aAdd( aHelp,{"Informe employee final? "})					 		// MV_PAR13
	aAdd( aHelp,{"Informe Account ID inicial? "})				 		// MV_PAR14
	aAdd( aHelp,{"Informe Account ID final? "})					 		// MV_PAR15
	aAdd( aHelp,{"Informe planilha orçamentária? "})					// MV_PAR16
	
	For nI := 1 To Len( aP )

		cSeq	:= StrZero( nI,2,0 )
		cMvPar	:= "mv_par" + cSeq
		cMvCh	:= "mv_ch" + IiF( nI<=9,Chr(nI+48),Chr(nI+87) )

		PutSx1(cPerg,;
		cSeq,;
		aP[nI,1],aP[nI,1],aP[nI,1],;
		cMvCh,;
		aP[nI,2],;
		aP[nI,3],;
		aP[nI,4],;
		1,;
		aP[nI,5],;
		aP[nI,6],;
		aP[nI,7],;
		"",;
		"",;
		cMvPar,;
		aP[nI,8],aP[nI,8],aP[nI,8],;
		"",;
		aP[nI,9],aP[nI,9],aP[nI,9],;
		aP[nI,10],aP[nI,10],aP[nI,10],;
		aP[nI,11],aP[nI,11],aP[nI,11],;
		aP[nI,12],aP[nI,12],aP[nI,12],;
		aHelp[nI],;
		{},;
		{},;
		"")

	Next nI

Return
