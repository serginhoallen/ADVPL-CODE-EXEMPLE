#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#Include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLR005  ³ Autor ³Leonir Donatti         ³ Data ³14/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Etiqueta de Identificacao de Produdo na Expedição           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_KLLR005()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cNota, cSerie                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico KLL                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function KLLR005(cNota, cSerie)

	Private cPerg			:= PadR("KLLR005",10)
	Private cFilePrint		:= "etiqueta_expedicao_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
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

	If Empty (cNota)

		If Pergunte(cPerg,.T.)

			Private cNota	:= MV_PAR01
			Private cSerie	:= MV_PAR02
			R005Est(cNota, cSerie)

		Else
			Aviso("Atenção!", "Preencha os parametros",{"Ok"},1)
		EndIf

	Else
		R005Est(cNota, cSerie)
	EndIf
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R005Est  ³ Autor ³Leonir Donatti         ³ Data ³14/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta os dados da impressão                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R005Est()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R005Est(cNota, cSerie)

		aExec := R005Area( cNota, cSerie	) // Retorna a area da query

		If aExec[1]

			aAdd(aDevice,"DISCO") // 1
			aAdd(aDevice,"SPOOL") // 2
			aAdd(aDevice,"EMAIL") // 3
			aAdd(aDevice,"EXCEL") // 4
			aAdd(aDevice,"HTML" ) // 5
			aAdd(aDevice,"PDF"  ) // 6

			nLocal       	:= If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
			nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
			cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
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
				WriteProfString( cSession, "LOCAL"			, If(oSetup:GetProperty(PD_DESTINATION) == 1 ,"SERVER"    ,"CLIENT"    ), .T. )
				WriteProfString( cSession, "PRINTTYPE"		, If(oSetup:GetProperty(PD_PRINTTYPE)   == 1 ,"SPOOL"     ,"PDF"       ), .T. )
				WriteProfString( cSession, "ORIENTATION"	, If(oSetup:GetProperty(PD_ORIENTATION) == 1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )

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
±±³Funcao    ³ R005Area ³ Autor ³Leonir Donatti         ³ Data ³14/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta a area da query                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R005Area()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1:[1] Retorno logico se ha dados na query               ³±±
±±³          ³      [2] Area Temporaria da query                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R005Area(cNota, cSerie)

	Local aRet			:= {.F.,""}
	Local cQuery		:= ""
	Local cAliasTmp	:= GetNextAlias()

	cQuery := "            SELECT   SD2.D2_DOC,"
	cQuery += "                     SD2.D2_COD,"
	cQuery += "                     SD2.D2_QUANT,"
	cQuery += "                     SD2.D2_PEDIDO,"
	cQuery += "                     SD2.D2_EMISSAO,"
	cQuery += "                     SA7.A7_CODCLI,"
	cQuery += "                     SF2.F2_VOLUME1,"
	cQuery += "                     SB1.B1_DESC,"
	cQuery += "                     SA1.A1_NOME,"
	cQuery += "                     SA1.A1_END"
	cQuery += "            FROM " + RetSqlName("SD2") + " SD2 "
	cQuery += "            INNER JOIN " + RetSqlName("SB1") + " SB1"
	cQuery += "            ON       SD2.D2_COD = SB1.B1_COD "
	cQuery += "            INNER JOIN " + RetSqlName("SF2") + " SF2 "
	cQuery += "            ON       SD2.D2_DOC = SF2.F2_DOC "
	cQuery += "            INNER JOIN " + RetSqlName("SA1") + " SA1 "
	cQuery += "            ON       SD2.D2_CLIENTE = SA1.A1_COD "
	cQuery += "            INNER JOIN " + RetSqlName("SA7") + " SA7 "
	cQuery += "            ON       SD2.D2_COD = SA7.A7_PRODUTO "
	cQuery += "            WHERE    SD2.D2_FILIAL = '" + xFilial("SD2")  + "'"
	cQuery += "            AND      SD2.D2_DOC = '"    + Alltrim(cNota)  + "' "
	cQuery += "            AND      SD2.D2_SERIE = '"  + Alltrim(cSerie) + "'"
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


	oPrint:Line( nLin+030, nCol+400, nLin+200, nCol+400) // Linha vertical esquerda
	oPrint:Line( nLin+030, nCol+830, nLin+200, nCol+830) // Linha vertical direita

	oPrint:Say( nLin+040, nCol+410, "Destinatário / Receiver ", oFont12 )
	oPrint:Say( nLin+050, nCol+410, AllTrim(cNomeCli), oFont14N )
	oPrint:Say( nLin+060, nCol+410, AllTrim(cEndCli), oFont14N )

	oPrint:Line( nLin+070, nCol+400, nLin+070, nCol+830) // Linha horizontal divide ( destinatário de fornecedor )
	oPrint:Line( nLin+070, nCol+550, nLin+100, nCol+550) // Lina verical divide (fornecedor de endereço fornecedor)

	oPrint:Say( nLin+080, nCol+410, "Fornecedor / Supplier ", oFont12 )
	oPrint:Say( nLin+090, nCol+410, AllTrim(SM0->M0_NOME), oFont14N )

	oPrint:Say( nLin+080, nCol+560, "Endereço Fornecedor / Supplier Address", oFont12 )
	oPrint:Say( nLin+090, nCol+560, AllTrim(SM0->M0_ENDCOB), oFont14N )

	oPrint:Line( nLin+100, nCol+400, nLin+100, nCol+830) // Linha horizontal divide ( fornecedor de referência)

	oPrint:Say( nLin+110, nCol+410, "Referência / Part NBR(P)", oFont12 )
	oPrint:Say( nLin+120, nCol+520, AllTrim(cCodCli), oFont14N )
	oPrint:Say( nLin+120, nCol+660, " KLL (" + AllTrim(cCodDoc) + ")", oFont14N )

	oPrint:Line( nLin+130, nCol+400, nLin+130, nCol+830) // Linha horizontal divide ( referência de quantidade )
	oPrint:Line( nLin+130, nCol+550, nLin+200, nCol+550) // Linha vertical divide ( quantidade de descrição )

	oPrint:Say( nLin+140, nCol+410, "Quantidade / Quantity", oFont12 )
	oPrint:Say( nLin+150, nCol+520, cValToChar(nQuant), oFont14N )

	oPrint:Say( nLin+140, nCol+560, "Descrição / Description", oFont12 )
	oPrint:Say( nLin+150, nCol+560, AllTrim(cDescProd), oFont14N )

	oPrint:Line( nLin+160, nCol+400, nLin+160, nCol+830) // Linha horizontal divide ( quantidade de nº documento)
	oPrint:Line( nLin+160, nCol+620, nLin+200, +nCol+620) // Linha vertical divide ( nº pedido de data )

	oPrint:Say( nLin+170, nCol+410, "Nº Documento / Advice Note", oFont12 )
	oPrint:Say( nLin+185, nCol+410, AllTrim(cNumDoc), oFont26N )

	oPrint:Say( nLin+170, nCol+560, "Nº Pedido", oFont12 )
	oPrint:Say( nLin+185, nCol+560, AllTrim(cPedido), oFont20N )

	oPrint:Say( nLin+170, nCol+630, "Data / Date", oFont12 )
	oPrint:Say( nLin+185, nCol+630, "VOL:" + cValToChar(nQuant) + "/" + cValToChar(nVolume), oFont20N )
	oPrint:Say( nLin+185, nCol+690, DtoC(sToD(dEmissao)), oFont20N )

	oPrint:Line( nLin+200, nCol+400, nLin+200, nCol+830) // Linha horizontal inferior
	oPrint:Say( nLin+210, nCol+650, "Indústria Brasileira", oFont12 )
Return
