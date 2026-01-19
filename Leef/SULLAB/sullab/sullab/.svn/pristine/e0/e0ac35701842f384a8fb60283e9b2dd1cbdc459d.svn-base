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

User Function ImpLC()

Local aArea			:= GetArea()						//Armazena area atual
Local hWord         := Nil
local hWinWord  	:= nil
Local xWord 		:= GetMv("MV_PATWORD") 
Local xMINUTA       := "fatloc.dot"	//Objeto usado para preenchimento
Local xCaminho      := GetMv("MV_PATTERM")
Local xTxPis        := GetMv("MV_TXPIS")
Local xTxCofins     := GetMv("MV_TXCOFIN")
Local xTxICM        := GetMv("MV_ICMPAD")

Local cNfiscal		:= Space(TamSX3("F2_DOC")[1])	//Numero da proposta comercial 
Local cSerie		:= Space(TamSX3("F2_SERIE")[1])	//Numero da proposta comercial 
Local cDtEmissao	:= Space(TamSX3("F2_EMISSAO")[1])	//Data de emissao
Local cCodigo		:= Space(TamSX3("A1_COD")[1])		//Codigo da entidade (cliente ou prospect)
Local cNome 		:= Space(TamSX3("A1_NOME")[1])		//Nome
Local cEndereco		:= Space(TamSX3("A1_END")[1])   	//Endereco
Local cBairro		:= Space(TamSX3("A1_BAIRRO")[1])   //Bairro
Local cCidade		:= Space(TamSX3("A1_MUN")[1])  	//Cidade
Local cUF			:= Space(TamSX3("A1_EST")[1])  	//Estado (UF)
Local cCEP			:= Space(TamSX3("A1_CEP")[1])  	//Estado (UF)
Local cTelefone     := Space(TamSX3("A1_TEL")[1])  	//Telefone 
Local cEmail		:= Space(TamSX3("A1_EMAIL")[1])  	//Email
Local cCnpj			:= Space(TamSX3("A1_CGC")[1])  	//Email
Local cContato      := Space(30)
Local cDirP         := xCaminho + "\"
Local dValida       := date()
Local _xLixo 		:=""
Local cValida       := ""
Local cObservacao   := ""
Local nTotProsp		:= 0								//Total da proposta comercial
Local nTotVbruto  := 0								//Total dos Produtos
Local nTotVolume := 0							
Local nTotPbruto := 0							
Local nICM          := 0								//Total de ICM
Local nPIS          := 0								//Total de PIS
Local nCOFINS       := 0								//Total de Cofins
Local nI			:= 0                               	//Usado no laco do WHILE
Local kk            := 0
Local kkd           := 0
Local aParc         := {}
Local cFrete        := ""
Local nDespesa      := 0
Local nRet          := 0
private _e_saida      := .F.
_NfPed := SC9->C9_NFISCAL
_NfSPed := SC9->C9_SERIENF
if _NfSPed == "LC "
else
     MsgStop("Este pedido nao é de uma locação ! " + _NfSPed, "Atenção")
	RestArea(aARea)                              
	Return
endif
dbSelectArea("SF2")       
dbSetOrder(1)
dbGotop()
if !(dbSeek(xFilial("SF2")+_NfPed+_NfSPed))
   	MsgInfo("NÃO Achou na procura da F2" + chr(13) + chr(10) + " Chave= :'" + xFilial("SF2")+_NfPed+_NfSPed + "'" ,cCadastro)
endif
cVencto 	:=""
cNfiscal	:= SF2->F2_DOC
cSerie   	:= SF2->F2_SERIE
cDtEmissao	:= Dtoc(SF2->F2_EMISSAO)
cObservacao := alltrim(SF2->F2_MENNOTA)
nTotVbruto  := "R$ "+Transform(SF2->F2_VALBRUT,"@EZ 9,999,999.99")
//MsgInfo("Conteudo : " + chr(13) + chr(10) +;
// " cNfiscal :" + SF2->F2_DOC + chr(13) + chr(10) +; 
// " cSerie   :" + SF2->F2_SERIE + chr(13) + chr(10) +; 
// " Cliente(f2) :" + SF2->F2_CLIENTE ,cCadastro)
//MsgStop("Conteudo do xWord= " + xWord)
//MsgStop("Conteudo do xCaminho= " + xCaminho)
	dbSelectArea("SA1")       
	dbSetOrder(1)
	dbGoTop()
	IF	dbSeek(xFilial("SA1")+SF2->F2_CLIENTE)
		cCodigo		:= SF2->F2_CLIENTE
		cNome 		:= alltrim(A1_NOME)
		cEndereco	:= alltrim(A1_END)
		cBairro		:= alltrim(A1_BAIRRO)
		cCidade		:= alltrim(A1_MUN)
		cUF			:= alltrim(A1_EST)
		cDescEnt	:= alltrim(A1_NREDUZ)
		cTelefone   := "(" + A1_DDD +") " + alltrim(A1_TEL)
		cEmail      := alltrim(A1_EMAIL)
		cCEP		:= left(A1_CEP,5)+'-'+right(A1_CEP,3)
		cAPICTURE    := left(PicPes(SA1->A1_PESSOA),len(PicPes(SA1->A1_PESSOA))-2)
		cCnpj       := 	Transform(alltrim(SA1->A1_CGC),cAPICTURE) 
		// SUBSTRING(SA1->A1_CGC, 1, 2) + '.' + SUBSTRING(SA1->A1_CGC, 3, 3) + '.' + SUBSTRING(SA1->A1_CGC, 6, 3) + '/' + SUBSTRING(SA1->A1_CGC, 9, 4) + '-' + SUBSTRING(SA1->A1_CGC, 13, 2)
	Endif
/*		MsgInfo("Conteudo : " + chr(13) + chr(10) +;
		" cCodigo	 :" + cCodigo	 + chr(13) + chr(10) +; 
		" cNome 	 :" + cNome 	 + chr(13) + chr(10) +; 
		" cEndereco	 :" + cEndereco	 + chr(13) + chr(10) +; 
		" cBairro	 :" + cBairro	 + chr(13) + chr(10) +; 
		" cCidade	 :" + cCidade	 + chr(13) + chr(10) +; 
		" cUF		 :" + cUF		 + chr(13) + chr(10) +; 
		" cCEP		 :" + cCEP		 + chr(13) + chr(10) +; 
		" cDescEnt	 :" + cDescEnt	 + chr(13) + chr(10) +; 
		" cTelefone  :" + cTelefone  + chr(13) + chr(10) +; 
		" cEmail     :" + cEmail     + chr(13) + chr(10) +; 
		" cNfiscal   :" + cNfiscal   + chr(13) + chr(10) +; 
		" cAPICTURE  :" + cAPICTURE   + chr(13) + chr(10) +; 
        " cCnpj      :" + cCnpj ,cCadastro)
  */      
cNomeWord	:=	""
cNomeWord	:= xCaminho + "\LC"+alltrim(cNfiscal)+".doc"
cNomePDF    := xCaminho + "\LC"+alltrim(cNfiscal)+".pdf" 
cNomePDF    := xCaminho + "\LC"+alltrim(cNfiscal)+".pdf" 
If !File(xWord + '\' + xMINUTA)
   	MsgInfo("Arquivo Modelo não localizado " + chr(13) + chr(10) + " Arq :" + xWord + '\' + xMINUTA ,cCadastro)
   	Return
Endif
if ! ExistDir(xCaminho)  
    nRet := MakeDir( xCaminho )
    if nRet != 0
        MsgInfo( "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
        Return
     endif
endif     
bOk := CpyS2T( xWord + '\' + xMINUTA, xCaminho, .F. )
// hWord := OLE_CreateLink('TMsOleWord97') //cria o link com o word
hWord := (execInClient(OLECREATELINK, {"TMSOLEWORD97"}))[1]
if hWord != "0"
	MsgStop("Não Está Ok a Conexao com MSOLE " + CRLF + " Retornou = " + hWord,"ATENCAO")
	Return
endif
//MsgStop("hWord = " + hWord ,"ATENCAO")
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
			While !Eof() .And. E1_PREFIXO+E1_NUM == cDupa
			    AADD(cVencto,{dtoc(SE1->E1_VENCTO),E1_VALOR})
				dbSkip()
			End
			if len(cVencto)>1
				wTEXTO:=""
				for kk:= 1 to len(cVencto)
					wTEXTO+=CRLF+cVencto[kk,1]+ " - R$ "+alltrim(Transform(cVencto[kk,2],"@EZ 9,999,999.99"))
				next 	 
 		        OLE_SetDocumentVar(hWord,'VENCTO',wTEXTO)
			else
				 OLE_SetDocumentVar(hWord,'VENCTO'	,cVencto[1,1])
			endif
			OLE_SetDocumentVar(hWord,'cDtemissao'	,cDtEmissao)
			OLE_SetDocumentVar(hWord,'NFISCAL1'	,cNfiscal)
			OLE_SetDocumentVar(hWord,'SERIENF1'	,cSerie)
			OLE_UpdateFields( hWord ) //faz o update dos campos

// OLE_SaveAsFile( hWord, cNomeWord,'','',.F.,oleWdFormatDocument )
//execInClient(OLESAVEASFILE, { hWord, cNomeWord,'','',.F.,oleWdFormatDocument} )
//Sleep(1000)
execInClient(OLESAVEASFILE, { hWord, cNomePDF, "", "", "0", WDFORMATPDF } )
Sleep(500)

// OLE_CloseFile(hWord)
// OLE_CloseLink( hWord, .F. )
// inverti o cima pelo de baixo - 01/02/18 - 15:15


     execInClient( OLECLOSEFILE, { hWord } )
     hWinWord := execInClient( OLECLOSELINK, { hWord, 1 } )

nRet := ShellExecute("open", cNomePDF, "", cDirP, 1)
 If nRet <= 32
     MsgStop("Não foi possível abrir o arquivo " +cNomePDF+ "!", "Atenção")
 EndIf
RestArea(aARea)                              
Return




