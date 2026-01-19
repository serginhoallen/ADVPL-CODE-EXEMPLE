#include "PROTHEUS.CH"
#include "fileio.ch"
#include "tbiconn.ch"
#include "topconn.ch"

Static lFWCodFil := FindFunction("FWCodFil")

/*
* Funcao			: ZFINA430
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 27/04/2015
* Descrição		: Rotina personalizada baseada na rotina FINA430
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/  
USER FUNCTION ZFINA430()
	Local	cPasta		:= '\SANTANDER\'
	Local 	lWait      	:= .F.
	Local 	aFiles 		:= {}
	Local 	cNomeArq 	:= ''
	Local 	cArquivo 	:= ''
	Local 	cNewArq 	:= ''
	Local 	nHandle		:= 0
	Local 	cLinha		:= ''
	Local 	nX 			:= 0
	Local 	cAliasSEE 	:= ""
	Local 	cEmailP		:= ""

	Private lIsBlind	:= IsBlind() .or. Type("__LocalDriver") == "U"
	Private nMostraLC 	:= 0
	Private nAglutiLC 	:= 0
	Private cArqRet 	:= ''
	Private cArqConfS	:= ''
	Private cBancoS		:= ''
	Private cAgenciaS	:= ''
	Private cContaS		:= ''
	Private cSubCtaS	:= ''
	Private nContabil	:= 0
	Private nModeloS	:= 0
	Private nTodasFil	:= 0
	Private nMultNatu	:= 0
	Private cFilSEE	:= ''
	Private aResult	:= {}
	Private aBaixa		:= {}
	Private aSM0		:= {}

	Private oAMGENC01 	:= AMGENC01():New()
	Private cRotina		:= 'ZFINA430'

	cStProc	:= ""

	If !lIsDir(cPasta + "PROCESSADO")
		MontaDir(cPasta + "PROCESSADO")
	Endif

	If !lIsDir(cPasta + "PROCESSANDO")
		MontaDir(cPasta + "PROCESSANDO")
	Endif

	If !lIsDir(cPasta + "ERRO")
		MontaDir(cPasta + "ERRO")
	Endif

	If	lIsBlind
		Prepare Environment Empresa "00" Filial "02040"

		SetModulo("SIGAFIN","FIN")

		oAMGENC01:ConoutLog( cRotina, "----------- Iniciando o Job ZFINA430 -----------" )


		cAliasSEE := GetNextAlias()

		aFiles := Directory(cPasta+"*.RET")

		For nX := 1 to  Len(aFiles)
			cNomeArq := AllTrim(aFiles[nX,1])
			cArquivo := cPasta+cNomeArq
			aResult	:= {}
			aBaixa	:= {}
			cEmailP	:= ""

			oAMGENC01:ConoutLog( cRotina, "[cArquivo] " + cArquivo )
			nHandle := fOpen(cArquivo,FO_READWRITE+FO_EXCLUSIVE)
			If nHandle == -1
				oAMGENC01:ConoutLog( cRotina, "[ZFINA430] O arquivo não pode ser aberto : " + cArquivo )
				Loop
			Else
				cNewArq := cPasta + "PROCESSANDO\" + cNomeArq
				fClose(nHandle)
				__CopyFile(cArquivo,cNewArq)
				If File(cNewArq)
					FERASE(cArquivo)
					cArquivo := cNewArq
				Else
					Loop
				EndIf
			EndIf
			FSEEK(nHandle,0,0)

			FT_FUSE(cArquivo)
			FT_FGOTOP()
			While (!FT_FEof())
				cLinha		:= FT_FREADLN()

				cBancoS     := PadR(SubStr(cLinha,34,3),TamSX3('EE_CODIGO')[1])
				cAgenciaS   := PadR(SubStr(cLinha,37,4),TamSX3('EE_AGENCIA')[1])
				cContaS     := PadR(SubStr(cLinha,63,8),TamSX3('EE_CONTA')[1])



				Exit

				FT_FSKIP()
			EndDo
			FT_FUSE()
			fCLOSE(nHandle)

			cSubCtaS := PadR("2",TamSX3('EE_SUBCTA')[1])
			oAMGENC01:ConoutLog( cRotina, "[EE_CODIGO = cBancoS] " + cBancoS )
			oAMGENC01:ConoutLog( cRotina, "[EE_AGENCIA = cAgenciaS] " + cAgenciaS )
			oAMGENC01:ConoutLog( cRotina, "[EE_CONTA = cContaS] " + cContaS )
			oAMGENC01:ConoutLog( cRotina, "[EE_SUBCTA = cSubCtaS] " + cSubCtaS )

			BeginSQL Alias cAliasSEE
				SELECT
					EE_FILIAL,
					EE_AGLCTB,
					EE_CFGPAG,
					EE_CNABPG,
					EE_MULTNT,
					EE_ZZMAILP
				FROM
					%table:SEE% SEE
				WHERE
					SEE.%notdel% AND
					SEE.EE_CODIGO = %EXP:cBancoS% AND
					SEE.EE_AGENCIA = %EXP:cAgenciaS% AND
					SEE.EE_CONTA = %EXP:cContaS% AND
					SEE.EE_SUBCTA = %EXP:cSubCtaS%
			EndSQL

			(cAliasSEE)->(DbGoTop())
			If !(cAliasSEE)->(Eof()) .And. !(cAliasSEE)->(Bof())
				cFilSEE		:= (cAliasSEE)->EE_FILIAL
				nMostraLC 	:= 2
				nAglutiLC 	:= val((cAliasSEE)->EE_AGLCTB)
				cArqRet 	:= UPPER(cArquivo)
				cArqConfS	:= (cAliasSEE)->EE_CFGPAG
				nContabil	:= 2
				nModeloS	:= val((cAliasSEE)->EE_CNABPG)
				nTodasFil	:= 2
				nMultNatu	:= val((cAliasSEE)->EE_MULTNT)
				cEmailP		:= AllTrim((cAliasSEE)->EE_ZZMAILP)


				oAMGENC01:ConoutLog( cRotina, "[cFilSEE] " + cFilSEE )
				oAMGENC01:ConoutLog( cRotina, "[nAglutiLC] " + cValtoChar(nAglutiLC) )
				oAMGENC01:ConoutLog( cRotina, "[cArqRet] " + cValtoChar(cArqRet) )
				oAMGENC01:ConoutLog( cRotina, "[cArqConfS] " + cValtoChar(cArqConfS) )
				oAMGENC01:ConoutLog( cRotina, "[nModeloS] " + cValtoChar(nModeloS) )
				oAMGENC01:ConoutLog( cRotina, "[nMultNatu] " + cValtoChar(nMultNatu) )
				oAMGENC01:ConoutLog( cRotina, "[cEmailP] " + cValtoChar(cEmailP) )
			Else
				oAMGENC01:ConoutLog( cRotina, "[Banco não encontrado] " + cSubCtaS )
			EndIf
			(cAliasSEE)->(dbCloseArea())

			dbSelectArea("SE2")
			dbSetOrder(1)

			//Begin Transaction
			zfa430gera("SE2")
			//	DisarmTransaction()
			//End Transaction

			dbSelectArea("SE2")
			dbSetOrder(1)

			__CopyFile(cArquivo,cPasta + "PROCESSADO\" + cNomeArq)
			FERASE(cArquivo)

			// Envia E-mail para o responsável
			If Len(aResult) > 0
				fEnvMail(cNomeArq,SuperGetMV('ZZ_EMAILRP',.F.,'thiago.andrade@grupoambipar.com.br'),aResult)
			EndIf

			If Len(aBaixa) > 0 .And. !Empty(cEmailP)
				fEnvMail(cNomeArq,cEmailP,aBaixa)
			EndIf

		Next nX

		oAMGENC01:ConoutLog( cRotina, "----------- Finalizar o Job ZFINA430 -----------" )

		Reset Environment
	EndIf
Return()

	***************************************************************
//+-------------------------------------------
//|Função: zfa430gera  
//+-------------------------------------------
Static Function zfa430gera(cAlias)
	Local bError 		:= ErrorBlock( { |e| ErrorUA( e ) } )

	PRIVATE cLotefin	:= Space(TamSX3("EE_LOTECP")[1])
	PRIVATE nTotAbat	:= 0,cConta := " "
	PRIVATE nHdlBco		:= 0,nHdlConf := 0,nSeq := 0 ,cMotBx := "DEB"
	PRIVATE nValEstrang	:= 0
	PRIVATE cMarca		:= GetMark()
	PRIVATE aAC			:= { "Abandona","Confirma" }
	PRIVATE nTotAGer	:= 0
	PRIVATE VALOR		:= 0
	PRIVATE ABATIMENTO	:= 0
	Private nAcresc
	Private nDecresc






	zfa430Ger(cAlias)

	If nHdlBco > 0
		FCLOSE(nHdlBco)
	Endif

	If nHdlConf > 0
		FCLOSE(nHdlConf)
	Endif

	ErrorBlock(bError)
Return(.T.)

	***************************************************************
//+-------------------------------------------
//|Função: zfA430Ger  
//+-------------------------------------------
Static Function zfA430Ger(cAlias)
	Local cPosNum,cPosData,cPosDesp,cPosDesc,cPosAbat,cPosPrin,cPosJuro,cPosMult,cPosForne
	Local cPosOcor,cPosTipo,cPosCgc, cRejeicao, cPosDebito, cPosRejei
	Local cChave430,cNumSe2,cChaveSe2
	Local cArqConf,cArqEnt,cPosNsNum
	Local cTabela    := "17",cPadrao,cLanca,cNomeArq
	Local cFilOrig   := cFilAnt	// Salva a filial para garantir que nao seja alterada em customizacao
	Local xBuffer
	Local lPosNum    := .f., lPosData := .f.
	Local lPosDesp   := .f., lPosDesc := .f., lPosAbat := .f.
	Local lPosPrin   := .f., lPosJuro := .f., lPosMult := .f.
	Local lPosOcor   := .f., lPosTipo := .f., lMovAdto := .F.
	Local lPosNsNum  := .f., lPosForne:= .f., lPosRejei:= .f.
	Local lPosCgc    := .f., lPosdebito:=.f.
	Local lDesconto,lContabiliza,lUmHelp := .F.,lCabec := .f.
	Local lPadrao    := .f., lBaixou := .f., lHeader := .f., lJBaixou := .f.
	Local lRet       := .T.
	Local nLidos,nLenNum,nLenData,nLenDesp,nLenDesc,nLenAbat,nLenForne,nLenRejei
	Local nLenPrin,nLenJuro,nLenMult,nLenOcor,nLenTipo,nLenCgc, nLenDebito,nLenNsNum
	Local nTotal     := 0,nPos,nPosEsp,nBloco := 0,nF:=0
	Local nSavRecno  := Recno()
	Local nTamForn   := Tamsx3("E2_FORNECE")[1]
	Local nTamOcor   := TamSx3("EB_REFBAN")[1]
	Local aTabela    := {},aLeitura := {},aValores := {},aCampos := {}
	Local dDebito
	Local nTamPre	:= TamSX3("E1_PREFIXO")[1]
	Local nTamNum	:= TamSX3("E1_NUM")[1]
	Local nTamPar	:= TamSX3("E1_PARCELA")[1]
	Local nTamTit	:= nTamPre+nTamNum+nTamPar
	Local lAchouTit := .F.
	Local nTamBco	:= Tamsx3("A6_COD")[1]
	Local nTamAge	:= TamSx3("A6_AGENCIA")[1]
	Local nTamCta	:= Tamsx3("A6_NUMCON")[1]
	Local lMultNat 	:= IIF(nMultNatu==1,.T.,.F.)
	Local aColsSEV 	:= {}
	Local lOk 		:= .F. //Controla se foi confirmada a distribuicao
	Local nTotLtEZ 	:= 0	//Totalizador da Bx Lote Mult Nat CC
	Local nHdlPrv	:= 0
	Local aArqConf	:= {}	// Atributos do arquivo de configuracao
	Local lCtbExcl	:= !Empty( xFilial("CT2") )
	Local aFlagCTB	:= {}
	Local lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
	Local lAltPort 	:= .F.

	//DDA - Debito Direto Autorizado
	Local lUsaDDA	:= If (FindFunction("FDDAInUse"),FDDAInUse(),.F.)
	Local lProcDDA	:= .F.
	Local cFilAux	:= ""

	Private cBanco, cAgencia, cConta
	Private cHist070, cArquivo
	Private lAut		:=.f., nTotAbat := 0
	Private cCheque 	:= " ", cPortado := " ", lAdiantamento := .F.
	Private cNumBor 	:= " ", cForne  := " " , cCgc := "", cDebito := ""
	Private cModSpb 	:= "1"  // Colocado apenas para não dar problemas nas rotinas de baixa
	Private cAutentica 	:= Space(25)  //Autenticacao retornada pelo segmento Z
	Private cLote		:= Space(TamSX3("EE_LOTECP")[1])
	Private cBenef      := ""  // JBS - 26/08/2013 - Controle da gravação do nome do beneficiario
	Private aFa205R		:= {}
	Private nDescCalc 	:= 0
	Private nJurosCalc 	:= 0
	Private nMultaCalc 	:= 0
	Private nCMCalc		:= 0
	Private nDifCambio	:= 0
	Private nImpSubCalc	:= 0

	lChqPre := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Banco indicado                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBanco  := cBancoS
	cAgencia:= cAgenciaS
	cConta  := cContaS
	cSubCta := cSubCtaS

	dbSelectArea("SA6")
	DbSetOrder(1)
	SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )

	dbSelectArea("SEE")
	DbSetOrder(1)
	SEE->( dbSeek(cFilSEE+cBanco+cAgencia+cConta+cSubCta) )
	nBloco := If( SEE->EE_NRBYTES==0,402,SEE->EE_NRBYTES+2)
	If !SEE->( found() )
		oAMGENC01:ConoutLog( cRotina, "[!SEE->( found() )] " + cFilSEE+cBanco+cAgencia+cConta+cSubCta )
		lRet:= .F.
	Endif

	If lRet .And. GetMv("MV_BXCNAB") == "S" // Baixar arquivo recebidos pelo CNAB aglutinando os valores
		If Empty(SEE->EE_LOTECP)
			cLoteFin := StrZero( 1, TamSX3("EE_LOTECP")[1] )
		Else
			cLoteFin := FinSomaLote(SEE->EE_LOTECP)
		EndIf
	EndIf

	lRet := DtMovFin(dDatabase)
	IF !lret
		oAMGENC01:ConoutLog( cRotina, "DtMovFin(dDatabase)" )
		return(.f.)
	Endif

	If lRet
		cTabela := Iif( Empty(SEE->EE_TABELA), "17" , SEE->EE_TABELA )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a tabela existe           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SX5" )
		If !SX5->( dbSeek( xFilial("SX5")+ cTabela ) )
			lRet := .F.
			oAMGENC01:ConoutLog( cRotina, "!SX5->( dbSeek( xFilial('SX5')+ cTabela ) )" )
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se arquivo ja foi processado anteriormente	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//If lRet .And. !(zChk430File())
	//	lRet := .F.
	//Endif

	While lRet .And. !SX5->(Eof()) .and. SX5->X5_TABELA == cTabela
		AADD(aTabela,{Alltrim(X5Descri()),PadR(AllTrim(SX5->X5_CHAVE),3)})
		SX5->(dbSkip( ))
	EndDo

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o numero do Lote   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LoteCont("FIN")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre arquivo de configuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqConf:=cArqConfS
		If !FILE(cArqConf)
			lRet:= .F.
			oAMGENC01:ConoutLog( cRotina, "!FILE(cArqConf) " + cArqConf )
		ElseIf ( nModeloS == 1 )
			nHdlConf:=FOPEN(cArqConf,0+64)
		EndIF
	EndIf

	If lRet .And. ( nModeloS == 1 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Lˆ arquivo de configuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLidos:=0
		FSEEK(nHdlConf,0,0)
		nTamArq:=FSEEK(nHdlConf,0,2)
		FSEEK(nHdlConf,0,0)
		While nLidos <= nTamArq

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o tipo de qual registro foi lido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xBuffer:=Space(85)
			FREAD(nHdlConf,@xBuffer,85)

			IF SubStr(xBuffer,1,1) == CHR(1)
				nLidos+=85
				Loop
			EndIF
			IF SubStr(xBuffer,1,1) == CHR(3)
				Exit
			EndIF
			IF !lPosNum
				cPosNum:=Substr(xBuffer,17,10)
				nLenNum:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosNum:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosData
				cPosData:=Substr(xBuffer,17,10)
				nLenData:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosData:=.t.
				nLidos+=85
				Loop
			End
			IF !lPosDesp
				cPosDesp:=Substr(xBuffer,17,10)
				nLenDesp:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosDesp:=.t.
				nLidos+=85
				Loop
			End
			IF !lPosDesc
				cPosDesc:=Substr(xBuffer,17,10)
				nLenDesc:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosDesc:=.t.
				nLidos+=85
				Loop
			End
			IF !lPosAbat
				cPosAbat:=Substr(xBuffer,17,10)
				nLenAbat:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosAbat:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosPrin
				cPosPrin:=Substr(xBuffer,17,10)
				nLenPrin:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosPrin:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosJuro
				cPosJuro:=Substr(xBuffer,17,10)
				nLenJuro:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosJuro:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosMult
				cPosMult:=Substr(xBuffer,17,10)
				nLenMult:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosMult:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosOcor
				cPosOcor:=Substr(xBuffer,17,10)
				nLenOcor:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosOcor:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosTipo
				cPosTipo:=Substr(xBuffer,17,10)
				nLenTipo:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosTipo:=.t.
				nLidos+=85
				Loop
			EndIF
			IF !lPosNsNum
				cPosNsNum := Substr(xBuffer,17,10)
				nLenNsNum := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosNsNum := .t.
				nLidos += 85
				Loop
			EndIF
			IF !lPosRejei
				cPosRejei := Substr(xBuffer,17,10)
				nLenRejei := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosRejei := .t.
				nLidos += 85
				Loop
			EndIF
			IF !lPosForne
				cPosForne := Substr(xBuffer,17,10)
				nLenForne := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosForne := .t.
				nLidos += 85
				Loop
			EndIF
			IF !lPosCgc
				cPosCgc   := Substr(xBuffer,17,10)
				nLenCgc   := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosCgc   := .t.
				nLidos += 85
				Loop
			EndIF
			IF !lPosDebito
				cPosDebito:=Substr(xBuffer,17,10)
				nLenDebito:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
				lPosDebito:=.t.
				nLidos+=85
				Loop
			EndIF
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha arquivo de configuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Fclose(nHdlConf)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre arquivo enviado pelo banco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		cArqEnt:=cArqRet
		If !FILE(cArqEnt)
			lRet:= .F.
			oAMGENC01:ConoutLog( cRotina, "!FILE(cArqEnt)" )
		Else
			nHdlBco:=FOPEN(cArqEnt,0+64)
		EndIF
	EndIf

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Lˆ arquivo enviado pelo banco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLidos:=0
		FSEEK(nHdlBco,0,0)
		nTamArq:=FSEEK(nHdlBco,0,2)
		FSEEK(nHdlBco,0,0)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desenha o cursor e o salva para poder moviment -lo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua( nTamArq/nBloco )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Certifico de que o TRB esta fechado.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (Select("TRB")<>0)
			dbSelectArea("TRB")
			dbCloseArea()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera arquivo de Trabalho                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILMOV"	,"C",IIf( lFWCodFil, FWGETTAMFILIAL, 2 ),0})
		AADD(aCampos,{"BANCO"	,"C",TamSx3("A6_COD")[1],0})
		AADD(aCampos,{"AGENCIA"	,"C",TamSx3("A6_AGENCIA")[1],0})
		AADD(aCampos,{"CONTA"	,"C",TamSx3("A6_NUMCON")[1],0})
		AADD(aCampos,{"DATAD"	,"D",08,0})
		AADD(aCampos,{"TOTAL"	,"N",17,2})

		If Select("TRB") == 0
			cNomeArq:=CriaTrab(aCampos)
			dbUseArea( .T., __cRDDNTTS, cNomeArq, "TRB", if(.F. .Or. .F., !.F., NIL), .F. )
			IndRegua("TRB",cNomeArq,"FILMOV+BANCO+AGENCIA+CONTA+Dtos(DATAD)",,,"")
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega atributos do arquivo de configuracao                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aArqConf := Directory(cArqConfS)

		Begin Transaction

			While nLidos <= nTamArq
				IncProc()
				nDespes :=0
				nDescont:=0
				nAbatim :=0
				nValRec :=0
				nJuros  :=0
				nMulta  :=0
				nValCc  :=0
				nValPgto:=0
				nCM     :=0
				ABATIMENTO := 0

				cFilAnt := cFilOrig	//Sempre restaura a filial original

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tipo qual registro foi lido ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( nModeloS == 1 )
					xBuffer:=Space(nBloco)
					FREAD(nHdlBco,@xBuffer,nBloco)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Considera a primeira linha sempre³
					//³ como um cabe‡alho                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF !lHeader
						lHeader := .T.
						nLidos	+=nBloco
						Loop
					EndIF

					If SubStr(xBuffer,1,1) == "1" .or. Substr(xBuffer,1,3) == "001" .or.;
							(cBanco == "409" .and. SubStr(xBuffer,1,1) == "2")  // Unibanco

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Lˆ os valores do arquivo Retorno ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cNumTit :=Substr(xBuffer,Int(Val(Substr(cPosNum, 1,3))),nLenNum )
						cData   :=Substr(xBuffer,Int(Val(Substr(cPosData,1,3))),nLenData)
						cData   :=zChangDate(cData,SEE->EE_TIPODAT)
						dBaixa  :=Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5),"ddmm"+Replicate("y",Len(Substr(cData,5))))
						dDebito :=dBaixa		// se nao for preenchido, usa dBaixa
						cTipo   :=Substr(xBuffer,Int(Val(Substr(cPosTipo, 1,3))),nLenTipo )
						cNsNum  := " "

						If !Empty(cPosDesp)
							nDespes:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosDesp,1,3))),nLenDesp))/100,2)
						EndIf
						If !Empty(cPosDesc)
							nDescont:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosDesc,1,3))),nLenDesc))/100,2)
						EndIf
						If !Empty(cPosAbat)
							nAbatim:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosAbat,1,3))),nLenAbat))/100,2)
						EndIf
						If !Empty(cPosPrin)
							nValPgto :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosPrin,1,3))),nLenPrin))/100,2)
						EndIF
						If !Empty(cPosJuro)
							nJuros  :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosJuro,1,3))),nLenJuro))/100,2)
						EndIf
						If !Empty(cPosMult)
							nMulta  :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosMult,1,3))),nLenMult))/100,2)
						EndIf
						If !Empty(cPosNsNum)
							cNsNum  :=Substr(xBuffer,Int(Val(Substr(cPosNsNum,1,3))),nLenNsNum)
						EndIf
						IF !Empty(cPosRejei)
							cRejeicao  :=Substr(xBuffer,Int(Val(Substr(cPosRejei,1,3))),nLenRejei)
						End
						IF !Empty(cPosForne)
							cForne  :=Substr(xBuffer,Int(Val(Substr(cPosForne,1,3))),nLenForne)
						End

						cOcorr := Substr(xBuffer,Int(Val(Substr(cPosOcor,1,3))),nLenOcor)
						If Len(Alltrim(cOcorr)) >= 2
							cOcorr := PadR( Left(Alltrim(cOcorr),2) , nTamOcor)
						EndIf

						If !Empty(cPosCgc)
							cCgc  :=Substr(xBuffer,Int(Val(Substr(cPosCgc,1,3))),nLenCgc)
						Endif
						If !Empty(cPosDebito)
							cDebito :=Substr(xBuffer,Int(Val(Substr(cPosDebito,1,3))),nLenDebito)
							cDebito :=zChangDate(cDebito,SEE->EE_TIPODAT)
							If !Empty(cDebito)
								dDebito :=Ctod(Substr(cDebito,1,2)+"/"+Substr(cDebito,3,2)+"/"+Substr(cDebito,5),"ddmm"+Replicate("y",Len(Substr(cDebito,5))))
							Endif
						Endif
						nCM     := 0

						//Processo DDA - Bradesco
						lProcDDA := .F.
						cRastro	:= Substr(xBuffer,264,2)     //Operacao de rastreamento = 30 (Fixo)
						cDDA		:= Substr(xBuffer,279,2)		//Operacao de rastreamento = "FS" (Fixo)

						//Rastreamento DDA - Bradesco
						If lUsaDDA .and. cBanco = "237" .And. cRastro == "30" .and. cDDA == "FS"

							cBcoForn := Substr(xBuffer,096,3)		//01-03 Banco do cedente - Fornecedor
							cCodBar	:= ""							//Codigo de barras completo
							cFatorVc:= ""							//Fator de Vencimento
							cMoeda	:= "9"							//Moeda do titulo (9 = Real)
							cDV		:= ""							//Digito verificador do codigo de barras (sera calculado)
							cVencto	:= ""							//Data de vencimento
							cOcorr	:= PadR("FS",nTamOcor)			//Forco Ocorrencia pois a mesma pode voltar vazia em caso de rastreamento DDA

							//Calculo do Fator de Vencimento
							cVencto		:= Substr(xBuffer,166,8)
							cVencto  	:= zChangDate(cVencto,SEE->EE_TIPODAT)
							cVencto  	:= Substr(cVencto,1,2)+"/"+Substr(cVencto,3,2)+"/"+Substr(cVencto,5)
							cFatorVc	:= StrZero(ctod(cVencto) - ctod("07/10/97"),4)			//Fator de Vencimento

							//Valor do documento
							cValPgto := Substr(xBuffer,195,10)		//Valor do Titulo

							//Bando do Cedente = Bradesco
							If cBcoForn == "237"

								//Campo Livre do codigo de barras
								cCpoLivre:= Substr(xBuffer,100,4)+ ;		//Agencia
								Substr(xBuffer,137,2)+ ;	//Carteira
								Substr(xBuffer,140,11)+;	//Nosso Numero
								Substr(xBuffer,111,7)+ ;	//Conta corrente
								"0"							//Zero (fixo)

								//Bando do Cedente <> Bradesco
							Else

								cCpoLivre:= Substr(xBuffer,374,25)		//Campo Livre do codigo de barras

							Endif

							//Calculo do digito verificador do codigo de barras
							cDV := zDV_BarCode(cBcoForn + cMoeda + cFatorVc + cValPgto + cCpoLivre)

							//Montagem do código de barras
							cCodBar :=	cBcoForn 	+ ;		//01-03 - Codigo do banco
							cMoeda		+ ;		//04-04 - Codigo da moeda
							cDV			+ ;		//05-05 - Digito verificador
							cFatorVc	+ ;		//06-09 - Fator vencimento
							cValPgto	+ ;		//10-19 - Valor do documento
							cCpoLivre			//20-44 - Campo Livre


							If !Empty(cCodBar)
								lProcDDA := .T.
							Endif

						Endif


						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica especie do titulo    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPos := Ascan(aTabela, {|aVal|aVal[1] == Alltrim(Substr(cTipo,1,3))})
						If nPos != 0
							cEspecie := aTabela[nPos][2]
						Else
							cEspecie	:= "  "
						EndIf
						If cEspecie $ MVABATIM		// Nao lˆ titulo de abatimento
							nLidos += nBloco
							Loop
						EndIf
					Else
						nLidos += nBloco
						Loop
					EndIf
				Else
					cStProc 	:= ""
					lJBaixou := .f.
					aLeitura := ReadCnab2(nHdlBco,cArqConf,nBloco,aArqConf)
					//aLeitura := zReadCnab2(nHdlBco,cArqConf,nBloco,aArqConf)
					cNumTit  := SubStr(aLeitura[1],1, nTamTit)
					cData    := aLeitura[04]
					cData    := zChangDate(cData,SEE->EE_TIPODAT)
					dBaixa   := Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5),"ddmm"+Replicate("y",Len(Substr(cData,5))))
					cTipo    := aLeitura[02]
					cNsNum   := aLeitura[11]
					nDespes  := aLeitura[06]
					nDescont := aLeitura[07]
					nAbatim  := aLeitura[08]
					nValPgto := aLeitura[05]
					nJuros   := aLeitura[09]
					nMulta   := aLeitura[10]
					cNsNum   := aLeitura[11]
					cOcorr   := aLeitura[03]
					If Len(Alltrim(cOcorr)) >= 2
						cOcorr := PadR( Left(Alltrim(cOcorr),2) , nTamOcor)
					EndIf

					cForne   := aLeitura[16]
					dDebito	 := dBaixa
					xBuffer	 := aLeitura[17]

					//Segmento Z - Autenticacao
					If Len(aLeitura) > 17
						cAutentica := aLeitura[18]
					Endif

					//CGC
					If Len(aLeitura) > 19
						cCgc := aLeitura[20]
					Endif

					//Banco Agencia e Conta da Baixa
					If Len(aLeitura) > 20
						cBanco	 := PAD(aLeitura[21],nTamBco)
						cAgencia := PAD(aLeitura[22],nTamAge)
						cConta	 := PAD(aLeitura[23],nTamCta)
					Else
						cBanco  := cBancoS
						cAgencia:= cAgenciaS
						cConta  := cContaS
					Endif

					//DDA - Debito Direto Autorizado
					If lUsaDDA .and. Len(aLeitura) > 23
						//Caso o CNPJ do Fornecedor seja retornado no Segmento H, assumo este valor
						If !Empty(aLeitura[24]) .and. Substr(aLeitura[24],1,7) != "0000000"
							cCgc := aLeitura[24]
						Endif
						cCodBar := aLeitura[25]
						If !Empty(cCodBar)
							lProcDDA := .T.
						Endif

					Endif

					If Empty(cNumTit)
						nLidos += nBloco
						Loop
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica especie do titulo    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos := Ascan(aTabela, {|aVal|aVal[1] == Alltrim(Substr(cTipo,1,3))})
					If nPos != 0
						cEspecie := aTabela[nPos][2]
					Else
						cEspecie	:= "  "
					EndIf
					If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
						Loop
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe o titulo no SE2. Caso este titulo nao seja ³
				//³ localizado, passa-se para a proxima linha do arquivo retorno. ³
				//³ O texto do help sera' mostrado apenas uma vez, tendo em vista ³
				//³ a possibilidade de existirem muitos titulos de outras filiais.³
				//³ OBS: Sera verificado inicialmente se nao existe outra chave   ³
				//³ igual para tipos de titulo diferentes.                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SE2")
				dbSetOrder( 1 )
				lHelp := .F.
				lAchouTit := .F.

				aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValPgto, nJuros, nMulta, cForne, cOcorr, cCGC, nCM, cRejeicao, xBuffer })
				//Processamento normal - Nao se trata de processamento de arquivo de DDA
				If !lProcDDA
					// Se processa todas as filiais, tem o novo indice somente por IDCNAB e a filial da SE2 estah preenchida.
					If nTodasFil == 2 .and. !Empty(xFilial("SE2"))
						//Busca por IdCnab (sem filial)
						SE2->(dbSetOrder(13)) // IdCnab
						If SE2->(MsSeek(Substr(cNumTit,1,10)))
							cFilAnt	:= SE2->E2_FILIAL
							lJBaixou := !Empty(SE2->E2_BAIXA)
							If lCtbExcl
								nContabil := 2  //Desligo contabilizacao on-line
							EndIf
						Endif
					Else
						//Busca por IdCnab
						SE2->(dbSetOrder(11)) // Filial+IdCnab
						SE2->(MsSeek(xFilial("SE2")+	Substr(cNumTit,1,10)))
					Endif

					//Se nao achou, utiliza metodo antigo (titulo)
					If SE2->(!Found())
						SE2->(dbSetOrder(1))
						//Chave retornada pelo banco
						cChave430 := IIf(!Empty(cForne),Pad(cNumTit,nTamTit)+cEspecie+SubStr(cForne,1,nTamForn),Pad(cNumTit,nTamTit)+cEspecie)
						While !lAchouTit
							If !dbSeek(xFilial()+cChave430)
								nPos := Ascan(aTabela, {|aVal|aVal[1] == AllTrim(Substr(cTipo,1,3))},nPos+1)
								If nPos != 0
									cEspecie := aTabela[nPos][2]
									cChave430 := IIf(!Empty(cForne),Pad(cNumTit,nTamTit)+cEspecie+SubStr(cForne,1,nTamForn),Pad(cNumTit,nTamTit)+cEspecie)
								Else
									Exit
								Endif
							Else
								lAchouTit := .T.
							Endif
						Enddo

						//Chave retornada pelo banco com a adicao de espacos para tratar chave enviada ao banco com
						//tamanho de nota de 6 posicoes e retornada quando o tamanho da nota e 9 (atual)
						If !lAchouTit
							cNumTit := SubStr(cNumTit,1,nTamPre)+Padr(Substr(cNumTit,4,6),nTamNum)+SubStr(cNumTit,10,nTamPar)
							cChave430 := IIf(!Empty(cForne),Pad(cNumTit,nTamTit)+cEspecie+SubStr(cForne,1,nTamForn),Pad(cNumTit,nTamTit)+cEspecie)
							nPos := Ascan(aTabela, {|aVal|aVal[1] == Alltrim(Substr(cTipo,1,3))})
							While !lAchouTit
								If !dbSeek(xFilial()+cChave430)
									nPos := Ascan(aTabela, {|aVal|aVal[1] == AllTrim(Substr(cTipo,1,3))},nPos+1)
									If nPos != 0
										cEspecie := aTabela[nPos][2]
										cChave430 := IIf(!Empty(cForne),Pad(cNumTit,nTamTit)+cEspecie+SubStr(cForne,1,nTamForn),Pad(cNumTit,nTamTit)+cEspecie)
									Else
										Exit
									Endif
								Else
									lAchouTit := .T.
								Endif
							Enddo
						Endif

						//Se achou o titulo, verificar o CGC do fornecedor
						If lAchouTit
							cNumSe2   := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO
							cChaveSe2 := IIf(!Empty(cForne),cNumSe2+SE2->E2_FORNECE,cNumSe2)
							nPosEsp	  := nPos	// Gravo nPos para volta-lo ao valor inicial, caso encontre o titulo

							While !Eof() .and. SE2->E2_FILIAL+cChaveSe2 == xFilial("SE2")+cChave430
								nPos := nPosEsp
								If Empty(cCgc)
									Exit
								Endif
								dbSelectArea("SA2")
								If dbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA)
									If Substr(SA2->A2_CGC,1,14) == cCGC .or. StrZero(Val(SA2->A2_CGC),14,0) == StrZero(Val(cCGC),14,0)
										Exit
									Endif
								Endif
								dbSelectArea("SE2")
								dbSkip()
								cNumSe2   := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO
								cChaveSe2 := IIf(!Empty(cForne),cNumSe2+SE2->E2_FORNECE,cNumSe2)
								nPos 	  := 0
							Enddo
						EndIF
					Else
						nPos := 1
					Endif


					If nPos == 0
						lHelp := .T.
					EndIF

					If !lUmHelp .And. lHelp
						lUmHelp := .T.
					Endif
				Endif


				// Retorno Automatico via Job
				// controla o status para emissao do relatorio de processamento
				cStProc := ""
				if ! lAchouTit
					If lJBaixou
						cStProc := "Titulo já baixado anteriormente."
					Else
						cStProc := "Titulo Inexistente"
					EndIf
					Aadd(aFa205R,{cNumTit,"", "", dBaixa,	0, nValPgto, cStProc })
					aAdd(aResult,{"",cNumTit,"","","", "","",dBaixa,0,nValPgto,cStProc,"" })
				Elseif lHelp
					cStProc := "Titulo com Erro"
				Endif

				If !lHelp
					dbSelectArea("SE2")
					IF ( SEB->EB_OCORR $ "01#06#07#08" )      //Baixa do Titulo
						IF nF == 0
							nF:=1
							cPadrao:="530"
							lPadrao:=VerPadrao(cPadrao)
							lContabiliza:= Iif(nContabil==1,.T.,.F.)
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Monta Contabilizacao.         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !lCabec .and. lPadrao .and. lContabiliza
							nHdlPrv := HeadProva( cLote,"FINA430",substr( cUsuario, 7, 6 ),@cArquivo )
							lCabec := .T.
						EndIf

						nValEstrang := SE2->E2_SALDO
						lDesconto   := .F.
						nTotAbat	:= SumAbatPag(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,;
							SE2->E2_FORNECE,SE2->E2_MOEDA,"S",dBaixa,SE2->E2_LOJA)
						ABATIMENTO  := nTotAbat

						If lAltPort
							dbSelectArea("SEA")
							dbSetOrder(1)
							dbSeek(xFilial()+SE2->E2_NUMBOR+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA)
							cBanco      := IiF(Empty(SEA->EA_PORTADOR),cBanco,SEA->EA_PORTADOR)
							cAgencia    := IiF(Empty(SEA->EA_AGEDEP),cAgencia,SEA->EA_AGEDEP)
							cConta      := IiF(Empty(SEA->EA_NUMCON),cConta,SEA->EA_NUMCON)
						ElseIf Empty(cBanco+cAgencia+cConta)
							cBanco      := cBancoS
							cAgencia    := cAgenciaS
							cConta      := cContaS
						EndIf

						cHist070    := "Valor Pago s/ Titulo"

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se a despesa esta    ³
						//³ descontada do valor principal ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SEE->EE_DESPCRD == "S"
							nValPgto+=nDespes
						EndIF
						nTotAger += nValPgto
						cLanca := Iif(nContabil==1,"S","N")
						cBenef := SE2->E2_NOMFOR

						If SE2->E2_TIPO $ MVPAGANT+"/"+MVTXA
							RecLock("SE5",.T.)
							SE5->E5_FILIAL	:= xFilial()
							SE5->E5_BANCO	:= cBanco
							SE5->E5_AGENCIA := cAgencia
							SE5->E5_CONTA	:= cConta
							SE5->E5_DATA	:= dBaixa
							SE5->E5_VALOR	:= SE2->E2_VLCRUZ
							SE5->E5_NATUREZ := SE2->E2_NATUREZ
							SE5->E5_RECPAG  := "P"
							SE5->E5_TIPO	:= IIF(SE2->E2_TIPO $ MVPAGANT,MVPAGANT,MVTXA)
							SE5->E5_TIPODOC := IIF(SE2->E2_TIPO $ MVPAGANT,"PA","TXA")
							SE5->E5_HISTOR  := SE2->E2_HIST
							SE5->E5_BENEF   := cBenef // JBS - 26/08/2013 - Gravação do nome do Benenficiario -   SA2->A2_NOME
							SE5->E5_PREFIXO := SE2->E2_PREFIXO
							SE5->E5_NUMERO  := SE2->E2_NUM
							SE5->E5_PARCELA := SE2->E2_PARCELA
							SE5->E5_CLIFOR  := SE2->E2_FORNECE
							SE5->E5_LOJA	:= SE2->E2_LOJA
							SE5->E5_DTDIGIT := dDataBase
							SE5->E5_MOTBX	:= "NOR"
							SE5->E5_DTDISPO := SE5->E5_DATA
							SE5->E5_VLMOED2 := SE2->E2_VALOR

							If SPBInUse()
								SE5->E5_MODSPB		:= SE2->E2_MODSPB
							Endif

							If lUsaFlag // Armazena em aFlagCTB para atualizar no modulo Contabil
								aAdd( aFlagCTB, { "E5_LA", "S", "SE5", SE5->( RecNo() ), 0, 0, 0} )
							EndIf

							AtuSalBco( cBanco,cAgencia,cConta,SE5->E5_DTDISPO,SE5->E5_VALOR,"-" )
							lBaixou := .T.
							lMovAdto := .T.
						Else
							// Serao usadas na Fa080Grv para gravar a baixa do titulo, considerando os acrescimos e decrescimos
							nAcresc     := Round(NoRound(xMoeda(SE2->E2_SDACRES,SE2->E2_MOEDA,1,dBaixa,3),3),2)
							nDecresc    := Round(NoRound(xMoeda(SE2->E2_SDDECRE,SE2->E2_MOEDA,1,dBaixa,3),3),2)

							nDescont := nDescont - nDecresc

							//***************************************************************************************************
							// inserido para neutralizar falta de valor de desconto no CNAB de retorno - Chamado 20190828391503 *
							// Wanderson Torrezan - 13/09/2019

							if (nDescont < 0) .and. (abs(nDescont) == abs(nDecresc))
								nDescont := 0
							endif

							//***************************************************************************************************

							nJuros	:= nJuros - nAcresc

							//Reestruturacao SE5
							//Obtenho os valores calculados de juros, multas, descontos etc
							nDescCalc 	:= nDescont + nDecresc
							nJurosCalc 	:= nJuros + nAcresc
							nMultaCalc 	:= nMulta
							nCMCalc		:= 0
							nDifCambio	:= 0
							nImpSubCalc	:= 0

							If AllTrim(cOcorr) == "00"
								lBaixou:=fA080Grv(lPadrao,.F.,.T.,cLanca, cArqRet) // cArqEnt)  // Retorno Automatico via Job
							Else
								cStProc := fRetBanc(cOcorr)
							EndIf
							lMovAdto := .F.
						EndIf

						// Retorno Automatico via Job
						// armazena os dados do titulo para emissao de relatorio de processamento
						if lBaixou
							Aadd(aFa205R,{SE2->E2_NUM,	SE2->E2_FORNECE,SE2->E2_LOJA,dBaixa,SE2->E2_VALOR, nValPgto, "Baixado ok" })
							aAdd(aResult,{SE2->E2_FILIAL + '-' + fRetSM0(SM0->M0_CODIGO,SE2->E2_FILIAL,2),SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_PARCELA,SE2->E2_FORNECE,SE2->E2_LOJA,POSICIONE("SA2",1,xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,"A2_NOME"),dBaixa,SE2->E2_VALOR, nValPgto, "Baixado ok", SE2->E2_NUMBOR })
							aAdd(aBaixa, {SE2->E2_FILIAL + '-' + fRetSM0(SM0->M0_CODIGO,SE2->E2_FILIAL,2),SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_PARCELA,SE2->E2_FORNECE,SE2->E2_LOJA,POSICIONE("SA2",1,xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,"A2_NOME"),dBaixa,SE2->E2_VALOR, nValPgto, "Baixado ok", SE2->E2_NUMBOR })
						Else
							Aadd(aFa205R,{SE2->E2_NUM,	SE2->E2_FORNECE,SE2->E2_LOJA,dBaixa,SE2->E2_VALOR, nValPgto, cStProc })
							aAdd(aResult,{SE2->E2_FILIAL + '-' + fRetSM0(SM0->M0_CODIGO,SE2->E2_FILIAL,2),SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_PARCELA,SE2->E2_FORNECE,SE2->E2_LOJA,POSICIONE("SA2",1,xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,"A2_NOME"),dBaixa,SE2->E2_VALOR, nValPgto, cStProc, SE2->E2_NUMBOR })
						Endif

						If lBaixou .and. !lMovAdto		// somente gera pro lote quando nao for PA para nao duplicar no Extrato
							dbSelectArea("TRB")
							If !(dbSeek(xFilial("SE5")+cBanco+cAgencia+cConta+Dtos(dDebito)))
								Reclock("TRB",.T.)
								Replace FILMOV		With xFilial("SE5")
								Replace BANCO		With cBanco
								Replace AGENCIA	With cAgencia
								Replace CONTA		With cConta
								Replace DATAD		With dDebito
							Else
								Reclock("TRB",.F.)
							Endif
							Replace TOTAL WITH TOTAL + nValPgto
							MsUnlock()
						Endif

						//Contabiliza Rateio Multinatureza
						If lMultNat .and. (SE2->E2_MULTNAT == "1")
							MultNatB("SE2", .F., "1", @lOk, @aColsSEV, @lMultNat, .T.)
							If lOk
								MultNatC("SE2", @nHdlPrv, @nTotal,;
									@cArquivo, (nContabil == 1), .T., "1",;
									@nTotLtEZ, lOk, aColsSEV, .T.)
							Endif
						Else
							//Contabiliza o que nao possuir rateio multinatureza
							If lCabec .and. lPadrao .and. lContabiliza .and. lBaixou
								nTotal += DetProva( nHdlPrv,;
									cPadrao,;
									"FINA430" /*cPrograma*/,;
									cLote,;
							                    /*nLinha*/,;
							                    /*lExecuta*/,;
							                    /*cCriterio*/,;
							                    /*lRateio*/,;
							                    /*cChaveBusca*/,;
							                    /*aCT5*/,;
							                    /*lPosiciona*/,;
									@aFlagCTB,;
							                    /*aTabRecOri*/,;
							                    /*aDadosProva*/ )
								EndIf
						Endif
					EndIf

					If ( SEB->EB_OCORR $ "03" )      //Titulo Rejeitado
						dbSelectArea("SE2")
						dbSetOrder(11)  // Filial+IdCnab
						If !DbSeek(xFilial("SE2")+	Substr(cNumTit,1,nTamTit))
							dbSetOrder(1)
							dbSeek(xFilial()+Pad(cNumTit,nTamTit)+cEspecie) // Filial+Prefixo+Numero+Parcela+Tipo
						Endif
						cFilAux := cFilAnt
						cFilAnt := cFilOrig //Restauro a filial de origem que estava logada para posicionar o borderô correto
						dbSelectArea("SEA")
						dbSetOrder(1)
						dbSeek(xFilial()+SE2->E2_NUMBOR+SE2->E2_PREFIXO+;
							SE2->E2_NUM+SE2->E2_PARCELA+;
							SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA)
						If ( Found() .And. SE2->E2_SALDO != 0 )
							RecLock( "SE2" )
							SE2->E2_NUMBOR := Space(6)
							SE2->E2_PORTADO := Space(Len(SE2->E2_PORTADO))
							MsUnlock( )
							dbSelectArea("SEA")
							RecLock("SEA",.F.,.T.)
							dbDelete()
							MsUnlock( )
							cFilAnt := cFilAux
						EndIf
					EndIf

					//DDA - Debito Direto Autorizado
					If lUsaDDA .and. lProcDDA .and. SEB->EB_OCORR $ "02"      //Entrada de titulo via DDA

						//Posiciona cadastro de fornecedores para obter
						//- Codigo do Fornecedor
						//- Loja do Fornecedor
						//Caso nao encontre os dados do Fornecedor, os dados ficarao em branco
						//Para que o usuario possa visualizar esta falha de cadastro.
						dbSelectArea("SA2")
						dbSetOrder(3)
						MsSeek(xFilial()+cCGC)

						//Grava arquivo de conciliação DDA
						RecLock("FIG",.T.)
						FIG_FILIAL	:= xFilial("FIG")
						FIG_DATA	:= dDataBase
						FIG_FORNEC	:= SA2->A2_COD
						FIG_LOJA	:= SA2->A2_LOJA
						FIG_NOMFOR	:= SA2->A2_NREDUZ
						FIG_TITULO	:= cNumTit
						FIG_TIPO	:= cEspecie
						FIG_VENCTO	:= dBaixa
						FIG_VALOR	:= nValPgto
						FIG_CONCIL	:= "2"
						FIG_CNPJ	:= cCGC
						FIG_CODBAR	:= cCodBar
						MsUnlock()
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³Integracao protheus X tin	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If FindFunction( "GETROTINTEG" ) .and. FWHasEAI("FINA080",,,.T.)
						ALTERA := .T.
						INCLUI := .F.
						FwIntegDef( 'FINA080' )
					Endif

				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// A funcao ReadCnab2 se encarrega de incrementar a leitura, portanto
				// a incrementacao so devera ser feita no caso do CNAB "1"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				If nModeloS == 1
					nLidos+=nBloco
				EndIf
			EndDo

			cFilAnt := cFilOrig		// Sempre restaura a filial original

			If lCabec .and. lPadrao .and. lContabiliza
				dbSelectArea("SE2")
				dbGoBottom()
				dbSkip()
				VALOR := nTotAger
				ABATIMENTO := 0
				nTotal += DetProva( nHdlPrv,;
					cPadrao,;
					"FINA430" /*cPrograma*/,;
					cLote,;
			                    /*nLinha*/,;
			                    /*lExecuta*/,;
			                    /*cCriterio*/,;
			                    /*lRateio*/,;
			                    /*cChaveBusca*/,;
			                    /*aCT5*/,;
			                    /*lPosiciona*/,;
					@aFlagCTB,;
			                    /*aTabRecOri*/,;
			                    /*aDadosProva*/ )
				Endif

			IF lPadrao .and. lContabiliza .and. lCabec
				RodaProva(  nHdlPrv,;
					nTotal )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para Lancamento Contabil                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lDigita:=IIF(nMostraLC==1,.T.,.F.)
				lAglut :=IIF(nAglutiLC==1,.T.,.F.)
				cA100Incl( cArquivo,;
					nHdlPrv,;
					3 /*nOpcx*/,;
					cLote,;
					lDigita,;
					lAglut,;
			           /*cOnLine*/,;
			           /*dData*/,;
			           /*dReproc*/,;
					@aFlagCTB,;
			           /*aDadosProva*/,;
			           /*aDiario*/ )

				aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava no SEE o n£mero do £ltimo lote recebido e gera ³
			//³ movimentacao bancaria											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cLoteFin) .and. GetMv("MV_BXCNAB") == "S"
				If TRB->(Reccount()) > 0
					RecLock("SEE",.F.)
					SEE->EE_LOTECP := cLoteFin
					MsUnLock()
					dbSelectArea("TRB")
					dbGotop()
					While !Eof()
						cFilAnt := TRB->FILMOV
						Reclock( "SE5" , .T. )
						SE5->E5_FILIAL := xFilial()
						SE5->E5_DATA   := TRB->DATAD
						SE5->E5_VALOR  := TRB->TOTAL
						SE5->E5_RECPAG := "P"
						SE5->E5_DTDIGIT:= TRB->DATAD
						SE5->E5_BANCO  := TRB->BANCO
						SE5->E5_AGENCIA:= TRB->AGENCIA
						SE5->E5_CONTA  := TRB->CONTA
						SE5->E5_DTDISPO:= TRB->DATAD
						SE5->E5_LOTE   := cLoteFin
						SE5->E5_HISTOR := "Baixa por Retorno CNAB / Lote :" + " " + cLoteFin
						If SpbInUse()
							SE5->E5_MODSPB := "1"
						Endif
						MsUnlock()
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza saldo bancario.      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AtuSalBco(TRB->BANCO,TRB->AGENCIA,TRB->CONTA,SE5->E5_DATA,SE5->E5_VALOR,"-")
						dbSelectArea("TRB")
						dbSkip()
					Enddo
				Endif
			EndIf

		End Transaction


		dbSelectArea("TRB")
		dbCloseArea()
		Ferase(cNomeArq+GetDBExtension())		// Elimina arquivos de Trabalho
		Ferase(cNomeArq+OrdBagExt())			// Elimina arquivos de Trabalho

		VALOR := 0
		dbSelectArea( cAlias )
		dbGoTo( nSavRecno )

	EndIf
	oAMGENC01:ConoutLog( cRotina, "cStProc: " + cStProc )
	cFilAnt := cFilOrig		// Sempre restaura a filial original

Return .F.

	***************************************************************
//+-------------------------------------------
//|Função: zChangDate  
//+-------------------------------------------
Static Function zChangDate(__cData,nPosicao)
	LOCAL nPosDia:=0,nPosMes:=0,nPosAno:=0
	LOCAL aSubs  := {}

	// posicao do dia,mes,ano,tamanho do ano;
		AADD( aSubs,{ 01,03,05,2 } )
	AADD( aSubs,{ 03,01,05,2 } )
	AADD( aSubs,{ 05,03,01,2 } )
	AADD( aSubs,{ 01,03,05,4 } )
	AADD( aSubs,{ 07,05,01,4 } )
	AADD( aSubs,{ 03,01,05,4 } )

	If nPosicao == 0;nPosicao++;Endif

		nPosDia := aSubs[nPosicao][1]
		nPosMes := aSubs[nPosicao][2]
		nPosAno := aSubs[nPosicao][3]

		__cData := Substr(__cData,nPosDia,2)+Substr(__cData,nPosMes,2)+Substr(__cData,nPosAno,aSubs[nPosicao][4])

		If Len(__cData) == 8
			__cData := Substr(__cData,1,4)+Substr(__cData,7,2)
		Endif
		Return(__cData)

		***************************************************************
//+-------------------------------------------
//|Função: zChk430File   
//+-------------------------------------------
Static Function zChk430File()
	Local cFile 	:= "TB"+cNumEmp+".VRF"
	Local lRet		:= .F.
	Local aFiles	:= {}
	Local cString
	Local nTam
	Local nHdlFile
	Local l430Chkfile := ExistBlock("F430CHK")

	If l430ChkFile		// garantir que o arquivo nao seja reenviado
		Return Execblock("F430CHK",.F.,.F.)
	Endif

	If !FILE(cFile)
		nHdlFile := fCreate(cFile)
	ELSE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tenta abrir o arquivo em modo exclusivo e Leitura/Gravacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (nHdlFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE))==-1

		Enddo
	Endif

	If nHdlFile > 0

		nTam := TamSx1("AFI430","03")[1] // Tamanho do parametro
		xBuffer := SPACE(nTam)

		// Le o arquivo e adiciona na matriz
		While fReadLn(nHdlFile,@xBuffer,nTam)
			Aadd(aFiles, Trim(xBuffer))
		Enddo

		If !(ASCAN(aFiles,Trim(cArqRet)) > 0)
			fSeek(nHdlFile,0,2) // Posiciona no final do arquivo
			cString := Alltrim(cArqRet)+Chr(13)+Chr(10)
			fWrite(nHdlFile,cString)	// Grava nome do arquivo a ser processado
			lRet := .T.
		Endif
		fClose (nHdlFile)
	EndIf
Return lRet

	***************************************************************
//+-------------------------------------------
//|Função: zDV_BarCode 
//+-------------------------------------------
Static Function zDV_BarCode( cBarCode )
	Local cDig
	Local nPos
	Local nAux := 0

	For nPos := 1 To 43
		nAux += Val(SubStr(cBarCode,nPos,1)) * If( nPos<= 3, ( 5-nPos),     ;
			If( nPos<=11, (13-nPos),     ;
				If( nPos<=19, (21-nPos),     ;
					If( nPos<=27, (29-nPos),     ;
						If( nPos<=35, (37-nPos),     ;
							(45-nPos) )))))
					Next
					nAux := nAux % 11
					cDig := If( (11-nAux)>9, 1, (11-nAux) )
					Return Str(cDig,1)

					***************************************************************
//+-------------------------------------------
//|Função: fLerLin 
//+------------------------------------------- 
Static Function zReadCnab2(nHandle,cLayOut,nMaxLn,aLayOut)

	Local nHdlLay   := 0
	Local lContinua := .T.
	Local cBuffer   := ""
	Local nCntFor   := 0
	Local nPosIni   := 0
	Local nPosFim   := 0
	Local nTamanho  := 0
	Local nDecimal  := 0
	Local nPosSeg   := 0
	Local aSegmento := {}
	Local aDetalhe  := {}
	Local cLinUlt   := ""
	Local cLinAtu   := ""
	Local nCntFor2  := 0
	Local cIdent    := ""
	Local xTITULO   := ""
	Local xTIPO     := ""
	Local xOCORRENCI:= ""
	Local xDATA     := "000000"
	Local xVALOR    := 0.00
	Local xDESPESA  := 0.00
	Local xDESCONTO := 0.00
	Local xABATIMENT:= 0.00
	Local xJUROS    := 0.00
	Local xMULTA    := 0.00
	Local xNOSSONUM := ""
	Local xRESERVADO:= ""
	Local xValIof   := 0.00
	Local xValCC    := 0.00
	Local xDataCred := "000000"
	Local xMotivo   := ""
	Local xBuffer   := ""
	Local nLeitura  := 0					// Numero de Leituras Efetuadas
	Local lSegValido:= .F.				// Controle de Leitura de segmentos validos
	Local nLidosBco := 0					// Numero de Bytes lidos do Arquivo de Retorno
	Local xAUTENTICA:= ""
	Local aBuffer 	 := {}
	Local xCGC 		 := ""
	Local cChave    := ""
	Local aDirtmp   := {}
	Local xBANCO	 := ""
	Local xAGENCIA  := ""
	Local xCONTA	 := ""
	Local aHeadL	 := Array(3,5)		//Array das posicoes de Banco, Agencia e Conta no Header para a baixa
	Local aBanco	 := Array(3)		//Dados bancarios para a baixa (coletados no header)
	Local lHeadL	 := ( AllTrim( Upper( FunName() ) ) != "FINR650" )
	Local xCGCH		 := ""
	Local xCODBAR	 := ""
	Local xContOpt   :=""
	Local nPosj52	 := 0

	Default nMaxLn 	 := 1000
	Default aLayOut  := {}

	Private xConteudo  := ""
	Private __aLayCNAB := {}

	If ( File(cLayOut) )

		If Len(aLayOut) == 0
			aDirTmp	:= Directory(cLayOut)
		ELse
			aDirTmp := AClone(aLayOut)
		EndIf

		// Inicializa flag que indica se possui dados bancarios para baixa - Header de Lote
		aHeadL[ 1, 5 ] := .F.
		aHeadL[ 2, 5 ] := .F.
		aHeadL[ 3, 5 ] := .F.

		cChave := aDirTmp[1][1]+str(aDirTmp[1][2])+DtoC(aDirTmp[1][3])+aDirTmp[1][4]

		If Empty(__aLayCNAB) .Or. cChave != __aLayCNAB[1]
			nHdlLay := FOpen(cLayOut,64)
			While ( lContinua )
				cBuffer := FreadStr(nHdlLay,502)
				If ( !Empty(cBuffer) )
					If ( SubStr(cBuffer,1,1)=="1" )
						If ( SubStr(cBuffer,3,1)=="D" )
							aadd(aSegmento,{AllTrim(SubStr(cBuffer,02,03)),;
								AllTrim(SubStr(cBuffer,35,255)),0,0,0,0})
							aadd(aDetalhe,Array(20,4))
						EndIf
					Else
						If ( SubStr(cBuffer,3,1)=="D" )
							nPosIni  := Val(SubStr(cBuffer,20,03))
							nPosFim  := Val(SubStr(cBuffer,23,03))
							nDecimal := Val(SubStr(cBuffer,26,01))
							nTamanho := nPosFim - nPosIni +1
							xConteudo:= AllTrim(SubStr(cBuffer,27,255))
							nPosSeg := AScan(aSegmento,{|x| x[1]==Alltrim(SubStr(cBuffer,02,03))})
							If ( nPosSeg != 0 )
								Do Case
								Case xConteudo=="TITULO"
									aDetalhe[nPosSeg,1,1] := "TITULO"
									aDetalhe[nPosSeg,1,2] := nPosIni
									aDetalhe[nPosSeg,1,3] := nTamanho
									aDetalhe[nPosSeg,1,4] := nDecimal
								Case  xConteudo=="ESPECIE"
									aDetalhe[nPosSeg,2,1] := "ESPECIE"
									aDetalhe[nPosSeg,2,2] := nPosIni
									aDetalhe[nPosSeg,2,3] := nTamanho
									aDetalhe[nPosSeg,2,4] := nDecimal
								Case xConteudo=="OCORRENCIA"
									aDetalhe[nPosSeg,3,1] := "OCORRENCIA"
									aDetalhe[nPosSeg,3,2] := nPosIni
									aDetalhe[nPosSeg,3,3] := nTamanho
									aDetalhe[nPosSeg,3,4] := nDecimal
								Case xConteudo=="DATA"
									aDetalhe[nPosSeg,4,1] := "DATA"
									aDetalhe[nPosSeg,4,2] := nPosIni
									aDetalhe[nPosSeg,4,3] := nTamanho
									aDetalhe[nPosSeg,4,4] := nDecimal
								Case xConteudo=="VALOR"
									aDetalhe[nPosSeg,5,1] := "VALOR"
									aDetalhe[nPosSeg,5,2] := nPosIni
									aDetalhe[nPosSeg,5,3] := nTamanho
									aDetalhe[nPosSeg,5,4] := nDecimal
								Case xConteudo=="DESPESA"
									aDetalhe[nPosSeg,6,1] := "DESPESA"
									aDetalhe[nPosSeg,6,2] := nPosIni
									aDetalhe[nPosSeg,6,3] := nTamanho
									aDetalhe[nPosSeg,6,4] := nDecimal
								Case xConteudo=="DESCONTO"
									aDetalhe[nPosSeg,7,1] := "DESCONTO"
									aDetalhe[nPosSeg,7,2] := nPosIni
									aDetalhe[nPosSeg,7,3] := nTamanho
									aDetalhe[nPosSeg,7,4] := nDecimal
								Case xConteudo=="ABATIMENTO"
									aDetalhe[nPosSeg,8,1] := "ABATIMENTO"
									aDetalhe[nPosSeg,8,2] := nPosIni
									aDetalhe[nPosSeg,8,3] := nTamanho
									aDetalhe[nPosSeg,8,4] := nDecimal
								Case xConteudo=="JUROS"
									aDetalhe[nPosSeg,9,1] := "JUROS"
									aDetalhe[nPosSeg,9,2] := nPosIni
									aDetalhe[nPosSeg,9,3] := nTamanho
									aDetalhe[nPosSeg,9,4] := nDecimal
								Case xConteudo=="MULTA"
									aDetalhe[nPosSeg,10,1] := "MULTA"
									aDetalhe[nPosSeg,10,2] := nPosIni
									aDetalhe[nPosSeg,10,3] := nTamanho
									aDetalhe[nPosSeg,10,4] := nDecimal
								Case xConteudo=="IOF"
									aDetalhe[nPosSeg,11,1] := "IOF"
									aDetalhe[nPosSeg,11,2] := nPosIni
									aDetalhe[nPosSeg,11,3] := nTamanho
									aDetalhe[nPosSeg,11,4] := nDecimal
								Case xConteudo=="OUTROSCREDITOS"
									aDetalhe[nPosSeg,12,1] := "OUTROSCREDITOS"
									aDetalhe[nPosSeg,12,2] := nPosIni
									aDetalhe[nPosSeg,12,3] := nTamanho
									aDetalhe[nPosSeg,12,4] := nDecimal
								Case xConteudo=="DATACREDITO"
									aDetalhe[nPosSeg,13,1] := "DATACREDITO"
									aDetalhe[nPosSeg,13,2] := nPosIni
									aDetalhe[nPosSeg,13,3] := nTamanho
									aDetalhe[nPosSeg,13,4] := nDecimal
								Case xConteudo=="MOTIVO"
									aDetalhe[nPosSeg,14,1] := "MOTIVO"
									aDetalhe[nPosSeg,14,2] := nPosIni
									aDetalhe[nPosSeg,14,3] := nTamanho
									aDetalhe[nPosSeg,14,4] := nDecimal
								Case xConteudo=="NOSSONUMERO"
									aDetalhe[nPosSeg,15,1] := "NOSSONUMERO"
									aDetalhe[nPosSeg,15,2] := nPosIni
									aDetalhe[nPosSeg,15,3] := nTamanho
									aDetalhe[nPosSeg,15,4] := nDecimal
								Case xConteudo=="RESERVADO"
									aDetalhe[nPosSeg,16,1] := "RESERVADO"
									aDetalhe[nPosSeg,16,2] := nPosIni
									aDetalhe[nPosSeg,16,3] := nTamanho
									aDetalhe[nPosSeg,16,4] := nDecimal
								Case xConteudo=="SEGMENTO"
									aSegmento[nPosSeg,3] := nPosIni
									aSegmento[nPosSeg,4] := nTamanho
								Case xConteudo=="AUTENTICACAO"
									aDetalhe[nPosSeg,17,1] := "AUTENTICACAO"
									aDetalhe[nPosSeg,17,2] := nPosIni
									aDetalhe[nPosSeg,17,3] := nTamanho
									aDetalhe[nPosSeg,17,4] := nDecimal
								Case xConteudo=="CGC"
									aDetalhe[nPosSeg,18,1] := "CGC"
									aDetalhe[nPosSeg,18,2] := nPosIni
									aDetalhe[nPosSeg,18,3] := nTamanho
									aDetalhe[nPosSeg,18,4] := nDecimal
								Case xConteudo=="CGCH"
									aDetalhe[nPosSeg,19,1] := "CGCH"
									aDetalhe[nPosSeg,19,2] := nPosIni
									aDetalhe[nPosSeg,19,3] := nTamanho
									aDetalhe[nPosSeg,19,4] := nDecimal
								Case xConteudo=="CODBAR"
									aDetalhe[nPosSeg,20,1] := "CODBAR"
									aDetalhe[nPosSeg,20,2] := nPosIni
									aDetalhe[nPosSeg,20,3] := nTamanho
									aDetalhe[nPosSeg,20,4] := nDecimal
								Case xConteudo=="SEGJ52"
									aSegmento[nPosSeg,5] := nPosIni
									aSegmento[nPosSeg,6] := nTamanho
								EndCase
							EndIf
							//Dados bancarios para a baixa
						ElseIf ( SubStr(cBuffer,3,1)=="H" )
							nPosIni  := Val(SubStr(cBuffer,20,03))
							nPosFim  := Val(SubStr(cBuffer,23,03))
							nDecimal := Val(SubStr(cBuffer,26,01))
							nTamanho := nPosFim - nPosIni +1
							xConteudo:= AllTrim(SubStr(cBuffer,27,255))
							lHeadL   := .T.
							Do Case
							Case xConteudo=="BANCO"
								aHeadL[1,1] := "BANCO"
								aHeadL[1,2] := nPosIni
								aHeadL[1,3] := nTamanho
								aHeadL[1,4] := nDecimal
								aHeadL[1,5] := .T.
							Case xConteudo=="AGENCIA"
								aHeadL[2,1] := "AGENCIA"
								aHeadL[2,2] := nPosIni
								aHeadL[2,3] := nTamanho
								aHeadL[2,4] := nDecimal
								aHeadL[2,5] := .T.
							Case xConteudo=="CONTA"
								aHeadL[3,1] := "CONTA"
								aHeadL[3,2] := nPosIni
								aHeadL[3,3] := nTamanho
								aHeadL[3,4] := nDecimal
								aHeadL[3,5] := .T.
							EndCase
						EndIf
					EndIf
				Else
					lContinua := .F.
				EndIf
			EndDo
			FClose(nHdlLay)
			__aLayCNAB	:=	{}
			Aadd(__aLayCNAB,cChave)
			Aadd(__aLayCNAB,aSegmento)
			Aadd(__aLayCNAB,aDetalhe)
			Aadd(__aLayCNAB,aHeadL)
			Aadd(__aLayCNAB,aBanco)
		Else
			aSegmento	:= aClone(__aLayCNAB[2])
			aDetalhe	:= aClone(__aLayCNAB[3])
			aHeadL		:= aClone(__aLayCNAB[4])
			aBanco		:= aClone(__aLayCNAB[5])
		EndIf

	EndIf

	lContinua := .T.

	While ( lContinua )
		aLinha		:= fLerLin(nHandle,nMaxLn)
		cBuffer 		:= aLinha[1]
		nLidosBco 	:= aLinha[2]
		lSegValido	:= .F.
		nLeitura++
		If (!Empty(cBuffer))
			//Lendo no Header de Lote o Banco, Agencia e Conta para baixa
			If Substr(cBuffer,8,1) == "1" .And. lHeadL
				For nCntFor := 1 To Len(aHeadL)
					If aHeadL[nCntFor,5]
						nPosIni := aHeadL[nCntFor,2]
						nTamanho:= aHeadL[nCntFor,3]
						nDecimal:= aHeadL[nCntFor,4]
						Do Case
						Case aHeadL[nCntFor,1]=="BANCO"
							xBANCO	:= SubStr(cBuffer,nPosIni,nTamanho)
							aBanco[1] := xBANCO
						Case aHeadL[nCntFor,1]=="AGENCIA"
							xAGENCIA	:= SubStr(cBuffer,nPosIni,nTamanho)
							aBanco[2] := xAGENCIA
						Case aHeadL[nCntFor,1]=="CONTA"
							xCONTA	:= SubStr(cBuffer,nPosIni,nTamanho)
							aBanco[3] := xCONTA
						EndCase
					EndIf
				Next
				__aLayCNAB[5] := aClone( aBanco )
			Else
				//Recarrego os dados bancarios quando estiver processando o detalhe
				//Esses dados estao apenas no header e somente serao trocados quando
				//lido um novo header
				If Empty(xBanco) .and. !Empty(aBanco[1])
					xBanco	:= aBanco[1]
					xAgencia := aBanco[2]
					xConta	:= aBanco[3]
				Endif

				For nCntFor := 1 To Len(aSegmento)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                      Teste de Quebra                         ³
					//³  1D(n)                                                       ³
					//³  ------------------------------                              ³
					//³  |(n)-------------------------  -> Linha Detalhe  =  Conj.   ³
					//³  | 1 |------------------------A - Identificador    | da      ³
					//³  | 2 |------------------------B - Identificador    | Linha   ³
					//³  | 3 |------------------------C - Identificador    | Detalhe ³
					//³  |   -------------------------                    =          ³
					//³  |                                                           ³
					//³  ------------------------------                              ³
					//³  2D(n)                                                       ³
					//³  ------------------------------                              ³
					//³  |(n)-------------------------  -> Linha Detalhe  =  Conj.   ³
					//³  | 1 |------------------------A - Identificador    | da      ³
					//³  | 2 |------------------------B - Identificador    | Linha   ³
					//³  | 3 |------------------------C - Identificador    | Detalhe ³
					//³  |   -------------------------                    =          ³
					//³  |                                                           ³
					//³  ------------------------------                              ³
					//³                                                              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ( nPosj52	   := Ascan(aSegmento,{|x| x[2] = "J52" }) ) > 0
						xConteudo  := Alltrim(SubStr(cBuffer,aSegmento[nCntFor,3],aSegmento[nCntFor,4]))
						xContOpt   := SubStr(cBuffer,aSegmento[nCntFor,5],aSegmento[nCntFor,6])
						If nPosj52 > 0  .And. Empty(xContOpt)
							xContOpt:= SubStr(cBuffer,aSegmento[nPosj52,5],aSegmento[nPosj52,6])
						EndIf

						If !Empty(xContOpt) .And. xContOpt == "52" .And. xConteudo=="J"
							xConteudo := Alltrim( xConteudo ) + xContOpt
						EndIf
					Else
						xConteudo  := SubStr(cBuffer,aSegmento[nCntFor,3],aSegmento[nCntFor,4])
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica a qual linha detalhe o segmento valido pertence.    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If If( nPosj52 > 0, ( xConteudo == aSegmento[nCntFor,2] ), ( xConteudo $ aSegmento[nCntFor,2] ) )
						cLinAtu := SubStr(aSegmento[nCntFor][1],1,1)
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se houve quebra de linha detalhe, ou se o houve re- ³
					//³ peticao do mesmo conjunto da linha detalhe. A repeticao ocor-³
					//³ re quando o identificador de linha repete-se.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ( (cIdent == xConteudo .And. cLinAtu<>cLinUlt ) .And. ;
							!Empty(cIdent) .And. !Empty(cLinUlt) .And. nLeitura > 1 ) //.And.;

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Retorna a linha atual para ser relida na proxima interacao.  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FSeek(nHandle,-2*(nLidosBco),1)
						cBuffer := fLerLin(nHandle,nMaxLn)[1]
						lContinua := .F.
						Exit
					EndIf
					If ( lContinua )
						If If( nPosj52 > 0, xConteudo == aSegmento[nCntFor,2], xConteudo $ aSegmento[nCntFor,2] )
							lSegValido := .T.
							xBuffer    += cBuffer
							Aadd(aBuffer,cBuffer)
							If (Empty(cIdent))
								nLeitura := 1
								cIdent 	:= xConteudo
								cLinUlt := SubStr(aSegmento[nCntFor][1],1,1)
							EndIf
							For nCntFor2 := 1 To Len(aDetalhe[nCntFor])
								nPosIni := aDetalhe[nCntFor,nCntFor2,2]
								nTamanho:= aDetalhe[nCntFor,nCntFor2,3]
								nDecimal:= aDetalhe[nCntFor,nCntFor2,4]
								Do Case
								Case aDetalhe[nCntFor,nCntFor2,1]=="TITULO"
									xTITULO := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="NOSSONUMERO"
									xNOSSONUM := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="ESPECIE"
									xTIPO     := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="OCORRENCIA"
									xOCORRENCI := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="DATA"
									xDATA := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="VALOR"
									xVALOR := SubStr(cBuffer,nPosIni,nTamanho)
									xVALOR := Val(xVALOR)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="DESPESA"
									xDESPESA := SubStr(cBuffer,nPosIni,nTamanho)
									xDESPESA := Val(xDESPESA)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="DESCONTO"
									xDESCONTO := SubStr(cBuffer,nPosIni,nTamanho)
									xDESCONTO := Val(xDESCONTO)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="ABATIMENTO"
									xABATIMENT := SubStr(cBuffer,nPosIni,nTamanho)
									xABATIMENT := Val(xABATIMENT)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="JUROS"
									xJUROS := SubStr(cBuffer,nPosIni,nTamanho)
									xJUROS := Val(xJUROS)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="MULTA"
									xMULTA := SubStr(cBuffer,nPosIni,nTamanho)
									xMULTA := Val(xMULTA)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="OUTROSCREDITOS"
									xValCC := SubStr(cBuffer,nPosIni,nTamanho)
									xValCC := Val(xValCC)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="IOF"
									xValIof := SubStr(cBuffer,nPosIni,nTamanho)
									xValIof := Val(xValIof)/(Val("1"+Repl("0",nDecimal)))
								Case aDetalhe[nCntFor,nCntFor2,1]=="DATACREDITO"
									xDATACRED := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="MOTIVO"
									xMOTIVO := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="RESERVADO"
									xRESERVADO:= SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="AUTENTICACAO"
									xAUTENTICA := SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="CGC"
									xCGC:= SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="CGCH"
									xCGCH:= SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="CODBAR"
									xCODBAR:= SubStr(cBuffer,nPosIni,nTamanho)
								Case aDetalhe[nCntFor,nCntFor2,1]=="IDENT REG OPCIO"
									xIdent:= SubStr(cBuffer,nPosIni,nTamanho)
								EndCase
							Next
						EndIf
					EndIf
				Next nCntFor
				If ( !lSegValido .And. !Empty(cIdent) )
					lContinua := .F.
				EndIf
			Endif
		Else
			lContinua := .F.
		EndIf
	EndDo
Return({	xTITULO,xTIPO,xOCORRENCI,xDATA,xVALOR,;
		xDESPESA,xDESCONTO,xABATIMENT,xJUROS,xMULTA,;
		xNOSSONUM,xVALIOF,xVALCC,xDATACRED,xMOTIVO,;
		xRESERVADO,xBuffer,xAUTENTICA,aBuffer,xCGC,;
		xBanco,xAgencia,xConta,xCGCH,xCODBAR})

	***************************************************************
//+-------------------------------------------
//|Função: fLerLin 
//+------------------------------------------- 
STATIC FUNCTION fLerLin(nHandle,nMaxLn)
	Local cString := ""
	Local nTotLidos :=0
	Local lCRLF := .T.

	Default nMaxLn := 1000

	cString := Space(nMaxLn)
	FReadLn(nHandle, @cString, nMaxLn, @lCRLF) // Le uma linha ate CR+LF.

	//Se a linha possuir CRLF no seu final
	If lCRLF
		nTotLidos := Len(cString)+2
		//Se a linha NAO possuir CRLF no seu final
	Else
		nTotLidos := Len(cString)
	Endif
Return {cString,nTotLidos}

	***************************************************************
//+-------------------------------------------
//|Função: fEnvMail 
//+------------------------------------------- 
STATIC FUNCTION fEnvMail(cNomeArq,cDest,aRetorno)
	Local cHtmRet 	:= ""
	Local cSubject	:= "Retorno Bancário Automático - SANTANDER"

	cHtmRet := fGeraHtml(cNomeArq,aRetorno)

	oEmail := ExEmail():New()
	oEmail:cFrom		:= AllTrim(GetMv("MV_RELFROM"))	//protheus@grupoambipar.com.br
	oEmail:cTo			:= cDest
	oEmail:cSubject	:= cSubJect
	oEmail:cBody		:= cHtmRet
	oEmail:Envia()
RETURN()

	***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml 
//+------------------------------------------- 
Static Function fGeraHtml(cNomeArq,aRetorno)
	Local cHtml		:= 	""
	Local nI			:=	0

	&& Cabeçalho
	cHtml	:=	'<html>'
	cHtml	+=	'<title>.:: Totvs Protheus 11 - Retorno Bancário ::.</title>'
	cHtml	+=	'<style>'
	cHtml	+=	'.TarjaTopoCor {'
	cHtml	+=	'	text-decoration: none;height: 6px; background-color: #6699CC'
	cHtml	+=	'}'
	cHtml	+=	'.texto-layer {'
	cHtml	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none'
	cHtml	+=	'}'
	cHtml	+=	'.titulo {'
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;'
	cHtml	+=	'}'
	cHtml	+=	'.texto {'
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;'
	cHtml	+=	'}'
	cHtml	+=	'</style>'
	cHtml	+=	'<head>'
	cHtml	+=	'  <title>Retorno Bancário</title>'
	cHtml	+=	'  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cHtml	+=	'</head>'
	cHtml	+=	'<body>'
	cHtml	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">'
	cHtml	+=	'  <tbody>'
	cHtml	+=	'    <tr>'
	cHtml	+=	'      <td>'
	cHtml	+=	'      <img style="width: 151px; height: 38px;" src="http://www.grupoambipar.com.br/images/logo-ambipar.png" border="0"></td>'
	cHtml	+=	'      </td>'
	cHtml	+=	'    </tr>'
	cHtml	+=	'  </tbody>'
	cHtml	+=	'</table>'
	cHtml	+=	'<table width="100%" border="0" cellpadding="0" cellspacing="0" height="10">'
	cHtml	+=	'  <tr>'
	cHtml	+=	'    <td height="1" class="TarjaTopoCor" colspan="3">'
	cHtml	+=	'  </tr>'
	cHtml	+=	'</table>'

	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">'
	cHtml	+=	'  <tr>'
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">Arquivo processado: ' + cNomeArq + '</font></td>'
	cHtml	+=	'  </tr>'
	cHtml	+=	'</table>'

	If Len(aRetorno) > 0
		cHtml	+=	'<br>'
		cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">'

		cHtml	+=	'  <tr bgcolor="#000000">'
		cHtml	+=	'    <td class="titulo"><font size="3">Filial</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Título</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Prefixo</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Parcela</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Fornecedor</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Loja</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Nome</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Bordero</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Data</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Valor</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Valor Pago</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">Mensagem</font></td>'
		cHtml	+=	'  </tr>'

		For nI:=1 to Len(aRetorno)
			cHtml	+=	'  <tr>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,01])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,02])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,03])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,04])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,05])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,06])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,07])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,12])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + DtoC(aRetorno[nI,08])  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap align="right"><font size="3">' + Transform(aRetorno[nI,09],PesqPict("SE2",'E2_VALOR')) + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap align="right"><font size="3">' + Transform(aRetorno[nI,10],PesqPict("SE2",'E2_VALOR'))  + '</font> </td>'
			cHtml	+=	'    <td class="texto" nowrap><font size="3">' + AllTrim(aRetorno[nI,11])  + '</font> </td>'
			cHtml	+=	'  </tr>'
		Next nI

		cHtml	+=	'</table>'
	EndIf

	&& Rodapé
	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >'
	cHtml	+=	'  <tr>'
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>'
	cHtml	+=	'  </tr>'
	cHtml	+=	'</table>'
	cHtml	+=	'</body>'
	cHtml	+=	'</html>'
Return(cHtml)

	***************************************************************
//+-------------------------------------------
//|Função: fRetBanc 
//+------------------------------------------- 
Static Function fRetBanc(cCodOcor)
	Local aRet	:= {}
	Local cRet 	:= ""
	Local nPos	:= 0

	aAdd(aRet, {"00","Crédito ou Débito Efetivado" })
	aAdd(aRet, {"01","Insuficiência de Fundos - Débito Não Efetuado" })
	aAdd(aRet, {"02","Crédito ou Débito Cancelado pelo Pagador/Credor" })
	aAdd(aRet, {"03","Débito Autorizado pela Agência - Efetuado" })
	aAdd(aRet, {"AA","Controle Inválido" })
	aAdd(aRet, {"AB","Tipo de Operação Inválido" })
	aAdd(aRet, {"AC","Tipo de Serviço Inválido" })
	aAdd(aRet, {"AD","Forma de Lançamento Inválida" })
	aAdd(aRet, {"AE","Tipo/Número de Inscrição Inválido (gerado na crítica ou para informar rejeição)*" })
	aAdd(aRet, {"AF","Código de Convênio Inválido" })
	aAdd(aRet, {"AG","Agência/Conta Corrente/DV Inválido" })
	aAdd(aRet, {"AH","Número Seqüencial do Registro no Lote Inválido" })
	aAdd(aRet, {"AI","Código de Segmento de Detalhe Inválido" })
	aAdd(aRet, {"AJ","Tipo de Movimento Inválido" })
	aAdd(aRet, {"AK","Código da Câmara de Compensação do Banco do Favorecido/Depositário Inválido" })
	aAdd(aRet, {"AL","Código do Banco do Favorecido ou Depositário Inválido" })
	aAdd(aRet, {"AM","Agência Mantenedora da Conta Corrente do Favorecido Inválida" })
	aAdd(aRet, {"AN","Conta Corrente/DV do Favorecido Inválido" })
	aAdd(aRet, {"AO","Nome do Favorecido não Informado" })
	aAdd(aRet, {"AP","Data Lançamento Inválida/Vencimento Inválido" })
	aAdd(aRet, {"AQ","Tipo/Quantidade da Moeda Inválido" })
	aAdd(aRet, {"AR","Valor do Lançamento Inválido" })
	aAdd(aRet, {"AS","Aviso ao Favorecido - Identificação Inválida" })
	aAdd(aRet, {"AT","Tipo/Número de Inscrição do Favorecido/Contribuinte Inválido" })
	aAdd(aRet, {"AU","Logradouro do Favorecido não Informado" })
	aAdd(aRet, {"AV","Número do Local do Favorecido não Informado" })
	aAdd(aRet, {"AW","Cidade do Favorecido não Informada" })
	aAdd(aRet, {"AX","CEP/Complemento do Favorecido Inválido" })
	aAdd(aRet, {"AY","Sigla do Estado do Favorecido Inválido" })
	aAdd(aRet, {"AZ","Código/Nome do Banco Depositário Inválido" })
	aAdd(aRet, {"BA","Código/Nome da Agência Depositário não Informado" })
	aAdd(aRet, {"BB","Número do Documento Inválido(Seu Número)" })
	aAdd(aRet, {"BC","Nosso Número Invalido" })
	aAdd(aRet, {"BD","Inclusão Efetuada com Sucesso" })
	aAdd(aRet, {"BE","Alteração Efetuada com Sucesso" })
	aAdd(aRet, {"BF","Exclusão Efetuada com Sucesso" })
	aAdd(aRet, {"BG","Agência/Conta Impedida Legalmente" })
	aAdd(aRet, {"B1","Bloqueado Pendente de Autorização" })
	aAdd(aRet, {"B3","Bloqueado pelo cliente" })
	aAdd(aRet, {"B4","Bloqueado pela captura de titulo da cobrança" })
	aAdd(aRet, {"B8","Bloqueado pela Validação de Tributos" })
	aAdd(aRet, {"CA","Código de barras - Código do Banco Inválido" })
	aAdd(aRet, {"CB","Código de barras - Código da Moeda Inválido" })
	aAdd(aRet, {"CC","Código de barras - Dígito Verificador Geral Inválido" })
	aAdd(aRet, {"CD","Código de barras - Valor do Título Inválido" })
	aAdd(aRet, {"CE","Código de barras - Campo Livre Inválido" })
	aAdd(aRet, {"CF","Valor do Documento/Principal/menor que o minimo Inválido" })
	aAdd(aRet, {"CH","Valor do Desconto Inválido" })
	aAdd(aRet, {"CI","Valor de Mora Inválido" })
	aAdd(aRet, {"CJ","Valor da Multa Inválido" })
	aAdd(aRet, {"CK","Valor do IR Inválido" })
	aAdd(aRet, {"CL","Valor do ISS Inválido" })
	aAdd(aRet, {"CM","Valor do IOF Inválido" })
	aAdd(aRet, {"CN","Valor de Outras Deduções Inválido" })
	aAdd(aRet, {"CO","Valor de Outros Acréscimos Inválido" })
	aAdd(aRet, {"HA","Lote Não Aceito" })
	aAdd(aRet, {"HB","Inscrição da Empresa Inválida para o Contrato" })
	aAdd(aRet, {"HC","Convênio com a Empresa Inexistente/Inválido para o Contrato" })
	aAdd(aRet, {"HD","Agência/Conta Corrente da Empresa Inexistente/Inválida para o Contrato" })
	aAdd(aRet, {"HE","Tipo de Serviço Inválido para o Contrato" })
	aAdd(aRet, {"HF","Conta Corrente da Empresa com Saldo Insuficiente" })
	aAdd(aRet, {"HG","Lote de Serviço fora de Seqüência" })
	aAdd(aRet, {"HH","Lote de Serviço Inválido" })
	aAdd(aRet, {"HI","Arquivo não aceito" })
	aAdd(aRet, {"HJ","Tipo de Registro Inválido" })
	aAdd(aRet, {"HL","Versão de Layout Inválida" })
	aAdd(aRet, {"HU","Hora de Envio Inválida" })
	aAdd(aRet, {"IJ","Competência ou Período de Referencia ou Numero da Parcela invalido" })
	aAdd(aRet, {"IM","Município Invalido" })
	aAdd(aRet, {"IN","Numero Declaração Invalido" })
	aAdd(aRet, {"IO","Numero Etiqueta invalido" })
	aAdd(aRet, {"IP","Numero Notificação invalido" })
	aAdd(aRet, {"IQ","Inscrição Estadual invalida" })
	aAdd(aRet, {"IR","Divida Ativa Invalida" })
	aAdd(aRet, {"IS","Valor Honorários ou Outros Acréscimos invalido" })
	aAdd(aRet, {"IT","Período Apuração invalido" })
	aAdd(aRet, {"IU","Valor ou Percentual da Receita invalido" })
	aAdd(aRet, {"IV","Numero Referencia invalido" })
	aAdd(aRet, {"TA","Lote não Aceito - Totais do Lote com Diferença" })
	aAdd(aRet, {"XB","Número de Inscrição do Contribuinte Inválido" })
	aAdd(aRet, {"XC","Código do Pagamento ou Competência ou Número de Inscrição Inválido" })
	aAdd(aRet, {"XF","Código do Pagamento ou Competência não Numérico ou igual á zeros" })
	aAdd(aRet, {"YA","Título não Encontrado" })
	aAdd(aRet, {"YB","Identificação Registro Opcional Inválido" })
	aAdd(aRet, {"YC","Código Padrão Inválido" })
	aAdd(aRet, {"YD","Código de Ocorrência Inválido" })
	aAdd(aRet, {"YE","Complemento de Ocorrência Inválido" })
	aAdd(aRet, {"YF","Alegação já Informada" })
	aAdd(aRet, {"ZA","Transferencia Devolvida" })
	aAdd(aRet, {"ZB","Transferencia mesma titularidade não permitida" })
	aAdd(aRet, {"ZC","Código pagamento Tributo inválido" })
	aAdd(aRet, {"ZD","Competência Inválida" })
	aAdd(aRet, {"ZE","Valor outras entidades inválido" })
	aAdd(aRet, {"ZF","Sistema Origem Inválido" })
	aAdd(aRet, {"ZG","Banco Destino não recebe DOC" })
	aAdd(aRet, {"ZH","Banco Destino inoperante para DOC" })
	aAdd(aRet, {"ZI","Código do Histórico de Credito Invalido" })
	aAdd(aRet, {"ZK","Autorização iniciada no Internet Banking" })
	aAdd(aRet, {"Z0","Conta com bloqueio" })
	aAdd(aRet, {"Z1","Conta fechada. É necessário ativar a conta" })
	aAdd(aRet, {"Z2","Conta com movimento controlado" })
	aAdd(aRet, {"Z3","Conta cancelada" })
	aAdd(aRet, {"Z4","Registro inconsistente (Título)" })
	aAdd(aRet, {"Z5","Apresentação indevida (Título)" })
	aAdd(aRet, {"Z6","Dados do destinatário inválidos" })
	aAdd(aRet, {"Z7","Agência ou conta destinatária do crédito inválida" })
	aAdd(aRet, {"Z8","Divergência na titularidade" })
	aAdd(aRet, {"Z9","Conta destinatária do crédito encerrada" })

	nPos := aScan( aRet , { |x| AllTrim(x[1]) == AllTrim(cCodOcor) } )
	If nPos > 0
		cRet := aRet[nPos,02]
	Else
		cRet := AllTrim(cCodOcor)
	EndIf

RETURN(cRet)

	***************************************************************
//+-------------------------------------------
//|Função: fRetSM0 
//+-------------------------------------------
STATIC FUNCTION fRetSM0(cCod_Emp,cCod_Fil,nOpcao)
	Local aAreaSM0	:=  {}
	Local cRet		:= 	''
	Local nPos		:= 	0

	If Empty(aSM0)
		aAreaSM0 := SM0->(GetArea())

		SM0->(dbgotop())
		While SM0->(!Eof())
			aAdd(aSM0,{ AllTrim(SM0->M0_CODIGO) , AllTrim(SM0->M0_NOME), AllTrim(SM0->M0_CODFIL) , AllTrim(SM0->M0_FILIAL) })
			SM0->(DbSkip())
		EndDo
		RestArea(aAreaSM0)
	EndIf

	nPos	:= aScan(aSM0,{|x| x[1]+x[3] == AllTrim(cCod_Emp)+AllTrim(cCod_Fil) })

	If nOpcao == 1 //-- Retorna a Empresa
		cRet := aSM0[nPos,02]
	ElseIf nOpcao == 2 //-- Retorna a Filial
		cRet := aSM0[nPos,04]
	EndIf
RETURN(cRet)




/*/{Protheus.doc} ErrorUA
Error Block

@type		function
@author		Eurai Rapelli
@since 		2020.12.10
/*/
Static Function ErrorUA( e )
	Local oObjErr		:= AMGENC01():New()
	Local cEmailLog		:= GetMV('MV_XLOGXML',.F.,'')

	Local lJob  		:= Iif(Select("SX6") == 0,.T.,.F.)

	Local cLog			:= ''



	If Type("cEmpAnt") == 'C' .AND. lJob
		cLog += 'Empresa: ' + cEmpAnt + '<br><br><br>'
	Endif

	cLog += StrTran( e:Description, cCRLF, '<br>' ) + '<br><br><br>'
	cLog += StrTran( e:ErrorStack, Chr(10), '<br>' )


	If InTransaction()
		DisarmTransaction()
	Endif


	Conout( cLog )
	oAMGENC01:ConoutLog( 'ZFINA430', cLog )

// If lJob

// Else

// Endif

	Break(e)

Return( Nil )
