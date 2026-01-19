#Include 'Totvs.ch'
#Include 'RPTDEF.CH'
#Include 'FwPrintSetup.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ECOR060   ³ Autor ³Manoel Mariante        ³ Data ³jul/2018  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Invoice Modelo Atlassian                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ECOR060                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOR060()

Local cPerg	   		:= PadR( "ECOR060", Len(SX1->X1_GRUPO) )
Local cQuery		:= ""
Local aCabInfo	:= {}
//Local nSubTotal := 0
//Variáveis de controle do FWMSPRINTER
Local cFilePrint   	:= "invoice3"+ DtoS(MsDate())+StrTran(Time(),":","")
Local cPathInServer	:= GetTempPath(.F., .T.)
Local cSession     	:= GetPrinterSession()
Local aDevice      	:= {}
Local nk
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	Local cPasta :=GetTempPath(.F., .T.)

Private nLin		:= 130 // Linha inicial para a impressao dos itens
Private oFontHdEmp	:= TFont():New("Arial", , 20, , .T., , , , , .F. )
Private oFontEmp	:= TFont():New("Arial", , 10, , .F., , , , , .F. )
Private oFontBox	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
Private oFontHdIt	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
Private oFontItem	:= TFont():New("Arial", , 11, , .F., , , , , .F. )
Private oFontTot	:= TFont():New("Arial", , 12, , .T., , , , , .F. )
Private oFont12		:= TFont():New("Arial", , 12, , .F., , , , , .F. )
Private oFontNeg 	:= TFont():New("Arial", , 10, , .T., , , , , .F. )
Private oPrint
Private cBorder:= "-9"
Private cFBorder := "-9"
Private dDtIPipe
Private dDtFPipe
Private cCalend            

aPlan:={}
aOther:={}
aCabec:={}
Aadd(aPlan ,{'Professional','Position','Product','Pipeline Days',;
'Training Days','Working Days','Pipeline Days %','Training Days %','Working Days %',;
'Base Monthly Fee','Base Monthly Fee/2','Calc Fee','Remarks'})

Aadd(aOther,{'Type','Date','Professional','Position','Value'})
Aadd(aCabec,{'Parameter','Value'})

cOldCfg := __SetPicture("AMERICAN")
	

_LENPLAN :=Len(aPlan[1])
_LENOTHER:=Len(aOther[1])
_LENCABEC:=Len(aCabec[1])

_OTHTIPO:=1
_OTHDATA:=2
_OTHPROF:=3
_OTHQTD :=4
_OTHVLR :=5

_POSPROF:=1
_POSPOSI:=2
_POSPROD:=3
_POSPIPEDAY:=4
_POSTRAIDAY:=5
_POSWORKDAY:=6
_POSPIPEPER:=7
_POSTRAIPER:=8
_POSWORKPER:=9
_POSBASE:=10
_POSQUINZ:=11
_POSCALCFEE:=12
_POSREMARKS:=13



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

u_MyPutSx1( cPerg ,{"01","Invoice     ? " 			,"Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","C", 9,0,"G","   " ,"mv_par01"})
u_MyPutSx1( cPerg ,{"02","Serie        ? " 			,"Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","C", 3,0,"G","   " ,"mv_par02"})
u_MyPutSx1( cPerg ,{"03","P.O. Number  ? " 			,"Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","C",30,0,"G","   " ,"mv_par03"})
u_MyPutSx1( cPerg ,{"04","To generate spreadsheet? ","Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","N", 1,0,"C","   " ,"mv_par04",1,"Sim","Yes","Si","Não","No","No"})
u_MyPutSx1( cPerg ,{"05","Path+File Name(no extension)? "	,"Do Cliente    ? ","Start Date            ? "  ,"mv_ch1","C", 50,0,"G","  " ,"mv_par05"})

If Pergunte(cPerg,.T.)
	
	nFlags := PD_ISTOTVSPRINTER
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )
	
	oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 2)
	
	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.
	
	oPrint := FWMSPrinter():New( cFilePrint , IMP_PDF  , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )
	// Ordem obrigatoria de configuracao do relatorio
	oPrint:SetResolution(78)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(0,0,0,0)
	oPrint:nDevice := IMP_SPOOL
	
	If ! oSetup:Activate() == PD_OK // PD_OK =1
		__SetPicture(cOldCfg)

		return
	End
	
	If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL
		oPrint:nDevice := IMP_SPOOL
		// Salva impressora selecionada
		fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
		oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF
		oPrint:nDevice := IMP_PDF
		// Define para salvar o PDF
		oPrint:cPathPDF := cPasta
	EndIf
	
	cQuery += " SELECT C6_ENTREG,C6_QTDVEN,C6_VALOR,C6_VALDESC, C6_DESCRI , B1_AGSIGLA , C6_TPWORK, D2_CLIENTE, D2_LOJA, C5_MDNUMED,D2_COD,B1_DESC,B1_FABRIC "//REVISAR B1_FABR
	cQuery += " FROM "+RETSQLNAME("SD2")+" SD2, "+RETSQLNAME("SB1")+" SB1, "+RETSQLNAME("SC5")+" SC5,"+RETSQLNAME("SC6")+" SC6"
	cQuery += " WHERE SB1.B1_COD =  SD2.D2_COD "
	cQuery += " AND SD2.D2_DOC     = '" + MV_PAR01	+ "' "
	cQuery += " AND SD2.D2_SERIE   = '" + MV_PAR02	+ "' "
	cQuery += " AND SC5.C5_FILIAL  = SC6.C6_FILIAL"
	cQuery += " AND SC5.C5_NUM = C6_NUM "
	cQuery += " AND SD2.D2_PEDIDO  =  SC6.C6_NUM "
	cQuery += " AND SD2.D2_ITEMPV  =  SC6.C6_ITEM "
	cQuery += " AND SD2.D2_FILIAL  =  '"+xFilial("SD2")+"'"
	cQuery += " AND SD2.D_E_L_E_T_ <> '*'"
	cQuery += " AND SB1.B1_FILIAL  =  '"+xFilial("SB1")+"'"
	cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
	cQuery += " AND SC6.C6_FILIAL  =  D2_FILIAL"
	cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
	cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
	cQuery += " ORDER BY C5_MDNUMED DESC "
	
	MemoWrite("\ECOR060.SQL", cQuery)
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ), "TRBX",.F.,.T. )
	
	dbSelectArea("TRBX")
	
	IF EOF()
		alert('Nothing to do...')
		__SetPicture(cOldCfg)

		return
	End
	
	nTotalMed:=0
	
	dbSelectArea("SE1") //Busca pela data de vencimento
	dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM
	dbSeek(xFilial("SE1") + MV_PAR02+MV_PAR01)
	aAdd(aCabInfo, SE1->E1_EMISSAO)	//emissao
	aAdd(aCabInfo, SE1->E1_VENCTO)	//Due Date	- 2
	
	//Bill Box
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek( xFilial("SA1") + TRBX->D2_CLIENTE +  TRBX->D2_LOJA )
	aAdd(aCabInfo, SA1->A1_NOME)//Bunge 	- 3
	aAdd(aCabInfo, SA1->A1_END)	//Rua		- 4
	aAdd(aCabInfo, SA1->A1_MUN)	//Municipio	- 5
	aAdd(aCabInfo, SA1->A1_EST)	//Estado	- 6
	aAdd(aCabInfo, SA1->A1_CEP)	//CEP		- 7
	aAdd(aCabInfo, SA1->A1_CABINV)	//Route To	- 8		cCab := SA1->A1_CABINV
	
	//Invoice Info
	aAdd(aCabInfo, MV_PAR01)		//Invoice number	- 9
	
	nPagina:=1
	nTotPag:=1
	cTexto:=""
	aInvoice:={}
	lFirst:=.t.
	aRet:={}
	
	//MONTO AS LINHA DAS HORAS MEDIDAS (FEE MENSAL)
	WHILE !EOF()
		
		IF EMPTY(TRBX->C6_TPWORK) //MEDICAO NORMAL
			
			nTotalMed+=TRBX->C6_VALOR
			
			iF !Empty(TRBX->C5_MDNUMED)
				aRet:=u_fDetContra(TRBX->C5_MDNUMED)
			END
			
			If !Empty(TRBX->C5_MDNUMED)
				fDetWLogs(TRBX->C5_MDNUMED,@aOther)
			end
			
			If lFirst.and.Len(aRet)>=13
				Aadd(aCabec,Array(_LENCABEC))
				aCabec[2,1]:='Business Days'
				aCabec[2,2]:=Str(aRet[12],3)
				
				Aadd(aCabec,Array(_LENCABEC))
				aCabec[3,1]:='Holydays'
				aCabec[3,2]:=Str(aRet[13],3)
				
				lFirst:=.f.
			End
			
			IF EMPTY(cTexto).And.!Empty(TRBX->C5_MDNUMED)
				
				dDtaIni:=aRet[1]
				dDtaFim:=aRet[2]
				cTexto:="OUTSOURCED SUPPORT FOR PERIOD BETWEEN "+fDatFormat(dDtaIni,'2')+" AND "+fDatFormat(dDtaFim,'2')+" - PO "+MV_PAR03
				
				//carrega os contratos que estao em pipe
				fCntPipe(TRBX->D2_CLIENTE, TRBX->D2_LOJA,dDtaFim,@aPlan)
				
				dbSelectArea("TRBX")
			END
			Aadd(aPlan,Array(_LENPLAN))
			
			aPlan[Len(aPlan),_POSPROF]		:=Alltrim(TRBX->B1_DESC)
			aPlan[Len(aPlan),_POSPOSI]		:=fQueSigla(TRBX->B1_AGSIGLA)  //POSITION
			aPlan[Len(aPlan),_POSPROD]		:=''      	//PRODUCT
			//aPlan[Len(aPlan),_POSSTART]		:=Dtoc(aRet[3])	//START DATE
			//aPlan[Len(aPlan),_POSBILSTA]	:=Dtoc(aRet[4])	//BIL START DATE
			aPlan[Len(aPlan),_POSPIPEDAY]	:=Str(aRet[6],3)	//PIPE DAYS
			aPlan[Len(aPlan),_POSTRAIDAY]	:=Str(aRet[7],3)	//TRAIN DAYS
			aPlan[Len(aPlan),_POSWORKDAY]	:=Str(aRet[8],3)	//FULL DAYS
			aPlan[Len(aPlan),_POSPIPEPER]	:=Transform(aRet[6]/aRet[12]*100,"@E 999.99")	//PIPE VALUE
			aPlan[Len(aPlan),_POSTRAIPER]	:=Transform(aRet[7]/aRet[12]*100,"@E 999.99")	//TRAIN VALUE
			aPlan[Len(aPlan),_POSWORKPER]	:=Transform(aRet[8]/aRet[12]*100,"@E 999.99")	//FULL VALUE
			aPlan[Len(aPlan),_POSBASE]		:=Transform(aRet[5],"@E 999,999,999.99")	//RATE BASE
			aPlan[Len(aPlan),_POSQUINZ]		:=Transform(aRet[5]/2,"@E 999,999,999.99")	//RATE BASE MONTL
			aPlan[Len(aPlan),_POSCALCFEE]	:=Transform(TRBX->C6_VALOR,"@E 999,999,999.99") //CALC FEE
			aPlan[Len(aPlan),_POSREMARKS]	:=''			//REMARKS
			
		ELSE
			
			If TRBX->C6_TPWORK=="O"
				//carga dos dados da planilha
				Aadd(aOther,Array(_LENOTHER))
				nPos:=Len(aOther)
				aOther[nPos,_OTHVLR]:=transform(TRBX->C6_VALOR,"@E 999,999,999.99")
				aOther[nPos,_OTHQTD]:=fQueSigla(TRBX->B1_AGSIGLA)  //POSITION
				aOther[nPos,_OTHTIPO]:='Other'
				aOther[nPos,_OTHDATA]:=TRBX->C6_ENTREG
				aOther[nPos,_OTHPROF]:=Alltrim(TRBX->C6_DESCRI )
			End
			
			IF TRBX->C6_TPWORK<>"O"
				cDsWork:=fQueTpWL(TRBX->C6_TPWORK)+" FEE "
			ELSE
				cDsWork:=Alltrim(TRBX->C6_DESCRI )
			end
			
			//carga dos dados da invoice
			nPos := aScan(aInvoice,{|x| x[1] == cDsWork })
			IF nPos==0
				Aadd(aInvoice,{cDsWork,TRBX->C6_VALOR})
			Else
				aInvoice[nPos,2]:=aInvoice[nPos,2]+TRBX->C6_VALOR
			End
		End
		dbskip()
		Loop
	End
	
	dbSelectArea("TRBX")
	dbCloseArea()
	
	_POSVLR:=500
	
	nLinTot:=R060CABEC(aCabInfo,Len(aInvoice)+1) //Funcao para nova pagina de relatorio
	nTotalGeral:=nTotalMed
	
	oPrint:Say(      nLin,035 , cTexto, oFontItem)
	oPrint:SayAlign( nLin-10,_POSVLR-50, 'USD ',oFontItem,78,10,,1,0 )
	oPrint:SayAlign( nLin-10,_POSVLR+10, Transform(nTotalMed,"@e 999,999,999.99"),oFontItem,78,10,,1,0 )
	oPrint:Line(nLin-12, _POSVLR-10, nLin+12, _POSVLR-10 , , cBorder )
	
	nLin += 12
	
	oPrint:Line(nLin, 030, nLin, 615,,cBorder )
	nLin+=12
	
	For nK:=1 to Len(aInvoice)
		If nLin>1000
			oPrint:EndPage()
			nLinTot:=R060CABEC(aCabInfo,Len(aInvoice)+1)
		EndIf
		
		oPrint:SayAlign( nLin-10,035, aInvoice[nK,1], oFontItem, 325,10,,0,0 )
		oPrint:SayAlign( nLin-10,_POSVLR-50, 'USD ',oFontItem,78,10,,1,0 )
		oPrint:SayAlign( nLin-10,_POSVLR+10, Transform(aInvoice[nK,2],"@e 999,999,999.99"),oFontItem,78,10,,1,0 )
		
		oPrint:Line(nLin-12, _POSVLR-10, nLin+12, _POSVLR-10 , , cBorder )
		
		nLin += 12
		nTotalGeral+=aInvoice[nK,2]
		
		oPrint:Line(nLin, 030, nLin, 615,,cBorder )
		nLin+=12
	next
	
	//oPrint:Say( nlinFimBox+20, _POSVLR-50 , "TOTAL"	, oFontTot, 050)
	oPrint:Say( nLinTot,_POSVLR-50 , "TOTAL"	, oFontTot, 050)
	oPrint:Say( nLinTot,_POSVLR+05 , 'USD '       							    ,oFontTot)
	oPrint:Say( nLinTot,_POSVLR+32 , Transform(nTotalGeral,"@e 999,999,999.99"),oFontTot)

	//oPrint:Say(nLinTot, _POSVLR-50 , 'USD '+Transform(nTotalGeral,"@e 999,999,999.99"), oFontTot, 050)
	
	nLinha:=nLinTot+50
	U_EcoRodaPe("01")
	nLin:=nLinha+12
	
				if lHTML
					cNomBol 	:= cFilePrint+'.pdf'
					cPathLoc 	:= cPasta + cNomBol
					nRet:=CpyS2TW(cPathLoc, .T.)
				endif

	oPrint:Preview()
	
	FreeObj(oPrint)
	
	For nK:=2 to Len(aOther)
		aOther[nK,_OTHDATA]:=dTOC(Stod(aOther[nK,_OTHDATA])) 
		aOther[nK,_OTHVLR] :=transform(aOther[nK,_OTHVLR],"@E 999,999,999.99")
	Next
	If len(aOther)==1
		Aadd(aOther,Array(_LENOTHER))
		nPos:=Len(aOther)
		aOther[nPos,_OTHVLR]:=transform(0,"@E 999,999,999.99")
		aOther[nPos,_OTHQTD]:=fQueSigla(TRBX->B1_AGSIGLA)  //POSITION
		aOther[nPos,_OTHTIPO]:=''
		aOther[nPos,_OTHDATA]:=''
		aOther[nPos,_OTHPROF]:=''
	End
	
	u_MakeExcel({{'Parameters','Contract Roles'},{'Invoice','Period Between '+fDatFormat(dDtaIni,'2')+" and "+fDatFormat(dDtaFim,'2') },{'Others','Worklogs And Others'}},{aCabec,aPlan,aOther},Alltrim(mv_par05))
	
EndIf

__SetPicture(cOldCfg)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R060CABEC³ Autor ³ Gregory Araujo        ³ Data ³21/07/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para criar a estrutura e nova pagina de Relatorio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R060CABEC(aCabInfo,nTamInv)

//Local cMail	:= SuperGetMv( "EC_EMAILIN"	, .F. , "" )
//Local cFone	:= SuperGetMv( "EC_TEL1IN"	, .F. , "" )
Local cLogo	:= "\system\logo_inv.bmp"
//Local cDtPic	:= "@R 99/99/9999"
	Local cEnd		:= SUPERGETMV("EC_CABINV1",.F.,"466, Carlos Gomes, 9th floor") //AllTrim( SM0->M0_ENDCOB ) + ", " + AllTrim( SM0->M0_COMPCOB )
	Local cCid		:= SUPERGETMV("EC_CABINV2",.F.,"Porto Alegre, RS, Brazil") //AllTrim( SM0->M0_CIDCOB ) + ", " + AllTrim( SM0->M0_ESTCOB ) + ", " + cPais
	Local cCEP		:= SUPERGETMV("EC_CABINV3",.F.,"") //AllTrim( SM0->M0_CEPCOB )
/*If cEmpAnt=="02"
	cEnd		:= "50 MAIN STREET SUITE 1000"
	cCid		:= "WHITE PLAINS, NY, 10606, USA"
	cCep		:=""
ENd*/

oBrush1 := TBrush():New( , CLR_HGRAY)

nLin := 30
oPrint:StartPage()

// Caixa do Logotipo
oPrint:SayBitmap( -10,20, cLogo ,160,50)

//Invoice Header
dbSelectArea("SM0")
dbSeek( cEmpAnt + cFilAnt )
oPrint:Say( nLin, 250,'INVOICE', oFontHdEmp, 050)

nLin := 70

oPrint:Say( nLin, 030, cEnd			, oFontEmp, 050)		//Endereço
oPrint:Say( nLin, 400, aCabInfo[3]	, oFont12, 050)

nLin+=12
oPrint:Say( nLin, 030, cCid+", "+ cCEP , oFontEmp, 050)	//Cep
oPrint:Say( nLin, 400, "Date"			, oFont12, 050)
oPrint:Say( nLin, 500, fDatFormat( aCabInfo[1],'2') , oFont12, 050)

nLin+=12
//oPrint:Say( nLin, 030, cFone , oFontEmp, 050)							//Fone
oPrint:Say( nLin, 400, "Invoice #"		, oFont12, 050)
oPrint:Say( nLin, 500, aCabInfo[9]	, oFont12, 050)

nLin+=12
//oPrint:Say( nLin, 030,	cMail	, oFontEmp, 050)							//E-mail
oPrint:Say( nLin, 400, "Due Date"		, oFont12, 050)
oPrint:Say( nLin, 500, fDatFormat( aCabInfo[2],'2')	, oFont12, 050)
nLin+=12

nlinFimBox:=nLin+24+24+(nTamInv*24)

oPrint:Box( nLin, 030 , nlinFimBox, 615, cBorder ) //aqui
nLin+=12

oPrint:Say( nLin, 150, "DESCRIPTION"	, oFontHdIt, 050)

oPrint:Line(nLin-12, _POSVLR-10, nLin+12, _POSVLR-10 , , cBorder )
oPrint:Say( nLin   , _POSVLR   , "        TOTAL"	, oFontHdIt, 050)

//oPrint:Say( nLin-10,_POSVLR, "        TOTAL" ,oFontTot,78,10,,1,0 )

nLin+=12

oPrint:Line(nLin, 030, nLin, 615,,cBorder )

nLin += 12

u_ECOR30PG(@nPagina,nTotPag,oPrint)

Return (nlinFimBox-10)

//-----------------------------------------------------------------------------
User Function fDetContra(cNumMed)
//-----------------------------------------------------------------------------
Local dDtaIni:=Ctod("")
Local dDtaFim:=Ctod("")
Local nPipeL:=0
Local nTrain:=0
Local nFull:=0
Local nVlrDUtil:=0
lOCAL AREA:=GETAREA()

dbSelectArea("CND")
dbSetOrder(4)
dbSeek(xFilial("CND")+cNumMed)

dbSelectArea("CN9")
dbSetOrder(1)
dbSeek(CND->(CND_FILIAL+CND_CONTRA+CND_REVISA))

aPeriods:=U_fCalPer(CN9->CN9_PIPEL,CN9->CN9_TRAIN,CN9->CN9_DTINIC,CN9_BILSTA,CN9_DTFIME)

dbSelectArea("CNB")
dbSetOrder(1)
dbSeek(CND->(CND_FILIAL+CND_CONTRA+CND_REVISA))

dbSelectArea("CNF")
dbSetOrder(3)
dbSeek(CND->(CND_FILIAL+CND_CONTRA+CND_REVISA))
WHILE CNF_FILIAL+CNF_CONTRA+CNF_REVISA==CND->(CND_FILIAL+CND_CONTRA+CND_REVISA) .AND. !EOF()
	IF CNF->CNF_PARCEL<>CND->CND_PARCEL
		DBSKIP()
		LOOP
	END
	dDtaIni:=CNF->CNF_DTAINI
	dDtaFim:=CNF->CNF_DTAFIM
	cCalend:=CN9->CN9_CALEND
	
	dDtIPipe:=IF(aPeriods[1,1]> CNF->CNF_DTAINI , aPeriods[1,1], CNF->CNF_DTAINI)
	dDtFPipe:=if(aPeriods[1,2]< CNF->CNF_DTAFIM , aPeriods[1,2] ,CNF->CNF_DTAFIM)
	
	dDtITrai:=IF(aPeriods[2,1]> CNF->CNF_DTAINI , aPeriods[2,1], CNF->CNF_DTAINI)
	dDtFTrai:=if(aPeriods[2,2]< CNF->CNF_DTAFIM , aPeriods[2,2] ,CNF->CNF_DTAFIM)
	
	dDtIFull:=IF(aPeriods[3,1]> CNF->CNF_DTAINI , aPeriods[3,1], CNF->CNF_DTAINI)
	dDtFFull:=if(aPeriods[3,2]< CNF->CNF_DTAFIM , aPeriods[3,2] ,CNF->CNF_DTAFIM)
	
	nPipeL := U_DiasUteis(dDtIPipe,dDtFPipe,CN9->CN9_CALEND)
	nTrain := U_DiasUteis(dDtITrai,dDtFTrai,CN9->CN9_CALEND)
	nFull  := U_DiasUteis(dDtIFull,dDtFFull,CN9->CN9_CALEND)
	
	dPesqIni:=IF(CNF->CNF_DTAINI<CN9->CN9_DTINIC,CN9->CN9_DTINIC,CNF->CNF_DTAINI)
	dPesqFim:=IF(CNF->CNF_DTAFIM>CN9->CN9_DTFIME,CN9->CN9_DTFIME,CNF->CNF_DTAFIM )
	
	nUteis   := U_DiasUteis(dPesqIni,dPesqFim,CN9->CN9_CALEND)
	nNaoUtil :=0
	
	dbSelectArea("ZZ1")
	DbSetOrder(2)
	dbSeek(xFilial("ZZ1") + CN9->CN9_CALEND + DTOS(dPesqIni),.t.)
	While xFilial("ZZ1") + CN9->CN9_CALEND = ZZ1_FILIAL+ZZ1_CALEND .AND.ZZ1_DTAFER <=dPesqFim  .and. !eof()
		nNaoUtil++
		dbSkip()
	End
	
	dbSelectArea("CNF")
	
	//nNaoUtil := IF(CNF->CNF_DTAFIM>CN9->CN9_DTFIME,CN9->CN9_DTFIME,CNF->CNF_DTAFIM )-iF(CNF->CNF_DTAINI<CN9->CN9_DTINIC,CN9->CN9_DTINIC,CNF->CNF_DTAINI) - nUteis
	nVlrDUtil:= CNB->CNB_RATE / 2 /nUteis
	
	//nValParc:= (nPipeL * 0) + Round(( nTrain * nVlrDUtil * CN9->CN9_RATEP/100 ) + ( nFull * nVlrDUtil ) ,2)
	
	EXIT
END
RESTAREA(AREA)
Return {dDtaIni,;				//1
dDtaFim,;
CN9->CN9_DTINIC,;
CN9->CN9_BILSTA,;
CNB->CNB_RATE,;
nPipeL,;            	//6
nTrain,;
nFull,;
(nPipeL * 0),;         //9
Round(( nTrain * nVlrDUtil * CN9->CN9_RATEP/100 ),2),;
( nFull * nVlrDUtil ),;
nUteis,;
nNaoUtil,;         	//13
CN9->CN9_TRAIN,;		//14
CN9->CN9_NUMERO}	//15


//-------------------------------------------------
Static Function fCntPipe(cCliente, cLoja,dDtaFim,aPlan)
LOCAL cQuery:=""
Local aArea:=GetArea()

cQuery += " SELECT DISTINCT CN9_BILSTA,CN9_DTINIC,CNC_NUMERO,CNB_PRODUT,B1_DESC,B1_AGSIGLA"
cQuery += " FROM "+RetSqlName("CNC")+" CNC, "+RetSqlName("CN9")+" CN9, "+RetSqlName("CNB")+" CNB, "+RetSqlName("SB1")+" SB1,"+RetSqlName("CN1")+" CN1"
cQuery += " WHERE CNC_CLIENT='"+cCliente+"'"
cQuery += " AND CNC_LOJACL='"+cLoja+"'"
cQuery += " AND CNC.D_E_L_E_T_=''"
cQuery += " AND CN9_FILIAL=CNC_FILIAL"
cQuery += " AND CN9_NUMERO=CNC_NUMERO"
cQuery += " AND CN9.D_E_L_E_T_=''"
cQuery += " AND CN9_PIPEL='1'"
cQuery += " AND CN9_BILSTA<='"+DTOS(dDtaFim)+"'"
cQuery += " AND CNB_FILIAL=CN9_FILIAL"
cQuery += " AND CNB_CONTRA=CN9_NUMERO"
cQuery += " AND CNB.D_E_L_E_T_=''"
cQuery += " AND B1_COD=CNB_PRODUT"
cQuery += " AND SB1.D_E_L_E_T_=''"
cQuery += " AND CN9_SITUAC='02'"
cQuery += " AND CN1.D_E_L_E_T_=''"
cQuery += " AND CN1_CODIGO=CN9_TPCTO"
cQuery += " AND CN1_MEDTP='A'"

MemoWrite("\ECOR060_2.SQL", cQuery)

cQuery := ChangeQuery( cQuery )

dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ), "TRBZ",.F.,.T. )

dbSelectArea("TRBZ")

while !EOF()
	
	dIniCont:=STOD(TRBZ->CN9_DTINIC)
	Area:=GetArea()
	nPipeL := U_DiasUteis(If(dIniCont<dDtaIni,dDtaIni,dIniCont),dDtaFim,cCalend)
	RestArea(Area)
	
	Aadd(aPlan,Array(_LENPLAN))
	
	aPlan[Len(aPlan),_POSPROF]		:=Alltrim(TRBZ->B1_DESC)
	aPlan[Len(aPlan),_POSPOSI]		:=fQueSigla(TRBX->B1_AGSIGLA)  //POSITION
	aPlan[Len(aPlan),_POSPROD]		:=''      	//PRODUCT
	//aPlan[Len(aPlan),_POSSTART]		:=DTOC(Stod(TRBZ->CN9_DTINIC))	//START DATE
	//aPlan[Len(aPlan),_POSBILSTA]	:=DTOC(Stod(TRBZ->CN9_BILSTA))	//BIL START DATE
	aPlan[Len(aPlan),_POSPIPEDAY]	:=Str(nPipeL,3)	//PIPE DAYS
	aPlan[Len(aPlan),_POSTRAIDAY]	:=Str(0,3)	//TRAIN DAYS
	aPlan[Len(aPlan),_POSWORKDAY]	:=Str(0,3)	//FULL DAYS
	aPlan[Len(aPlan),_POSPIPEPER]	:=Transform(100,"@E 999.99")	//PIPE VALUE
	aPlan[Len(aPlan),_POSTRAIPER]	:=Transform(0,"@E 999.99")	//TRAIN VALUE
	aPlan[Len(aPlan),_POSWORKPER]	:=Transform(0,"@E 999.99")	//FULL VALUE
	aPlan[Len(aPlan),_POSBASE]		:=Transform(0,"@E 999,999,999.99")	//RATE BASE
	aPlan[Len(aPlan),_POSQUINZ]		:=Transform(0,"@E 999,999,999.99")	//RATE BASE MONTL
	aPlan[Len(aPlan),_POSCALCFEE]	:=Transform(0,"@E 999,999,999.99") //CALC FEE
	aPlan[Len(aPlan),_POSREMARKS]	:=''			//REMARKS
	
	dbskip()
End

dbCloseArea()
RestArea(aArea)

Return

//-----------------------------------------------------------
User Function MakeExcel(aDetPla,MyArray,cNome)
//-----------------------------------------------------------
Local cArquivo    := Alltrim(cNome)+'.xml'
Local oFWMSEx     := FWMsExcelEx():New()
Local nC 
Local nAbas
Local nl

For nAbas:=1 to Len(MyArray)
	cAba:=aDetPla[nAbas,1]
	cPlan:=aDetPla[nAbas,2]
	
	//Criando a Aba Teste 1
	oFWMSEx:AddworkSheet(cAba)
	
	For nL:=1 to Len(MyArray[nAbas])
		
		If nL==1
			//Adicionando a tabela
			oFWMSEx:AddTable (cAba,cPlan)
			
			//Adicionando as colunas
			For nC:=1 to Len(MyArray[nAbas,nL])
				if nC==1
					nAlinha:=1
				Else
					nAlinha:=2
				End
				oFWMSEx:AddColumn(cAba,cPlan,MyArray[nAbas,nL,nC],nAlinha,1,.f.)
			Next
		Else
			//Adicionando as linhas
			oFWMSEx:AddRow(cAba,cPlan,MyArray[nAbas,nL])
		End
	Next
next
//Criando o XML
oFWMSEx:Activate()
oFWMSEx:GetXMLFile(cArquivo)

Return


//-----------------------------------------------------------------------------
Static Function fDetWLogs(cNumMed,aOther)
//-----------------------------------------------------------------------------
Local aArea:=GetArea()
local LL
cAliasTMP:="TRBL"
// CONSULTA QUE IRA VERIFICAR OS WORKLOGS DOS PERIODOS REFERENTE A MEDIÇÃO PARA MONTAR O PEDIDO DE VENDA.
cQuery := " SELECT * "
cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 "
cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' "
cQuery += "   AND SZ2.Z2_MEDICAO = '"+cNumMed+"' "
cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' "

MemoWrite("\ecor060_3.SQL", cQuery)
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )

While !Eof()
	
	dbSelectArea("CN9")
	dbSetOrder(1)
	dbSeek((cAliasTMP)->(Z2_FILIAL+Z2_CONTRAT+Z2_REVISA))
	
	SB1->( DbSetOrder(1)) // B1_FILIAL + B1_COD
	SB1->( MsSeek(xFilial("SB1")+(cAliasTMP)->Z2_PROMED))
	
	// CHAMA ROTINA U_A022VALPL DESENVOLVIDA EM OUTRA CUSTOMIZAÇÃO PELO JOÃO ALTERADA PARA  A120VLCNB QUE CALCULA  OS VALORES CONFOREM A CNB
	aPrecosVen := U_A120VLCNB((cAliasTMP)->Z2_CONTRAT,(cAliasTMP)->Z2_REVISA,(cAliasTMP)->Z2_ROLE,(cAliasTMP)->Z2_PROMED )
	
	
	// VERIFICA O TIPO DE PEDIDO "VACATION" OU "ONCALL"
	cTipPedVen := Iif( AllTrim((cAliasTMP)->Z2_CATCODE) == "1", "VACATION", Iif( AllTrim((cAliasTMP)->Z2_ONCALL) == "1", "ONCALL", "" ) )
	cTipPedVen := "MEDICAO"
	If (cAliasTMP)->Z2_EC10 == CN9->CN9_EC10OV
		// cTipPedVen := "OVERTIME"
	END
	
	nDiaSemana := Dow(Stod((cAliasTMP)->Z2_DATA)) // PEGA O DIA DA SEMANA
	
	If Empty(cTipPedVen)
		// Verificar se data eh feriado no calendario de feriados
		ZZ1->( DbSetOrder(2) )
		If ZZ1->( MsSeek(xFilial("ZZ1") + CN9->CN9_CALEND +  (cAliasTMP)->Z2_DATA ))
			// cTipPedVen := "FERIADO"
		EndIf
	end
	
	If Empty(cTipPedVen)
		//Verificar se data eh domingo
		If nDiaSemana == 1
	//		cTipPedVen := "DOMINGO"
		elseif nDiaSemana == 7
	//		cTipPedVen := "SABADO"
		EndIf
	End
	
	If Empty(cTipPedVen) //indica que é dia util,não é oncall nem overtime e não pode ser cobrado
		DBSELECTAREA(cAliasTMP)
		dbskip()
		Loop
	EndIf
	nPrecoVen  :=0
	If AllTrim(cTipPedVen) == "VACATION"
		cTpHrsAvu := "1"
		nPrecoVen  := aPrecosVen[1]
	ElseIf AllTrim(cTipPedVen) == "ONCALL"
		cTpHrsAvu := "2"
		nPrecoVen  := aPrecosVen[5]
	ElseIf AllTrim(cTipPedVen) == "DOMINGO"
		cTpHrsAvu := "3"
		nPrecoVen  := aPrecosVen[3]
	ElseIf AllTrim(cTipPedVen) == "FERIADO"
		cTpHrsAvu := "4"
		nPrecoVen  := aPrecosVen[4]
	ElseIf AllTrim(cTipPedVen) == "OVERTIME"
		cTpHrsAvu := "5"
		nPrecoVen  := aPrecosVen[2]
	ElseIf AllTrim(cTipPedVen) == "MEDICAO"
		cTpHrsAvu := "6"
		nPrecoVen  := aPrecosVen[6]
	ElseIf AllTrim(cTipPedVen) == "SABADO"
		cTpHrsAvu := "9"
		nPrecoVen  := aPrecosVen[7]
	EndIf
	
	cDsWork:=fQueTpWL(cTpHrsAvu)
	//carga dos dados da planilha
	
	If cTpHrsAvu $ "5/2"   //ONCAL E OVERTIME COBRA POR HORA
		
		//nPos := aScan(aOther,{|x| x[_OTHTIPO]+x[_OTHPROF]+dtos(x[_OTHDATA]) == cDsWork+SB1->B1_DESC+(cAliasTMP)->Z2_DATA })
		nPos:=0
		For LL:=2 to Len(aOther)
			If aOther[LL,_OTHTIPO]+aOther[LL,_OTHPROF]+aOther[LL,_OTHDATA] == cDsWork+SB1->B1_DESC+(cAliasTMP)->Z2_DATA
				nPos:=LL
				Exit
			End
		Next
		
		
		IF nPos==0
			Aadd(aOther,Array(_LENOTHER))
			nPos:=Len(aOther)
			aOther[nPos,_OTHVLR]:=0
			aOther[nPos,_OTHQTD]:=fQueSigla(Posicione("SB1",1,xFilial("SB1")+(cAliasTMP)->Z2_PRODUTO,"B1_AGSIGLA"))  //POSITION
			aOther[nPos,_OTHTIPO]:=cDsWork
			aOther[nPos,_OTHDATA]:=(cAliasTMP)->Z2_DATA
			aOther[nPos,_OTHPROF]:=SB1->B1_DESC
		End
		aOther[nPos,_OTHQTD ]:=fQueSigla(Posicione("SB1",1,xFilial("SB1")+(cAliasTMP)->Z2_PRODUTO,"B1_AGSIGLA"))  //POSITION
		aOther[nPos,_OTHVLR ]:=(cAliasTMP)->Z2_HORAS*nPrecoVen
		
	ELSE
		
		nPos := aScan(aOther,{|x| x[_OTHTIPO]+x[_OTHPROF]+x[_OTHDATA] == cDsWork+SB1->B1_DESC+(cAliasTMP)->Z2_DATA })
		IF nPos==0
			Aadd(aOther,Array(_LENOTHER))
			nPos:=Len(aOther)
			aOther[nPos,_OTHVLR]:=nPrecoVen
			aOther[nPos,_OTHQTD]:=fQueSigla(Posicione("SB1",1,xFilial("SB1")+(cAliasTMP)->Z2_PRODUTO,"B1_AGSIGLA"))  //POSITION
			aOther[nPos,_OTHTIPO]:=cDsWork
			aOther[nPos,_OTHDATA]:=(cAliasTMP)->Z2_DATA
			aOther[nPos,_OTHPROF]:=SB1->B1_DESC
		End
		
	END
	DBSELECTAREA(cAliasTMP)
	dbskip()
End                      

DBSELECTAREA(cAliasTMP)
dbCloseArea()

RestArea(aArea)

Return



Static Function fQueTpWL(cTypeWL)
Local cDsWork
IF cTypeWL='1'
	cDsWork:="Vacation"
ELSEIF cTypeWL='2'
	cDsWork:="Oncall"
elseIF cTypeWL='3'
	cDsWork:="Sunday"
elseIF cTypeWL='4'
	cDsWork:="Holiday"
elseIF cTypeWL='5'
	cDsWork:="Overtime"
elseIF cTypeWL='6'
	cDsWork:="Recur+Hourly"
elseIF cTypeWL='7'
	cDsWork:="Bucket H With Cap"
elseIF cTypeWL='8'
	cDsWork:="Non-Ref Retain"
elseIF cTypeWL='9'
	cDsWork:="Saturday"
elseIF cTypeWL='O'
	cDsWork:=''
end
Return cDsWork
//-----------------------------------------------------------
Static Function fDatFormat( dData,cTipo)
//-----------------------------------------------------------
Local cData
Local cDia:=Str(Day(dData),2)
Local cMes:=Str(Month(dData),2)
Local cAno:=Str(Year(dData),4)

If cTipo=='2'  //americano
	cData:=cMes+"/"+cDia+"/"+cAno
Elseif cTipo=='1'
	cData:=cDia+"/"+cMes+"/"+cAno
End

Return cData
	

Static Function fQueSigla(cSigla)
	Local cDescSig:=""   
	cSigla:=Alltrim(cSigla)
	
	If cSigla="1"
		cDescSig:="RM 2"
	elseIf cSigla="2"
		cDescSig:="RM 1"
	elseIf cSigla="3"
		cDescSig:="SM"
	elseIf cSigla="4"
		cDescSig:="TL (Contractor)"
	elseIf cSigla="5"
		cDescSig:="TL"
	elseIf cSigla="6"
		cDescSig:="PSE EH "
	elseIf cSigla="7"
		cDescSig:="PSE EH SP"
	elseIf cSigla="8"
		cDescSig:="PSE IH"
	elseIf cSigla="9"
		cDescSig:="SSE"
	elseIf cSigla="A"
		cDescSig:="SE 2 (Contractor)"
	elseIf cSigla="B"
		cDescSig:="SE 1 (Contractor)"
	elseIf cSigla="C"
		cDescSig:="SE 2"
	elseIf cSigla="D"
		cDescSig:="SE 1"  
	End  

return cDescSig
