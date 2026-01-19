#Include "Protheus.ch"
#Include "TBIConn.ch"
#Include "Colors.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"
#DEFINE VBOX       080
#DEFINE VSPACE     008
#DEFINE HSPACE     010
#DEFINE SAYVSPACE  008
#DEFINE SAYHSPACE  008
#DEFINE HMARGEM    030
#DEFINE VMARGEM    030

User Function zGerDanfe(cNota, cSerie, cPasta,cArquivo)
	Local aArea     := GetArea()
	Local cIdent    := ""
	Local oDanfe    := Nil
	Local lEnd      := .F.
	Local nTamNota  := TamSX3('F2_DOC')[1]
	Local nTamSerie := TamSX3('F2_SERIE')[1]
	Private PixelX
	Private PixelY
	Private nConsNeg
	Private nConsTex
	Private oRetNF
	Private nColAux
	Default cNota   := ""
	Default cSerie  := ""
	Default cPasta  := GetTempPath()
	default cArquivo  :=  "RPS_"+cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")

	//Se existir nota
	If ! Empty(cNota)
		//Pega o IDENT da empresa
		cIdent := RetIdEnti()

		//Se o último caracter da pasta não for barra, será barra para integridade
		If SubStr(cPasta, Len(cPasta), 1) != "\"
			cPasta += "\"
		EndIf

		//Gera o XML da Nota
		cArquivo := "DANFE_"+cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")
		//cArquivo := cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")
		u_hSpedXML(cNota, cSerie, cPasta + cArquivo  + ".xml", .T.)

		//Define as perguntas da DANFE
		Pergunte("NFSIGW",.F.)
		MV_PAR01 := PadR(cNota,  nTamNota)     //Nota Inicial
		MV_PAR02 := PadR(cNota,  nTamNota)     //Nota Final
		MV_PAR03 := PadR(cSerie, nTamSerie)    //Série da Nota
		MV_PAR04 := 2                          //NF de Saida
		MV_PAR05 := 1                          //Frente e Verso = Sim
		MV_PAR06 := 2                          //DANFE simplificado = Nao

		//Cria a Danfe cPasta +
		// oDanfe := FWMSPrinter():New(cArquivo, IMP_PDF, .F., , .T.)

		oDanfe 	:= FWMSPrinter():New(cArquivo,IMP_PDF/*nDevice*/,.F./*lAdjustToLegacy]*/,"\spool\"/*cPathInServer*/,.T./*lDisabeSetup*/,.F./*lTReport*/,,/*cPrinter*/,.T./*lServer*/,.T.,,.F.)
		oDanfe:setCopies(1)        //cArquivo, IMP_PDF          ,.F.                    ,''                        , .T.               ,.F.            ,,            ,.T.           ,.T.,,.F.
		oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
		oDanfe:SetPortrait()
		oDanfe:SetPaperSize(DMPAPER_A4)
		oDanfe:SetMargin(60,60,60,60)
		oDanfe:cPathPDF := "\spool\" // Caso seja utilizada impressão em IMP_PDF
		oDanfe:lServer  := .t.
		oDanfe:lViewPDF := .F.

		//Variáveis obrigatórias da DANFE (pode colocar outras abaixo)
		PixelX    := oDanfe:nLogPixelX()
		PixelY    := oDanfe:nLogPixelY()
		nConsNeg  := 0.4
		nConsTex  := 0.5
		oRetNF    := Nil
		nColAux   := 0
		//Chamando a impressão da danfe no RDMAKE
		DANFEProc( @oDanfe, @lEnd, cIDent, Nil, Nil, .f. /*@lExistNFe*/, .f.,,.T. /*lAutomato*/ )
//		u_DANFEProc( @oDanfe, @lEnd, cIDent,    ,    , .F.               , .F.,,.T.)
		oDanfe:Print()
		FreeObj(oDanfe)
		oDanfe := Nil
	EndIf

	RestArea(aArea)
Return
/*/{Protheus.doc} hSpedXML
Função que gera o arquivo xml da nota (normal ou cancelada) através do documento e da série disponibilizados
@author Atilio
@since 25/07/2017
@version 1.0
@param cDocumento, characters, Código do documento (F2_DOC)
@param cSerie, characters, Série do documento (F2_SERIE)
@param cArqXML, characters, Caminho do arquivo que será gerado (por exemplo, C:\TOTVS\arquivo.xml)
@param lMostra, logical, Se será mostrado mensagens com os dados (erros ou a mensagem com o xml na tela)
@type function
@example Segue exemplo abaixo
    u_hSpedXML("000000001", "1", "C:\TOTVS\arquivo1.xml", .F.) //Não mostra mensagem com o XML
     
    u_hSpedXML("000000001", "1", "C:\TOTVS\arquivo2.xml", .T.) //Mostra mensagem com o XML
/*/
User Function hSpedXML(cDocumento, cSerie, cArqXML, lMostra)
	Local aArea        := GetArea()
	Local cURLTss      := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local oWebServ
	Local cTextoXML    := ""
	Private cIdEnt       := RetIdEnti()  //GetIdEnt(@cGetIdEntErr) // StaticCall(SPEDNFE, GetIdEnt)
	Default cDocumento := ""
	Default cSerie     := ""
	Default cArqXML    := GetTempPath()+"arquivo_"+cSerie+cDocumento+".xml"
	Default lMostra    := .F.

	//Se tiver documento
	If !Empty(cDocumento)
		cDocumento := PadR(cDocumento, TamSX3('F2_DOC')[1])
		cSerie     := PadR(cSerie,     TamSX3('F2_SERIE')[1])

		//Instancia a conexão com o WebService do TSS
		oWebServ:= WSNFeSBRA():New()
		oWebServ:cUSERTOKEN        := "TOTVS"
		oWebServ:cID_ENT           := cIdEnt
		oWebServ:_URL              := AllTrim(cURLTss)+"/NFeSBRA.apw"
		oWebServ:nDIASPARAEXCLUSAO := 0

		oWebServ:oWSNFEID          := NFESBRA_NFES2():New()
		oWebServ:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aAdd(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		aTail(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2):cID := (cSerie+cDocumento)

		//Se tiver notas
		If oWebServ:RetornaNotas()

			//Se tiver dados
			If Len(oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0

				//Se tiver sido cancelada
				If oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA != Nil
					cTextoXML := oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML

					//Senão, pega o xml normal
				Else
					cTextoXML := oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
				EndIf

				//Gera o arquivo
				ConOut(cTextoXML)
				MemoWrite(cArqXML, cTextoXML)

				//Caso não encontre as notas, mostra mensagem
			Else
				ConOut("hSpedXML > Verificar parâmetros, documento e série não encontrados ("+cDocumento+"/"+cSerie+")...")

				If lMostra
					Aviso("hSpedXML", "Verificar parâmetros, documento e série não encontrados ("+cDocumento+"/"+cSerie+")...", {"Ok"}, 3)
				EndIf
			EndIf

			//Senão, houve erros na classe
		Else
			ConOut("hSpedXML > "+IIf(Empty(GetWscError(3)), GetWscError(1), GetWscError(3))+"...")

			If lMostra
				Aviso("hSpedXML", IIf(Empty(GetWscError(3)), GetWscError(1), GetWscError(3)), {"Ok"}, 3)
			EndIf
		EndIf
	EndIf
	RestArea(aArea)
Return







User function RPSPDF(c_Nota,c_Cli,c_Seri,cPasta,cArquivo,lPrint)
	Local nHPage        := 0
	Local nVPage        := 0
	Private oPrint
	Private cNota,cCli,cSeri,nCopia
	Default n_Copia  := 1
	Default cArquivo  :=  "RPS_"+c_Nota + "_" + c_Seri
	Default cPasta  := GetTempPath()
	Default lPrint := .t.
	If SubStr(cPasta, Len(cPasta), 1) != "\"
		cPasta += "\"
	EndIf
	cNota := PadR(c_Nota ,TamSX3('F2_DOC')[1])
	cCli  := PadR(c_Cli  ,TamSX3('A1_COD')[1])
	cSeri := PadR(c_Seri ,TamSX3('F2_SERIE')[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configuracoes para impressao grafica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	lAdjustToLegacy := .T.
	lDisableSetup   := .T.
	lViewPDF        := .F.
	lPdfAsPng       := .T.
	lServer :=iif(lPrint,.F.,.T.)

	oPrint:=FWMSPrinter():New(cArquivo,IMP_PDF,lAdjustToLegacy    , "\SPOOL\"           ,lDisableSetup   ,            , @oPrint        ,            ,  lServer       ,lPdfAsPng    ,       ,lPrint)
//	oPrint:SetResolution(72)
//	oPrint:SetPortrait()
//	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:cPathPDF :=GetTempPath()
	oPrint:SetPortrait()					// Modo retrato
	oPrint:SetPaperSize(9)					// Papel A4
//	oPrint 	:= FWMSPrinter():New(cArquivo,IMP_PDF/*nDevice*/,.F./*lAdjustToLegacy]*/,"\spool\"/*cPathInServer*/,.T./*lDisabeSetup*/,.F./*lTReport*/,,/*cPrinter*/,.T./*lServer*/,.T.,,.F.)/
//	oPrint:setCopies(1)        //cArquivo, IMP_PDF          ,.F.                    ,''                        , .T.               ,.F.            ,,            ,.T.           ,.T.,,.F.
//	oPrint:SetResolution(78) //Tamanho estipulado para a Danfe
//	oPrint:SetPortrait()
//	oPrint:SetPaperSize(DMPAPER_A4)
//	oPrint:SetMargin(60,60,60,60)
//	oPrint:cPathPDF := "\spool\" // Caso seja utilizada impressão em IMP_PDF
	oPrint:lServer  := .t.
	oPrint:lViewPDF := .F.

	//Variáveis obrigatórias da DANFE (pode colocar outras abaixo)
	Private PixelX := oPrint:nLogPixelX()
	Private PixelY := oPrint:nLogPixelY()
	nConsNeg  := 0.4
	nConsTex  := 0.5
	nColAux   := 0
	oPrint:StartPage()
	nHPage := oPrint:nHorzRes()
	nHPage *= (300/PixelX)
	nHPage -= HMARGEM
	nVPage := oPrint:nVertRes()
	nVPage *= (300/PixelY)
	nVPage -= VBOX
	Mt968Print()
	if lPrint
		oPrint:Preview()
	else
		oPrint:Print()
	endif
	FreeObj(oPrint)
	oPrint := Nil

return


Static Function Mt968Print(lEnd,wnRel,cString)

	Local aAreaRPS		:= {}
	Local aPrintServ	:= {}
	Local aPrintObs		:= {}
	Local aTMS			:= {}

	Local cServ			:= ""
	Local cDescrServ	:= ""
	Local cCNPJCli		:= ""
	Local cTime			:= ""
	Local cNfeServ		:= SuperGetMv("MV_NFESERV",.F.,"")
	Local cLogo			:= ""
	Local cServPonto	:= ""
	Local cObsPonto		:= ""
	Local cAliasSF3		:= "SF3"
	Local cCli			:= ""
	Local cIMCli		:= ""
	Local cEndCli		:= ""
	Local cBairrCli		:= ""
	Local cCepCli		:= ""
	Local cMunCli		:= ""
	Local cUFCli		:= ""
	Local cEmailCli		:= ""
	Local cCampos		:= ""
	Local cDescrBar     := SuperGetMv("MV_DESCBAR",.F.,"")

	Local lCampBar      := !Empty(cDescrBar) .And. SB1->(FieldPos(cDescrBar)) > 0
	Local lIssMat		:= (cAliasSF3)->(FieldPos("F3_ISSMAT")) > 0
	Local lDescrNFE		:= ExistBlock("MTDESCRNFE")
	Local lObsNFE		:= ExistBlock("MTOBSNFE")
	Local lCliNFE		:= ExistBlock("MTCLINFE")
	Local lPEImpRPS		:= ExistBlock("MTIMPRPS")
	Local lDescrBar     := GetNewPar("MV_DESCSRV",.F.)
	Local lImpRPS		:= .T.

	Local nValDed		:= 0
	Local nCopias		:= 1
	Local nLinIni		:= 030
	Local nColIni		:= 015
	Local nColFim		:= 550
	Local nLinFim		:= 2200
	Local nX			:= 1
	Local nY			:= 1
	Local nLinha		:= 0

	Local oFont10 	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)	//Normal s/negrito
	Local oFont10n	:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)	//Negrito
	Local oFont12n	:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)	//Negrito

	Local cQuery    := ""

	Private lRecife	   := Iif(GetNewPar("MV_ESTADO","xx") == "PE" .And. Alltrim(SM0->M0_CIDENT) == "RECIFE",.T.,.F.)
	Private lJoinville := Iif(GetNewPar("MV_ESTADO","xx") == "SC" .And. Alltrim(SM0->M0_CIDENT) == "JOINVILLE",.T.,.F.)
	dbSelectArea("SF3")
	dbSetOrder(6)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos que serao adicionados a query somente se existirem na base³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lIssMat
		cCampos := " ,F3_ISSMAT "
	Endif

	If lRecife
		cCampos += " ,F3_CNAE "
	Endif

	If Empty(cCampos)
		cCampos := "%%"
	Else
		cCampos := "% " + cCampos + " %"
	Endif


	lQuery 		:= .T.
	cAliasSF3	:= GetNextAlias()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se imprime ou nao os documentos cancelados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "% SF3.F3_DTCANC = '' AND %"
	BeginSql Alias cAliasSF3
			COLUMN F3_ENTRADA AS DATE
			COLUMN F3_EMISSAO AS DATE
			COLUMN F3_DTCANC AS DATE
			COLUMN F3_EMINFE AS DATE
			SELECT F3_FILIAL,F3_ENTRADA,F3_EMISSAO,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_PDV,
				F3_LOJA,F3_ALIQICM,F3_BASEICM,F3_VALCONT,F3_TIPO,F3_VALICM,F3_ISSSUB,F3_ESPECIE,
				F3_DTCANC,F3_CODISS,F3_OBSERV,F3_NFELETR,F3_EMINFE,F3_CODNFE,F3_CREDNFE, F3_ISENICM
				%Exp:cCampos%
			
			FROM %table:SF3% SF3
				
			WHERE SF3.F3_FILIAL = %xFilial:SF3% AND 
				SF3.F3_CFO = '6933' AND 
				SF3.F3_TIPO = 'S' AND
				SF3.F3_CODISS <> %Exp:Space(TamSX3("F3_CODISS")[1])% AND
				SF3.F3_SERIE   = %Exp:cSeri% AND
				SF3.F3_NFISCAL = %Exp:cNota% AND
				%Exp:cQuery%
				SF3.%NotDel%                           
					
			ORDER BY SF3.F3_ENTRADA,SF3.F3_SERIE,SF3.F3_NFISCAL,SF3.F3_TIPO,SF3.F3_CLIEFOR,SF3.F3_LOJA
	EndSql

	dbSelectArea(cAliasSF3)
//SF3.F3_CLIEFOR = %Exp:cCli% AND


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os RPS gerados de acordo com o numero de copias selecionadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While (cAliasSF3)->(!Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Analisa Deducoes do ISS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValDed += (cAliasSF3)->F3_ISSSUB

		If lIssMat
			nValDed += (cAliasSF3)->F3_ISSMAT
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o SF2 para verificar o horario de emissao do documento³                                                 L
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF2->(dbSetOrder(1))
		cTime := ""
		If SF2->(dbSeek(xFilial("SF2")+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
			cTime := Transform(SF2->F2_HORA,"@R 99:99")

			// NF Cupom nao sera processada
			If !Empty(SF2->F2_NFCUPOM)
				(cAliasSF3)->(dbSKip())
				Loop
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para verificar se esse RPS deve ser impresso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaRPS := (cAliasSF3)->(GetArea())
		lImpRPS	 := .T.
		If lPEImpRPS
			lImpRPS := Execblock("MTIMPRPS",.F.,.F.,{(cAliasSF3)->F3_NFISCAL,(cAliasSF3)->F3_SERIE,(cAliasSF3)->F3_CLIEFOR,(cAliasSF3)->F3_LOJA})
		Endif
		RestArea(aAreaRPS)

		If !lImpRPS
			(cAliasSF3)->(dbSKip())
			Loop
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca a descricao do codigo de servicos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDescrServ := ""
		SX5->(dbSetOrder(1))
		If SX5->(dbSeek(xFilial("SX5")+"60"+(cAliasSF3)->F3_CODISS))
			cDescrServ := SX5->X5_DESCRI
		Endif
		If lDescrBar
			SF2->(dbSetOrder(1))
			SD2->(dbSetOrder(3))
			SB1->(dbSetOrder(1))
			If SF2->(dbSeek(xFilial("SF2")+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_SERIE))
				If SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
					If (SB1->(MsSeek(xFilial("SB1")+SD2->D2_COD)))
						cDescrServ := If (lCampBar,SB1->(AllTrim(&cDescrBar)),cDescrServ)
					Endif
				Endif
			Endif
		Endif

		If lRecife
			cCodAtiv := Alltrim((cAliasSF3)->F3_CNAE)
		Else
			cCodServ := Alltrim((cAliasSF3)->F3_CODISS) + " - " + cDescrServ
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o pedido para discriminar os servicos prestados no documento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cServ := ""
		If cNfeServ == "1"
			SC6->(dbSetOrder(4))
			SC5->(dbSetOrder(1))
			If SC6->(dbSeek(xFilial("SC6")+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_SERIE))
				If SC5->(dbSeek(xFilial("SC5")+SC6->C6_NUM))
					cServ := SC5->C5_MENNOTA
				Endif
			Endif
		Endif
		If Empty(cServ)
			cServ := cDescrServ
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para compor a descricao a ser apresentada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaRPS	:= (cAliasSF3)->(GetArea())
		cServPonto	:= ""
		If lDescrNFE
			cServPonto := Execblock("MTDESCRNFE",.F.,.F.,{(cAliasSF3)->F3_NFISCAL,(cAliasSF3)->F3_SERIE,(cAliasSF3)->F3_CLIEFOR,(cAliasSF3)->F3_LOJA})
		Endif
		RestArea(aAreaRPS)
		If !(Empty(cServPonto))
			cServ := cServPonto
		Endif
		aPrintServ	:= MontaTxt(cServ,13,999)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para complementar as observacoes a serem apresentadas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cObserv 	:= Alltrim((cAliasSF3)->F3_OBSERV) + Iif(!Empty((cAliasSF3)->F3_OBSERV)," | ","")
		cObserv 	+= Iif(!Empty((cAliasSF3)->F3_PDV) .And. Alltrim((cAliasSF3)->F3_ESPECIE) == "CF","CUPOM FISCAL" + " | ","")
		aAreaRPS 	:= (cAliasSF3)->(GetArea())
		cObsPonto	:= ""
		If lObsNFE
			cObsPonto := Execblock("MTOBSNFE",.F.,.F.,{(cAliasSF3)->F3_NFISCAL,(cAliasSF3)->F3_SERIE,(cAliasSF3)->F3_CLIEFOR,(cAliasSF3)->F3_LOJA})
		Endif
		RestArea(aAreaRPS)
		cObserv 	:= cObserv + cObsPonto
		aPrintObs	:= MontaTxt(cObserv,11,675)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o cLiente/fornecedor do documento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCNPJCli := ""
		SA1->(dbSetOrder(1))
		If SA1->(dbSeek(xFilial("SA1")+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
			If RetPessoa(SA1->A1_CGC) == "F"
				cCNPJCli := Transform(SA1->A1_CGC,"@R 999.999.999-99")
			Else
				cCNPJCli := Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")
			Endif
			cCli		:= SA1->A1_NOME
			cIMCli		:= SA1->A1_INSCRM
			cEndCli		:= SA1->A1_END
			cBairrCli	:= SA1->A1_BAIRRO
			cCepCli		:= SA1->A1_CEP
			cMunCli		:= SA1->A1_MUN
			cUFCli		:= SA1->A1_EST
			cEmailCli	:= SA1->A1_EMAIL
		Else
			(cAliasSF3)->(dbSKip())
			Loop
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao que retorna o endereco do solicitante quando houver integracao com TMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If IntTms()
			aTMS := TMSInfSol((cAliasSF3)->F3_FILIAL,(cAliasSF3)->F3_NFISCAL,(cAliasSF3)->F3_SERIE)
			If Len(aTMS) > 0
				cCli		:= aTMS[04]
				If RetPessoa(Alltrim(aTMS[01])) == "F"
					cCNPJCli := Transform(Alltrim(aTMS[01]),"@R 999.999.999-99")
				Else
					cCNPJCli := Transform(Alltrim(aTMS[01]),"@R 99.999.999/9999-99")
				Endif
				cIMCli		:= aTMS[02]
				cEndCli		:= aTMS[05]
				cBairrCli	:= aTMS[06]
				cCepCli		:= aTMS[09]
				cMunCli		:= aTMS[07]
				cUFCli		:= aTMS[08]
				cEmailCli	:= aTMS[10]
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para trocar o cliente a ser impresso.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCliNFE
			aMTCliNfe := Execblock("MTCLINFE",.F.,.F.,{(cAliasSF3)->F3_NFISCAL,(cAliasSF3)->F3_SERIE,(cAliasSF3)->F3_CLIEFOR,(cAliasSF3)->F3_LOJA})
			// O ponto de entrada somente e utilizado caso retorne todas as informacoes necessarias
			If Len(aMTCliNfe) >= 12
				cCli		:= aMTCliNfe[01]
				cCNPJCli	:= aMTCliNfe[02]
				If RetPessoa(cCNPJCli) == "F"
					cCNPJCli := Transform(cCNPJCli,"@R 999.999.999-99")
				Else
					cCNPJCli := Transform(cCNPJCli,"@R 99.999.999/9999-99")
				Endif
				cIMCli		:= aMTCliNfe[03]
				cEndCli		:= aMTCliNfe[04]
				cBairrCli	:= aMTCliNfe[05]
				cCepCli		:= aMTCliNfe[06]
				cMunCli		:= aMTCliNfe[07]
				cUFCli		:= aMTCliNfe[08]
				cEmailCli	:= aMTCliNfe[09]
			Endif
		Endif
		If lJoinville
			SF2->(dbSetOrder(1))
			SB1->(dbSetOrder(1))
			SD2->(dbSetOrder(3))
			If SF2->(dbSeek(xFilial("SF2")+(cAliasSF3)->(F3_NFISCAL+F3_SERIE)))
				If SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
					If (SB1->(MsSeek(xFilial("SB1")+SD2->D2_COD)))
						nValBase	:= Iif (Empty((cAliasSF3)->F3_BASEICM),(cAliasSF3)->F3_ISENICM,(cAliasSF3)->F3_BASEICM)
						nAliquota	:= SB1->B1_ALIQISS
					Endif
				EndIf
			EndIf
		Endif


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Relatorio Grafico:                                                                                      ³
		//³* Todas as coordenadas sao em pixels	                                                                   ³
		//³* oPrint:Line - (linha inicial, coluna inicial, linha final, coluna final)Imprime linha nas coordenadas ³
		//³* oPrint:Say(Linha,Coluna,Valor,Picture,Objeto com a fonte escolhida)		                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		For nX := 1 to nCopias

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Box no tamanho do RPS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


			oPrint:BOX(nLinIni,nColIni,nLinFim,nColFim)
			// Inserido por Michel A. Sander (Fictor) em 07.02.12 para tratar codigo de barras da chave da nota fiscal
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Impressao do codigo de barras da chave eletronica da nota fiscal      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//		cChave := ""	// Chave da Nota Fiscal Eletronica
//		oCodBar:= ReturnPrtObj()
//		nWidth := 0.0155 //0.0155 //0.0055 // 0.0355
//		nCmRow :=  0   //(24 * (1 / 12)) Exemplo
//		nCmCol :=  0   //(157 * (1 / 21)) Exemplo
//		MsBar("CODE128", nCmRow, nCmCol, cChave, oCodBar, .F., , , nWidth, 0.8, .F., aFontes, "b", .T.)
//		oCodBar:End()                         

			//cLogoPref := "PREFESJC.BMP"
			//oPrint:SayBitmap(075,nColIni+10,cLogoPref,250,240) // o arquivo com o logo deve estar abaixo do rootpath (mp8\system)
			oPrint:Say(075,500/2,PadC(Alltrim("Prefeitura Municipal de Porto Alegre"),50),oFont12n)
			oPrint:Say(125,730/2,PadC(Alltrim("Secretaria da Fazenda"),40),oFont12n)
			oPrint:Say(175,650/2,PadC(Alltrim("Recibo Provisório de Serviços - RPS"),40),oFont12n)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Dados da empresa emitente do documento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLogo := "PREFESJC.BMP" //FisxLogo("1")
			cLogo := FisxLogo("1")
			oPrint:SayBitmap(150,nColIni+10,cLogo,300,290) // o arquivo com o logo deve estar abaixo do rootpath (mp8\system)
			oPrint:Line(nLinIni,1800/2,612,1800/2)
			oPrint:Line(354,1800/2,354,nColFim)
			oPrint:Line(483,1800/2,483,nColFim)
			oPrint:Line(612,nColIni,612,nColFim)
			oPrint:Say(245,730/2,PadC(Alltrim(SM0->M0_NOMECOM),40),oFont10)
			oPrint:Say(305,680/2,PadC(Alltrim(SM0->M0_ENDENT),50),oFont10)
			oPrint:Say(355,680/2,PadC(Alltrim(Alltrim(SM0->M0_BAIRENT) + " - " + Transform(SM0->M0_CEPENT,"@R 99999-999")),50),oFont10)
			oPrint:Say(405,680/2,PadC(Alltrim(SM0->M0_CIDENT) + " - " + Alltrim(SM0->M0_ESTENT),50),oFont10)
			oPrint:Say(455,680/2,PadC(Alltrim("Telefone:") + Alltrim(SM0->M0_TEL),50),oFont10) // Telefone:
			oPrint:Say(505,680/2,PadC(Alltrim("C.N.P.J.:") + Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),50),oFont10) // C.N.P.J.::
			oPrint:Say(555,680/2,PadC(Alltrim("I.M.") + Alltrim(SM0->M0_INSCM),50),oFont10) // I.M.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Informacoes sobre a emissao do RPS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(075,1830/2,PadC(Alltrim("Número RPS"),15),oFont10n) // Alterado por Michel A. Sander em 07.02.2012 para suprimir RPS
			oPrint:Say(125,1830/2,Padl(STRZERO(val((cAliasSF3)->F3_NFISCAL),9),14),oFont10)
			oPrint:Say(375,1830/2,PadC(Alltrim("Data Emissão"),15),oFont10n) // "Data Emissão"
			oPrint:Say(420,1830/2,PadC((cAliasSF3)->F3_EMISSAO,15),oFont10)
			oPrint:Say(510,1830/2,PadC(Alltrim("Hora Emissão"),15),oFont10n) // "Hora Emissão"
			oPrint:Say(555,1830/2,PadC(Alltrim(cTime),15),oFont10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Dados do destinatario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(625,nColIni,PadC(Alltrim("DADOS DO DESTINATÁRIO"),75),oFont12n) // "DADOS DO DESTINATÁRIO"
			oPrint:Say(685,250,"Nome/Razão Social:",oFont10n) // "Nome/Razão Social:"
			oPrint:Say(745,250,"C.P.F./C.N.P.J.:",oFont10n) // "C.P.F./C.N.P.J.:"
			oPrint:Say(805,250,"Inscrição Municipal:",oFont10n) // "Inscrição Municipal:"
			oPrint:Say(865,250,"Endereço:",oFont10n) // "Endereço:"
			oPrint:Say(925,250,"CEP:",oFont10n) // "CEP:"
			oPrint:Say(985,250,"Município:",oFont10n) // "Município:"
			oPrint:Say(985,1800,"UF:",oFont10n) // "UF:"
			oPrint:Say(1045,250, "E-mail:",oFont10n) // "E-mail:"
			oPrint:Say(685,750,Alltrim(cCli),oFont10)
			oPrint:Say(745,750,Alltrim(cCNPJCli),oFont10)
			oPrint:Say(805,750,Alltrim(cIMCli),oFont10)
			oPrint:Say(865,750,Alltrim(cEndCli) + " - " + Alltrim(cBairrCli) ,oFont10)
			oPrint:Say(925,750,Transform(cCepCli,"@R 99999-999"),oFont10)
			oPrint:Say(985,750,Alltrim(cMunCli),oFont10)
			oPrint:Say(985,1900,Alltrim(cUFCli),oFont10)
			oPrint:Say(1045,750,Alltrim(cEmailCli),oFont10)
			oPrint:Line(1105,nColIni,1105,nColFim)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Discriminacao dos Servicos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(1118,nColIni,PadC(Alltrim("DISCRIMINAÇÃO DOS SERVIÇOS"),75),oFont12n) // "DISCRIMINAÇÃO DOS SERVIÇOS"
			nLinha	:= 1178
			For nY := 1 to Len(aPrintServ)
				If nY > 15
					Exit
				Endif
				oPrint:Say(nLinha,250,Alltrim(aPrintServ[nY]),oFont10)
				nLinha 	:= nLinha + 45
			Next
			oPrint:Line(1850,nColIni,1850,nColFim)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores da prestacao de servicos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(1880,nColIni,PadC(Alltrim("VALOR TOTAL DA PRESTAÇÃO DE SERVIÇOS"),50),oFont12n) // "VALOR TOTAL DA PRESTAÇÃO DE SERVIÇOS"
			oPrint:Say(1885,1700,"R$ " + Transform((cAliasSF3)->F3_VALCONT,"@E 999,999,999.99"),oFont10)
			oPrint:Line(1950,nColIni,1950,nColFim)
			oPrint:Say(1965,250,Alltrim("Código do Serviço"),oFont10n) // "Código do Serviço"
			oPrint:Say(2005,250,Alltrim(cCodServ),oFont10)

			// Vencimento do RPS

			If SE1->(dbSetOrder(2), dbSeek(xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC))
				oPrint:Line(1950,1686,2050,1686)
				oPrint:Say(1965,1711,Alltrim('Vencimento'),oFont10n) //
				oPrint:Say(2005,1800,DtoC(SE1->E1_VENCREA),oFont10)
			Endif

			oPrint:Line(2050,nColIni,2050,nColFim)
			oPrint:Line(2050,712,2150,712)
			oPrint:Line(2050,1199,2150,1199)
			oPrint:Line(2050,1686,2150,1686)
			oPrint:Say(2065,250,Alltrim("Total deduções (R$)"	),oFont10n) // "Total deduções (R$)"
			oPrint:Say(2105,370,Transform(nValDed,"@E 999,999,999.99"),oFont10)
			oPrint:Say(2065,737,Alltrim("Base de cálculo (R$)"),oFont10n) // "Base de cálculo (R$)"
			oPrint:Say(2105,857,Iif(lJoinville,Transform(nValBase,"@E 999,999,999.99"),Transform((cAliasSF3)->F3_BASEICM,"@E 999,999,999.99")),oFont10)
			oPrint:Say(2065,1224,Alltrim("Alíquota (%)"),oFont10n) // "Alíquota (%)"
			oPrint:Say(2105,1344,Iif(lJoinville,Transform(nAliquota,"@E 999,999,999.99"),Transform((cAliasSF3)->F3_ALIQICM,"@E 999,999,999.99")),oFont10)
			oPrint:Say(2065,1711,Alltrim("Valor do ISS (R$)"),oFont10n) // "Valor do ISS (R$)"
			oPrint:Say(2105,1831,Transform((cAliasSF3)->F3_VALICM,"@E 999,999,999.99"),oFont10)
			oPrint:Line(2150,nColIni,2150,nColFim)
			oPrint:Say(2180,nColIni,PadC(Alltrim("INFORMAÇÕES SOBRE A NOTA FISCAL ELETRÔNICA"),75),oFont12n) // "INFORMAÇÕES SOBRE A NOTA FISCAL ELETRÔNICA"
			oPrint:Line(2250,nColIni,2250,nColFim)
			oPrint:Line(2250,712,2350,712)
			oPrint:Line(2250,1070,2350,1070)
			oPrint:Line(2250,1686,2350,1686)
			oPrint:Say(2265,250,Alltrim("Número Nota Fiscal"),oFont10n) //
			//oPrint:Say(2305,370,PadC(Alltrim(Alltrim((cAliasSF3)->F3_NFELETR) + Iif(!Empty((cAliasSF3)->F3_SERIE)," / " + Alltrim((cAliasSF3)->F3_SERIE),"")),15),oFont10)
			oPrint:Say(2305,370,PadC(Alltrim((cAliasSF3)->F3_NFELETR),15),oFont10)
			oPrint:Say(2265,737,Alltrim("Emissão"),oFont10n) // "Emissão"
			oPrint:Say(2305,757,Padl(Transform(dToC((cAliasSF3)->F3_EMISSAO),"@d"),14),oFont10)
			oPrint:Say(2265,1094,Alltrim("Código Verificação"),oFont10n) // "Código Verificação"
			oPrint:Say(2305,1144,Padl((cAliasSF3)->F3_CODNFE,24),oFont10)
			//oPrint:Say(2265,1711,Alltrim("Crédito IPTU"),oFont10n) // "Crédito IPTU"
			//oPrint:Say(2305,1831,Transform((cAliasSF3)->F3_CREDNFE,"@E 999,999,999.99"),oFont10)
			oPrint:Say(2305,1831,"-",oFont10)
			oPrint:Line(2350,nColIni,2350,nColFim)


			oPrint:Say(2363,nColIni,PadC(Alltrim( "OUTRAS INFORMAÇÕES"),75),oFont12n) // "OUTRAS INFORMAÇÕES"
			nLinha	:= 2423

			oPrint:Say(nLinha,250,"1 - Uma via da NFS-e (Nota Fiscal de Serviços Eletrônica) gerada será enviada através",oFont10)
			nLinha+=50
			oPrint:Say(nLinha,250,"do e-mail fornecido pelo Tomador dos Serviços.",oFont10)
			nLinha+=50
			oPrint:Say(nLinha,250,"2 -  A autenticidade da NFS-e poderá ser verificada, com a utilizacão do",oFont10)
			nLinha+=50
			oPrint:Say(nLinha,250,"Código de Verificação, no site https://nfe.portoalegre.rs.gov.br/nfse/pages/consultaNFS-e_cidadao.jsf",oFont10)
			nLinha+=50
//			oPrint:Say(nLinha,250,"3 -  Documento emitido por ME ou EPP optante pelo Simples Nacional. Não gera direito",oFont10)
//			nLinha+=50
//			oPrint:Say(nLinha,250,"a crédito fiscal de ISS e IPI.",oFont10)
//			nLinha+=50
//			oPrint:Say(nLinha,250,"4 - Conforme Decreto 14726/11. Inciso IV - alínea a e b - Obrigatória a conversão",oFont10)
//			nLinha+=50
//			oPrint:Say(nLinha,250,"deste RPS em NFS-e em até 5 dias. Consulte a conversão em www.sjc.sp.gov.br ",oFont10)
			nLinha+=50
			oPrint:Say(nLinha,250,"Obs: esta RPS foi convertida em NFS-e no momento de sua emissão",oFont10)


			oPrint:Line(1850,nColIni,1850,nColFim)

			If nCopias > 1 .And. nX < nCopias
				oPrint:EndPage()
			Endif

		Next
		(cAliasSF3)->(dbSkip())

		If !((cAliasSF3)->(Eof()))
			oPrint:EndPage()
		Endif
	ENDDO
	dbSelectArea(cAliasSF3)
	dbCloseArea()
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTR948Str ºAutor  ³Mary Hergert        º Data ³ 03/08/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montar o array com as strings a serem impressas na descr.   º±±
±±º          ³dos servicos e nas observacoes.                             º±±
±±º          ³Se foi uma quebra forcada pelo ponto de entrada, e          º±±
±±º          ³necessario manter a quebra. Caso contrario, montamos a linhaº±± 
±±º          ³de cada posicao do array a ser impressa com o maximo de     º±±
±±º          ³caracteres permitidos.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array com os campos da query                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cString: string completa a ser impressa                     º±±
±±º          ³nLinhas: maximo de linhas a serem impressas                 º±±
±±º          ³nTotStr: tamanho total da string em caracteres              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATR968                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function MontaTxt(cString,nLinhas,nTotStr)

	Local aAux		:= {}
	Local aPrint	:= {}

	Local cMemo 	:= ""
	Local cAux		:= ""

	Local nX		:= 1
	Local nY 		:= 1
	Local nPosi		:= 1

	cString := SubStr(cString,1,nTotStr)

	For nY := 1 to Min(MlCount(cString,86),nLinhas)

		cMemo := MemoLine(cString,86,nY)

		// Monta a string a ser impressa ate a quebra
		Do While .T.
			nPosi 	:= At("|",cMemo)
			If nPosi > 0
				Aadd(aAux,{SubStr(cMemo,1,nPosi-1),.T.})
				cMemo 	:= SubStr(cMemo,nPosi+1,Len(cMemo))
			Else
				If !Empty(cMemo)
					Aadd(aAux,{cMemo,.F.})
				Endif
				Exit
			Endif
		Enddo
	Next

	For nY := 1 to Len(aAux)
		cMemo := ""
		If aAux[nY][02]
			Aadd(aPrint,aAux[nY][01])
		Else
			cMemo += Alltrim(aAux[nY][01]) + Space(01)
			Do While !aAux[nY][02]
				nY += 1
				If nY > Len(aAux)
					Exit
				Endif
				cMemo += Alltrim(aAux[nY][01]) + Space(01)
			Enddo
			For nX := 1 to Min(MlCount(cMemo,86),nLinhas)
				cAux := MemoLine(cMemo,86,nX)
				Aadd(aPrint,cAux)
			Next
		Endif
	Next

Return(aPrint)

