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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR600EXE  ºAutor  ³Eduardo Gomes Juniorº Data ³  19/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exemplo para preenchimento de variaveis e tabelas usando	  º±±
±±º          ³a integracao com o WORD.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ORCFAT()

	Local aArea			:= GetArea()						//Armazena area atual
	Local hWord         := Nil
	Local xWord 		:= GetMv("MV_PATWORD") 
	Local xORCA         := "ORCAMENTOM"+cFilAnt+".DOT"	//Objeto usado para preenchimento
	//Local xORCA       := "ORCAMENTOM.DOT"	//Objeto usado para preenchimento
	local hWinWord  	:= nil

	//  LOCAL DOS DOTS
	// E:\TOTVS\ERP\Protheus12\Protheus_Data\system\dots

	Local xCaminho      := GetMv("MV_PATTERM")
	Local xTxPis        := GetMv("MV_TXPIS")
	Local xTxCofins     := GetMv("MV_TXCOFIN")
	Local xTxICM        := GetMv("MV_ICMPAD")
	Local cProposta		:= Space(TamSX3("CJ_NUM")[1])	//Numero da proposta comercial 
	Local cDtEmissao	:= Space(TamSX3("CJ_EMISSAO")[1])	//Data de emissao
	Local cCodigo		:= Space(TamSX3("A1_COD")[1])		//Codigo da entidade (cliente ou prospect)
	Local cLoja			:= Space(TamSX3("A1_LOJA")[1])		//Loja 
	Local cNome 		:= Space(TamSX3("A1_NOME")[1])		//Nome
	Local cEndereco		:= Space(TamSX3("A1_END")[1])   	//Endereco
	Local cBairro		:= Space(TamSX3("A1_BAIRRO")[1])   //Bairro
	Local cCidade		:= Space(TamSX3("A1_MUN")[1])  	//Cidade
	Local cUF			:= Space(TamSX3("A1_ESTADO")[1])  	//Estado (UF)
	Local cTelefone     := Space(TamSX3("A1_TEL")[1])  	//Telefone 
	Local cEmail		:= Space(TamSX3("A1_EMAIL")[1])  	//Email
	Local cCNPJ			:= Space(TamSX3("A1_CGC")[1])  	//CNPJ
	Local cContato      := Space(30)
	Local cDirP         := xCaminho + "\"
	Local dValida       := SCJ->CJ_VALIDA
	Local _xLixo 		:=""
	Local cValida       := ""
	Local cObservacao   := ""
	Local nTotProsp		:= 0								//Total da proposta comercial
	Local nTotProdutos  := 0								//Total dos Produtos
	Local nICM          := 0								//Total de ICM
	Local nPIS          := 0								//Total de PIS
	Local nCOFINS       := 0								//Total de Cofins
	Local nI			:= 0                               	//Usado no laco do WHILE
	Local kk            := 0
	Local kkd           := 0
	Local aParc         := {}
	Local cEmpPublica   := ""
	Local cVendedor     := ""
	Local cEmailVend    := ""
	Local cTelVend      := ""
	Local cFrete        := ""
	Local nDespesa      := 0
	Local nRet          := 0
	private _e_saida      := .F.
										
	cProposta	:= SCJ->CJ_NUM
	cDescEnt	:= Space(30)
	cDtEmissao	:= Dtoc(SCJ->CJ_EMISSAO)
	cObservacao := SCJ->CJ_OBS
	cCondPagto  := POSICIONE("SE4",1,xfilial("SE4")+SCJ->CJ_CONDPAG,"E4_DESCRI")
	
	// usar DaySum(Data, nDias)
	cFrete      := Transform(SCJ->CJ_FRETE,"@EZ 999,999,999.99")
	nTotProsp   := SCJ->CJ_FRETE+SCJ->CJ_DESPESA
	nDespesa    := SCJ->CJ_DESPESA
	cCotacao    := SCJ->CJ_COTCLI
	//  MsgStop("Conteudo do xWord= " + xWord)
	//	MsgStop("Conteudo do xCaminho= " + xCaminho)

		dbSelectArea("SA1")       
		dbSetOrder(1)
		IF	dbSeek(xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA)
			cCodigo		:= SCJ->CJ_CLIENTE
			cLoja		:= SCJ->CJ_LOJA
			cNome 		:= A1_NOME
			cEndereco	:= A1_END
			cBairro		:= A1_BAIRRO
			cEmpPublica := A1_TPESSOA
			cCidade		:= A1_MUN
			cUF			:= A1_EST
			cDescEnt	:= A1_NREDUZ
			cTelefone   := "(" + A1_DDD +") " + A1_TEL
			cEmail      := A1_EMAIL
			cCNPJ	    := A1_CGC
		Endif
		dbSelectArea("SA3")       
		dbSetOrder(1)
		IF	dbSeek(xFilial("SA3")+SA1->A1_VEND)
			cVendedor := A3_NOME
			cTelVend := "(" + A3_DDDTEL + ") " + A3_TEL
			cEmailVend := A3_EMAIL
		endif

	cNomeWord	:=	""
	cNomeWord	:= xCaminho + "\Orcamento_"+cProposta+".doc"
	cNomePDF    := xCaminho + "\Orcamento_"+cProposta+".pdf" 

	If !File(xWord + '\' + xORCA)
		MsgInfo("Arquivo Modelo não localizado " + chr(13) + chr(10) + " Arq :" + xWord + '\' + xORCA ,cCadastro)
		Return
	Endif
	if ! ExistDir(xCaminho)  
		nRet := MakeDir( xCaminho )
		if nRet != 0
			MsgInfo( "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
			Return
		endif
	endif     
	bOk := CpyS2T( xWord + '\' + xORCA, xCaminho, .F. )
		DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 300,600 TITLE OemToAnsi('10/17 - Impressão Orçamento ' + cProposta ) PIXEL	// "Movimenta‡„o Banc ria"
		@ 003,005 Say OemToAnsi("Cliente : " + cNome ) Size 240,030
		@ 010,005 Say OemToAnsi("Contato : ") Size 070,030
		@ 010,040 Get cContato  Picture "@!" Size 140,030
		@ 020,005 Say OemToAnsi("Validade: ") Size 070,030
		@ 020,040 Get dValida  Picture "@E 99/99/99" Size 070,030
		@ 030,005 SAY  'Observação  ' OF _oPT00005 PIXEL SIZE 060,009
		@ 040,005 GET oMultiGet1 VAR cObservacao OF _oPT00005 MULTILINE SIZE 200,40 COLORS 0, 16777215 HSCROLL PIXEL
		@ 090,005 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
		@ 090,060 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
		Activate Dialog _oPT00005 CENTERED
		
		if _e_saida .or. cProposta = ""
	//       OLE_CloseFile( hWord )                                                                      
	//      OLE_CloseLink( hWord, .F. )
		return 
		endif
	//MsgStop("VaiPro  OLE_CreateLink ","ATENCAO" )




	hWord := OLE_CreateLink('TMsOleWord97') //cria o link com o word
	// hWord := OLE_CreateLink() //cria o link com o word
	//MsgStop("hWord Criado OLE_CreateLink ","ATENCAO" )
	if hWord != "0"
		MsgStop("Não Está Ok a Conexao com MSOLE " + CRLF + " Retornou = " + hWord,"ATENCAO")
		Return
	endif
	//MsgStop("hWord = " + hWord ,"ATENCAO")
	cValida := dtoc(dValida)
	OLE_NewFile( hWord, xCaminho + '\' + xORCA ) //indica que deve ser arquivo o .Dot da variavel cArquivo
	OLE_SetPropertie( hWord, oleWdVisible, .F. ) //indica que o word deve estar visivel
	OLE_SetProperty( hWord, oleWdWindowState, '1' )





	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variaveis do cabecalho - Variaveis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord,'cProposta'	,cProposta)
	OLE_SetDocumentVar(hWord,'cDtEmissao'	,cDtEmissao)
	OLE_SetDocumentVar(hWord,'cCodigo'		,cCodigo)
	OLE_SetDocumentVar(hWord,'cNome'		,cNome)
	OLE_SetDocumentVar(hWord,'cEndereco'	,cEndereco)
	OLE_SetDocumentVar(hWord,'cBairro'		,cBairro)
	OLE_SetDocumentVar(hWord,'cCidade'		,cCidade)
	OLE_SetDocumentVar(hWord,'cUF'			,cUF)
	OLE_SetDocumentVar(hWord,'cTelefone'	,cTelefone)
	OLE_SetDocumentVar(hWord,'cEmail'       ,cEmail)
	OLE_SetDocumentVar(hWord,'cCNPJ'       ,Transform( cCNPJ, "@R 99.999.999/9999-99" ))
	OLE_SetDocumentVar(hWord,'cVendedor'    ,cVendedor)
	OLE_SetDocumentVar(hWord,'cTelVend'     ,cTelVend)
	OLE_SetDocumentVar(hWord,'cEmailVend'   ,cEmailVend)
	OLE_SetDocumentVar(hWord,'cEmpCGC',Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" ))
	OLE_SetDocumentVar(hWord,'cCondPagto'   ,cCondPagto)
	OLE_SetDocumentVar(hWord,'cValida'      ,cValida)
	OLE_SetDocumentVar(hWord,'cFrete'   	,cFrete)
	OLE_SetDocumentVar(hWord,'cContato'     ,cContato)
	OLE_SetDocumentVar(hWord,'cCotacao'     ,cCotacao)
	OLE_SetDocumentVar(hWord,'cObservacao'  ,cObservacao)
	If cEmpAnt <> '03'
		OLE_SetDocumentVar(hWord,'cEmpPublica'  ,iif(alltrim(cEmpPublica)="EP","","* Faturamento Minimo R$ 350,00 e acima de R$ 1.500,00 não cobramos frete."))
	else
		OLE_SetDocumentVar(hWord,'cEmpPublica',"")
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variaveis do item - Tabela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SCK")
	DbSetOrder(1) 
	If DbSeek(xFilial("SCK")+cProposta)

		While SCK->(!Eof()) .and. xFilial("SCK")+ cProposta == SCK->(CK_FILIAL+CK_NUM)
			
			nI++

			OLE_SetDocumentVar(hWord,"cItem1"+Alltrim(str(nI))  ,iif(val(SCK->CK_ITPDCL)>0,strzero(val(SCK->CK_ITPDCL),3),strzero(val(SCK->CK_ITEM),3)))
			OLE_SetDocumentVar(hWord,"cCodProd1"+Alltrim(str(nI))  ,Alltrim(SCK->CK_PRODUTO) )
	//		OLE_SetDocumentVar(hWord,"cProd1"+Alltrim(str(nI))  ,Alltrim( Posicione("SB1",1,xFilial("SB1")+SCK->CK_PRODUTO,"B1_DESC") ) )
			_xLixo := Posicione("SB1",1,xFilial("SB1")+SCK->CK_PRODUTO,"B1_DESC")
			OLE_SetDocumentVar(hWord,"cProd1"+Alltrim(str(nI))  ,Alltrim( SCK->CK_DESCRI) )
			OLE_SetDocumentVar(hWord,"cMarc1"+Alltrim(str(nI))  ,Alltrim( Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC") ) )
			OLE_SetDocumentVar(hWord,"nQuant1"+Alltrim(str(nI)) ,alltrim(Transform(SCK->CK_QTDVEN,"@EZ 999,999")))
			OLE_SetDocumentVar(hWord,"nValUni1"+Alltrim(str(nI)),alltrim(Transform(SCK->CK_PRCVEN,"@EZ 999,999,999.99")))
			OLE_SetDocumentVar(hWord,"nTotal1"+Alltrim(str(nI)) ,Transform(SCK->CK_VALOR,"@EZ 999,999,999.99")) 
			OLE_SetDocumentVar(hWord,"cObs1"+Alltrim(str(nI)) ,iif(len(Alltrim(SCK->CK_OBS))>0,"Obs: " + Alltrim(SCK->CK_OBS),"")) 
			//********************************************************
			// Área de Verificações da TES para calculos de Impostos *
			// Por : Daniel Assis                                    * 
			//********************************************************
			temicm  := Posicione("SF4",1,xFilial("SF4")+SCK->CK_TES,"F4_ICM")
			nPIS    += ((SCK->CK_VALOR * xTxPis ) / 100)								//Total de PIS
			nCOFINS += 	((SCK->CK_VALOR * xTxCofins ) / 100)								//Total de Cofins
			if temicm = "S"
				nICM += ((SCK->CK_VALOR * xTxICM ) / 100)								//Total de ICM
			endif 
			// Totalizadores (nTotProsp já vem com o Frete.
			nTotProdutos += SCK->CK_VALOR
			nTotProsp += SCK->CK_VALOR

			dbSelectArea("SCK")
			dbSkip()

		Enddo
	
		aParc := Condicao(nTotProsp,SCJ->CJ_CONDPAG,,SCJ->CJ_EMISSAO)
		for kk := 1 to Len(aParc)
				kkd++
		//		OLE_SetDocumentVar(hWord,"cVecto1"+Alltrim(str(kk))  ,dtoc(aParc[kk,1]))
		//		OLE_SetDocumentVar(hWord,"cValor1"+Alltrim(str(kk))  ,Transform(aParc[kk,2],"@EZ 999,999,999.99"))
		next kk

		//	OLE_SetDocumentVar(hWord,'cUsuario',USRFULLNAME(SUBSTR(EMBARALHA(SCJ->CJ_USERLGI,1),3,6)))
		//	OLE_SetDocumentVar(hWord,'nPis',Transform(nPIS,"@EZ 999,999,999.99"))
		//	OLE_SetDocumentVar(hWord,'nCofins',Transform(nCOFINS,"@EZ 999,999,999.99"))
		//	OLE_SetDocumentVar(hWord,'nICM',Transform(nICM,"@EZ 999,999,999.99"))
			OLE_SetDocumentVar(hWord,'nDespesa',Transform(nDespesa,"@EZ 999,999,999.99"))
			OLE_SetDocumentVar(hWord,'nTotProsp',Transform(nTotProsp,"@EZ 999,999,999.99"))
			OLE_SetDocumentVar(hWord,'nTotProdutos',Transform(nTotProdutos,"@EZ 999,999,999.99"))
		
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
	// OLE_SaveAsFile( hWord, cNomeWord,'','',.F.,oleWdFormatDocument )
	execInClient(OLESAVEASFILE, { hWord, cNomeWord,'','',.F.,oleWdFormatDocument} )
	//Sleep(1000)
	//OLE_OpenFile( hWord, cNomeWord)
	Sleep(500)
	// OLE_SaveAsFile( hWord, cNomePDF,'','',.F.,oleWdFormatPDF )
	execInClient(OLESAVEASFILE, { hWord, cNomePDF, "", "", "0", WDFORMATPDF } )
	execInClient( OLECLOSEFILE, { hWord } )
	hWinWord := execInClient( OLECLOSELINK, { hWord, 1 } )
	nRet := ShellExecute("open", cNomePDF, "", cDirP, 1)
	//Se houver algum erro
	If nRet <= 32
		MsgStop("Não foi possível abrir o arquivo " +cNomePDF+ "!", "Atenção")
	EndIf


	RestArea(aARea)                              

Return

StatiC Function Fecha()
	_e_saida := .T.
	cProposta := ""
	//MsgStop("o _e_saida esta " + iif(_e_saida,"VERDADEIRO","FALSO"))
	Close(_oPT00005)
Return
