// #########################################################################################
// Projeto: SIREF
// Modulo : Contabilidade Gerencial
// Fonte  : CBRM001.prw
// -----------+-------------------+---------------------------------------------------------
// Data       | Autor             | Descricao
// -----------+-------------------+---------------------------------------------------------
// 08/05/2018 | Diego Beueno      | Gera arquivo XML com lancamentos contabil no layout ANTT
// -----------+-------------------+---------------------------------------------------------

#Include "Ctbr040.Ch"
#Include "PROTHEUS.Ch"

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA 			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_SALDO_ANT    	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_VLR_DEBITO   	8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_VLR_CREDITO  	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_MOVIMENTO 		12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_SALDO_ATU 		14
#DEFINE 	COL_SEPARA8			15
#DEFINE 	TAM_VALOR			20

Static cTpValor  := "D"

User Function CBRM001

	Private titulo		:= ""
	Private nomeprog	:= "CBRM001"
	Private cSalvarEm
	Private cNomeArq
	Private cArqTxt
	Private nHdl
	Private cEOL

	cTpValor := Alltrim(GetMV("MV_TPVALOR"))

	u_CBRM01A()

//Limpa os arquivos temporrios 
	CTBGerClean()

Return


User Function CBRM01A(wnRel)
	Local nQuadro		:= 0

	Private aQuadro		:= { "","","","","","","",""}
	Private aSelFil		:= {}
	Private n_pagini	:= 0

	Default wnRel		:= ""

	For nQuadro :=1 To Len(aQuadro)
		aQuadro[nQuadro] := Space(Len(CriaVar("CT1_CONTA")))
	Next

	CtbCarTxt()

	Pergunte("CBRM001",.F.)

	oReport := ReportDef(wnRel)

	If Valtype( oReport ) == 'O'
		If ! Empty( oReport:uParam )
			Pergunte( oReport:uParam, .F. )
		EndIf

		oReport:PrintDialog()
	Endif

	oReport := Nil

Return


Static Function ReportDef(wnRel)
	local aArea	   		:= GetArea()
	Local CREPORT		:= "CBRM001"
	Local CTITULO		:= STR0006
	Local CDESC			:= OemToAnsi(STR0001)+OemToAnsi(STR0002)+OemToAnsi(STR0003)
	Local cPerg	   		:= "CBRM001"
	Local CCOLBAR		:= "|"
	Local aTamConta		:= TAMSX3("CT1_CONTA")
	Local aTamVal		:= TAMSX3("CT2_VALOR")
	Local aTamDesc		:= {40}
	Local cPictVal 		:= PesqPict("CT2","CT2_VALOR")
	Local nDecimais		:= 0
	Local cMascara		:= ""
	Local cSeparador	:= ""
	Local nTamConta		:= 20
	Local aSetOfBook	:= {}
	Local nMaskFator 	:= 1

	Default wnRel		:= ""

	Pergunte( "CBRM001" , .T. )

	IF Empty(mv_par31)
		MsgInfo("Informe o diretorio para salvar o arquivo XML!","Salvar em?")
		return
	endif

	IF Empty(mv_par32)
		MsgInfo("Informe se Anual para gerar no arquivo XML!","Anual?")
		return
	endif

	IF Empty(mv_par33)
		MsgInfo("Informe se Retificado para gerar no arquivo XML!","Retificado?")
		return
	endif

	IF Empty(mv_par34)
		MsgInfo("Informe a data de referencia para gerar no arquivo XML!","Referencia?")
		return
	endif

	If mv_par30 == 1 .And. Len( aSelFil ) <= 0  .And. !IsBlind()
		aSelFil := AdmGetFil()
		If Len( aSelFil ) <= 0
			Return
		EndIf
	EndIf

	If ! ct040Valid( mv_par06 )
		Return .F.
	Else
		aSetOfBook := CTBSetOf( mv_par06 )
	Endif

	cMascara := RetMasCtb( aSetOfBook[2], @cSeparador )

	If ! Empty( cMascara )
		nTamConta := aTamConta[1] + ( Len( Alltrim( cMascara ) ) / 2 )
	Else
		nTamConta := aTamConta[1]
	EndIf

	cPicture := aSetOfBook[4]

	oReport	:= TReport():New( cReport,Capital(CTITULO),cPerg, { |oReport| Pergunte(cPerg , .F. ), If(! ReportPrint( oReport, wnRel ), oReport:CancelPrint(), .T. ) }, CDESC )
	oReport:ParamReadOnly()

	IF GETNEWPAR("MV_CTBPOFF",.T.)
		oReport:SetEdit(.F.)
	ENDIF

	oSection1  := TRSection():New( oReport, STR0027, {"cArqTmp","CT1"},, .F., .F.,,,,,,,,,0 ) //"Plano de contas"

	TRCell():New( oSection1, "CONTA"	,,STR0028/*Titulo*/	,/*Picture*/, nTamConta + 10 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"LEFT"*/,,/*"LEFT"*/,,,.F.)
	TRCell():New( oSection1, "DESCCTA"  ,,STR0029/*Titulo*/	,/*Picture*/, aTamDesc[1]/*Tamanho*/, /*lPixel*/,/*CodeBlock*/,  /*"LEFT"*/,.T.,/*"LEFT"*/,,,.F.)

	TRCell():New( oSection1, "SALDOANT" ,,STR0030/*Titulo*/	,/*Picture*/, TAM_VALOR+2 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/,,"RIGHT",,,.F.)
	TRCell():New( oSection1, "SALDODEB" ,,STR0031/*Titulo*/	,/*Picture*/, TAM_VALOR+2 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/,,"RIGHT",,,.F.)
	TRCell():New( oSection1, "SALDOCRD" ,,STR0032/*Titulo*/	,/*Picture*/, TAM_VALOR+2 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/,,"RIGHT",,,.F.)
	TRCell():New( oSection1, "MOVIMENTO",,STR0033/*Titulo*/	,/*Picture*/, TAM_VALOR+2 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/,,"RIGHT",,,.F.)
	TRCell():New( oSection1, "SALDOATU" ,,STR0034/*Titulo*/	,/*Picture*/, TAM_VALOR+2 /*Tamanho*/, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/,,"RIGHT",,,.F.)

	TRPosition():New( oSection1, "CT1", 1, {|| xFilial( "CT1" ) + cArqTMP->CONTA })

	oSection1:Cell("CONTA"):lHeaderSize		:= .F.
	oSection1:Cell("DESCCTA"):lHeaderSize	:= .F.
	oSection1:Cell("SALDOANT"):lHeaderSize	:= .F.
	oSection1:Cell("SALDODEB"):lHeaderSize	:= .F.
	oSection1:Cell("SALDOCRD"):lHeaderSize	:= .F.
	oSection1:Cell("MOVIMENTO"):lHeaderSize	:= .F.
	oSection1:Cell("SALDOATU"):lHeaderSize	:= .F.

	oSection1:SetTotalInLine(.F.)
	oSection1:SetTotalText('') //STR0011) //"T O T A I S  D O  P E R I O D O: "
	oSection1:SetEdit(.F.)

Return( oReport )


Static Function ReportPrint( oReport, wnRel )

	Local oSection1 	:= oReport:Section(1)
	Local lExterno		:= .F.
	Local aSetOfBook	:= {}
	Local dDataFim 		:= mv_par02
	Local lFirstPage	:= .T.
	Local lJaPulou		:= .F.
	Local lRet			:= .T.
	Local lPrintZero	:= (mv_par18==1)
	Local lPula			:= (mv_par17==1)
	Local lNormal		:= (mv_par19==1)
	Local lVlrZerado	:= (mv_par07==1)
	Local lQbGrupo		:= (mv_par11==1)
	Local lQbConta		:= (mv_par11==2)
	Local l132			:= .T.
	Local nDecimais		:= 0
	Local nDivide		:= 1
	Local nTotDeb		:= 0
	Local nTotCrd		:= 0
	Local nTotMov		:= 0
	Local nGrpDeb		:= 0
	Local nGrpCrd		:= 0
	Local cSegAte   	:= mv_par21
	Local nDigitAte		:= 0
	Local lImpAntLP		:= (mv_par22 == 1)
	Local dDataLP		:= mv_par23
	Local lImpSint		:= Iif(mv_par05=1 .Or. mv_par05 ==3,.T.,.F.)
	Local lRecDesp0		:= (mv_par25 == 1)
	Local lImpMov		:= (mv_par16 == 1)
	Local cRecDesp		:= mv_par26
	Local dDtZeraRD		:= mv_par27
	Local n				:= 0
	Local oMeter		:= Nil
	Local oText			:= Nil
	Local oDlg			:= Nil
	Local oBreak		:= Nil
	Local lImpPaisgm	:= .F.
	Local nMaxLin   	:= mv_par28
	Local cMoedaDsc		:= mv_par29
	Local aCtbMoeda		:= {}
	Local aCtbMoedadsc	:= {}
	Local CCOLBAR		:= "|"
	Local cTipoAnt		:= ""
	Local cGrupoAnt		:= ""
	Local cArqTmp		:= ""
	Local Tamanho		:= "M"
	Local cSeparador	:= ""
	Local aTamVal		:= TAMSX3("CT2_VALOR")
	Local oTotGerDeb	:= Nil
	Local oTotGerCrd	:= Nil
	Local oTotGerMov	:= Nil
	Local oTotGrpMov	:= Nil
	Local cPicture		:= ""
	Local cContaSint	:= ""
	Local cBreak		:= "2"
	Local cGrupo		:= ""
	Local nTotGerDeb	:= 0
	Local nTotGerCrd	:= 0
	Local nTotGerMov	:= 0
	Local nCont			:= 0
	Local cFilUser		:= ""
	Local nMasc			:= 0
	Local cMasc			:= ""
	Local lEnd			:= .F.
	Local dDataRef		:= Ctod("//")
	Local cString       := ""

	Private nLinReport	:= 9

	Default wnRel		:= ""

	n_pagini 	  := MV_PAR09

	If oReport:nDevice == 5 .OR. oReport:nDevice == 3
		oSection1:Cell("SALDOANT"):SetAlign("RIGHT")
		oSection1:Cell("SALDODEB"):SetAlign("RIGHT")
		oSection1:Cell("SALDOCRD"):SetAlign("RIGHT")
		oSection1:Cell("MOVIMENTO"):SetAlign("RIGHT")
		oSection1:Cell("SALDOATU"):SetAlign("RIGHT")
	Endif


	If ! ct040Valid( mv_par06 )
		Return .F.
	Else
		aSetOfBook := CTBSetOf(mv_par06)
	Endif

	If mv_par20 == 2			// Divide por cem
		nDivide := 100
	ElseIf mv_par20 == 3		// Divide por mil
		nDivide := 1000
	ElseIf mv_par20 == 4		// Divide por milhao
		nDivide := 1000000
	EndIf

	aSetOfBook[9] := nDivide

	If lRet
		aCtbMoeda := CtbMoeda( mv_par08 , nDivide )

		If Empty(aCtbMoeda[1])
			Help(" ",1,"NOMOEDA")
			lRet := .F.
			Return lRet
		Endif

		if lRet .And. ! Empty( mv_par29 ) .and. mv_par29 <> nil
			aCtbMoedadsc := CtbMoeda( mv_par29 , nDivide )

			If Empty( aCtbMoedadsc[1] )
				Help( " " , 1 , "NOMOEDA")
				lRet := .F.
				Return lRet
			Endif
		Endif
	Endif

	If lRet
		If (mv_par25 == 1) .and. ( Empty(mv_par26) .or. Empty(mv_par27) )
			cMensagem	:= STR0025	//"Favor preencher os parametros Grupos Receitas/Despesas e "
			cMensagem	+= STR0026	//"Data Sld Ant. Receitas/Desp. "
			MsgAlert(cMensagem,STR0035)	 //"Ignora Sl Ant.Rec/Des"
			lRet    	:= .F.
			Return lRet
		EndIf
	EndIf

	aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)

	cDescMoeda 	:= Alltrim(aCtbMoeda[2])
	nDecimais 	:= DecimalCTB(aSetOfBook,mv_par08)

	If Empty(aSetOfBook[2])
		cMascara := GetMv("MV_MASCARA")
	Else
		cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
	EndIf
	cPicture 		:= aSetOfBook[4]

	lPrintZero	:= Iif(mv_par18==1,.T.,.F.)

	If Upper( AllTrim( oReport:Title() ) ) == Upper( AllTrim( oReport:cRealTitle ) )
		IF mv_par05 == 1
			Titulo:=	OemToAnsi(STR0009)	//"BALANCETE DE VERIFICACAO SINTETICO DE "
		ElseIf mv_par05 == 2
			Titulo:=	OemToAnsi(STR0006)	//"BALANCETE DE VERIFICACAO ANALITICO DE "
		ElseIf mv_par05 == 3
			Titulo:=	OemToAnsi(STR0017)	//"BALANCETE DE VERIFICACAO DE "
		EndIf
		Titulo += 	DTOC(mv_par01) + OemToAnsi(STR0007) + Dtoc(mv_par02) + ;
			OemToAnsi(STR0008) + cDescMoeda + CtbTitSaldo(mv_par10)
	Else
		Titulo := oReport:Title()
	Endif

	oReport:SetPageNumber( mv_par09 )

	If wnRel == "CTBR041"
		dDataRef := MV_PAR01
	Else
		dDataRef := MV_PAR02
	Endif

	oReport:SetCustomText( {|| nCtCGCCabTR(dDataFim,titulo,oReport,dDataRef)})

	cFilUser := oSection1:GetAdvplExpr("CT1")
	If Empty(cFilUser)
		cFilUser := ".T."
	EndIf


	If lExterno  .or. IsBlind()
		CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CT7","",mv_par03,mv_par04,,,,,,,mv_par08,;
			mv_par10,aSetOfBook,mv_par12,mv_par13,mv_par14,mv_par15,;
			.F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,lVlrZerado,,,,,,,,,,,,,,lImpSint,cFilUser,lRecDesp0,;
			cRecDesp,dDtZeraRD,,,,,,,cMoedaDsc,,aSelFil)

	Else
		MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CT7","",mv_par03,mv_par04,,,,,,,mv_par08,;
			mv_par10,aSetOfBook,mv_par12,mv_par13,mv_par14,mv_par15,;
			.F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,lVlrZerado,,,,,,,,,,,,,,lImpSint,cFilUser,lRecDesp0,;
			cRecDesp,dDtZeraRD,,,,,,,cMoedaDsc,,aSelFil)},;
			OemToAnsi(OemToAnsi(STR0015)),;  //"Criando Arquivo Temporario..."
		OemToAnsi(STR0003))  				//"Balancete Verificacao"
	EndIf

	nCount := cArqTmp->(RecCount())

	oReport:SetMeter(nCont)

	lRet := !(nCount == 0 .And. !Empty(aSetOfBook[5]))

	If lRet

		CBRM01head()

		// Verifica Se existe filtragem Ate o Segmento
		If ! Empty( cSegAte )

			//Efetua tratamento da mascara para consegui efetuar o controle do segmento
			For nMasc := 1 to Len( cMascara )

				cMasc += SubStr( cMascara,nMasc,1 )

			Next nMasc


			nDigitAte := CtbRelDig( cSegAte, cMasc )

			oSection1:SetFilter( 'Len(Alltrim(cArqTmp->CONTA)) <= ' + alltrim( Str( nDigitAte )) )
		EndIf

		cArqTmp->(dbGoTop())

		While ! cArqTmp->(EOF())

			cString := '<ns1:CONTA><ns1:SISTEMA>' + AllTrim(cArqTmp->CONTA) + '</ns1:SISTEMA>'
			cString += '<ns1:GRUPO>1</ns1:GRUPO>'
			cString += '<ns1:SUBGRUPO>1</ns1:SUBGRUPO>'
			cString += '<ns1:GRAU1>1</ns1:GRAU1>'
			cString += '<ns1:GRAU2>1</ns1:GRAU2>'
			cString += '<ns1:GRAU3>1</ns1:GRAU3>'
			cString += '</ns1:CONTA>'

			cString += '<ns1:LANCAMENTO>
			cString += '<ns1:SALDO_INICIAL>' + AllTrim(Str(cArqTmp->SALDOANT)) + '</ns1:SALDO_INICIAL>'
			cString += '<ns1:DEBITO>' + AllTrim(Str(cArqTmp->SALDODEB)) + '</ns1:DEBITO>'
			cString += '<ns1:CREDITO>' + AllTrim(Str(cArqTmp->SALDOCRD)) + '</ns1:CREDITO>'
			cString += '</ns1:LANCAMENTO>'

			if ! gravaLinha(cString)
				exit
			endif

			cArqTmp->(dbSkip())

		End

		cArqTmp->(dbGoTop())
		If lNormal
			oSection1:Cell("CONTA"):SetBlock( {|| EntidadeCTB(cArqTmp->CONTA,000,000,045,.F.,cMascara,cSeparador,,,.F.,,.F.,lNormal)} )
		Else
			oSection1:Cell("CONTA"):SetBlock( {|| EntidadeCTB(If(cArqTmp->TIPOCONTA == "2",cArqTmp->CTARES,cArqTmp->CONTA),000,000,045,.F.,,cSeparador,cAlias,,.F.,,.F.,lNormal)} )
		EndIf

		oSection1:Cell("DESCCTA"):SetBlock( { || cArqTMp->DESCCTA } )
		If cTpValor != "P"
			oSection1:Cell("SALDOANT"):SetBlock( { || ValorCTB(cArqTmp->SALDOANT,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.) } )
			oSection1:Cell("SALDODEB"):SetBlock( { || ValorCTB(cArqTmp->SALDODEB,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) } )
			oSection1:Cell("SALDOCRD"):SetBlock( { || ValorCTB(cArqTmp->SALDOCRD,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) } )
			oSection1:Cell("SALDOATU"):SetBlock( { || ValorCTB(cArqTmp->SALDOATU,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.) } )
		Else
			oSection1:Cell("SALDOANT"):SetBlock( { || PadL(ValorCTB(cArqTmp->SALDOANT,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.),TAM_VALOR) } )
			oSection1:Cell("SALDODEB"):SetBlock( { || PadL(ValorCTB(cArqTmp->SALDODEB,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.),TAM_VALOR) } )
			oSection1:Cell("SALDOCRD"):SetBlock( { || PadL(ValorCTB(cArqTmp->SALDOCRD,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.),TAM_VALOR) } )
			oSection1:Cell("SALDOATU"):SetBlock( { || PadL(ValorCTB(cArqTmp->SALDOATU,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.),TAM_VALOR) } )
		EndIf

		//	 Imprime Movimento
		If !lImpMov
			oSection1:Cell("MOVIMENTO"):SetSize(0)
			oSection1:Cell("MOVIMENTO"):Disable()
		ElseIf cTpValor != "P"
			oSection1:Cell("MOVIMENTO"):SetBlock( { || ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,, lPrintZero,.F.) } )
		Else
			oSection1:Cell("MOVIMENTO"):SetBlock( { || PadL(ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,, lPrintZero,.F.),TAM_VALOR) } )
		EndIf

		If lQbGrupo

			//*********************************
			// Total por Grupo do relatorio   *
			//*********************************

			oBrkGrupo := TRBreak():New(oSection1, { || cArqTmp->GRUPO },{|| STR0020+" "+ RTrim( Upper(AllTrim(cGrupo) )) + " )" },,,.T.)	//	" T O T A I S "
			oBrkGrupo:OnBreak( { |x| cGrupo := x, If(cArqTmp->(Eof()),oBrkGrupo:lPageBreak := .F.,.T.)} )

			oTotGrpDeb := TRFunction():New(oSection1:Cell("SALDODEB"),,"SUM",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || Iif(cArqTmp->TIPOCONTA="1",0,cArqTmp->SALDODEB) },.F.,.F.,.F.,oSection1)
			oTotGrpDeb:Disable()

			oTotGrpCrd := TRFunction():New(oSection1:Cell("SALDOCRD"),,"SUM",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || Iif(cArqTmp->TIPOCONTA="1",0,cArqTmp->SALDOCRD) },.F.,.F.,.F.,oSection1)
			oTotGrpCrd:Disable()

			If cTpValor != "P"
				TRFunction():New(oSection1:Cell("SALDODEB"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || ValorCTB(oTotGrpDeb:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1 )

				TRFunction():New(oSection1:Cell("SALDOCRD"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || ValorCTB(oTotGrpCrd:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1 )
			Else
				TRFunction():New(oSection1:Cell("SALDODEB"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || PadL(ValorCTB(oTotGrpDeb:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.),TAM_VALOR) },.F.,.F.,.F.,oSection1 )

				TRFunction():New(oSection1:Cell("SALDOCRD"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || PadL(ValorCTB(oTotGrpCrd:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.),TAM_VALOR) },.F.,.F.,.F.,oSection1 )
			EndIf

			If !lImpMov
				oTotGrpMov := TRFunction():New(oSection1:Cell("MOVIMENTO"),,"SUM", oBrkGrupo,/*Titulo*/,/*cPicture*/,;
					{ || Iif(cArqTmp->TIPOCONTA="1",0,(cArqTmp->SALDOCRD - cArqTmp->SALDODEB)) },.F.,.F.,.F.,oSection1)
				oTotGrpMov:Disable()

				If cTpValor != "P"
					TRFunction():New(oSection1:Cell("MOVIMENTO"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
						{ || ValorCTB(oTotGrpMov:GetValue(),,,TAM_VALOR-2,nDecimais,.T.,cPicture,If(Round(NoRound(oTotGrpMov:GetValue(),3),2) < 0, "1","2"),,,,,,lPrintZero,.F.)},.F.,.F.,.F.,oSection1)
				Else
					TRFunction():New(oSection1:Cell("MOVIMENTO"),,"ONPRINT",oBrkGrupo/*oBreak*/,/*Titulo*/,/*cPicture*/,;
						{ || PadL(ValorCTB(oTotGrpMov:GetValue(),,,TAM_VALOR-2,nDecimais,.T.,cPicture,If(Round(NoRound(oTotGrpMov:GetValue(),3),2) < 0, "1","2"),,,,,,lPrintZero,.F.),TAM_VALOR)},.F.,.F.,.F.,oSection1)
				EndIf
			Endif
		EndIf

		//******************************
		// Total Geral do relatorio    *
		//******************************
		oBrkGeral := TRBreak():New(oSection1, { || cArqTmp->(!Eof()) },{|| STR0011 },,,.F.)	//	" T O T A I S "

		// Totaliza
		oTotGerDeb := TRFunction():New(oSection1:Cell("SALDODEB"),,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
			{ || Iif(cArqTmp->TIPOCONTA="1",0,cArqTmp->SALDODEB) },.F.,.F.,.F.,oSection1)
		oTotGerDeb:Disable()

		oTotGerCrd := TRFunction():New(oSection1:Cell("SALDOCRD"),,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
			{ || Iif(cArqTmp->TIPOCONTA="1",0,cArqTmp->SALDOCRD) },.F.,.F.,.F.,oSection1)
		oTotGerCrd:Disable()

		If cTpValor != "P"
			TRFunction():New(oSection1:Cell("SALDODEB"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || ValorCTB(oTotGerDeb:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1)

			TRFunction():New(oSection1:Cell("SALDOCRD"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || ValorCTB(oTotGerCrd:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.)},.F.,.F.,.F.,oSection1)
		Else
			TRFunction():New(oSection1:Cell("SALDODEB"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || PadL(ValorCTB(oTotGerDeb:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.),TAM_VALOR) },.F.,.F.,.F.,oSection1)

			TRFunction():New(oSection1:Cell("SALDOCRD"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || PadL(ValorCTB(oTotGerCrd:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.),TAM_VALOR)},.F.,.F.,.F.,oSection1)
		EndIf

		If lImpMov
			oTotGerMov := TRFunction():New(oSection1:Cell("MOVIMENTO"),,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
				{ || Iif(cArqTmp->TIPOCONTA="1",0,(cArqTmp->SALDOCRD - cArqTmp->SALDODEB)) },.F.,.F.,.F.,oSection1)
			oTotGerMov:Disable()

			If cTpValor != "P"
				TRFunction():New(oSection1:Cell("MOVIMENTO"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || ValorCTB(oTotGerMov:GetValue(),,,TAM_VALOR-2,nDecimais,.T.,cPicture,If(Round(NoRound(oTotGerMov:GetValue(),3),2) < 0, "1","2"),,,,,,lPrintZero,.F.)},.F.,.F.,.F.,oSection1)
			Else
				TRFunction():New(oSection1:Cell("MOVIMENTO"),,"ONPRINT",oBrkGeral/*oBreak*/,/*Titulo*/,/*cPicture*/,;
					{ || Padl(ValorCTB(oTotGerMov:GetValue(),,,TAM_VALOR-2,nDecimais,.T.,cPicture,If(Round(NoRound(oTotGerMov:GetValue(),3),2) < 0, "1","2"),,,,,,lPrintZero,.F.),TAM_VALOR)},.F.,.F.,.F.,oSection1)
			EndIf
		Endif

		oSection1:OnPrintLine( {|| 	u_CTR040OnPrint( lPula, lQbConta, nMaxLin, @cTipoAnt, @nLinReport, @cGrupoAnt ) } )

		oSection1:Print()

		If mv_par24 ==1
			oReport:Section(1):SetHeaderSection(.F.)
			ImpQuadro(Tamanho,X3USO("CT2_DCD"),dDataFim,mv_par08,aQuadro,cDescMoeda,oReport:ClassName(),(If (lImpAntLP,dDataLP,cTod(""))),cPicture,nDecimais,lPrintZero,mv_par10,oReport)
		EndIf

	EndIf

	dbSelectArea("cArqTmp")
	Set Filter To
	dbCloseArea()
	If Select("cArqTmp") == 0
		FErase(cArqTmp+GetDBExtension())
		FErase(cArqTmp+OrdBagExt())
	EndIF

	CBRM01End() // Finaliza o XML e grava o arquivo

Return .T.

 /*
EXPL1 - Indicar se deve saltar linha entre conta sintetica
EXPL2 - Indicar se deve quebrar pagina por conta           
EXPN3 - Informar o total de linhas por pagina do balancete 
EXPC4 - Guardar o tipo da conta impressa (sint./analitica) 
EXPN5 - Guardar linha atual do relatorio para validacao    
        com o valor do parametro EXPN3.                    
*/
User Function CTR040OnPrint( lPula, lQbConta, nMaxLin, cTipoAnt, nLinReport )

	Local lRet := .T.
	Local dDataFim := mv_par02

// Verifica salto de linha para conta sintetica (mv_par17)
	If lPula .And. (cTipoAnt == "1" .Or. (cArqTmp->TIPOCONTA == "1" .And. cTipoAnt == "2"))
		oReport:SkipLine()
	EndIf

// Verifica quebra de pagina por conta (mv_par11)
	If lQbConta .And. cArqTmp->NIVEL1
		oReport:EndPage()
		nLinReport := 9
		Return
	EndIf

// Verifica numero maximo de linhas por pagina (mv_par28)
	If ! Empty(nMaxLin)
		CTR040MaxL(nMaxLin,@nLinReport)
	EndIf

	cTipoAnt := cArqTmp->TIPOCONTA

	If mv_par05 == 1		// Apenas sinteticas
		lRet := (cArqTmp->TIPOCONTA == "1")
		nCtCGCCabTR(dDataFim,titulo,oReport)
	ElseIf mv_par05 == 2	// Apenas analiticas
		lRet := (cArqTmp->TIPOCONTA == "2")
		nCtCGCCabTR(dDataFim,titulo,oReport)
	EndIf

Return lRet



Static Function Ct040Valid(cSetOfBook)

	Local aSaveArea:= GetArea()
	Local lRet		:= .T.

	If !Empty(cSetOfBook)
		dbSelectArea("CTN")
		dbSetOrder(1)
		If !dbSeek(xfilial()+cSetOfBook)
			aSetOfBook := ("","",0,"","")
			Help(" ",1,"NOSETOF")
			lRet := .F.
		EndIf
	EndIf

	RestArea(aSaveArea)

Return lRet


Static Function CTR040MaxL(nMaxLin,nLinReport)

	nLinReport++

	If nLinReport > nMaxLin
		oReport:EndPage()
		nLinReport := 10
	EndIf

Return Nil


STATIC FUNCTION nCtCGCCabTR(dDataFim,titulo,oReport,dDataRef)
	Local dDataold		:= Ctod("//")
	Local cTexto		:= ""

	Default dDataRef	:= dDataBase

	nLinReport := 10
	oReport:SetPageNumber(n_pagini)
	oReport:OnPageBreak({|| n_pagini += 1})
	nLinReport := 10

	dDataOld := dDataBase
	dDataBase := dDataRef
	cTexto := CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport,,,,,,,,,,MV_PAR01)
	dDataBase := dDataOld

Return(cTexto)



Static Function CBRM01HEAD
	Local aArea   := GetArea()
	Local dDataRef := DtoS(mv_par34)
	Local dDataGer := DtoS(dDataBase)
	Local cCnpj  := ""
	Local cCPF   := "99999999999"
	Local cAnual := ""
	Local cRetif := ""
	Local cString := ''

	dDataRef := SubStr(dDataRef,1,4) + '-' + SubStr(dDataRef,5,2)  + '-' + SubStr(dDataRef,7,2)
	dDataGer := SubStr(dDataGer,1,4) + '-' + SubStr(dDataGer,5,2)  + '-' + SubStr(dDataGer,7,2)

	cAnual := iif(MV_PAR32 == 2,"S","N")
	cRetif := iif(MV_PAR33 == 2,"S","N")

	DbSelectArea("SM0")
	SM0->(dbSeek(cEmpAnt+cFilAnt))
	cCnpj := AllTrim(SM0->M0_CGC)

	cSalvarEm := AllTrim(mv_par31)
	cNomeArq  := "balancete-" + AllTrim(cCnpj) + "-" +  dDataRef + ".xml"
	cArqTxt := cSalvarEm + "\" + cNomeArq
	nHdl    := fCreate(cArqTxt)
	cEOL    := "CHR(13)+CHR(10)"

	If Empty(cEOL)
		cEOL := CHR(13)+CHR(10)
	Else
		cEOL := Trim(cEOL)
		cEOL := &cEOL
	Endif

	If nHdl == -1
		MsgAlert("O arquivo de nome " + cArqTxt + " nao pode ser criado! Verifique os parametros.","Atencao!")
		Return
	Endif

	cString += '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
	cString += '<ns1:BALANCETE xmlns:ns1="http://www.antt.gov.br">
	cString += '<ns1:CNPJ>' + cCnpj + '</ns1:CNPJ>
	cString += '<ns1:CPF>' + cCPF + '</ns1:CPF>
	cString += '<ns1:DATA_REF>' + dDataRef + '</ns1:DATA_REF>
	cString += '<ns1:DATA_GER>' + dDataGer + '</ns1:DATA_GER>
	cString += '<ns1:ANUAL>' + cAnual + '</ns1:ANUAL>
	cString += '<ns1:RETIFICADORA>' + cRetif + '</ns1:RETIFICADORA>
	cString += '<ns1:MODAL>2</ns1:MODAL>
	cString += '  <ns1:LANCAMENTOS>

	gravaLinha(cString)

Return


Static Function gravaLinha(cConteudo)
	Local nTamLin
	Local cLin
	Local cCpo

	Default cConteudo := ""

	cConteudo := EncodeUTF8(AllTrim(cConteudo))

	nTamLin := Len(cConteudo)
	If fWrite(nHdl,cConteudo,nTamLin) != nTamLin
		If MsgStop("Ocorreu um erro na gravacao do arquivo XML!","Atencao!")
			return(.F.)
		Endif
	Endif

Return(.T.)




Static Function CBRM01END
	Local cString := ''

	cString += '  </ns1:LANCAMENTOS>
	cString += '</ns1:BALANCETE>

	gravaLinha(cString)

	fClose(nHdl)

//MemoWrite(cSalvarEm + cNomeArq ,cString)

Return
