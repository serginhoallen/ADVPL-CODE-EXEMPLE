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

User Function ImpZC()

Local aArea			:= GetArea()						//Armazena area atual
Local hWord         := Nil
Local xWord 		:= GetMv("MV_PATWORD") 
Local xMINUTA       := "MINUTA.DOT"	//Objeto usado para preenchimento
Local xCaminho      := GetMv("MV_PATTERM")
Local xTxPis        := GetMv("MV_TXPIS")
Local xTxCofins     := GetMv("MV_TXCOFIN")
Local xTxICM        := GetMv("MV_ICMPAD")
Local cProposta		:= Space(TamSX3("ZC_NUMERO")[1])	//Numero da proposta comercial 
Local cDtEmissao	:= Space(TamSX3("ZC_EMISSAO")[1])	//Data de emissao
Local cCodigo		:= Space(TamSX3("A4_COD")[1])		//Codigo da entidade (cliente ou prospect)
Local cNome 		:= Space(TamSX3("A4_NOME")[1])		//Nome
Local cEndereco		:= Space(TamSX3("A4_END")[1])   	//Endereco
Local cBairro		:= Space(TamSX3("A4_BAIRRO")[1])   //Bairro
Local cCidade		:= Space(TamSX3("A4_MUN")[1])  	//Cidade
Local cUF			:= Space(TamSX3("A4_EST")[1])  	//Estado (UF)
Local cTelefone     := Space(TamSX3("A4_TEL")[1])  	//Telefone 
Local cEmail		:= Space(TamSX3("A4_EMAIL")[1])  	//Email
Local cCnpj			:= Space(TamSX3("A4_CGC")[1])  	//Email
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
                                    
cProposta	:= SZC->ZC_NUMERO
cDtEmissao	:= Dtoc(SZC->ZC_EMISSAO)
//  MsgStop("Conteudo do xWord= " + xWord)
//	MsgStop("Conteudo do xCaminho= " + xCaminho)
	dbSelectArea("SA4")       
	dbSetOrder(1)
	IF	dbSeek(xFilial("SA4")+SZC->ZC_TRANSP)
		cCodigo		:= SZC->ZC_TRANSP
		cNome 		:= A4_NOME
		cEndereco	:= A4_END
		cBairro		:= A4_BAIRRO
		cCidade		:= A4_MUN
		cUF			:= A4_EST
		cDescEnt	:= A4_NREDUZ
		cTelefone   := "(" + A4_DDD +") " + A4_TEL
		cEmail      := A4_EMAIL
		cCnpj       := A4_CGC
	Endif

cNomeWord	:=	""
cNomeWord	:= xCaminho + "\MinutaE_"+cProposta+".doc"
cNomePDF    := xCaminho + "\MinutaE_"+cProposta+".pdf" 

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
hWord := OLE_CreateLink('TMsOleWord97') //cria o link com o word
if hWord != "0"
	MsgStop("Não Está Ok a Conexao com MSOLE " + CRLF + " Retornou = " + hWord,"ATENCAO")
	Return
endif
//MsgStop("hWord = " + hWord ,"ATENCAO")
OLE_NewFile( hWord, xCaminho + '\' + xMINUTA ) //indica que deve ser arquivo o .Dot da variavel cArquivo
OLE_SetPropertie( hWord, oleWdVisible, .F. ) //indica que o word deve estar visivel
OLE_SetProperty( hWord, oleWdWindowState, '1' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis do cabecalho - Variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_SetDocumentVar(hWord,'cProposta'	,cProposta)
OLE_SetDocumentVar(hWord,'cDtEmissao'	,cDtEmissao)
//OLE_SetDocumentVar(hWord,'cCodigo'		,cCodigo)
OLE_SetDocumentVar(hWord,'cNome'		,cNome)
//OLE_SetDocumentVar(hWord,'cEndereco'	,cEndereco)
//OLE_SetDocumentVar(hWord,'cBairro'		,cBairro)
//OLE_SetDocumentVar(hWord,'cCidade'		,cCidade)
//OLE_SetDocumentVar(hWord,'cUF'			,cUF)
//OLE_SetDocumentVar(hWord,'cTelefone'	,cTelefone)
//OLE_SetDocumentVar(hWord,'cEmail'       ,cEmail)
OLE_SetDocumentVar(hWord,'cCnpj'       ,cCnpj)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis do item - Tabela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SZD")
DbSetOrder(1) 
If DbSeek(xFilial("SZD")+cProposta)

	While SZD->(!Eof()) .and. xFilial("SZD")+cProposta == SZD->(ZD_FILIAL+ZD_NUMERO)
		nI++
		OLE_SetDocumentVar(hWord,"cItem1"+Alltrim(str(nI))  ,iif(val(SZD->ZD_ITEM)>0,strzero(val(SZD->ZD_ITEM),3),strzero(val(SZD->ZD_ITEM),3)))
		OLE_SetDocumentVar(hWord,"cDocumento1"+Alltrim(str(nI))  ,Alltrim(SZD->ZD_DOC) )
//		OLE_SetDocumentVar(hWord,"cProd1"+Alltrim(str(nI))  ,Alltrim( Posicione("SB1",1,xFilial("SB1")+SZD->ZD_PRODUTO,"B1_DESC") ) )
		_xLixo := Posicione("SA1",1,xFilial("SA1")+SZD->ZD_CODCLI,"A1_NREDUZ")
		OLE_SetDocumentVar(hWord,"cSerie1"+Alltrim(str(nI))  ,Alltrim( SZD->ZD_SERIE) )
		OLE_SetDocumentVar(hWord,"cCliente1"+Alltrim(str(nI))  ,left(Alltrim( Posicione("SA1",1,xFilial("SA1")+SZD->ZD_CODCLI,"A1_NOME") ),48) )
		OLE_SetDocumentVar(hWord,"cCidade1"+Alltrim(str(nI)) ,alltrim(Posicione("SA1",1,xFilial("SA1")+SZD->ZD_CODCLI,"A1_MUN")))
		OLE_SetDocumentVar(hWord,"cUf1"+Alltrim(str(nI)),alltrim(Posicione("SA1",1,xFilial("SA1")+SZD->ZD_CODCLI,"A1_EST")))
		OLE_SetDocumentVar(hWord,"nVBruto1"+Alltrim(str(nI)) ,"R$ "+Transform(SZD->ZD_VALBRUT,"@EZ 9,999,999.99")) 
		OLE_SetDocumentVar(hWord,"nVolume1"+Alltrim(str(nI)) ,Transform(SZD->ZD_VOLUME,"@EZ 999")) 
		OLE_SetDocumentVar(hWord,"nPbruto1"+Alltrim(str(nI)) ,Transform(SZD->ZD_PBRUTO,"@EZ 9,999.999")+" kg") 
		//********************************************************
		// Área de Verificações da TES para calculos de Impostos *
		// Por : Daniel Assis                                    * 
		//********************************************************
		// Totalizadores (nTotProsp já vem com o Frete.
		nTotVbruto += SZD->ZD_VALBRUT
		nTotVolume += SZD->ZD_VOLUME
		nTotPbruto += SZD->ZD_PBRUTO

		dbSelectArea("SZD")
		dbSkip()

	Enddo
    OLE_SetDocumentVar(hWord,'nTotVBruto',Transform(nTotVbruto,"@EZ 999,999.99"))
	OLE_SetDocumentVar(hWord,'nTotVolume',Transform(nTotVolume,"@EZ 999"))
	OLE_SetDocumentVar(hWord,'nTotPbruto',Transform(nTotPbruto,"@EZ 999.999"))
	
Endif 

If nI > 0
	OLE_SetDocumentVar(hWord,"nItens_Proposta",alltrim(Str(nI))) //Nome do indicado da tabela no WORD
//	OLE_SetDocumentVar(hWord,"nDuplicata",alltrim(Str(kkd))) //Nome do indicado da tabela no WORD
    OLE_UpdateFields( hWord ) //faz o update dos campos
//	OLE_ExecuteMacro(hWord,"Parcela_Proposta") // Nome da macro usada para atualizar os itens	
	OLE_ExecuteMacro(hWord,"Itens_Proposta") // Nome da macro usada para atualizar os itens	
Endif
// OLE_SetDocumentVar(hWord, 'FAX_Emp'          , _cFaxEmp     ) //faz o de para da variavel do ADVPL para o campo do Word
// OLE_ExecuteMacro(hWord,"Produtos") //executa uma macro no word, geralmente utilizado quando tem tabelas no .DOT
// OLE_PrintFile( hWord, 'PART', 1, 1, 1) //imprime o documento
// OLE_CloseFile( hWord ) //fecha o arquivo do word
// OLE_CloseLink( hWord ) //fecha o link com o word
OLE_SaveAsFile( hWord, cNomeWord,'','',.F.,oleWdFormatDocument )
//Sleep(1000)
//OLE_OpenFile( hWord, cNomeWord)
Sleep(1000)
// OLE_SaveAsFile( hWord, cNomePDF,'','',.F.,oleWdFormatPDF )
execInClient(OLESAVEASFILE, { hWord, cNomePDF, "", "", "0", WDFORMATPDF } )
OLE_CloseFile( hWord )
OLE_CloseLink( hWord, .F. )
nRet := ShellExecute("open", cNomePDF, "", cDirP, 1)
 //Se houver algum erro
 If nRet <= 32
     MsgStop("Não foi possível abrir o arquivo " +cNomePDF+ "!", "Atenção")
 EndIf
RestArea(aARea)                              
Return

