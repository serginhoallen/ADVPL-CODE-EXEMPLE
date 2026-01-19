#Include "Totvs.ch"
#Include "Totvs.ch"
#Include "RPTDEF.CH"
#Include "FwPrintSetup.ch"

#Define nPRODUTO	 01
#Define nPERIODO     02
#Define nBILLED      03
#Define nNOTBILLED   04
#Define nHOURS       05
#Define nNRATE        06
#Define nTOTAL       07
#Define nDOC         08
#Define nEMISSAO     09
#Define nCLIENTE     10
#Define nTPWORK      11
#Define nVENCIMENTO  12
#Define nC6Json      13
#Define nTAMTOTAL    13


// ----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
// || Programa  | ECOR030   | Autor | Leandro Marquardt    | Data |12/09/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Programa que faz a impressao da INVOICE.                    ||
// ||           |                                                             ||
// ||-------------------------------------------------------------------------||
// || Sintaxe   | u_ECOR030()                                                 ||
// ||-------------------------------------------------------------------------||
// || Parametros|                                                             ||
// ||-------------------------------------------------------------------------||
// || Retorno   | Nenhum                                                      ||
// ||-------------------------------------------------------------------------||
// ||  Uso      | Especifico E-CORE                                           ||
// ||-------------------------------------------------------------------------||
// ||                           ULTIMAS ALTERACOES                            ||
// ||-------------------------------------------------------------------------||
// || Programador |  Data  | Motivo da Alteracao                              ||
// ||-------------------------------------------------------------------------||
// ||             |        |                                                  ||
// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
User Function ECOR030(lAuto)

	Local cPerg			:= PadR("ECOR030", Len(SX1->X1_GRUPO), "")
	Local cFilePrint   	:= "invoice1"+ DtoS(MsDate())+StrTran(Time(),":","")
	Local cSession     	:= GetPrinterSession()
	Local aDevice      	:= {}
	Local lPergOk		:= .T.
	Local lPode 		:= .F.
	Local lPrev410      := .F.
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	Local cPasta := '\SPOOL\' // gettemppath(.T.,.T.)

	Default lAuto 		:= .F.

	Private lEnvAutI   := 	SUPERGETMV("EC_ENVAUTI",.F.,.F.) //Envio automatico das Invoices
	Private cSimbM      := iif(cEmpAnt='02','$','')  // Adicionado por Assis, (Podendo usar o MV_SIMB1 SIMB2 ...)

	Private nLinha		:= 0
	Private oFont	 	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontBig 	:= TFont():New("Arial", , 30, , .T., , , , , .F. )
	Private oPrint
	Private oSetup
	private nTax 		:= 0  // Assis 23/10/2024
	Private nSubDesc	:= 0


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

	R030Perg( cPerg )
	if !(lAuto)
		if (FWIsInCallStack("MATA410"))
			lPergOk := Pergunte( cPerg, .F. )
			MV_PAR01:=SF2->F2_DOC
			MV_PAR02:=SF2->F2_DOC
			MV_PAR03:=SF2->F2_SERIE
			MV_PAR04:=SF2->F2_SERIE
			MV_PAR05:=SF2->F2_CLIENTE + SF2->F2_LOJA
			MV_PAR06:=SF2->F2_CLIENTE + SF2->F2_LOJA
			MV_PAR07:=SF2->F2_EMISSAO
			MV_PAR08:=SF2->F2_EMISSAO
			lPergOk:=.T.
			lPrev410      := .T.
		else
			lPergOk := Pergunte( cPerg, .T. )
		endif
	else
		lPergOk := Pergunte( cPerg, .F. )
		MV_PAR01:=SF2->F2_DOC
		MV_PAR02:=SF2->F2_DOC
		MV_PAR03:=SF2->F2_SERIE
		MV_PAR04:=SF2->F2_SERIE
		MV_PAR05:=SF2->F2_CLIENTE + SF2->F2_LOJA
		MV_PAR06:=SF2->F2_CLIENTE + SF2->F2_LOJA
		MV_PAR07:=SF2->F2_EMISSAO
		MV_PAR08:=SF2->F2_EMISSAO
		lPergOk:=.T.
	endif
	if lPergOk
		lAdjustToLegacy := .F.
		lDisableSetup := .T.
		lPDFAsPNG := .F.
		lRaw := .T.
		lServer := .F.
		lTReport := .F.
		lViewPDF := .F.
		oPrint := FWMsPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , /*iif(lHTML,'',cPasta)*/ cPasta  , lDisableSetup , , @oPrint , , , lPdfAsPng , , lViewPDF )
		oPrint:SetFont(oFont)
		oPrint:SetResolution()
		oPrint:SetPortrait()
		oPrint:SetPaperSize(9)
		oPrint:SetMargin(5,5,5,5) //nEsquerda, nSuperior, nDireita, nInferior
		oPrint:nDevice := IMP_PDF
		// Define para salvar o PDF
		oPrint:cPathPDF :='\SPOOL\'
		Processa( {|| R030Imp( MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,MV_PAR08 ) }, "Aguarde","Processando..." ) // Imprime Relatorio
		cNomBol 	:= cFilePrint+'.pdf'
		cPathBol 	:= cPasta + cNomBol
		oPrint:Print() // Abre preview do PDF
		FreeObj(oPrint)
		if lHTML
			nRet:=CpyS2TW(cPathLoc, .T.)
		Else
			cPathBol := cPasta + cNomBol
			cPathLoc := GetTempPath(.T., .F.) + cNomBol
			_CopyFile(cPathBol,cPathLoc )
			nRet := ShellExecute("open", cPathLoc, "", "", 1)
			If nRet <= 32
				MsgStop("Não foi possível abrir Documeto."+ CRLF + cPathLoc, "Atenção")
				lRet:=.F.
			EndIf
		endif
	EndIf
	if lPode .and.  !(lPrev410) .and. lAuto
		aAnexo:={}
		cNomArq 	:=cFilePrint+'.pdf'
		cArqLoc 	:= cPasta + cNomArq
		cArqSrv 	:= '\spool\'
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
		lRet:= U_ECSNDI(cEmail,aAnexo,(UPPER(SA1->A1_EST) <> "EX"),SF2->F2_DOC,alltrim(SA1->A1_NOME))
	endif

Return


// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
// || Funcao    | R030Imp    | Autor | Leandro Marquardt   | Data |12/09/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Faz a impressao da INVOICE.                                 ||
// ||           |                                                             ||
// ||-------------------------------------------------------------------------||
// || Sintaxe   | R030Imp()                                                   ||
// ||-------------------------------------------------------------------------||
// || Parametros|                                                             ||
// ||-------------------------------------------------------------------------||
// || Retorno   |                                                             ||
// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
static Function R030Imp( cDocIni,cDocFim,cSerIni,cSerFim,cClLjIn,cClLjFn,dEmiIni,dEmiFim)

	Local cQuery		:= ""
	Local cAliasTmp		:= GetNextAlias()
	Local cDescPro		:= ""
	Local cPais			:= AllTrim( SuperGetMV( "MV_PAISLOC",.F.,"" ) )
	Local nBilled		:= 0
	Local nNotBilled	:= 0
	Local nTotHours		:= 0
	Local nRate			:= 0
	Local nTotal		:= 0
	Local nX			:= 0
	Local nReg			:= 0
	Local nCont			:= 1
	Local nTotaliza		:= 0
	Local aDados		:= {} //Array(1,10)
	Local lPrimeiro		:= .T.
	Local lRodape		:= .F.
	Local cC6Json		:= ''

	Local lOk			:= .F.
	Local nContX

	cQuery := " SELECT D2.D2_CLIENTE,"
	cQuery += "        D2.D2_LOJA,"
	cQuery += "        D2.D2_PEDIDO,"
	cQuery += "        D2.D2_ITEMPV,"
	cQuery += "        D2.D2_COD,"
	cQuery += "        D2.D2_QUANT,"
	cQuery += "        C6_PRCVEN D2_PRCVEN,"
	cQuery += "        C6_PRCVEN*D2_QUANT D2_TOTAL,"
	cQuery += "        D2.D2_DOC,"
	cQuery += "        D2.D2_SERIE,"
	cQuery += "        F2.F2_EMISSAO,"
	cQuery += "        D2_TES,"
	cQuery += "        C6.C6_VALDESC,"
	cQuery += "        C6_TPWORK"
	cQuery += "   FROM " + RetSQLName("SD2") + " D2,"
	cQuery += "        " + RetSQLName("SF2") + " F2,"
	cQuery += "        " + RetSQLName("SC6") + " C6"
	cQuery += "  WHERE D2.D2_FILIAL   = '" + xFilial("SD2") + "'"
	cQuery += "    AND D2.D2_DOC + D2.D2_SERIE    >= '" + cDocIni + cSerIni + "'"
	cQuery += "    AND D2.D2_DOC + D2.D2_SERIE    <= '" + cDocFim + cSerFim + "'"
	cQuery += "    AND D2.D2_CLIENTE + D2.D2_LOJA >= '" + cClLjIn + "'"
	cQuery += "    AND D2.D2_CLIENTE + D2.D2_LOJA <= '" + cClLjFn + "'"
	cQuery += "    AND D2.D2_EMISSAO			  >= '" + DtoS(dEmiIni) + "'"
	cQuery += "    AND D2.D2_EMISSAO 			  <= '" + DtoS(dEmiFim) + "'"
	cQuery += "    AND F2.F2_FILIAL   			   = '" + xFilial("SF2") + "'"
	cQuery += "    AND F2.F2_DOC      			   = D2.D2_DOC"
	cQuery += "    AND F2.F2_SERIE    			   = D2.D2_SERIE"             // Adicionado por Assis em 13/10/21 - 16:40 para Seek na SE1
	cQuery += "    AND D2.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND F2.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND C6.D_E_L_E_T_ 			  <> '*'"
	cQuery += "    AND C6_FILIAL=D2_FILIAL"
	cQuery += "    AND C6_NUM=D2_PEDIDO"
	cQuery += "    AND C6_ITEM=D2_ITEMPV"

	//cQuery += " ORDER BY D2.D2_DOC, D2.D2_PRCVEN"
	cQuery += " ORDER BY C6_DESCRI,C6_DTAINI, C6_TPWORK, C6_PRCVEN"
	//aviso('cQuery'      ,cQuery , {"Ok"}, 3)
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.F.,.T. )

	MemoWrite( "\queryivc1.sql", cQuery )

	Count To nReg
	dbGoTop()

	dDataI:=ctod("")
	dDataF:=ctod("")
	lAchei:=.f.
	While !eof()



		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek( xFilial("SC6") + ( cAliasTmp )->D2_PEDIDO + ( cAliasTmp )->D2_ITEMPV )

		dbSelectArea("SC5")
		dbSetOrder(1)
		dbSeek(xFilial("SC5")+ ( cAliasTmp )->D2_PEDIDO)

		dbSelectArea("CND")
		dbSetOrder(4)
		dbSeek(xFilial("CND")+ SC5->C5_MDNUMED)

		dbSelectArea("CNF")
		dbSetOrder(2)
		dbSeek(xFilial("CNF")+ CND->CND_CONTRA+CND->CND_REVISA)
		WHILE xFilial("CNF")+ CND->CND_CONTRA+CND->CND_REVISA == CNF_FILIAL+CNF_CONTRA+CNF_REVISA.and.!eof()
			IF CNF_PARCEL==CND->CND_PARCEL
				If CNF->CNF_DTAINI<dDataI.or.Empty(dDataI)
					dDataI:=CNF->CNF_DTAINI
				End
				IF CNF->CNF_DTAFIM>dDataF.or.Empty(dDataF)
					dDataF:=CNF->CNF_DTAFIM
				end
				lAchei:=.t.
				Exit
			End
			dbSkip()
		End
		If lAchei
			Exit
		End

		//   If SC6->C6_DTAINI<dDataI.or.Empty(dDataI)
		//   	dDataI:=SC6->C6_DTAINI
		//   End
		//   IF SC6->C6_DTAFIM>dDataF.or.Empty(dDataF)
		//   	dDataF:=SC6->C6_DTAFIM
		//   end

		dbSelectArea(cAliasTmp)
		dbSkip()
	End
	dbgotop()
	If Empty(dDataI)

		//nesta nota não tem medicoes, só pv avulso
		lAchei:=.f.
		While !eof()

			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek( xFilial("SC6") + ( cAliasTmp )->D2_PEDIDO + ( cAliasTmp )->D2_ITEMPV )

			If SC6->C6_DTAINI<dDataI.or.Empty(dDataI)
				dDataI:=SC6->C6_DTAINI
			End
			IF SC6->C6_DTAFIM>dDataF.or.Empty(dDataF)
				dDataF:=SC6->C6_DTAFIM
			end

			dbSelectArea(cAliasTmp)
			dbSkip()
		End
	End

	cDtIni := Transform( GravaData( dDataI,.F.,6 ),"@R 99/99/9999" )
	cDtFim := Transform( GravaData( dDataF,.F.,6 ),"@R 99/99/9999" )

	cPeriodo := cDtIni + " to " + cDtFim

	dbSelectArea(cAliasTmp)
	dbGoTop()
	ProcRegua( nReg )

	While ( cAliasTmp )->( !EoF() )
		//alert(( cAliasTmp )->D2_PEDIDO + '  -  ' + ( cAliasTmp )->D2_COD)
		lOk := .T.
		IncProc()
		// Period
		cC6Json:=''
		dbSelectArea("SC6")
		dbSetOrder(1)
		If dbSeek( xFilial("SC6") + ( cAliasTmp )->D2_PEDIDO + ( cAliasTmp )->D2_ITEMPV )

			//   cDtIni := Transform( GravaData( SC6->C6_DTAINI,.F.,6 ),"@R 99/99/9999" )
			//   cDtFim := Transform( GravaData( SC6->C6_DTAFIM,.F.,6 ),"@R 99/99/9999" )
			//
			//   cPeriodo := cDtIni + " to " + cDtFim

			// Billed - Not Billed
			If SC6->C6_TPWORK <> "1" // Se nao for vacation
				nBilled		:= ( cAliasTmp )->D2_QUANT
				nNotBilled	:= 0
			Else
				nBilled		:= 0
				nNotBilled	:= ( cAliasTmp )->D2_QUANT
			EndIf

			// carrendo daods para a Variavel cC6Json  com o conteudpo do campo C6_JSON
			cC6Json:=SC6->C6_JSON

		EndIf
		IF     ( cAliasTmp )->C6_TPWORK =="1"
			cAuxDesc:="Vacation"
		ELSEIF ( cAliasTmp )->C6_TPWORK =="2"
			cAuxDesc:="Oncall"
		ELSEIF ( cAliasTmp )->C6_TPWORK =="3"
			cAuxDesc:="Sunday"
		ELSEIF ( cAliasTmp )->C6_TPWORK =="4"
			cAuxDesc:="Holiday"
		ELSEIF ( cAliasTmp )->C6_TPWORK =="5"
			cAuxDesc:="Overtime"
		else
			cAuxDesc:="Regular"
		End

		If MV_PAR09==2 //nao
			cAuxDesc:=""
		End

		cAuxDesc+=u_InfAdInv( ( cAliasTmp )->D2_PEDIDO, ( cAliasTmp )->D2_COD )

		cCliLoja	:= ( cAliasTmp )->D2_CLIENTE + ( cAliasTmp )->D2_LOJA	// Cliente + loja
		nTotHours	:= nBilled + nNotBilled 								// Total hours
		nRate		:= ( cAliasTmp )->D2_PRCVEN								// Rate
		nTotal		:= ( cAliasTmp )->D2_TOTAL								// Total
		IF ( cAliasTmp )->D2_TES $ GetMv("EC_TESVCA")
			nRate		:= 0							// Rate
			nTotal		:= 0
		END
		cDoc		:= ( cAliasTmp )->D2_DOC								// Numero da nota
		cEmissao	:= ( cAliasTmp )->F2_EMISSAO							// Data de emissao
		// Adicionado por Assis em 13/10/21 - 16:40
		dbSelectArea("SE1") //Busca pela data de nVENCIMENTO
		dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM
		dbSeek(xFilial("SE1") + ( cAliasTmp )->D2_SERIE + ( cAliasTmp )->D2_DOC)
		cVencto:= DTOS(SE1->E1_VENCREA)
		//
		dbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek( xFilial("SB1") + ( cAliasTmp )->D2_COD )
			cDescPro := AllTrim( SB1->B1_DESC )							// Professional
		EndIf

		nCont:=0							//  01									  02								 06
		For nContX:=1 to Len(aDados)

			If nRate <> 0
				If cDescPro == aDados[nContX,nPRODUTO] .And. ;
						cPeriodo == aDados[nContX,nPERIODO] .And. ;
						nRate = aDados[nContX,nNRATE] 		  .and. ;
						cAuxDesc==aDados[nContX,nTPWORK]

					nCont:=nContX
					Exit
				End
			Else
				If cDescPro == aDados[nContX,nPRODUTO] .And. ;
						cPeriodo == aDados[nContX,nPERIODO]
					nCont:=nContX
					Exit
				End

			End
		Next

		If nCont==0
			Aadd(aDados,ARRAY(nTAMTOTAL))
			nCont:=Len(aDados)
			Afill(aDados[nCont],0)
		End
		aDados[nCont,nPRODUTO]	:=cDescPro        //01
		aDados[nCont,nPERIODO]	:=cPeriodo			//02
		aDados[nCont,nBILLED]	:=aDados[nCont,nBILLED]+nBilled				// 03
		aDados[nCont,nNOTBILLED]	:=aDados[nCont,nNOTBILLED]+nNotBilled		// 04
		aDados[nCont,nTOTAL]		:=aDados[nCont,nTOTAL]+nTotal			// 07
		If nRate<>0
			aDados[nCont,nNRATE]		:= nRate
		End
		aDados[nCont,nHOURS]		:= nTotHours	// 05
		aDados[nCont,nDOC]			:= cDoc			// 08
		aDados[nCont,nEMISSAO]		:= cEmissao		// 09
		aDados[nCont,nCLIENTE]		:= cCliLoja		// 10
		aDados[nCont,nTPWORK]		:= cAuxDesc    // 11
		aDados[nCont,nVENCIMENTO]	:= cVencto		// 12
		aDados[nCont,nC6Json] 		:= cC6Json		// 13
		nTax 		:= RetTax(( cAliasTmp )->D2_TES)
		nSubDesc    += ( cAliasTmp )->C6_VALDESC			

		( cAliasTmp )->( dbSkip() )

	EndDo

	( cAliasTmp )->( dbCloseArea() )

	cDoc		:= ""
	cEmissao	:= ""
	cVencto     := ""
	nTotaliza	:= 0
	nPagina     :=1
	nTotPag	    :=(int(Len(aDados)/25))+1

	If lOk

		For nX := 1 to Len( aDados )

			If cDoc <> aDados[nX,nDOC] .Or. nLinha > 610

				If nLinha > 610 // Limite da pagina

					R030Cabec( aDados[nX,nCLIENTE],aDados[nX,nEMISSAO],aDados[nX,nDOC],cPais,aDados[nX,nVENCIMENTO],nTotPag )

				ElseIf lPrimeiro

					R030Cabec( aDados[nX,nCLIENTE],aDados[nX,nEMISSAO],aDados[nX,nDOC],cPais,aDados[nX,nVENCIMENTO],nTotPag )
					cDoc		:= aDados[nX,nDOC]
					cEmissao	:= aDados[nX,nEMISSAO]
					cVencto	    := aDados[nX,nVENCIMENTO]
					lPrimeiro	:= .F.

				Else

					R030Rodape( nTotaliza )
					U_EcoRodaPe("01",nLinha+1,30,330)
					nTotaliza := 0
					lPrimeiro := .T.

				EndIf

			EndIf

			If lPrimeiro

				R030Cabec( aDados[nX,nCLIENTE],aDados[nX,nEMISSAO],aDados[nX,nDOC],cPais,aDados[nX,nVENCIMENTO],nTotPag )
				cDoc		:= aDados[nX,nDOC]
				cEmissao	:= aDados[nX,nEMISSAO]
				cVencto	    := aDados[nX,nVENCIMENTO]
				lPrimeiro	:= .F.

			EndIf

			//If cPais == "BRA"
			nRate	:= aDados[nX,nNRATE] //xMoeda( aDados[nX,nNRATE],1,2,SToD(aDados[nX,nEMISSAO]) )
			nTotal	:= aDados[nX,nTOTAL]///xMoeda( aDados[nX,nTOTAL],1,2,SToD(aDados[nX,nEMISSAO]) )
			//sEndIf

			R030Box()
			oPrint:SayAlign( nLinha  ,010,aDados[nX,nPRODUTO],oFont,150,30,,2,0 )
			oPrint:SayAlign( nLinha+8,010,aDados[nX,nTPWORK] ,oFont,150,30,,2,0 )
			oPrint:SayAlign( nLinha+5,160,aDados[nX,nPERIODO],oFont,130,30,,2,0 )
			oPrint:SayAlign( nLinha+5,290,AllTrim( Transform( aDados[nX,nBILLED],"@R 99,999,999.99" ) ),oFont,048,30,,2,0 )
			oPrint:SayAlign( nLinha+5,338,AllTrim( Transform( aDados[nX,nNOTBILLED],"@R 99,999,999.99" ) ),oFont,048,30,,2,0 )
			oPrint:SayAlign( nLinha+5,386,AllTrim( Transform( aDados[nX,nBILLED]+aDados[nX,nNOTBILLED],"@R 99,999,999.99" ) ),oFont,064,30,,2,0 )
			oPrint:SayAlign( nLinha+5,450,AllTrim( Transform( nRate,"@R 99,999,999.99" ) ),oFont,050,30,,2,0 )
			oPrint:SayAlign( nLinha+5,500,AllTrim( Transform( aDados[nX,nBILLED]*nRate,"@R 99,999,999.99" ) ),oFont,080,30,,2,0 )

			nTotaliza += nTotal

			If nX = Len( aDados )
				lRodape := .T.
			EndIf

		Next nX

	Else
		oPrint:Say( nLinha+40,10,"Nenhum dado encontrado com os parâmetros informados.",oFont )
	EndIf

	If lRodape
		R030Rodape( nTotaliza )
		U_EcoRodaPe("01",nLinha+1,30,330)
	EndIf

Return


// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
// || Funcao    | R030Cabec  | Autor | Leandro Marquardt   | Data |12/09/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Imprime cabecalho.                                          ||
// ||           |                                                             ||
// ||-------------------------------------------------------------------------||
// || Sintaxe   | R030Cabec( cExp01,cExp02,cExp03 )                           ||
// ||-------------------------------------------------------------------------||
// || Parametros| cExp01 - Descricao do cliente                               ||
// ||           | cExp02 - Data de emissao                                    ||
// ||           | cExp03 - Numero da INVOICE                                  ||
// ||-------------------------------------------------------------------------||
// || Retorno   |                                                             ||
// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------/
Static Function R030Cabec( cCliente,cEmissao,cDoc,cPais,cVencto,nTotPag )

	Local cLogo 	:= "\system\logo_inv.bmp"
	Local cEnd		:= SUPERGETMV("EC_CABINV1",.F.,"466, Carlos Gomes, 9th floor") //AllTrim( SM0->M0_ENDCOB ) + ", " + AllTrim( SM0->M0_COMPCOB )
	Local cCid		:= SUPERGETMV("EC_CABINV2",.F.,"Porto Alegre, RS, Brazil") //AllTrim( SM0->M0_CIDCOB ) + ", " + AllTrim( SM0->M0_ESTCOB ) + ", " + cPais
	Local cCEP		:= SUPERGETMV("EC_CABINV3",.F.,"90480-000") //AllTrim( SM0->M0_CEPCOB )
	Local cCli		:= ""
	Local cCab		:= ""
	Local nLimite	:= 40
	Private oFont	 	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontBig 	:= TFont():New("Arial", , 30, , .T., , , , , .F. )


	dbSelectArea("SA1")
	dbSetOrder(1)
	If dbSeek( xFilial("SA1") + cCliente )
		cCli := SA1->A1_NOME
		cCab := SA1->A1_CABINV
	EndIf

	nLinha := 10

	oPrint:StartPage() //Inicia uma nova pagina
	oPrint:SayBitmap( nLinha,10,cLogo,160,50 )
	nLinha += 60
	oPrint:Say( nLinha,250,"INVOICE",oFontBig )
	nLinha += 10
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

	// Bloco inserido por Assis  em 13/10/21 - 17:00
	nLinha += 10
	oPrint:Say( nLinha,400,"DUE DATE: ",oFontNeg )
	oPrint:Say( nLinha,500,Transform( GravaData( STOD(cVencto),.F.,6 ),"@R 99/99/9999" ),oFont )
	// Fim
	nLinha += 10
	nQtLin  := MlCount( cCab,nLimite )

	// Comentado por Assis em 26/01/24 - chamado 70040
	//  For nX := 1 to nQtLin
//  
	//  	oPrint:Say( nLinha,400,MemoLine( cCab , nLimite, nX ),oFont )
	//  	nLinha += 10
//  
	//  Next nX

	// Box
	oPrint:Box( nLinha,010,nLinha+30,160 ) // Professional
	oPrint:Box( nLinha,160,nLinha+30,290 ) // Period
	oPrint:Box( nLinha,290,nLinha+15,450 ) // Decimal
	oPrint:Box( nLinha+15,290,nLinha+30,338 ) // Billed
	oPrint:Box( nLinha+15,338,nLinha+30,386 ) // Not Billed
	oPrint:Box( nLinha+15,386,nLinha+30,450 ) // Total Hours
	oPrint:Box( nLinha,450,nLinha+30,500 ) // Rate
	oPrint:Box( nLinha,500,nLinha+30,580 ) // Total

	// Titulos
	oPrint:Say( nLinha+20,055,"PROFESSIONAL",oFontNeg )
	oPrint:Say( nLinha+20,210,"PERIOD",oFontNeg )
	oPrint:Say( nLinha+10,350,"DECIMAL",oFontNeg )
	oPrint:Say( nLinha+25,305,"Billed",oFontNeg )
	oPrint:Say( nLinha+25,345,"Not Billed",oFontNeg )
	oPrint:Say( nLinha+25,395,"Total Hours",oFontNeg )
	oPrint:Say( nLinha+20,465,"RATE",oFontNeg )
	oPrint:Say( nLinha+20,525,"TOTAL",oFontNeg )

	nLinha += 10


	u_ECOR30PG(@nPagina,nTotPag,oPrint)

Return


//   -----------------------------------------------------------------------------
//   -----------------------------------------------------------------------------
//   || Funcao    | R030Rodape | Autor | Leandro Marquardt   | Data |13/09/2016 ||
//   ||-------------------------------------------------------------------------||
//   || Descricao | Imprime rodape.                                             ||
//   ||           |                                                             ||
//   ||-------------------------------------------------------------------------||
//   || Sintaxe   | R030Rodape( nExp01 )                                        ||
//   ||-------------------------------------------------------------------------||
//   || Parametros| nExp01 - Totalizador                                        ||
//   ||-------------------------------------------------------------------------||
//   || Retorno   |                                                             ||
//   -----------------------------------------------------------------------------
//   -----------------------------------------------------------------------------

Static Function R030Rodape( nTotaliza )
	// Local aMVBanco	:= Separa(AllTrim( SuperGetMV( "EC_BCOIN",.F.,"" ) ),"|")
	// Local cBanco	:= ""
	// Local cEnd		:= ""
	// Local cAccNum	:= ""
	// Local cSwift    := AllTrim( SuperGetMV( "EC_SWIFTIN",.F.,"" ) )
	// Local cAccount	:= AllTrim( SuperGetMV( "EC_ACNAMIN",.F.,"" ) )
	// Local cIban		:= AllTrim( SuperGetMV( "EC_IBANIN",.F.,"" ) )
	// Local cBenef	:= AllTrim( SuperGetMV( "EC_BENEFIN",.F.,"" ) )
	// Local cCnpj		:= AllTrim( SuperGetMV( "EC_CNPJIN",.F.,"" ) )
	// Local cEmail	:= AllTrim( SuperGetMV( "EC_EMAILIN",.F.,"" ) )
	// Local cTel1		:= AllTrim( SuperGetMV( "EC_TEL1IN",.F.,"" ) )
	// Local cTel2		:= AllTrim( SuperGetMV( "EC_TEL2IN",.F.,"" ) )
	Private oFont	 	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontBig 	:= TFont():New("Arial", , 30, , .T., , , , , .F. )


						nVTax 	  :=    iif(nTax >0.00 , (((nTotaliza- nSubDesc)*nTax)/100),0)
						cSubTotal := 	cSimbM+alltrim(Transform( nTotaliza					, "@R 99,999,999.99"))
						cSubDesc  :="("+cSimbM+alltrim(Transform( nSubDesc  	   			, "@R 99,999,999.99"))+")"
						cTax      := 	cSimbM+alltrim(Transform( nVTax						, "@R 99,999,999.99"))
						cTotal    := 	cSimbM+alltrim(Transform( ((nTotaliza+nVTax)-nSubDesc)	, "@R 99,999,999.99"))

	nLinha += 30
						If nSubDesc<>0
							oPrint:Box( nLinha,500,nLinha+30,580 ) // Total
							oPrint:SayAlign( nLinha+5 ,440, "Discount", oFont,080,20,,2,0 ) 
							oPrint:SayAlign( nLinha-5,500, cSubDesc 	,oFont,080,20,,2,0 ) 
							nLinha += 30
//						Else
//							oPrint:Say( 180+((nFimTotal+20)-45), 470 , "", oFontTot, 050)
						End

						If nTax<>0
							oPrint:Box( nLinha,500,nLinha+30,580 ) // Total
							oPrint:SayAlign( nLinha+5, 440 , "TAX("+alltrim(cvaltochar(nTAX))+" %)"					,oFont,080,20,,2,0 ) 
							oPrint:SayAlign( nLinha+5 ,500, cTax 	,oFont,080,20,,2,0 ) 
							nLinha += 30
//							nLinha += 20
//						Else
//							oPrint:Say( 180+((nFimTotal+20)-21), 470 , "", oFontTot, 050)
						End

	oPrint:Box( nLinha,500,nLinha+30,580 ) // Total
	oPrint:SayAlign( nLinha+5,440,"Total",oFont,080,20,,2,0 )
//	oPrint:SayAlign( nLinha+5,500,"USD " + AllTrim( Transform( nTotaliza,"@R 99,999,999.99" ) ),oFontNeg,080,20,,2,0 )
	oPrint:SayAlign( nLinha+5,500,cTotal,oFontNeg,080,20,,2,0 )
	nLinha += 40
//   	If cEmpAnt=="01"
//   	dbSelectArea("SA6")
//   	dbSetOrder(1)
//   		If dbSeek( xFilial("SA6") + aMVBanco[1] + aMVBanco[2] + aMVBanco[4] )
//   	
//   		cBanco	:= SA6->A6_NOME
//   		cEnd	:= "Agência " + AllTrim(SA6->A6_AGENCIA) + " - " + AllTrim(SA6->A6_END) + " - " + AllTrim(SA6->A6_MUN) + " - " + AllTrim(SA6->A6_EST)
//   		cAccNum	:= "Ag.: " + AllTrim(SA6->A6_AGENCIA) +"-" + AllTrim(SA6->A6_DVAGE) + ", " + "Account " + AllTrim(SA6->A6_NUMCON) + "-" + AllTrim(SA6->A6_DVCTA)
//   	
//   		EndIf
//       
//   	nLinha += 40
//   	oPrint:Say( nLinha,10,"Deposit Information:",oFont )
//   
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Bank Name:",oFont )
//   	oPrint:Say( nLinha,100,cBanco,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Bank Address:",oFont )
//   	oPrint:Say( nLinha,100,cEnd,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"SWIFT Address:",oFont )
//   	oPrint:Say( nLinha,100,cSwift,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Account Name:",oFont )
//   	oPrint:Say( nLinha,100,cAccount,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Account Number:",oFont )
//   	oPrint:Say( nLinha,100,cAccNum,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"IBAN:",oFont )
//   	oPrint:Say( nLinha,100,cIban,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Beneficiary Customer:",oFont )
//   	oPrint:Say( nLinha,100,cBenef,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"CNPJ: ",oFont )
//   	oPrint:Say( nLinha,100,cCnpj,oFont )    
//   	else
//   
//   	nLinha += 40
//   	oPrint:Say( nLinha,10,"WIRE INFORMATION",oFont )
//   
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Bank of America ",oFont )
//   
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Tracking/Routing Number: 026009593 ",oFont )
//   
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Account: 483039097601 ",oFont )
//   
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,"Name: e-Core IT Solutions",oFont )
//   	nLinha += 10
//   	
//   	oPrint:Say( nLinha,10,"Tax ID 34-2064420",oFont )
//   	End
//   	
//   	nLinha += 20
//   	oPrint:Say( nLinha,10,"Any questions about this Invoice, please contact:",oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,cemail,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,cTel1,oFont )
//   	nLinha += 10
//   	oPrint:Say( nLinha,10,cTel2,oFont )  
//                   
Return


//   -----------------------------------------------------------------------------
//   -----------------------------------------------------------------------------
//   || Funcao    | R030Perg   | Autor | Leandro Marquardt   | Data |12/09/2016 ||
//   ||-------------------------------------------------------------------------||
//   || Descricao | Cria grupo de perguntas                                     ||
//   ||           |                                                             ||
//   ||-------------------------------------------------------------------------||
//   || Sintaxe   | R030Perg( cExp01 )                                          ||
//   ||-------------------------------------------------------------------------||
//   || Parametros| cExp01 - Grupo de Perguntas                                 ||
//   ||-------------------------------------------------------------------------||
//   || Retorno   |                                                             ||
//   -----------------------------------------------------------------------------
//   -----------------------------------------------------------------------------
Static Function R030Box()

	nLinha += 20
	oPrint:Box( nLinha,010,nLinha+30,160 ) // Professional
	oPrint:Box( nLinha,160,nLinha+30,290 ) // Period
	oPrint:Box( nLinha,290,nLinha+30,450 ) // Decimal
	oPrint:Box( nLinha,290,nLinha+30,338 ) // Billed
	oPrint:Box( nLinha,338,nLinha+30,386 ) // Not Billed
	oPrint:Box( nLinha,386,nLinha+30,450 ) // Total Hours
	oPrint:Box( nLinha,450,nLinha+30,500 ) // Rate
	oPrint:Box( nLinha,500,nLinha+30,580 ) // Total

Return


//  -----------------------------------------------------------------------------
//  -----------------------------------------------------------------------------
//  || Funcao    | R030Perg   | Autor | Leandro Marquardt   | Data |12/09/2016 ||
//  ||-------------------------------------------------------------------------||
//  || Descricao | Cria grupo de perguntas                                     ||
//  ||           |                                                             ||
//  ||-------------------------------------------------------------------------||
//  || Sintaxe   | R030Perg( cExp01 )                                          ||
//  ||-------------------------------------------------------------------------||
//  || Parametros| cExp01 - Grupo de Perguntas                                 ||
//  ||-------------------------------------------------------------------------||
//  || Retorno   |                                                             ||
//  -----------------------------------------------------------------------------
//  -----------------------------------------------------------------------------
Static Function R030Perg( cPerg )

	Local aP		:= {}
	Local aHelp		:= {}
	Local nI		:= 0
	Local cSeq		:= ""
	Local cMvCh		:= ""
	Local cMvPar	:= ""

	aAdd(aP,{ "Documento de?"	,"C", TamSX3("D2_DOC")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Documento até?"	,"C", TamSX3("D2_DOC")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Série de?"		,"C", TamSX3("D2_SERIE")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Série até?"		,"C", TamSX3("D2_SERIE")[1]	,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Cliente/Loja de?","C", TamSX3("A1_COD")[1]+TamSX3("A1_LOJA")[1]	,0,	"G"  ,	"",	 "CLL"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Cliente/Loja até?","C", TamSX3("A1_COD")[1]+TamSX3("A1_LOJA")[1]	,0,	"G"  ,	"",	 "CLL"	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Emissão de?"		,"D", 10					,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Emissão até?"	,"D", 10					,0,	"G"  ,	"",	 ""	,  "",	  "",	 "",	  "",	 ""     })
	aAdd(aP,{ "Worklog Type na Descrição?"	,"C", 1					,0,	"C"  ,	"",	 ""	,  "SIM",	  "",	 "",	  "",	 ""     })

	aAdd(aHelp,{"Documento Inicial."})
	aAdd(aHelp,{"Documento Final."})
	aAdd(aHelp,{"Série Inicial."})
	aAdd(aHelp,{"Série Final."})
	aAdd(aHelp,{"Cliente/Loja Inicial."})
	aAdd(aHelp,{"Cliente/Loja Final."})
	aAdd(aHelp,{"Data de Emissão Inicial."})
	aAdd(aHelp,{"Data de Emissão Final."})
	aAdd(aHelp,{"Incluir o Worklog Type junto a Descrição do Recurso?"})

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

//------------------------------------------------------------------------------------------
User Function EcoRodaPe(cModelo,XnLinha,XnColu,XnColuB)
//------------------------------------------------------------------------------------------
	Local aDados    :={}
	local aDadoB	:={}
	Local cEmail	:= AllTrim( SuperGetMV( "EC_EMAILIN",.F.,"" ) )
	Local cTel1		:= AllTrim( SuperGetMV( "EC_TEL1IN",.F.,"" ) )
	Local cTel2		:= AllTrim( SuperGetMV( "EC_TEL2IN",.F.,"" ) )
	Local nK
	Local nColuna:=10
	Local nColunb:=0
	default nTotPag := 1
	Private oFont	 	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Private oFontBig 	:= TFont():New("Arial", , 30, , .T., , , , , .F. )
	if pcount()>1
		nLinha:=XnLinha
	endif
	if pcount()>2
		nColuna:=XnColu
	endif
	if pcount()>3
		nColunb:=XnColuB
	endif
	For nK:=1 to 20
		cLinha:=Strzero(nK,2)
		cTexto:= GetNewPar("EC_INV"+cLinha+cModelo,"")
		If Empty(cTexto)
			cTexto:= GetNewPar("EC_INV"+cLinha,"")
		End
		If !Empty(cTExto)
			Aadd(aDados,alltrim(cTexto))
		End
		// Coluna B  - Assis 56993
		cTexto:= GetNewPar("EC_INVB"+cLinha,"")
		If !Empty(cTexto)
			Aadd(aDadoB,alltrim(cTexto))
		End
		// Fim coluna B
	Next
	For nK:=1 to Len(aDados)
		if '<b>'$aDados[nK]
			aDados[nK]:=StrTran(aDados[nK],'<b>','')
			aDados[nK]:=StrTran(aDados[nK],'</b>','')
			oPrint:Say( nLinha,nColuna,aDados[nK],oFontNeg )
		else
			oPrint:Say( nLinha,nColuna,aDados[nK],oFont )
		endif
		if nColunb >0
			if len(aDadoB)>0 .and. nK<=len(aDadoB)
				if '<b>'$aDadoB[nK]
					aDadoB[nK]:=StrTran(aDadoB[nK],'<b>','')
					aDadoB[nK]:=StrTran(aDadoB[nK],'</b>','')
					oPrint:Say( nLinha,nColunb,aDadoB[nK],oFontNeg )
				else
					oPrint:Say( nLinha,nColunb,aDadoB[nK],oFont )
				endif
			endif
		endIf
		nLinha += 10
	Next
	if cModelo <> '03'
		nLinha += 20
		oPrint:Say( nLinha,nColuna,"Any questions about this Invoice, please contact:",oFont )
		nLinha += 10
		oPrint:Say( nLinha,nColuna,cemail,oFont )
		nLinha += 10
		oPrint:Say( nLinha,nColuna,cTel1,oFont )
		nLinha += 10
		oPrint:Say( nLinha,nColuna,cTel2,oFont )
	endif
RETURn

//-------------------------------------------------
User Function InfAdInv(cPedido,cProduto)
//-------------------------------------------------
	Local aArea:=GetArea()
	Local cInfAd:=""

	cContrato:=Posicione("SC5",1,xFilial('SC5')+cPedido,'C5_MDCONTR')

	If Empty(cContrato)

		cQuery := " SELECT Z2_CONTRAT "
		cQuery += " FROM " + RetSQLName("SZ2") + " SZ2"
		cQuery += " WHERE Z2_FILIAL='" + xFilial("SZ2") + "'"
		cQuery += " AND Z2_PEDIDO='" + cPedido + "'"
		cQuery += " AND Z2_PROMED='" + cProduto + "'"
		cQuery += " AND SZ2.D_E_L_E_T_=''"

		MemoWrite("\ecor030_1.sql",cQuery)

		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.F.,.T. )
		dbSelectArea("TMP")

		if !eof()
			cContrato:=TMP->Z2_CONTRAT
		End
		dbCloseArea()

	End
	If !Empty(cContrato)
		cInfAd	 :=Alltrim(Posicione("CN9",1,xFilial("CN9")+cContrato,'CN9_INFADI'))
	End
	RestArea(aArea)

Return cInfAd

//--------------------------------------------------------------------
User Function ECOR30PG(nPag,nTotPag,oObj,nLinha,nColun)
//--------------------------------------------------------------------
	Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
	Default nLinha := 800
	Default nColun := 250
	If nTotPag<>0
		oObj:Say( nLinha,nColun,"Page "+Str(nPag++,3)+"/"+Str(nTotPag,2),oFontNeg )
	Else
		oObj:Say( nLinha,nColun,"Page "+Str(nPag++,3),oFontNeg )
	End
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
	oPrint:Say( nLinha,10,"Bank Name:",oFont )
	oPrint:Say( nLinha,100,cBanco,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Bank Address:",oFont )
	oPrint:Say( nLinha,100,cEnd,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"SWIFT Address:",oFont )
	oPrint:Say( nLinha,100,cSwift,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Account Name:",oFont )
	oPrint:Say( nLinha,100,cAccount,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Account Number:",oFont )
	oPrint:Say( nLinha,100,cAccNum,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"IBAN:",oFont )
	oPrint:Say( nLinha,100,cIban,oFont )
	nLinha += 10
	oPrint:Say( nLinha,10,"Beneficiary Customer:",oFont )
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
*/
