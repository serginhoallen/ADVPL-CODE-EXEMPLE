#Include 'totvs.ch'
#Include 'RPTDEF.CH'
#Include 'FwPrintSetup.ch'

#Define PRODUTO		01
#Define TOTAL       02
#Define DOC         03
#Define EMISSAO     04
#Define VENCTO     	05
#Define CLIENTE     06
#Define TOTALSDSC   07
#Define NTES        08

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOR040  ³ Autor ³Giovanni Melo          ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico e-Core                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ECOR040(lAuto)

	Local cPerg			:= PadR("ECOR040", Len(SX1->X1_GRUPO), "")
	Local cFilePrint   	:= "invoice2"+ DtoS(MsDate())+StrTran(Time(),":","")
	Local cSession     	:= GetPrinterSession()
	Local aDevice      	:= {}
	Local lOk			:= .F.
	Local lPode			:= .F.
	local lPergOk		:= .F.
	Local lPrev410      := .F.
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	Local cPasta := '\SPOOL\



	default lAuto := .F.
	Private lEnvAutI    := 	SUPERGETMV("EC_ENVAUTI",.F.,.F.) //Envio automatico das Invoices
	Private cSimbM      := iif(cEmpAnt='02','$','')  // Adicionado por Assis, (Podendo usar o MV_SIMB1 SIMB2 ...)
	Private nLinha		:= 10
	Private nMargEsq	:= 10

	Private cTEsTTI 	:= SUPERGETMV("EC_TTITTES",.F.,"603;") // Assis chamado 

	Private oFont	 	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontBig 	:= TFont():New("Arial Black", , 30, , .T., , , , , .F. )
	Private oFontTot	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontHdEmp	:= TFont():New("Arial", , 11, , .T., , , , , .F. )
	Private oFontEmp	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontBox	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
	Private oFontHdIt	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontItem	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
	Private oFont12		:= TFont():New("Arial", , 12, , .F., , , , , .F. )

	Private oPrint
	PRivate	nTotalInv	:= 0  // Assis 23/10/2024
	private nTax 		:= 0  // Assis 23/10/2024
	Private nSubDesc	:= 0

	Private	cDocIni		:= ""
	Private	cSerieIni	:= ""
	Private	cDocFin		:= ""
	Private	cSerieFin	:= ""
	Private	cCliIni		:= ""
	Private	cLjIni		:= ""
	Private	cCliFin		:= ""
	Private	cLjFin		:= ""
	Private	dEmissIni	:= CToD("  /  /  ")
	Private	dEmissFin	:= CToD("  /  /  ")
	Private lInterno	:= .T.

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

	R040Perg( cPerg )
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
		cDocIni		:= MV_PAR01
		cSerieIni	:= MV_PAR02
		cDocFin		:= MV_PAR03
		cSerieFin	:= MV_PAR04
		cCliIni		:= MV_PAR05
		cLjIni		:= MV_PAR06
		cCliFin		:= MV_PAR07
		cLjFin		:= MV_PAR08
		dEmissIni	:= MV_PAR09
		dEmissFin	:= MV_PAR10
		lAdjustToLegacy := .F.
		lDisableSetup := .T.
		lPDFAsPNG := .F.
		lRaw := .T.
		lServer := .F.
		lTReport := .F.
		lViewPDF := .F.
		oPrint := FWMsPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , iif(lHTML,'',cPasta) , lDisableSetup , , @oPrint , , , lPdfAsPng , , lViewPDF )
		oPrint:SetFont(oFont)
		oPrint:SetResolution()
		oPrint:SetPortrait()
		oPrint:SetPaperSize(9)
		oPrint:SetMargin(5,5,5,5) //nEsquerda, nSuperior, nDireita, nInferior
		oPrint:nDevice := IMP_PDF
		// Define para salvar o PDF
		oPrint:cPathPDF :='\SPOOL\'
		Processa( {|| lOk := R040Imp(cDocIni,cSerieIni,cDocFin,cSerieFin,cCliIni,cLjIni,cCliFin,cLjFin,dEmissIni,dEmissFin) }, "Aguarde","Processando..." ) // Imprime Relatorio
		If lOk
			cNomBol 	:= cFilePrint+'.pdf'
			cPathLoc 	:= cPasta + cNomBol
			oPrint:Print() // Abre preview do PDF
			FreeObj(oPrint)
			cPathBol := cPasta + cNomBol
			if lHTML
				nRet:=CpyS2TW(cPathBol, .T.)
			Else
				cPathBol := cPasta + cNomBol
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
				//cpyT2S(cArqLoc,cArqSrv,.T.)
				cpyT2S(cArqLoc,cArqSrv,.T.)
				aadd(aAnexo,cArqSrv+cNomArq)
				if u_Leefer()
					cEmail:=usrRetMail (RetCodUsr ( ) )
					MsgInfo("Leefer voce irá receer o e-mail("+cEmail+") e não cliente de e-Core", "Aviso")
					if empty(cEmail)
						cEmail:= 'assis@leef.com.br'
					endif
				else
					cEmail:=alltrim(SA1->A1_EMAIL)+ iif(len(alltrim(SA1->A1_MAILCOB))>0,';'+alltrim(SA1->A1_MAILCOB),'')
				endif
				lRet:= U_ECSNDI(cEmail,aAnexo, (UPPER(SA1->A1_EST) <> "EX"),SF2->F2_DOC,alltrim(SA1->A1_NOME))
			endif
		Else
			Aviso("ECOR040","Não há registros a serem impressos",{"&Ok"},1)
		EndIf
	endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R040Imp  ³ Autor ³Giovanni Melo          ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040Imp(cDocIni,cSerieIni,cDocFin,cSerieFin,cCliIni	,cLjIni	,cCliFin,cLjFin	,dEmissIni,dEmissFin)

	Local lOk 	   		:= .T.
	Local lFirst		:= .T.
	Local nX 			:= 0
	Local nTotal		:= 0
	Local nTotInvoice	:= 0
	Local nReg			:= 0
	Local cQuery		:= ""
	Local cAliasTmp		:= GetNextAlias()
	Local cDescPro		:= ""
	Local cPais			:= AllTrim( SuperGetMV( "MV_PAISLOC",.F.,"" ) )
	Local aDados		:= {}

	cQuery := " SELECT D2.D2_CLIENTE,"
	cQuery += "        D2.D2_LOJA,"
	cQuery += "        D2.D2_COD,"
	cQuery += "        D2.D2_DOC,"
	cQuery += "        F2.F2_EMISSAO,"
	cQuery += "        E1.E1_VENCREA,"
	cQuery += "        C6.C6_TPWORK,"
	cQuery += "        D2.D2_ITEM,"
	cQuery += "        C6.C6_DESCRI,"
	cQuery += "        D2.D2_PEDIDO,"
	cQuery += "        D2.D2_TES,"
	cQuery += "        SUM(C6.C6_PRCVEN*D2_QUANT) D2_TOTAL,"
	cQuery += "        SUM(C6.C6_PRUNIT*D2_QUANT) D2_TOTAL1,"
	cQuery += "        SUM(C6.C6_VALDESC) D2_VALDESC "
	cQuery += "   FROM " + RetSQLName("SD2") + " D2,"
	cQuery += "        " + RetSQLName("SF2") + " F2,"
	cQuery += "        " + RetSQLName("SC6") + " C6,"
	cQuery += "        " + RetSQLName("SE1") + " E1"
	cQuery += "  WHERE D2.D2_FILIAL   = '" + xFilial("SD2") + "'"
	cQuery += "    AND D2.D2_DOC + D2.D2_SERIE    >= '" + cDocIni + cSerieIni + "'"
	cQuery += "    AND D2.D2_DOC + D2.D2_SERIE    <= '" + cDocFin + cSerieFin + "'"
	cQuery += "    AND D2.D2_CLIENTE + D2.D2_LOJA >= '" + cCliIni + cLjIni + "'"
	cQuery += "    AND D2.D2_CLIENTE + D2.D2_LOJA <= '" + cCliFin + cLjFin + "'"
	cQuery += "    AND D2.D2_EMISSAO			  >= '" + DtoS(dEmissIni) + "'"
	cQuery += "    AND D2.D2_EMISSAO 			  <= '" + DtoS(dEmissFin) + "'"
	cQuery += "    AND F2.F2_FILIAL   			   = '" + xFilial("SF2") + "'"
	cQuery += "    AND F2.F2_DOC      			   = D2.D2_DOC"
	cQuery += "    AND F2.F2_SERIE    			   = D2.D2_SERIE"
	cQuery += "    AND F2.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND E1.E1_FILIAL                = '" + xFilial("SE1") + "'"
	cQuery += "	   AND F2_DOC                   = D2.D2_DOC"
	cQuery += "    AND F2_PREFIXO               = F2.F2_PREFIXO"
	cQuery += "    AND E1.E1_CLIENTE               = F2.F2_CLIENTE"
	cQuery += "    AND E1.E1_LOJA                  = F2.F2_LOJA"
	cQuery += "    AND E1.D_E_L_E_T_              <> '*'"
	cQuery += "    AND D2.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND C6.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND C6_FILIAL = D2_FILIAL"
	cQuery += "    AND C6_NUM=D2_PEDIDO"
	cQuery += "    AND C6_ITEM=D2_ITEMPV"
	cQuery += "    AND E1_PREFIXO=F2_PREFIXO"
	cQuery += "    AND E1_NUM=F2_DUPL	"

	cQuery += " GROUP BY D2_CLIENTE, D2_LOJA, D2_COD, D2_DOC, F2_EMISSAO, E1_VENCREA,C6_TPWORK, D2_ITEM,C6_DESCRI, D2_PEDIDO, D2_TES"
	cQuery += " ORDER BY D2_COD"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.F.,.T. )

	MemoWrite( "C:\tmp\ECOR040.sql", cQuery )

	If ( cAliasTmp )->( !EoF() )
		nTotalInv:=0

		Count To nReg
		( cAliasTmp )->( dbGoTop() )

		ProcRegua( nReg )

		While ( cAliasTmp )->( !EoF() )

			nX++
			IncProc()

			IF ( cAliasTmp )->C6_TPWORK =="1"
				cAuxDesc:="Vacation Fee"
			ELSEIF ( cAliasTmp )->C6_TPWORK =="2"
				cAuxDesc:="Oncall Fee"
			ELSEIF ( cAliasTmp )->C6_TPWORK =="3"
				cAuxDesc:="Sunday Fee "
			ELSEIF ( cAliasTmp )->C6_TPWORK =="4"
				cAuxDesc:="Holiday Fee"
			ELSEIF ( cAliasTmp )->C6_TPWORK =="5"
				cAuxDesc:="Overtime Fee"
			else
				cAuxDesc:="Regular"
			End

			cDescPro	:= Alltrim(( cAliasTmp )->C6_DESCRI )//AllTrim( Posicione( "SB1",1,xFilial("SB1") + ( cAliasTmp )->D2_COD, "B1_DESC" ) )+"-"+cAuxDesc // Professional
			cDescPro    +=" "+u_InfAdInv( ( cAliasTmp )->D2_PEDIDO, ( cAliasTmp )->D2_COD )
			nTotalInv   += ( cAliasTmp )->D2_TOTAL1		// Total
			nTotal      += ( cAliasTmp )->D2_TOTAL		// Total
			cCliLoja	:= ( cAliasTmp )->D2_CLIENTE + ( cAliasTmp )->D2_LOJA
			cDoc		:= ( cAliasTmp )->D2_DOC
			cEmissao	:= ( cAliasTmp )->F2_EMISSAO
			cVencto		:= ( cAliasTmp )->E1_VENCREA
			// Incluido por Assis em 23/10/2024 - para poder imprimir a Tax na invoice
			nTax 		:= RetTax(( cAliasTmp )->D2_TES)
			nSubDesc    += ( cAliasTmp )->D2_VALDESC
			// Assis
			aAdd( aDados,{cDescPro,( cAliasTmp )->D2_TOTAL,cDoc,cEmissao,cVencto,cCliLoja,iif(( cAliasTmp )->D2_TOTAL1>0,( cAliasTmp )->D2_TOTAL1,( cAliasTmp )->D2_TOTAL),( cAliasTmp )->D2_TES } )

			( cAliasTmp )->( dbSkip() )

		EndDo

	Else
		lOk := .F.
	EndIf

	( cAliasTmp )->( dbCloseArea() )

	cDoc		:= ""
	cEmissao	:= ""
	cVencto		:= ""
	nPagina     :=1
	nTotPag	    :=(int(Len(aDados)/15))+1

	If lOk

		For nX := 1 To Len( aDados )

			If cDoc <> aDados[nX][DOC] .Or. nLinha > 610

				If nLinha > 610 // Limite da pagina

					R040Cabec( aDados[nX,CLIENTE],aDados[nX,EMISSAO],aDados[nX,DOC],aDados[nX,VENCTO],cPais )

				ElseIf lFirst
					nPagina     :=1

					R040Cabec( aDados[nX,CLIENTE],aDados[nX,EMISSAO],aDados[nX,DOC],aDados[nX,VENCTO],cPais )
					cDoc	  := aDados[nX][DOC]
					cEmissao  := aDados[nX][EMISSAO]
					cVencto	  := aDados[nX][VENCTO]

					lFirst := .F.

				Else

					R040Rodape(@nTotInvoice)
					U_EcoRodaPe("01",nLinha+1,10,330)
//					U_EcoRodaPe("02")

					nTotInvoice := 0
					lFirst := .T.

				EndIf

			EndIf

			If lFirst

				nPagina     :=1
				R040Cabec( aDados[nX,CLIENTE],aDados[nX,EMISSAO],aDados[nX,DOC],aDados[nX,VENCTO],cPais )
				cDoc	  := aDados[nX][DOC]
				cEmissao  := aDados[nX][EMISSAO]
				cVencto	  := aDados[nX][VENCTO]
				lFirst := .F.

			EndIf

			//If cPais == "BRA"
			
			if  aDados[nX][NTES] $ cTEsTTI 
				nTotal	:= aDados[nX][TOTALSDSC] //xMoeda( aDados[nX][TOTAL],1,2,SToD(aDados[nX][EMISSAO]) )
			else
				nTotal	:= aDados[nX][TOTAL] //xMoeda( aDados[nX][TOTAL],1,2,SToD(aDados[nX][EMISSAO]) )
			endif

			//EndIf

			R040Box( aDados[nX][PRODUTO], nTotal )

			nTotInvoice += aDados[nX][TOTAL]

		Next nX
		R040Rodape(nTotInvoice)
		U_EcoRodaPe("01",nLinha+1,10,330)
//		U_EcoRodaPe("02")


	EndIf

Return( lOk )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R040Cabec³ Autor ³Giovanni Melo          ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040Cabec( cCliente,cEmissao,cDoc,cVencto,cPais )

	Local cLogo 	:= "/system/logo_inv.bmp"
	Local cEnd		:= SUPERGETMV("EC_CABINV1",.F.,"466, Carlos Gomes, 9th floor") //AllTrim( SM0->M0_ENDCOB ) + ", " + AllTrim( SM0->M0_COMPCOB )
	Local cCid		:= SUPERGETMV("EC_CABINV2",.F.,"Porto Alegre, RS, Brazil") //AllTrim( SM0->M0_CIDCOB ) + ", " + AllTrim( SM0->M0_ESTCOB ) + ", " + cPais
	Local cCEP		:= SUPERGETMV("EC_CABINV3",.F.,"") //AllTrim( SM0->M0_CEPCOB )
	Local cCli		:= AllTrim( Posicione( "SA1",1,xFilial("SA1") + cCliente, "A1_NOME" ) )
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1") + cCliente))
	nLinha := 10
	oPrint:StartPage() //Inicia uma nova pagina
	oPrint:SayBitmap(nLinha,10,cLogo,160,50)
	nLinha += 40
	oPrint:Say( nLinha,250,"INVOICE",oFontBig )
	nLinha += 30
	oPrint:Say( nLinha,400,cCli,oFont )
	oPrint:Say( nLinha,10,cEnd,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,cCid,oFont )
	oPrint:Say( nLinha,400,AllTrim(SA1->A1_END),oFont,050)
	nLinha += 10
	oPrint:Say( nLinha,10,cCEP,oFont )
	oPrint:Say( nLinha,400,AllTrim(SA1->A1_MUN)+", "+;
		AllTrim(SA1->A1_EST)+" "+;
		SA1->A1_CEP, oFont, 050)


	nLinha += 10
//	oPrint:Say( nLinha,10,cCid,oFont )
	oPrint:Say( nLinha,400,"DATE: ",oFontNeg )
	oPrint:Say( nLinha,500,Transform( GravaData( STOD(cEmissao),.F.,6 ),"@R 99/99/9999" ),oFont )

	nLinha += 10
//	oPrint:Say( nLinha,10,cCEP,oFont )
	oPrint:Say( nLinha,400,"INVOICE #: ",oFontNeg )
	oPrint:Say( nLinha,500,cDoc,oFont )
	nLinha += 10

	oPrint:Say( nLinha,400,"DUE DATE: ",oFontNeg )
	oPrint:Say( nLinha,500,Transform( GravaData( STOD(cVencto),.F.,6 ),"@R 99/99/9999" ),oFont )
	nLinha += 10

	// Box
	oPrint:Box( nLinha,010,nLinha+25,480 ) // Description
	oPrint:Box( nLinha,480,nLinha+25,580 ) // Total

	// Titulos
	oPrint:Say( nLinha+10,215,"DESCRIPTION",oFontNeg )
	oPrint:Say( nLinha+10,525,"TOTAL",oFontNeg )

	nLinha += 10

	u_ECOR30PG(@nPagina,nTotPag,oPrint)


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R040Rodape ³ Autor ³Giovanni Melo        ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040Rodape(nTotal)
	//  Local aBanco	:= Separa(AllTrim( SuperGetMV( "EC_BCOIN",.F.,"" ) ),"|")
	//  Local cBanco	:= ""
	//  Local cEnd		:= ""
	//  Local cAccNum	:= ""
	//  Local cSwift	:= SuperGetMV("EC_SWIFTIN",.F.,"")
	//  Local cAccount	:= SuperGetMV("EC_ACNAMIN",.F.,"")
	//  Local cIban		:= SuperGetMV("EC_IBANIN",.F.,"")
	//  Local cBenef	:= SuperGetMV("EC_BENEFIN",.F.,"")
	//  Local cCnpj		:= SuperGetMV("EC_CNPJIN",.F.,"")
	//  Local cEmail	:= SuperGetMV("EC_EMAILIN",.F.,"")
	//  Local cTel1		:= SuperGetMV("EC_TEL1IN",.F.,"")
	//  Local cTel2		:= SuperGetMV("EC_TEL2IN",.F.,"")

   /*	dbSelectArea("SA6")
	dbSetOrder(1)
	If dbSeek( xFilial("SA6") + aBanco[1] + aBanco[2] + aBanco[4] )
	
		cBanco	:= "Banco do Brasil"
		cEnd	:= "Agencia 3526-x - Ag Carlos Gomes - P.Alegre - RS" //"Agência " + AllTrim(SA6->A6_AGENCIA) + " - " + AllTrim(SA6->A6_END) + " - " + AllTrim(SA6->A6_MUN) + " - " + AllTrim(SA6->A6_EST)
		cAccNum	:= "Ag.: " + AllTrim(SA6->A6_AGENCIA) +"-" + AllTrim(SA6->A6_DVAGE) + ", " + "Account " + AllTrim(SA6->A6_NUMCON) + "-" + AllTrim(SA6->A6_DVCTA)
	
	EndIf    
	*/
	//nSubTotal := 	 (nTotal - nSubDesc)  // 13112024 assis
	nSubTotal := 	 (nTotal + nSubDesc)
	nVTax 	  :=    iif(nTax >0.00 , ((nTotal*nTax)/100),0)
	//cSubTotal := 	cSimbM+alltrim(Transform( nSubTotal		, "@R 99,999,999.99"))
	cSubTotal := 	cSimbM+alltrim(Transform( nTotal		, "@R 99,999,999.99")) // assis modificou em 11/11/2024 18:23
	cSubDesc  :="("+cSimbM+alltrim(Transform( nSubDesc  	   			, "@R 99,999,999.99"))+")"
	cTax      := 	cSimbM+alltrim(Transform( nVTax						, "@R 99,999,999.99"))
	// cTotal    := 	cSimbM+alltrim(Transform( ((nTotal - nSubDesc)+nVTax)	, "@R 99,999,999.99")) // assis modificou em 11/11/2024 18:36
	 cTotal    := 	cSimbM+alltrim(Transform( (nTotal+nVTax)	, "@R 99,999,999.99")) // estava assim - assis modificou em 11/11/2024 18:23

	nLinha += 20
	If nSubDesc<>0
		oPrint:Say( nLinha ,436, "Discount", oFontNeg, 050)
		oPrint:SayAlign(  nLinha-8,505, cSubDesc 	,oFontNeg,048,20,,1,0)
		nLinha += 20
//						Else
//							oPrint:Say( 180+((nFimTotal+20)-45), 470 , "", oFontTot, 050)
	End

	If nTax<>0
		oPrint:Say( nLinha, 436 , "TAX("+alltrim(cvaltochar(nTAX))+" %)"					, oFontNeg, 050)
		oPrint:SayAlign(  nLinha-8 ,505, cTax 	,oFontNeg,048,20,,1,0 )
		nLinha += 20
//							nLinha += 20
//						Else
//							oPrint:Say( 180+((nFimTotal+20)-21), 470 , "", oFontTot, 050)
	End

	oPrint:Say( nLinha,436,"TOTAL: ",oFontNeg )
//	oPrint:SayAlign( nLinha-8,505, cSimbM+AllTrim(Transform( nTotalInv,"@R 99,999,999.99" )),oFontNeg,048,20,,1,0 )
	oPrint:SayAlign( nLinha-8,505, cTotal ,oFontNeg,048,20,,1,0 )
	nLinha+=30
	/*

	If cEmpAnt=="01"
	nLinha += 30
	oPrint:Say( nLinha,10,"Deposit Information:",oFont )
	
	nLinha += 10
	oPrint:Say( nLinha,10,"Bank Name: ",oFont )
	oPrint:Say( nLinha,100,cBanco,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Bank Address: ",oFont )
	oPrint:Say( nLinha,100,cEnd,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"SWIFT Address: ",oFont )
	oPrint:Say( nLinha,100,cSwift,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Account Name: ",oFont )
	oPrint:Say( nLinha,100,cAccount,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Account Number: ",oFont )
	oPrint:Say( nLinha,100,cAccNum,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"IBAN: ",oFont )
	oPrint:Say( nLinha,100,cIban,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Beneficiary Customer: ",oFont )
	oPrint:Say( nLinha,100,cBenef,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"CNPJ: ",oFont )
	oPrint:Say( nLinha,100,cCnpj,oFont )
else

	nLinha += 40
	oPrint:Say( nLinha,10,"WIRE INFORMATION",oFont )

	nLinha += 10
	oPrint:Say( nLinha,10,"Bank of America ",oFont )

	nLinha += 10
	oPrint:Say( nLinha,10,"Tracking/Routing Number: 026009593 ",oFont )

	nLinha += 10
	oPrint:Say( nLinha,10,"Account: 483039097601 ",oFont )

	nLinha += 10
	oPrint:Say( nLinha,10,"Name: e-Core IT Solutions",oFont )
	nLinha += 10
	
	oPrint:Say( nLinha,10,"Tax ID 34-2064420",oFont )
End
	
	nLinha += 20
	oPrint:Say( nLinha,10,"Any questions about this Invoice, please contact:",oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,cemail,oFont )
	
	nLinha += 10
	oPrint:Say( nLinha,10,cTel1,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,cTel2,oFont )		
	  */
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R040Box  ³ Autor ³Giovanni Melo          ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040Box( cDesc, nTotal )

	nLinha += 10

	// Box
	oPrint:Box( nLinha,010,nLinha+20,480 ) // Description
	oPrint:Box( nLinha,480,nLinha+20,580 ) // Total

	// Conteudo
//	oPrint:Say(      nLinha+10,015,cDesc,oFont ) 
	oPrint:SayAlign( nLinha+5,015,cDesc,oFont,470,20,,0,0 )

//	oPrint:SayAlign( nLinha+5,485,"USD ",oFont,048,20,,0,0 )
	oPrint:SayAlign( nLinha+5,505, cSimbM+AllTrim(Transform( nTotal,"@R 99,999,999.99" )),oFont,048,20,,1,0 )
	nTotalInv+=nTotal

	nLinha += 10

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R040Perg ³ Autor ³Giovanni Melo          ³ Data ³13/09/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040Perg( cPerg )

	Local aP		:= {}
	Local aHelp		:= {}
	Local nI		:= 0
	Local cSeq		:= ""
	Local cMvCh		:= ""
	Local cMvPar	:= ""

	aAdd(aP,{ "Documento Saida de?"		,"C", TamSX3("D2_DOC")[1]		,0,	"G"  ,	"",	 "SF2"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Serie de?"				,"C", TamSX3("D2_SERIE")[1]		,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Documento Saida ate?"	,"C", TamSX3("D2_DOC")[1]		,0,	"G"  ,	"",	 "SF2"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Serie ate?"				,"C", TamSX3("D2_SERIE")[1]		,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Cliente de?"				,"C", TamSX3("A1_COD")[1]		,0,	"G"  ,	"",	 "SA1"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Loja de?"				,"C", TamSX3("A1_LOJA")[1]		,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Cliente ate?"			,"C", TamSX3("A1_COD")[1]		,0,	"G"  ,	"",	 "SA1"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Loja ate?"				,"C", TamSX3("A1_LOJA")[1]		,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Emissao de?"				,"D", TamSX3("D2_EMISSAO")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Emissao ate?"			,"D", TamSX3("D2_EMISSAO")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })

	aAdd(aHelp,{"Documento Saida Inicial."})
	aAdd(aHelp,{"Serie Inicial."})
	aAdd(aHelp,{"Documento Saida Final."})
	aAdd(aHelp,{"Serie Final."})
	aAdd(aHelp,{"Cliente Inicial."})
	aAdd(aHelp,{"Loja Inicial."})
	aAdd(aHelp,{"Cliente Final."})
	aAdd(aHelp,{"Loja Final."})
	aAdd(aHelp,{"Data de Emissao Inicial."})
	aAdd(aHelp,{"Data de Emissao Final."})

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
