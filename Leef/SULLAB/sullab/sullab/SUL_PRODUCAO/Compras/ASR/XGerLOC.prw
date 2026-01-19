#INCLUDE "PROTHEUS.CH"
#include "MSOle.Ch"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

#define OLECREATELINK  400
#define OLECLOSELINK   401
#define OLEOPENFILE    403
#define OLESAVEASFILE  405
#define OLECLOSEFILE   406
#define OLESETPROPERTY 412
#define OLEWDVISIBLE   "206"
#define WDFORMATTEXT   "2"
#define WDFORMATPDF    "17" // Formato PDF

User Function GERALOC()

	Static hWord         := Nil
	Static hWinWord  	:= nil
	Static xWord 		:= GetMv("MV_PATWORD")
	Static xCaminho      := GetMv("MV_PATTERM")
	Static xTxPis        := GetMv("MV_TXPIS")
	Static xTxCofins     := GetMv("MV_TXCOFIN")
	Static xTxICM        := GetMv("MV_ICMPAD")

	Static cNfiscal		:= Space(TamSX3("F2_DOC")[1])	//Numero da proposta comercial
	Static cSerie		:= Space(TamSX3("F2_SERIE")[1])	//Numero da proposta comercial
	Static cDtEmissao	:= Space(TamSX3("F2_EMISSAO")[1])	//Data de emissao
	Static cCodigo		:= Space(TamSX3("A1_COD")[1])		//Codigo da entidade (cliente ou prospect)
	Static cNome 		:= Space(TamSX3("A1_NOME")[1])		//Nome
	Static cEndereco	:= Space(TamSX3("A1_END")[1])   	//Endereco
	Static cBairro		:= Space(TamSX3("A1_BAIRRO")[1])   //Bairro
	Static cCidade		:= Space(TamSX3("A1_MUN")[1])  	//Cidade
	Static cUF			:= Space(TamSX3("A1_EST")[1])  	//Estado (UF)
	Static cCEP			:= Space(TamSX3("A1_CEP")[1])  	//Estado (UF)
	Static cTelefone    := Space(TamSX3("A1_TEL")[1])  	//Telefone
	Static cEmail		:= Space(TamSX3("A1_EMAIL")[1])  	//Email
	Static cCnpj		:= Space(TamSX3("A1_CGC")[1])  	//Email
	Static cContato     := Space(30)
	Static cDirP        := xCaminho + "\"
	Static dValida      := date()
	Static _xLixo 		:=""
	Static cValida      := ""
	Static cObservacao  := ""
	Static nTotProsp	:= 0								//Total da proposta comercial
	Static nTotVbruto   := 0								//Total dos Produtos
	Static nTotVolume   := 0
	Static nTotPbruto   := 0
	Static nICM         := 0								//Total de ICM
	Static nPIS         := 0								//Total de PIS
	Static nCOFINS      := 0								//Total de Cofins
	Static nI			:= 0                               	//Usado no laco do WHILE
	Static kk           := 0
	Static kkd          := 0
	Static aParc        := {}
	Static cFrete       := ""
	Static nDespesa     := 0
	Static nRet         := 0

	Local aArea		:= GetArea()						//Armazena area atual
	private xMINUTA     := "fatloc"+cFilAnt+".dot"	//Objeto usado para preenchimento

	If !Pergunte("GERALOC",.T.)
		Return
	EndIf

	If !File(xWord + '\' + xMINUTA)
		MsgInfo("Arquivo Modelo não localizado " + chr(13) + chr(10) + " Arq :" + xWord + '\' + xMINUTA ,cCadastro)
		Return
	Endif
	if !ExistDir(xCaminho)
		nRet := MakeDir( xCaminho )
		if nRet != 0
			MsgInfo( "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
			Return
		endif
	endif

	if Empty(mv_par01)
			MsgInfo( "Nao informada LC inicial  " + cValToChar( FError() ) )
			Return
	endif

	_NfPed := mv_par01
	_NfSPed := "LC "

	hWord := (execInClient(OLECREATELINK, {"TMSOLEWORD97"}))[1]

	if hWord != "0"
		MsgStop("Não Está Ok a Conexao com MSOLE " + CRLF + " Retornou = " + hWord,"ATENCAO")
		Return
	endif

	lFim = .F.

	MsAguarde({|lFim| Gerarlc(@lFim)},"Processamento","Aguarde a finalização do processamento...",.T.)

	hWinWord := execInClient( OLECLOSELINK, { hWord, 1 } )
	RestArea(aARea)

Return

static function Gerarlc()

	Local xxn,kkd,kk := 0

	While _NfPed <= mv_par02

		dbSelectArea("SF2")
		dbSetOrder(1)
		dbGotop()
		if !( dbSeek( xFilial("SF2") + _NfPed + _NfSPed ) )
			MsgInfo("NÃO Achou na procura da F2" + chr(13) + chr(10) + " Chave= :'" + xFilial("SF2")+_NfPed+_NfSPed + "'" ,cCadastro)
			_NfPed := Padr( Soma1( AllTrim( _NfPed ) ), 9 )
			loop
		endif

		MsProcTxt("Gerando LC -> "+ _NfPed )

		cVencto 	:=""
		cNfiscal	:= SF2->F2_DOC
		cSerie   	:= SF2->F2_SERIE
		cDtEmissao	:= Dtoc(SF2->F2_EMISSAO)
		cObservacao := alltrim(SF2->F2_MENNOTA)
		nTotVbruto  := "R$ "+Transform(SF2->F2_VALBRUT,"@EZ 9,999,999.99")

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbGoTop()
		IF	dbSeek(xFilial("SA1")+SF2->F2_CLIENTE)
			cCodigo		:= SF2->F2_CLIENTE
			cNome 		:= alltrim(SA1->A1_NOME)
			cEndereco	:= alltrim(SA1->A1_END)
			cBairro		:= alltrim(SA1->A1_BAIRRO)
			cCidade		:= alltrim(SA1->A1_MUN)
			cUF			:= alltrim(SA1->A1_EST)
			cDescEnt	:= alltrim(SA1->A1_NREDUZ)
			cTelefone   := "(" + SA1->A1_DDD +") " + alltrim(SA1->A1_TEL)
			cEmail      := alltrim(SA1->A1_EMAIL)
			cCEP		:= left(SA1->A1_CEP,5)+'-'+right(SA1->A1_CEP,3)
			cAPICTURE    := left(PicPes(SA1->A1_PESSOA),len(PicPes(SA1->A1_PESSOA))-2)
			cCnpj       := 	Transform(alltrim(SA1->A1_CGC),cAPICTURE)
		Endif

		cNomeWord	:=	""
		cNomeWord	:= xCaminho + "\LC"+alltrim(cNfiscal)+".doc"
		cNomePDF    := xCaminho + "\LC"+alltrim(cNfiscal)+".pdf"
		bOk := CpyS2T( xWord + '\' + xMINUTA, xCaminho, .F. )
		OLE_NewFile( hWord, xCaminho + '\' + xMINUTA )  //indica que deve ser arquivo o .Dot da variavel cArquivo
		OLE_SetPropertie( hWord, oleWdVisible, .F. )    //indica que o word deve estar visivel
		OLE_SetProperty( hWord, oleWdWindowState, '1' )

		OLE_SetDocumentVar(hWord,"NFISCAL"		,cNfiscal)
		OLE_SetDocumentVar(hWord,"SERIENF"		,cSerie)
		OLE_SetDocumentVar(hWord,"cCod_cli"		,cCodigo)
		OLE_SetDocumentVar(hWord,"cNom_cli"		,cNome)
		OLE_SetDocumentVar(hWord,"cEndereco"	,cEndereco)
		OLE_SetDocumentVar(hWord,"cBairro"		,cBairro)
		OLE_SetDocumentVar(hWord,"cCidade"		,cCidade)
		OLE_SetDocumentVar(hWord,"cUF"			,cUF)
		OLE_SetDocumentVar(hWord,"cCEP"			,cCEP)
		OLE_SetDocumentVar(hWord,"cCnpj"        ,cCnpj)
		OLE_SetDocumentVar(hWord,'cTotVbruto',nTotVbruto)
		OLE_SetDocumentVar(hWord,'cMensagem',cObservacao)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Leitura da SD2
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNota := SF2->F2_DOC+SF2->F2_SERIE
		cDUPA := SF2->F2_SERIE+SF2->F2_DOC
		dbSelectArea("SD2")
		dbSetorder(3)
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
		xxn:=1
		While !SD2->(Eof()) .And. SD2->D2_DOC+SD2->D2_SERIE == cNota
			zcItem="cItem" + str(xxn,1)
			zvItem="vItem" + str(xxn,1)
			zcDescon="cDesconto" + str(xxn,1)
			zvDescon="vDesconto" + str(xxn,1)
			vTOTITEM:=(SD2->D2_PRUNIT * SD2->D2_QUANT)
			SC6->(dbSetOrder(2))
			SC6->(dbGotop())
			SC6->(dbSeek(xFilial("SC6")+SD2->D2_COD+SD2->D2_PEDIDO+SD2->D2_ITEMPV))
			OLE_SetDocumentVar(hWord,zcItem,alltrim(SC6->C6_DESCRI))
			OLE_SetDocumentVar(hWord,zvItem,"R$ "+Transform(vTOTITEM,"@EZ 9,999,999.99"))
			OLE_SetDocumentVar(hWord,zcDescon,iif(SD2->D2_DESCON>0.00,"DESCONTO",""))
			OLE_SetDocumentVar(hWord,zvDescon,iif(SD2->D2_DESCON>0.00,"-R$ "+Transform(SD2->D2_DESCON,"@EZ 9,999,999.99"),""))
			SD2->(dbSkip())
			xxn++
		End

		if xxn<9
			for kkd:=xxn to 8
			zcItem="cItem" + str(kkd,1)
			zvItem="vItem" + str(kkd,1)
			zcDescon="cDesconto" + str(kkd,1)
			zvDescon="vDesconto" + str(kkd,1)
			OLE_SetDocumentVar(hWord,zcItem,"")
			OLE_SetDocumentVar(hWord,zvItem,"")
			OLE_SetDocumentVar(hWord,zcDescon,"")
			OLE_SetDocumentVar(hWord,zvDescon,"")
			next
		endif

		cVencto:={}
		dbSelectArea("SE1")
		dbSetorder(1)
		dbSeek(xFilial("SE1")+cDUPA)

		//#21850 Incluída validação, para não gerar a linha de vencimentos, para o que não seja o título. Mauro - Solutio. 17/12/2018.
		//#21850 Continuação validação mauro. - Márcio - Solutio 18/12/2018.
		While SE1->(!Eof()) .And. SE1->(E1_PREFIXO+E1_NUM) == cDupa
			If Empty(SE1->E1_TITPAI)
				AADD(cVencto,{dtoc(SE1->E1_VENCTO),SE1->E1_VALOR})
			Endif
			SE1->(dbSkip())
		End

		if len(cVencto)>1
			wTEXTO:=""
			for kk:= 1 to len(cVencto)
				wTEXTO+=CRLF+cVencto[kk,1]+ " - R$ "+alltrim(Transform(cVencto[kk,2],"@EZ 9,999,999.99"))
			next
			OLE_SetDocumentVar(hWord,'VENCTO',wTEXTO)
		// Jorge Alberto - 03/04/2020 - #26811 - Ajuste para não gerar errorlog.
		elseif len(cVencto)==1
			OLE_SetDocumentVar(hWord,'VENCTO',cVencto[1,1]+ " - R$ "+alltrim(Transform(cVencto[1,2],"@EZ 9,999,999.99")) )
		else
			OLE_SetDocumentVar(hWord,'VENCTO','' )
		endif

		//cabeçalho
		OLE_SetDocumentVar(hWord,'cDtemissao'	,cDtEmissao)
		OLE_SetDocumentVar(hWord,'NFISCAL1'	,cNfiscal)
		OLE_SetDocumentVar(hWord,'SERIENF1'	,cSerie)
		OLE_UpdateFields( hWord ) //faz o update dos campos
		execInClient(OLESAVEASFILE, { hWord, cNomePDF, "", "", "0", WDFORMATPDF } )
		Sleep(500)
		execInClient( OLECLOSEFILE, { hWord } )

		_NfPed := Padr( Soma1( AllTrim( _NfPed ) ), 9 )

	enddo

return
