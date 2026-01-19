#Include 'Totvs.ch'
#Include 'RPTDEF.CH'
#Include 'FwPrintSetup.ch'

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ECOR050   ³ Autor ³Gregory Araujo         ³ Data ³21/07/2015³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³Relatório E-CORE                                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ECOR050()                                                   ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³                                                            ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³Nenhum                                                      ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ Uso      ³Especifico E-CORE                                          ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³   MODELO3                                        ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
#define nIniTotal  525  //425  592 manter sempre 55 de diferença
#define nFimTotal  580  //480  647
User Function ECOR050(lAuto)

//Variáveis de uso no código
	Local cPerg	   		:= PadR( "ECOR050", Len(SX1->X1_GRUPO) )
//	Local nTotal		:= 0
//	Local nColu	   		:= 0
	Local cQuery		:= ""

//Variáveis para PARÂMETROS
	Local cNumIni	:= ""
	Local cNumFim	:= ""
	Local cSerieIni	:= ""
	Local cSerieFim	:= ""
	Local cCliIni	:= ""
	Local cLjIni	:= ""
	Local cCliFim	:= ""
	Local cLjFim	:= ""
	Local nTax := 0
	Local dDataIni
	Local dDataFin

//Variáveis específicas da ROTINA
	Local cProf     := ""
	Local cQuant    := ""
	Local cRate     := ""
	Local cAmount   := ""
	Local cPed		:= ""
	Local cItem		:= ""
	Local cSubTotal := 0
	Local aCabInfo	:= {}
	Local nQuant    := 0
	Local nRate     := 0
	Local nAmount   := 0
	Local nSubTotal := 0
	Local nSubDesc  :=0
//Variáveis de controle do FWMSPRINTER
	Local cFilePrint   	:= "invoice3"+ DtoS(MsDate())+StrTran(Time(),":","")
	Local cSession     	:= GetPrinterSession()
	Local cSimbM        := iif(cEmpAnt='02','$','')  // Adicionado por Assis, (Podendo usar o MV_SIMB1 SIMB2 ...)
	Local aDevice      	:= {}
	Local lPode			:= .F.
	local lPergOk		:= .F.
	Local lPrev410      := .F.
	local  nKK  := 0
	local nTotPag := 1
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	// Local cPasta :='\SPOOL\'
	Local cPasta := '\SPOOL\



	Default lAuto := .F.
	Private cAlias1		:= GetNextAlias()
	Private cDoc      := ""

	Private lEnvAutI   := 	SUPERGETMV("EC_ENVAUTI",.F.,.F.) //Envio automatico das Invoices
	Private nLinha		:= 130 // Linha inicial para a impressao dos itens
	Private oFontHdEmp	:= TFont():New("Arial", , 11, , .T., , , , , .F. )
	Private oFontEmp	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontBox	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
	Private oFontHdIt	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontItem	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
	Private oFontTot	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFont12		:= TFont():New("Arial", , 12, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oPrint

	//### Bloco para tratamento do Json (item da invoice gravado no campo C6_JSON)  05/12/2023
	Private aJsonCmp:= {}
	JsonCmp:= {}
	AADD(aJsonCmp,{'cloudSiteHostname','','Site Address:'})
	AADD(aJsonCmp,{'cloudSiteUrl','','Site Address:'})
	AADD(aJsonCmp,{'supportEntitlementNumber','','Support Entitlement Number:'})
	AADD(aJsonCmp,{'entitlementNumber','','Entitlement Number:'})
	AADD(aJsonCmp,{'description','',''})
	AADD(aJsonCmp,{'licensedTo','','Name of Client:'})
	AADD(aJsonCmp,{'startDate','','Billing Period:'})
	AADD(aJsonCmp,{'endDate','',''})
	//### Bloco para tratamento do Json (item da invoice gravado no campo C6_JSON)  05/12/2023

	aAdd(aDevice,"DISCO") // 1
	aAdd(aDevice,"SPOOL") // 2
	aAdd(aDevice,"EMAIL") // 3
	aAdd(aDevice,"EXCEL") // 4
	aAdd(aDevice,"HTML" ) // 5
	aAdd(aDevice,"PDF"  ) // 6

	nLocal       	:= If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
	nOrientation	:= If(GetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
	cDevice     	:= GetProfString(cSession,"PRINTTYPE","SPOOL",.T.)
	nPrintType    	:= aScan(aDevice,{|x| x == cDevice })


	R050SX1(cPerg)//Cria as perguntas do Relatorio
	if !(lAuto)
		if (FWIsInCallStack("MATA410"))
			lPergOk := Pergunte( cPerg, .F. )
			MV_PAR01:=SF2->F2_DOC
			MV_PAR02:=SF2->F2_DOC
			MV_PAR03:=SF2->F2_SERIE
			MV_PAR04:=SF2->F2_SERIE
			MV_PAR05:=SF2->F2_CLIENTE
			MV_PAR06:=SF2->F2_LOJA
			MV_PAR07:=SF2->F2_CLIENTE
			MV_PAR08:=SF2->F2_LOJA
			MV_PAR09:=SF2->F2_EMISSAO
			MV_PAR10:=SF2->F2_EMISSAO
			lPergOk:=.T.
			lPrev410 := .T.
		else
			lPergOk := Pergunte( cPerg, .T. )
		endif
	else
		lPergOk := Pergunte( cPerg, .F. )
		MV_PAR01:=SF2->F2_DOC
		MV_PAR02:=SF2->F2_DOC
		MV_PAR03:=SF2->F2_SERIE
		MV_PAR04:=SF2->F2_SERIE
		MV_PAR05:=SF2->F2_CLIENTE
		MV_PAR06:=SF2->F2_LOJA
		MV_PAR07:=SF2->F2_CLIENTE
		MV_PAR08:=SF2->F2_LOJA
		MV_PAR09:=SF2->F2_EMISSAO
		MV_PAR10:=SF2->F2_EMISSAO
		lPergOk:=.T.
	endif
	If lPergOk
		cNumIni		:= MV_PAR01
		cNumFim		:= MV_PAR02
		cSerieIni	:= MV_PAR03
		cSerieFim	:= MV_PAR04
		cCliIni		:= MV_PAR05
		cLjIni		:= MV_PAR06
		cCliFim		:= MV_PAR07
		cLjFim		:= MV_PAR08
		dDataIni	:= MV_PAR09
		dDataFin	:= MV_PAR10
		lAdjustToLegacy := .F.
		lDisableSetup := .T.
		lPDFAsPNG := .F.
		lRaw := .T.
		lServer := .F.
		lTReport := .F.
		lViewPDF := .F.
		oPrint := FWMsPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , iif(lHTML,'',cPasta) , lDisableSetup , , @oPrint , , , lPdfAsPng , , lViewPDF )
		oPrint:SetFont(oFont)
		oPrint:SetResolution(78)
		oPrint:SetPortrait()
		oPrint:SetPaperSize(DMPAPER_A4)
		oPrint:SetMargin(0,0,0,0)

		oPrint:nDevice := IMP_PDF
		// Define para salvar o PDF
		oPrint:cPathPDF :='\SPOOL\'
		if lAuto
			lPode:=.t.
		endif
		cQuery := " SELECT SD2.D2_COD,"
		cQuery += "        SD2.D2_DOC,"
		cQuery += "        SD2.D2_SERIE,"
		cQuery += "        SUM(C6_QTDVEN) AS QUANT,"
		cQuery += "        C6_PRCVEN+C6_VALDESC D2_PRCVEN,"
		cQuery += "        SUM((C6_PRCVEN*D2_QUANT)+C6_VALDESC+D2_VALIMP1) AS TOTAL,"
		cQuery += "        SUM(C6_VALDESC) D2_VALDESC,"
		cQuery += "        0  D2_VALIMP1,"
		cQuery += "        SD2.D2_EMISSAO,"
		cQuery += "        SD2.D2_CLIENTE,"
		cQuery += "        SD2.D2_LOJA,"
		cQuery += "        C6_DESCRI B1_DESC,"
		cQuery += "        D2_ITEMPV,"
		cQuery += "        D2_TES "
		cQuery += "       FROM "+RetSQLName("SD2")+" SD2 "

		cQuery += " INNER JOIN "+RetSQLName("SF2")+" SF2 "
		cQuery += "    ON SD2.D2_DOC     =  SF2.F2_DOC"
		cQuery += "   AND SD2.D2_SERIE   =  SF2.F2_SERIE"
		cQuery += "   AND SD2.D2_CLIENTE =  SF2.F2_CLIENTE"
		cQuery += "   AND SD2.D2_LOJA    =  SF2.F2_LOJA"
		cQuery += "   AND SD2.D2_EMISSAO =  SF2.F2_EMISSAO"

		cQuery += " INNER JOIN "+RetSQLName("SB1")+" SB1 " //Produtos
		cQuery += "    ON SB1.B1_COD     =  SD2.D2_COD "

		cQuery += " INNER JOIN "+RetSQLName("SA1")+" SA1 " //Cliente
		cQuery += "    ON SA1.A1_COD     =  SD2.D2_CLIENTE "
		cQuery += "   AND SA1.A1_LOJA    =  SD2.D2_LOJA "

		cQuery += " INNER JOIN "+RetSqlName("SC6")+" SC6 " //Pedidos
		cQuery += "    ON SD2.D2_PEDIDO  =  SC6.C6_NUM "
		cQuery += "   AND SD2.D2_ITEMPV  =  SC6.C6_ITEM "

		cQuery += " WHERE SD2.D2_FILIAL  =  '" + xFilial("SD2")+"'"
		cQuery += "   AND SD2.D_E_L_E_T_ <> '*'"
		cQuery += "   AND SF2.F2_FILIAL  =  '" + xFilial("SF2")+"'"
		cQuery += "   AND SF2.D_E_L_E_T_ <> '*'"
		cQuery += "   AND SB1.B1_FILIAL  =  '" + xFilial("SB1")+"'"
		cQuery += "   AND SB1.D_E_L_E_T_ <> '*' "
		cQuery += "   AND SC6.C6_FILIAL  =  '" + xFilial("SC6")+"'"
		cQuery += "   AND SC6.D_E_L_E_T_ <> '*' "
		cQuery += "   AND SA1.A1_FILIAL  =  '" + xFilial("SA1")+"'"
		cQuery += "   AND SA1.D_E_L_E_T_ <> '*'"
		cQuery += "   AND SA1.A1_MSBLQL  <> '1'" //Filtro de clientes bloqueados

		cQuery += "   AND SD2.D2_DOC     >= '" + cNumIni	+ "' "
		cQuery += "   AND SD2.D2_DOC     <= '" + cNumFim	+ "' "

		cQuery += "   AND SD2.D2_SERIE   >= '" + cSerieIni	+ "' "
		cQuery += "   AND SD2.D2_SERIE   <= '" + cSerieFim	+ "' "

		cQuery += "   AND SD2.D2_CLIENTE >= '" + cCliIni	+ "' "
		cQuery += "   AND SD2.D2_LOJA    >= '" + cLjIni	+ "' "
		cQuery += "   AND SD2.D2_CLIENTE <= '" + cCliFim	+ "' "
		cQuery += "   AND SD2.D2_LOJA    <= '" + cLjFim	+ "' "

		cQuery += "   AND SD2.D2_EMISSAO >= '" + DtoS(dDataIni)	+ "' "
		cQuery += "   AND SD2.D2_EMISSAO <= '" + DtoS(dDataFin)	+ "' "

		cQuery += "   GROUP BY C6_ITEM, "
		cQuery += "   		   SD2.D2_COD,"
		cQuery += "            SD2.D2_DOC,D2_ITEMPV,"
		cQuery += "            SD2.D2_SERIE,"
		cQuery += "            C6_PRCVEN,"
		cQuery += "            SD2.D2_EMISSAO,"
		cQuery += "            SD2.D2_CLIENTE,"
		cQuery += "            SD2.D2_LOJA,"
		cQuery += "            C6_VALDESC,"
		cQuery += "            C6_DESCRI,"
		cQuery += "            D2_ITEMPV,"
		cQuery += "            D2_TES"
		cQuery += " ORDER BY D2_DOC, D2_ITEMPV, C6_DESCRI "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ), cAlias1,.F.,.T. )
		( cAlias1 )->( DbGotop() )
		If ( cAlias1 )->( !EOF() )

			While ( cAlias1 )->( !EOF() )
				nREcno:= (cAlias1 )-> (Recno())
				cDoc := ( cAlias1 )->D2_DOC
				nTotPag:=clPG(oPrint:nVertRes())
				aCabInfo := {}
				nSubTotal := 0
				nSubDesc  :=0
				nTax := 0
				//Date Box
				aAdd(aCabInfo, ( cAlias1 )->D2_EMISSAO)	//Date		- 1

				dbSelectArea("SE1") //Busca pela data de vencimento
				dbSetOrder(1)       // E1_FILIAL + E1_PREFIXO + E1_NUM
				dbSeek(xFilial("SE1") + ( cAlias1 )->D2_SERIE + ( cAlias1 )->D2_DOC)
				aAdd(aCabInfo, SE1->E1_VENCREA)	//Due Date	- 2

				//Bill Box
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek( xFilial("SA1") + ( cAlias1 )->D2_CLIENTE +  ( cAlias1 )->D2_LOJA )
				aAdd(aCabInfo, SA1->A1_NOME)//Bunge 	- 3
				aAdd(aCabInfo, SA1->A1_END)	//Rua		- 4
				aAdd(aCabInfo, SA1->A1_MUN)	//Municipio	- 5
				aAdd(aCabInfo, SA1->A1_EST)	//Estado	- 6
				aAdd(aCabInfo, SA1->A1_CEP)	//CEP		- 7
				aAdd(aCabInfo, SA1->A1_CABINV)	//Route To	- 8		cCab := SA1->A1_CABINV


				//Invoice Info
				aAdd(aCabInfo, ( cAlias1 )->D2_DOC)		//Invoice number	- 9
				dbSelectArea("SD2")
				dbSetOrder(3)
				dbSeek(xFilial("SD2") + ( cAlias1 )->D2_DOC+( cAlias1 )->D2_SERIE+;
					( cAlias1 )->D2_CLIENTE+( cAlias1 )->D2_LOJA)
				cPed := SD2->D2_PEDIDO
				cItem:= ( cAlias1 )->D2_ITEMPV
				nTax := RetTax(( cAlias1 )->D2_TES)

				dbSelectArea("SC6")
				dbSetOrder(1)
				dbSeek(xFilial("SC6") + cPed + cItem ) //FILIAL+NUMERO+ITEM
				If !Empty(SC6->C6_DTAINI)
					aAdd(aCabInfo, SC6->C6_DTAINI)	//Start Period		- 10
					aAdd(aCabInfo, SC6->C6_DTAFIM)	//End Period		- 11
				Else
					aAdd(aCabInfo, "")	//Start Period		- 10
					aAdd(aCabInfo, "")	//End Period		- 11
				End
				// carrendo daods para a Variavel cC6Json  com o conteudpo do campo C6_JSON

				nPagina:=1
				// nTotPag:=1

				R001CABEC(aCabInfo,nTotPag) //Funcao para nova pagina de relatorio
				nItem:=0
				While ( cAlias1 )->D2_DOC == cDoc


					//  ASSIS 04/12/2023
					cItem:= ( cAlias1 )->D2_ITEMPV
					cC6Json:=''
					SC6->(dbSetOrder(1))
					if SC6->(dbSeek(xFilial("SC6") + cPed + cItem )) //FILIAL+NUMERO+ITEM
						// carrendo daods para a Variavel cC6Json  com o conteudpo do campo C6_JSON
						if SC6->(fieldPos("C6_JSON")) > 0
							cC6Json:=SC6->C6_JSON
						endif
					endif
					nItem++
					//  ASSIS 04/12/2023
					cProf		:=	alltrim(( cAlias1	)->B1_DESC)

					// ADICIONADO BLOCO de Leitura do Json (C6_JSON)  - ASSIS em 04/12/2023
					nProf := 0
					for nKK := 1 to len(aJsonCmp)
						aJsonCmp[nKK,2]:= ''
					nEXT
					if !Empty(cC6Json)
						ojC6Json:=  JsonObject():New()
						cError  := ojC6Json:FromJson(cC6Json)
						IF Empty(cError)
							for nKK := 1 to len(aJsonCmp)
								cTmpCmp := aJsonCmp[nKK,1]
								if (ojC6Json:HasProperty(cTmpCmp))
									aJsonCmp[nKK,2]:= ojC6Json[cTmpCmp]
								endif
							nEXT
							FreeObj(ojC6Json)
							nProf := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'description' } )
							if nProf > 0
								cProf := alltrim(aJsonCmp[nProf,2])
								aJsonCmp[nProf,2]:= ''
							endif
							nPSD := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'startDate' } )
							nPED := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'endDate' } )
							cVarBilD := ''
							if nPSD > 0
								aDateTime := FwDateTimeToLocal(aJsonCmp[nPSD,2])
								cVarBilD := CMonth( aDateTime[1] )+'-'+alltrim(cvaltochar(day(aDateTime[1])))+'-'+alltrim(cvaltochar(year(aDateTime[1])))+ ' - ' // dtoc(aDateTime[1])+ ' - '
								aDateTime := FwDateTimeToLocal(aJsonCmp[nPED,2])
								cVarBilD +=  CMonth( aDateTime[1] )+'-'+alltrim(cvaltochar(day(aDateTime[1])))+'-'+alltrim(cvaltochar(year(aDateTime[1]))) //dtoc(aDateTime[1])
								aJsonCmp[nPSD,2] := cVarBilD
								aJsonCmp[nPED,2] := ''
							endif
						endif
					endif
					//  FIM BLOCO JSON
					nQuant		:=	( cAlias1 )->QUANT
					nRate		:=	( cAlias1 )->D2_PRCVEN
					nAmount		:=	( cAlias1 )->TOTAL

					//If SuperGetMv("MV_PAISLOC", .F., "") == "BRA"
					//
					//	nQuant	:=	nQuant //xMoeda( nQuant	, 1, 2, StoD(( cAlias1 )->D2_EMISSAO ))
					//	nRate		:=	nRate //xMoeda( nRate	, 1, 2, StoD(( cAlias1 )->D2_EMISSAO ))
					//	nAmount	:= nAmount//Moeda( nAmount	, 1, 2, StoD(( cAlias1 )->D2_EMISSAO ))
					//
					//EndIf

					nSubTotal	+= (nQuant * nRate)//nAmount
					nSubDesc    += ( cAlias1 )->D2_VALDESC

					cQuant	:=	Transform( nQuant	, "@R 99,999,999.99")
					cRate	:=	PADL(cSimbM+alltrim(Transform( nRate	, "@R 99,999,999.99")),13,' ')
					cAmount	:=  PADL(cSimbM+alltrim(Transform( (nQuant * nRate)	, "@R 99,999,999.99")),13,' ')
					cProf1:= ''
					cProf2:= ''
					nTxtCut:=68
					if len(cProf) >= nTxtCut
						cLTEXTO := left(cProf,nTxtCut)
						nAt := RAT(" ",UPPER(cLTEXTO))
						if nAt >0
							nAt-=1
						endif
						cProf1:= left(cProf,nAt)
						cProf2:= Subs(cProf,(nAt+2))
					else
						cProf1:= alltrim(cProf)
						cProf2:= ''
					endif
					// oPrint:SayAlign( nLinha-10,370, cQuant ,oFontItem,78,10,,1,0 )
					//oPrint:SayAlign( nLinha-10,450, cRate  ,oFontItem,68,10,,1,0 )  // Retirado Por Assis em 22/12/21 - 58389
					oPrint:SayAlign( nLinha-10 ,045, AllTrim( cProf1 ), oFontItem, 325,10,,0,0 )
					oPrint:SayAlign( nLinha-10,420, cQuant ,oFontItem,78,10,,1,0 )
					oPrint:SayAlign( nLinha-10,520, cAmount ,oFontItem,93,10,,1,0 )

					//  TRATAMENTO DO JSON DO CAMPOS C6_JSON   04/12/2023
					if !(Empty(cProf2))
						nLinha += 10
						oPrint:SayAlign( nLinha-10 ,045, AllTrim( cProf2 ), oFontItem, 325,10,,0,0 )
					endif
					for nKK := 1 to len(aJsonCmp)
						if !(Empty(alltrim(aJsonCmp[nKK,2])))  .and. !(Empty(alltrim(aJsonCmp[nKK,3])))
							nLinha += 10
							oPrint:SayAlign( nLinha-10 , 045 , AllTrim( aJsonCmp[nKK,3] ) + ' ' + AllTrim( aJsonCmp[nKK,2] ) , oFontItem,750,10,,0,0 )
						endif
					nEXT
					//  TRATAMENTO DO JSON DO CAMPOS C6_JSON   04/12/2023
					nLinha += 10
					( cAlias1 )->(dbSkip())

					If ( ( cAlias1 )->( EOF() ) ) .OR. ( (cAlias1)->D2_DOC <> cDoc )
						nVTax := iif(nTax >0.00 , (((nSubTotal- nSubDesc)*nTax)/100),0)
						cSubTotal := 	PADL(cSimbM+alltrim(Transform( nSubTotal			, "@R 99,999,999.99")),13,' ')
						cSubDesc  := 	PADL("("+cSimbM+alltrim(Transform( nSubDesc  	   		, "@R 99,999,999.99"))+")",13,' ')
						cTax      := 	PADL(cSimbM+alltrim(Transform( nVTax	, "@R 99,999,999.99")),13,' ')
						cTotal    := 	PADL(cSimbM+alltrim(Transform( ((nSubTotal+nVTax)-nSubDesc)	, "@R 99,999,999.99")),13,' ')


						oPrint:SayAlign(  180+((nFimTotal+20)-69) /*759*/,520, cSubTotal 	,oFontItem,93,10,,1,0 )
//							oPrint:SayAlign(  180+(nFimTotal-51) /*759*/,520, cSubTotal 	,oFontItem,93,10,,1,0 )

						If nSubDesc<>0
							oPrint:Say(  180+((nFimTotal+20)-41), 460, "Discount", oFontTot, 050)
							oPrint:SayAlign(  180+((nFimTotal+20)-49),520, cSubDesc 	,oFontItem,93,10,,1,0 )
						Else
							oPrint:Say( 180+((nFimTotal+20)-45), 470 , "", oFontTot, 050)
						End

						If nTax<>0
							oPrint:Say( 180 +((nFimTotal+20)-21)/*589*/, 460 , "TAX("+alltrim(cvaltochar(nTAX))+" %)"					, oFontTot, 050)
							oPrint:SayAlign(  180+((nFimTotal+20)-32),520, cTax 	,oFontItem,93,10,,1,0 )
						Else
							oPrint:Say( 180+((nFimTotal+20)-21), 470 , "", oFontTot, 050)
						End

						oPrint:SayAlign( 180+((nFimTotal+20)-12 ) /*796*/,520, cTotal 		,oFontItem,93,10,,1,0 )
						U_EcoRodaPe("03",(139+nFimTotal),30,230) // Assis em 201021 1656
						oPrint:EndPage()
					else
						nLinha += 10
					EndIf

					If nLinha+2411 >= oPrint:nVertRes() .or. nItem >= 6
						If 	( cAlias1 )->( !EOF() )
							if ( cAlias1 )->D2_DOC == cDoc
								oPrint:SayAlign(  180+((nFimTotal+20)-69) /*759*/,520, "XXXXXXXXXXXX" 	,oFontItem,93,10,,1,0 )
								oPrint:Say(  180+((nFimTotal+20)-41), 460, "XXXXXXX", oFontTot, 050)
								oPrint:SayAlign(  180+((nFimTotal+20)-49),520, "XXXXXXXXXXXX" 	,oFontItem,93,10,,1,0 )
								oPrint:Say( 180 +((nFimTotal+20)-21)/*589*/, 460 , "XXXXXXX"					, oFontTot, 050)
								oPrint:SayAlign(  180+((nFimTotal+20)-32),520, "XXXXXXXXXXXX"  	,oFontItem,93,10,,1,0 )
								oPrint:SayAlign( 180+((nFimTotal+20)-12 ) /*796*/,520, "Next Page." ,oFontItem,93,10,,1,0 )
								U_EcoRodaPe("03",(139+nFimTotal),30,230) // Assis em 201021 1656
								oPrint:EndPage()
								nItem:=0
								R001CABEC(aCabInfo,nTotPag)  // por assis  29102021  quando um range e muda o Doc e não é EOF , imprime pagina em branco
							endif
						EndIf

					EndIf

				EndDo //Laço dos itens

			EndDo // Laço dos documentos

		Else
			oPrint:Say( 050 , 020  , "Nenhum item a ser exibido"   , oFont12, 050, CLR_BLACK)
		EndIf
		(cAlias1)->(dbCloseArea())
		oPrint:Print()
		FreeObj(oPrint)
		cNomBol 	:= cFilePrint+'.pdf'
		cPathBol := cPasta + cNomBol
		if lHTML
			nRet:=CpyS2TW(cPathBol, .T.)
		Else
			cPathLoc := GetTempPath(.T., .F.) + cNomBol
			_CopyFile(cPathBol,cPathLoc )
			nRet := ShellExecute("open", cPathLoc, "", "", 1)
			If nRet <= 32
				MsgStop("Não foi possível abrir o Documento."+ CRLF + cPathLoc, "Atenção")
				lRet:=.F.
			EndIf
		endif
		if lPode .and.  !(lPrev410) .and. lAuto
			aAnexo:={}
			cNomArq 	:=cFilePrint+'.pdf'
			cArqLoc 	:= cPasta + cNomArq
			cArqSrv 	:= '\spool\'
			cpyT2S(cArqLoc,cArqSrv,.T.)
			sleep(1500)
			aadd(aAnexo,cArqSrv+cNomArq)
			if u_Leefer()
				cEmail:=usrRetMail (RetCodUsr ( ) )
				MsgInfo("Leefer voce irá receer o e-mail("+cEmail+") e não cliente da e-Core", "Aviso")
				if empty(cEmail)
					cEmail:= 'assis@leef.com.br'
				endif
			else
				cEmail:=alltrim(SA1->A1_EMAIL)+ iif(len(alltrim(SA1->A1_MAILCOB))>0,';'+alltrim(SA1->A1_MAILCOB),'')
			endif
			lRet:= U_ECSNDI(cEmail ,aAnexo, (UPPER(SA1->A1_EST) <> "EX"),SF2->F2_DOC,alltrim(SA1->A1_NOME))
		endif
	endif
Return


static function RetTax(cTes)
	Local nTax:=0.00
	local aAreSFC:=getarea()
	SFC->(dbsetorder(1))
	if SFC->(Dbseek(xfilial("SFC")+cTES))
		cCodImp:=SFC->FC_IMPOSTO
		SFB->(DbSetorder(1))
		if SFB->(Dbseek(xfilial("SFB")+cCodImp))
			nTax:=SFB->FB_ALIQ
		endif
	endif
	restarea(aAreSFC)
return(nTax)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R001CABEC³ Autor ³ Gregory Araujo        ³ Data ³21/07/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para criar a estrutura e nova pagina de Relatorio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R001CABEC(aCabInfo,nTotPag)

Local cMail	:= SuperGetMv( "EC_EMAILIN"	, .F. , "" )
Local cFone	:= SuperGetMv( "EC_TEL1IN"	, .F. , "" )
Local cLogo	:= "\system\logo_inv.bmp"
Local cDtPic	:= "@R 99/99/9999"
Local cBorder:= "-9"
Local cFBorder := "-9"
	Local cEnd		:= SUPERGETMV("EC_CABINV1",.F.,"466, Carlos Gomes, 9th floor") //AllTrim( SM0->M0_ENDCOB ) + ", " + AllTrim( SM0->M0_COMPCOB )
	Local cCid		:= SUPERGETMV("EC_CABINV2",.F.,"Porto Alegre, RS, Brazil") //AllTrim( SM0->M0_CIDCOB ) + ", " + AllTrim( SM0->M0_ESTCOB ) + ", " + cPais
	Local cCEP		:= SUPERGETMV("EC_CABINV3",.F.,"") //AllTrim( SM0->M0_CEPCOB )
	/*
	If cEmpAnt=="02"
	   	cEnd		:= "50 MAIN STREET SUITE 1000"
		cCid		:= "WHITE PLAINS, NY, 10606, USA"
		cCep		:=""
	ENd
	*/


	oBrush1 := TBrush():New( , CLR_HGRAY)

	nLinha := 0
	oPrint:StartPage()

// Caixa do Logotipo
	oPrint:SayBitmap( -10,20, cLogo ,160,50)


//Invoice Header
	dbSelectArea("SM0")
	dbSeek( cEmpAnt + cFilAnt )
	oPrint:Say( nLinha, 230,	AllTrim( SM0->M0_NOMECOM )	, oFontHdEmp, 050)	//Nome
	oPrint:Say( nLinha+12, 230, cEnd	, oFontEmp, 050)		//Endereço
	oPrint:Say( nLinha+24, 230,	cCid+", "+ cCEP, oFontEmp, 050)	//Cep
	oPrint:Say( nLinha+36, 230, cFone , oFontEmp, 050)							//Fone
	oPrint:Say( nLinha+48, 230,	cMail	, oFontEmp, 050)							//E-mail

//Date Box
	oPrint:Box( nLinha, 520 , nLinha+48, 615, cBorder )
	oPrint:Fillrect( {nLinha+1, 521, nLinha+11, 614 }, oBrush1, cFBorder) // Date
	oPrint:Fillrect( {nLinha+25, 520+1, nLinha+35, 614 }, oBrush1, cFBorder) // Due Date

	oPrint:Say( nLinha+10, 520+39, "Date"	, oFont12, 050)
	oPrint:Line( nLinha+12, 520, nLinha+12, 615,, cBorder)
	If !Empty(aCabInfo[1])
		oPrint:Say( nLinha+22, 520+25, Transform(GravaData(StoD(aCabInfo[1]),	.F., 6), cDtPic), oFont12, 050)
	Else
		oPrint:Say( nLinha+22, 520+25, "", oFont12, 050)
	End

	oPrint:Line( nLinha+24, 520, nLinha+24, 615,, cBorder)
	oPrint:Say( nLinha+34, 520+29, "Due Date"	, oFont12, 050)
	oPrint:Line( nLinha+36, 520, nLinha+36, 615,, cBorder)

	If !Empty(aCabInfo[2])
		oPrint:Say( nLinha+46, 520+25, Transform(GravaData(aCabInfo[2],	.F., 6), cDtPic), oFont12, 050)
	else
		oPrint:Say( nLinha+46, 520+25, "", oFont12, 050)
	end

//Bill Box
	oPrint:Box( nLinha+062, 070 , nLinha+142, 400, cBorder )
	oPrint:Fillrect( {nLinha+063, 071, nLinha+73, 399 }, oBrush1, cFBorder)
	oPrint:Say( nLinha+072, 085,	"Bill To"	, oFont12, 050)
	oPrint:Line( nLinha+074, 070, nLinha+074, 400,,cBorder )

	oPrint:Say( nLinha+096, 080,	aCabInfo[3]	, oFont12, 050)		//Nome
	oPrint:Say( nLinha+108, 080,	AllTrim(aCabInfo[4]) 	, oFont12, 050)		//Endereço
	oPrint:Say( nLinha+120, 080,	AllTrim(aCabInfo[5])+", "+;					//Bairro
	AllTrim(aCabInfo[6])+" "+;					//Cidade
	aCabInfo[7]	, oFont12, 050)		//Cep
	// Comentado por Assis em 26/01/24 - Chamado 70040
	// oPrint:Say( nLinha+132, 080,	aCabInfo[8], oFont12, 050)	//Endereço

//				aAdd(aCabInfo, SA1->A1_NOME)//Bunge 	- 3
//				aAdd(aCabInfo, SA1->A1_END)	//Rua		- 4
//				aAdd(aCabInfo, SA1->A1_MUN)	//Municipio	- 5
//				aAdd(aCabInfo, SA1->A1_EST)	//Estado	- 6
//				aAdd(aCabInfo, SA1->A1_CEP)	//CEP		- 7
//
//Invoice Box
	oPrint:Box( nLinha+150, 285 , nLinha+180, 615, cBorder )
	oPrint:Fillrect( {nLinha+151, 286, nLinha+162,614 }, oBrush1, cFBorder)
	oPrint:Say( nLinha+160, 285+27, "Invoice Number"	, oFont12, 050)
	oPrint:Say( nLinha+160, 285+154, "Start Period"	, oFont12, 050)
	oPrint:Say( nLinha+160, 285+260, "End Period"		, oFont12, 050)
	oPrint:Line( nLinha+162, 285, nLinha+162, 615,,cBorder )

	oPrint:Say( nLinha+176, 285+35 , aCabInfo[9], oFont12, 050)
	IF !Empty(aCabInfo[10])
		oPrint:Say( nLinha+176, 285+155, Transform(GravaData(aCabInfo[10],	.F., 6), cDtPic), oFont12, 050)
		oPrint:Say( nLinha+176, 285+260, Transform(GravaData(aCabInfo[11],	.F., 6), cDtPic), oFont12, 050)
	End
	nLinha += 180


//Item Box
	oPrint:Box( nLinha, 030 , nLinha+nIniTotal /*575*/, 615, cBorder )

	oPrint:Fillrect( {nLinha+1, 031, nLinha+11,614 }, oBrush1, cFBorder)
	oPrint:Say( nLinha+10, 030+150, "Computer Program Trading" /*"Professional"*/	, oFontHdIt, 050)
	oPrint:Say( nLinha+10, 030+440, "Quantity"	, oFontHdIt, 050)
	oPrint:Say( nLinha+10, 030+521, "Amount"		, oFontHdIt, 050)
	oPrint:Line(nLinha+12, 030, nLinha+12, 615,,cBorder )

//Total Box
	nFIMBOX:=nFimTotal + 20
//	oPrint:Box( nLinha+nIniTotal, 450 , nLinha+nFimTotal, 615, cBorder )
	oPrint:Box( nLinha+nIniTotal, 450 , nLinha+nFIMBOX, 615, cBorder )

//	oPrint:Fillrect( {nLinha+(nFimTotal-17)/*613*/, 451, nLinha+(nFimTotal-1)/*629*/,614 }, oBrush1, cFBorder)
	oPrint:Fillrect( {nLinha+(nFIMBOX-17)/*613*/, 451, nLinha+(nFIMBOX-1)/*629*/,614 }, oBrush1, cFBorder)

// 	oPrint:Line( nLinha+(nFimTotal-38)/*592*/, 450, nLinha+(nFimTotal-38)/*592*/, 615,,cBorder )
// 	oPrint:Line( nLinha+(nFimTotal-18)/*612*/, 450, nLinha+(nFimTotal-18)/*612*/, 615,,cBorder )
// 	oPrint:Say( nLinha+(nFimTotal-41)/*589*/, 476 , "SubTotal"					, oFontTot, 050)
// 	oPrint:Say( nLinha+(nFimTotal-4) /*626*/, 491 , "Total"						, oFontTot, 050)
	oPrint:Line( nLinha+(nFIMBOX-18)/*612*/, 450, nLinha+(nFIMBOX-18)/*612*/, 615,,cBorder )
	oPrint:Line( nLinha+(nFIMBOX-33)/*592*/, 450, nLinha+(nFIMBOX-33)/*592*/, 615,,cBorder )
	oPrint:Line( nLinha+(nFIMBOX-52)/*612*/, 450, nLinha+(nFIMBOX-52)/*612*/, 615,,cBorder )
	oPrint:Say( nLinha+(nFIMBOX-61)/*589*/, 460 , "SubTotal"					, oFontTot, 050)
//	oPrint:Say( nLinha+(nFIMBOX-41)/*589*/, 476 , "TAX"					, oFontTot, 050)
	oPrint:Say( nLinha+(nFIMBOX-4) /*626*/, 460 , "Total"						, oFontTot, 050)


//Verticais
	oPrint:Line(nLinha-30, 030+490, nLinha+nFimTotal, 030+490 , , cBorder ) //extrema direita
	oPrint:Line(nLinha, 030+420, nLinha+nIniTotal+20, 030+420 , , cBorder ) //linha direita quantity
// oPrint:Line(nLinha, 030+340, nLinha+nIniTotal, 030+340 , , cBorder ) //linha esquerda quantity   // Retirado Por Assis em 22/12/21 - 58389
	oPrint:Line(nLinha-30, 030+385, nLinha, 030+385 , , cBorder ) //linha esquerda Start Period
	nLinha += 25
	u_ECOR30PG(@nPagina,nTotPag,oPrint,800,530)   // Linha coluna
Return

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³ R050SX1  ³ Autor ³ Gregory Araujo        ³ Data ³21/07/2015³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Cria as perguntas do Relatorio                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ Uso      ³ Especifico Cliente                                         ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function R050SX1(cPerg)

	Local aP		:= {}
	Local aHelp	:= {}
	Local nI		:= 0
	Local cSeq		:= ""
	Local cMvCh		:= ""
	Local cMvPar	:= ""
//			Texto Pergunta  			Tipo 	Tam Dec G=get ou C=Choice Val F3 Def01 Def02 Def03 Def04 Def05
	aAdd(aP,{ "Doc. Saída De?"				,"C", TamSx3("D2_DOC")[1]		,	0,	"G"  ,	"",	 "",  "",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Doc. Saída Até?"				,"C", TamSx3("D2_DOC")[1]		,	0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 "" })

	aAdd(aP,{ "Série De?"					 ,"C", TamSx3("D2_SERIE")[1]		,	0,	"G"  ,	"",	 "",  "",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Série Até?"					,"C", TamSx3("D2_SERIE")[1]		,	0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 "" })

	aAdd(aP,{ "Cliente De?"					,"C", TamSx3("D2_CLIENTE")[1]	,	0,	"G"  ,	"","SA1","",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Loja De?"						,"C", TamSx3("D2_LOJA")[1]		,	0,	"G"  ,	"",	 "",  "",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Cliente Até?"					,"C", TamSx3("D2_CLIENTE")[1]	,	0,	"G"  ,	"",	"SA1","",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Loja Até?"						,"C", TamSx3("D2_LOJA")[1]		,	0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 "" })

	aAdd(aP,{ "Emissão De?"					,"D", TamSx3("D2_EMISSAO")[1]	,	0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 "" })
	aAdd(aP,{ "Emissão Até?"					,"D", TamSx3("D2_EMISSAO")[1]	,	0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 "" })

//Preparação do Help dos Campos.
	aAdd(aHelp,{"Informe o Número do Documento de Saída."})
	aAdd(aHelp,{"Informe o Número do Documento de Saída."})

	aAdd(aHelp,{"Série do Documento de Saída."})
	aAdd(aHelp,{"Série do Documento de Saída."})

	aAdd(aHelp,{"Informe o Código do Cliente."})
	aAdd(aHelp,{"Informe a Loja do Cliente."})
	aAdd(aHelp,{"Informe o Código do Cliente."})
	aAdd(aHelp,{"Informe a Loja do Cliente."})

	aAdd(aHelp,{"Data de Emissão do Documento de Saída."})
	aAdd(aHelp,{"Data de Emissão do Documento de Saída."})

	For nI := 1 To Len(aP)

		cSeq	:= StrZero(nI,2,0)
		cMvPar	:= "mv_par"+cSeq
		cMvCh	:= "mv_ch"+IIF(nI<=9,Chr(nI+48),Chr(nI+87))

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






User Function Jsn2Inv3(cJson)
	Local oJson     := JsonObject():New()
	Local cError  	:= oJson:FromJson(cJson)
	Local cMsgErr 	:= ''
	Local aDCode	:= {}
	//Local lRetErr  	:= .F.
	Local oBaseOrder
	Local oBillingC
	Local oTechnical
	Local oOrderItems
	aadd(aDCode,{"NEWSERVER"        	,"700000001"})
	aadd(aDCode,{"UPGRADESERVER"		,"700000001"})
	aadd(aDCode,{"DOWNGRADESERVER"  	,"700000001"})
	aadd(aDCode,{"NEWSERVICES"  ,"700000001"})
	aadd(aDCode,{"RENEWALSERVER"    	,"700000002"})
	aadd(aDCode,{"NEWCLOUD"         	,"700000003"})
	aadd(aDCode,{"UPGRADECLOUD"			,"700000003"})
	aadd(aDCode,{"DOWNGRADECLOUD"   	,"700000003"})
	aadd(aDCode,{"RENEWALCLOUD"  		,"700000004"})
	aadd(aDCode,{"NEWDATACENTER" 		,"700000005"})
	aadd(aDCode,{"UPGRADEDATACENTER"	,"700000005"})
	aadd(aDCode,{"DOWNGRADEDATACENTER"	,"700000005"})
	aadd(aDCode,{"RENEWALDATACENTER"	,"700000006"})
	IF !(Empty(cError))
		cMsgErr+=cError + CRLF
	else
		oBaseOrder   := oJson
		oBillingC    := iif(Valtype(oJson['billingContact'])<>'U'   ,oJson['billingContact'],Nil)   ; IIF(oBillingC == Nil,     {|| ::cMsgErr+='Json Objeto bilingContact Inválido',::lRetErr:=.T.},conout("OK bilingContact") )
		oTechnical   := iif(Valtype(oJson['technicalContact'])<>'U' ,oJson['technicalContact'],Nil) ; IIF(oTechnical == Nil,    {||  ::cMsgErr+='Json Objeto technicalContact Inválido',::lRetErr:=.T.},conout("OK technicalContact") )
		oOrderItems  := iif(Valtype(oJson['orderItems'])<>'U'       ,oJson['orderItems'],Nil)       ; IIF(oOrderItems == Nil,   {||  ::cMsgErr+='Json Objeto orderitems Inválido',::lRetErr:=.T.},conout("OK orderitems") )
	endif
	FreeObj(oBaseOrder)
	FreeObj(oBillingC)
	FreeObj(oTechnical)
	FreeObj(oOrderItems)
	FreeObj(oJson)
return


static function clPG(nTOTVERT)
	local nLinha		:= 130 // Linha inicial para a impressao dos itens
	Local nTotPg := 1
	Local nKK := 0
	Local nItem:=0
	local aSaveArea	:= getarea()
	local aread2	:= SD2->(Getarea())
	local areaC6	:= SC6->(Getarea())
	local areaE1 	:= SE1->(Getarea())
	local aAreaAL1 	:= (cAlias1)->(Getarea())
	local aJsonCmp:= {}
	JsonCmp:= {}
	AADD(aJsonCmp,{'cloudSiteHostname','','Site Address:'})
	AADD(aJsonCmp,{'cloudSiteUrl','','Site Address:'})
	AADD(aJsonCmp,{'supportEntitlementNumber','','Support Entitlement Number:'})
	AADD(aJsonCmp,{'entitlementNumber','','Entitlement Number:'})
	AADD(aJsonCmp,{'description','',''})
	AADD(aJsonCmp,{'licensedTo','','Name of Client:'})
	AADD(aJsonCmp,{'startDate','','Billing Period:'})
	AADD(aJsonCmp,{'endDate','',''})
	dbSelectArea("SE1") //Busca pela data de vencimento
	dbSetOrder(1)       // E1_FILIAL + E1_PREFIXO + E1_NUM
	dbSeek(xFilial("SE1") + ( cAlias1 )->D2_SERIE + ( cAlias1 )->D2_DOC)
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek( xFilial("SA1") + ( cAlias1 )->D2_CLIENTE +  ( cAlias1 )->D2_LOJA )
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial("SD2") + ( cAlias1 )->D2_DOC+( cAlias1 )->D2_SERIE+( cAlias1 )->D2_CLIENTE+( cAlias1 )->D2_LOJA)
	cPed := SD2->D2_PEDIDO
	cItem:= ( cAlias1 )->D2_ITEMPV
	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek(xFilial("SC6") + cPed + cItem ) //FILIAL+NUMERO+ITEM
	nPagina:=1
	nItem:=0
	While ( cAlias1 )->D2_DOC == cDoc
		cItem:= ( cAlias1 )->D2_ITEMPV
		cC6Json:=''
		SC6->(dbSetOrder(1))
		if SC6->(dbSeek(xFilial("SC6") + cPed + cItem )) //FILIAL+NUMERO+ITEM
			if SC6->(fieldPos("C6_JSON")) > 0
				cC6Json:=SC6->C6_JSON
			endif
		endif
		nItem++
		cProf :=	alltrim(( cAlias1	)->B1_DESC)
		nProf := 0
		for nKK := 1 to len(aJsonCmp)
			aJsonCmp[nKK,2]:= ''
		nEXT
		if !Empty(cC6Json)
			ojC6Json:=  JsonObject():New()
			cError  := ojC6Json:FromJson(cC6Json)
			IF Empty(cError)
				for nKK := 1 to len(aJsonCmp)
					cTmpCmp := aJsonCmp[nKK,1]
					if (ojC6Json:HasProperty(cTmpCmp))
						aJsonCmp[nKK,2]:= ojC6Json[cTmpCmp]
					endif
				nEXT
				FreeObj(ojC6Json)
				nProf := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'description' } )
				if nProf > 0
					cProf := alltrim(aJsonCmp[nProf,2])
					aJsonCmp[nProf,2]:= ''
				endif
				nPSD := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'startDate' } )
				nPED := aScan( aJsonCmp, { |x| AllTrim( x[1] ) == 'endDate' } )
				cVarBilD := ''
				if nPSD > 0
					aDateTime := FwDateTimeToLocal(aJsonCmp[nPSD,2])
					cVarBilD := CMonth( aDateTime[1] )+'-'+alltrim(cvaltochar(day(aDateTime[1])))+'-'+alltrim(cvaltochar(year(aDateTime[1])))+ ' - ' // dtoc(aDateTime[1])+ ' - '
					aDateTime := FwDateTimeToLocal(aJsonCmp[nPED,2])
					cVarBilD +=  CMonth( aDateTime[1] )+'-'+alltrim(cvaltochar(day(aDateTime[1])))+'-'+alltrim(cvaltochar(year(aDateTime[1]))) //dtoc(aDateTime[1])
					aJsonCmp[nPSD,2] := cVarBilD
					aJsonCmp[nPED,2] := ''
				endif
			endif
		endif
		//  FIM BLOCO JSON
		nTxtCut:=68
		if len(cProf) >= nTxtCut
			cLTEXTO := left(cProf,nTxtCut)
			nAt := RAT(" ",UPPER(cLTEXTO))
			if nAt >0
				nAt-=1
			endif
			cProf1:= left(cProf,nAt)
			cProf2:= Subs(cProf,(nAt+2))
		else
			cProf1:= alltrim(cProf)
			cProf2:= ''
		endif
		if !(Empty(cProf2))
			nLinha += 10
		endif
		for nKK := 1 to len(aJsonCmp)
			if !(Empty(alltrim(aJsonCmp[nKK,2])))  .and. !(Empty(alltrim(aJsonCmp[nKK,3])))
				nLinha += 10
			endif
		nEXT
		nLinha += 10
		( cAlias1 )->(dbSkip())
		If ( ( cAlias1 )->( EOF() ) ) .OR. ( (cAlias1)->D2_DOC <> cDoc )
		else
			nLinha += 10
		EndIf

		If nItem >= 6
			If 	( cAlias1 )->( !EOF() )
				nTotPg++
				nItem:=0
			EndIf
		EndIf
	EndDo //Laço dos itens
	restarea(aAreaAL1)
	restarea(areaE1)
	restarea(aread2)
	restarea(areaC6)
	restarea(aSaveArea)
	( cAlias1 )->(DbGotop())
return(nTotPg)
