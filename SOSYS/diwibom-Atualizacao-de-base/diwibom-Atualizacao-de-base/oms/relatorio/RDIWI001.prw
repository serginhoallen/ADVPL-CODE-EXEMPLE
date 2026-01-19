#INCLUDE 'Rwmake.ch'
#INCLUDE 'Colors.ch'
#INCLUDE 'Topconn.ch'
#INCLUDE 'Protheus.ch'
#INCLUDE 'Totvs.ch'
#INCLUDE "Tbiconn.ch"
#INCLUDE "Apwizard.ch"
#INCLUDE "Rptdef.ch"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "Prtopdef.ch"

#DEFINE _CRLF  CHR(13)+CHR(10)
#DEFINE TAB  Chr(09)

//-------------------------------------------------------------------
/*/{Protheus.doc} RDIWI001.
Relatório de pedidos Potencial.

@Author  Davidson Carvalho
@Since 	   08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	n/t
@obs.......
Especifico Diwibom.

/*/
//--------------------------------------------------------------------
User Function RDIWI001()

	Local aSaveArea  := GetArea()
	Local cTexto1    := ""
	Local cTexto2    := ""
	Local cTexto3    := ""
	Local cTexto4    := ""
	Local aTexto     := {}
	Local aTxtPre    := {}
	Local lHasButton := .T.
	Local cMsgErro   := "Erros encontrados durante a geração do relatório " +_CRLF + _CRLF

	Private oWizard
	Private cGet1        := Space(10) //"000001"
	Private cGet2        := Space(10) //"000010" 
	Private cGet3        := Space(10) //"000001"
	Private cGet4        := Space(10) //"000010"
	Private dGet5        := Date()//Ctod("08/02/2022")
	Private dGet6        := Date()//Ctod("08/02/2022")
	Private cTipo        := ""
	Private cErros       := ""
	Private cCamArq      := ""
	Private cCodVendedor := ""
	Private cNumPedido   := ""
	Private cMessage     := "Processo de impressão finalizado...!"
	Private lContinua    := .T.

	//-----------------------------------------------------------------------------------
	// Monta wizard com as perguntas necessárias
	//-----------------------------------------------------------------------------------
	aAdd(aTxtPre,"Impressão da relação de pedidos potencial.") //1
	aAdd(aTxtPre,"Atenção")                    //2
	aAdd(aTxtPre,"Informe os parametros para processamento.")//3
	aAdd(aTxtPre,"Finalização da impressão do relatório.")              //4

	cTexto1 := "Esta rotina tem como objetivo imprimir o relatório de "
	cTexto2 := "pedidos potencial."
	cTexto3 := ""
	cTexto4 := ""

	aAdd(aTexto,cTexto1+cTexto2+cTexto3+cTexto4)

	DEFINE WIZARD oWizard ;
		TITLE aTxtPre[1];
		HEADER aTxtPre[2];
		MESSAGE aTxtPre[1];
		TEXT aTexto[1] ;
	NEXT {|| .T.} ;
	FINISH {|| .F.} ;

	CREATE PANEL oWizard  ;
		HEADER aTxtPre[3] ;
		MESSAGE ""	;
		PANEL;
		BACK {|| .T.} ;
		NEXT {|| fPrepPrint(cGet1,cGet2,cGet3,cGet4,dGet5,dGet6)} ;
		FINISH {|| .T.} ;


//-----------------------------------------------------------------------------------
// Rota Inicial e Rota final
//-----------------------------------------------------------------------------------
TSay():New(014,030,{||"Rota Inicial:"},oWizard:oMPanel[2],,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
TGet():New(013,060,{ | u | If( PCount() == 0, cGet1, cGet1 := u ) },oWizard:oMPanel[2],050, 008, "",{|u| fValidVendedor(cGet1)}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SA3","cGet1",,,,lHasButton,.F. )
TSay():New(024,040,{||Posicione("SA3",1,xFilial("SA3")+cGet1,"A3_NOME")},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

TSay():New(014,165,{||"Rota Final:"},oWizard:oMPanel[2],,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
TGet():New(013,193,{ | u | If( PCount() == 0, cGet2, cGet2 := u ) },oWizard:oMPanel[2],050, 008, "",{|u| IIF(Val(cGet2) < Val(cGet1),.F.,fValidVendedor(cGet2))}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SA3","cGet2",,,,lHasButton,.F. )
TSay():New(024,175,{||Posicione("SA3",1,xFilial("SA3")+cGet2,"A3_NOME")},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)


//-----------------------------------------------------------------------------------
// Pedido Inicial e Pedido final
//-----------------------------------------------------------------------------------
TSay():New(054,030,{||"Pedido Inicial:"},oWizard:oMPanel[2],,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
TGet():New(053,065,{ | u | If( PCount() == 0, cGet3, cGet3 := u ) },oWizard:oMPanel[2],050, 008, "",{|u| fValidPedido(cGet3)}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SC5","cGet3",,,,lHasButton,.F. )
TSay():New(064,040,{||Posicione("SA1",1,xFilial("SA1")+Posicione("SC5",1,xFilial("SC5")+cGet3,"C5_CLIENTE")+Posicione("SC5",1,xFilial("SC5")+cGet3,"C5_LOJACLI"),"A1_NOME")},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

TSay():New(054,165,{||"Pedido Final:"},oWizard:oMPanel[2],,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
TGet():New(053,198,{ | u | If( PCount() == 0, cGet4, cGet4 := u ) },oWizard:oMPanel[2],050, 008, "",{|u| IIF(Val(cGet4) < Val(cGet3),.F.,fValidPedido(cGet4))}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SC5","cGet4",,,,lHasButton,.F. )
TSay():New(064,175,{||Posicione("SA1",1,xFilial("SA1")+Posicione("SC5",1,xFilial("SC5")+cGet4,"C5_CLIENTE")+Posicione("SC5",1,xFilial("SC5")+cGet4,"C5_LOJACLI"),"A1_NOME")},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

//-----------------------------------------------------------------------------------
// Emissão Inicial e Emissão final
//-----------------------------------------------------------------------------------
TSay():New(094,030,{||"Emissão Inicial:"},oWizard:oMPanel[2],,,,,,.T.,CLR_BLACK,CLR_WHITE,050,008)
TGet():New(093,070,{ | u | If( PCount() == 0, dGet5, dGet5 := u ) },oWizard:oMPanel[2],050, 008, "@D",, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dGet5",,,,lHasButton )
TSay():New(102,035,{||DiaSemana(dGet5,15,1)},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

TSay():New(094,165,{||"Emissão Final:"},oWizard:oMPanel[2],,,,,,.T.,CLR_BLACK,CLR_WHITE,050,008)
TGet():New(093,203,{ | u | If( PCount() == 0, dGet6, dGet6 := u ) },oWizard:oMPanel[2],050, 008, "@D",{|u| IIF(dGet6 < dGet5,.F.,.T.)}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dGet6",,,,lHasButton )
TSay():New(102,170,{||DiaSemana(dGet6,15,1)},oWizard:oMPanel[2],,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

CREATE PANEL oWizard  ;
	HEADER aTxtPre[4] ;
	MESSAGE ""	;
	BACK {|| .F.} ;
	FINISH {|| .T.} ;
	PANEL

@ 030,010 SAY cMessage SIZE 270,020 COLOR CLR_BLUE PIXEL OF oWizard:oMPanel[3]

ACTIVATE WIZARD oWizard CENTERED

If !Empty(AllTrim(cErros))

	cMsgErro += cErros

	Aviso("Erros de impressão",cMsgErro,{"Voltar"},3)
EndIf

RestArea(aSaveArea)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} fPrepPrint
Função responsável pelos ajustes iniciais do relatório

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return 
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fPrepPrint(cGet1,cGet2,cGet3,cGet4,dGet5,dGet6)

	Local aSaveArea :=  GetArea()

	Set Century On

	//-----------------------------------------------------------------------------------
	// Variaveis utilizadas no relatório
	//-----------------------------------------------------------------------------------
	Private lAdjustToLegacy := .T.
	Private lDisableSetup   := .T.
	Private cDirSpool	  	:= GetMv("MV_RELT")

	//-----------------------------------------------------------------------------------
	// Objeto para definição de tamanho e tipo de fontes.
	//-----------------------------------------------------------------------------------
	Private oFont02   := TFont():New("Arial"      , 02, 02, , .F., , , , .T., .F.)
	Private oFont06   := TFont():New("Arial"      , 06, 06, , .F., , , , .T., .F.)
	Private oFont06n  := TFont():New("Arial"      , 06, 06, , .T., , , , .T., .F.)
	Private oFont08C  := TFont():New("Courier New", 08, 08, , .F., , , , .T., .F.)
	Private oFont08CN := TFont():New("Courier New", 08, 08, , .T., , , , .T., .F.)
	Private oFont07   := TFont():New("Courier New", 07, 07, , .F., , , , .T., .F.)
	Private oFont07n  := TFont():New("Courier New", 07, 07, , .T., , , , .T., .F.)
	Private oFont07A  := TFont():New("Arial"      , 07, 07, , .F., , , , .T., .F.)
	Private oFont08   := TFont():New("Arial"      , 08, 08, , .F., , , , .T., .F.)
	Private oFont08n  := TFont():New("Arial"      , 08, 08, , .T., , , , .T., .F.)
	Private oFont09   := TFont():New("Arial"      , 09, 09, , .F., , , , .T., .F.)
	Private oFont09n  := TFont():New("Arial"      , 09, 09, , .T., , , , .T., .F.)
	Private oFont10   := TFont():New("Arial"      , 10, 10, , .F., , , , .T., .F.)
	Private oFont10n  := TFont():New("Arial"      , 10, 10, , .T., , , , .T., .F.)
	Private oFont11   := TFont():New("Arial"      , 11, 11, , .F., , , , .T., .F.)
	Private oFont11n  := TFont():New("Arial"      , 11, 11, , .T., , , , .T., .F.)
	Private oFont12   := TFont():New("Arial"      , 12, 12, , .F., , , , .T., .F.)
	Private oFont12n  := TFont():New("Arial"      , 12, 12, , .T., , , , .T., .F.)
	Private oFont13   := TFont():New("Arial"      , 13, 13, , .F., , , , .T., .F.)
	Private oFont13n  := TFont():New("Arial"      , 13, 13, , .T., , , , .T., .F.)
	Private oFont14   := TFont():New("Arial"      , 14, 14, , .F., , , , .T., .F.)
	Private oFont14n  := TFont():New("Arial"      , 14, 14, , .T., , , , .T., .F.)
	Private oFont16n  := TFont():New("Arial"      , 16, 16, , .T., , , , .T., .F.)
	Private oFont18n  := TFont():New("Arial"      , 18, 18, , .T., , , , .T., .F.)
	Private oFont22n  := TFont():New("Arial"      , 22, 22, , .T., , , , .T., .F.)
	Private oFont34n  := TFont():New("Arial"      , 34, 34, , .T., , , , .T., .F.)

	Private oBrush1 := TBrush():New( , CLR_GRAY)

	//-----------------------------------------------------------------------------------
	// Variaveis inicilizadas como contadores
	//-----------------------------------------------------------------------------------
	Private nLin	 := 100
	Private nMaxLin  := 3300
	Private nPagina  := 01
	Private nTLinhas := 3000
	Private nCol	 := 50

	//-----------------------------------------------------------------------------------
	// Variaveis do conteudo do relatório
	//-----------------------------------------------------------------------------------
	Private cTitulo := "Pedidos Potencial"
	Private oRel

	//-----------------------------------------------------------------------------------
	// Seleciona os registros conforme parametros definidos.
	//-----------------------------------------------------------------------------------
	fBuscaDados(cGet1,cGet2,cGet3,cGet4,dGet5,dGet6)
	DbSelectArea("TMP")
	TMP->(DbGoTop())
	If TMP->(!Eof())

		Processa({|| fImpRel(),'Gerando...'},'Processando Relatório...')

	Else
		Msginfo("Não foram encontrados registros com os parametos informados!!!")
	EndIf

	RestArea(aSaveArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} fBuscaDados.
Função responsavel por buscar os registros conforme 
parametro informado 

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fBuscaDados(cGet1,cGet2,cGet3,cGet4,dGet5,dGet6)

	Local cQuery    := ""

	cQuery := "SELECT C5_VEND1,C5_NUM,C5_EMISSAO,C5_CLIENTE,C5_LOJACLI FROM "+RetSqlName("SC5")+" "
	cQuery += "WHERE C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery += "AND C5_VEND1 BETWEEN '"+cGet1+"' AND '"+cGet2+"' "
	cQuery += "AND C5_NUM BETWEEN '"+cGet3+"' AND '"+cGet4+"' "
	cQuery += "AND C5_EMISSAO BETWEEN '"+Dtos(dGet5)+"' AND '"+Dtos(dGet6)+"' "
	cQuery += "AND D_E_L_E_T_ <> '*' "
	cQuery += "GROUP BY C5_VEND1,C5_NUM,C5_EMISSAO,C5_CLIENTE,C5_LOJACLI "
	cQuery += "ORDER BY C5_VEND1"

	fCloseArea("TMP")

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMP", .T., .T.)

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} fImpRel.
Função responsável pela exbição dos registros em tela.

@Author   Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fImpRel()

	Local aSaveArea := GetArea()
	cDirSpool       := "" //"C:\TESTE\"
	ProcRegua(8)
	IncProc("Preparando a impressão...")

	//-----------------------------------------------------------------------------------
	// Formato de impressão do relatório
	//-----------------------------------------------------------------------------------
	oRel := FWMSPrinter():New("Pedidos_Potencial",IMP_PDF,lAdjustToLegacy,cDirSpool,lDisableSetup)
	oRel:SetLandscape()
	oRel:SetPaperSize(9)
	oRel:cPathPDF := cDirSpool

	IncProc("Imprimindo: Selecionando os dados")

	//-----------------------------------------------------------------------------------
	// Montagem do cabeçalho do relatório.
	//-----------------------------------------------------------------------------------
	fImpCabec()

	//-----------------------------------------------------------------------------------
	// Impressão dos dados
	//-----------------------------------------------------------------------------------
	fImpDados()

	//-----------------------------------------------------------------------------------
	// Totalizador geral de pedidos de venda por rota
	//-----------------------------------------------------------------------------------
	fTotalizaRota()

	oRel:Setup()
	//oRel:Preview()
	oRel:Print()
	//FreeObj(oRel)

	RestArea(aSaveArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} fImpCabec.
Função responsável pela impressão do cabeçalho

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 12.1.33
@param   	n/t
@return  	
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fImpCabec()

	Local aSaveArea := GetArea()
	Local xLogoEmp  := GetSrvProfString( 'Startpath' , '' ) + 'LGMID01' + '.PNG'

	IncProc("Imprimindo: ")

	//-----------------------------------------------------------------------------------
	// Finaliza e inicia uma nova página
	//-----------------------------------------------------------------------------------
	oRel:EndPage()
	oRel:StartPage()

	nLin := 100

	oRel:SayBitmap( nLin+10,nCol+10,xLogoEmp,450,180)

	//-----------------------------------------------------------------------------------
	// Monta o bloco de exibição do cabeçalho de apresentação
	//-----------------------------------------------------------------------------------
	oRel:FillRect ( {nLin,nCol+467,nLin+200,nTLinhas}, oBrush1, "-2" )
	oRel:Say(nLin+125,nCol+1000,"Pedidos Potencial" ,oFont34n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2240,"Emissão" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2090,Day2Str(dDataBase)+' de '+ MesExtenso(dDataBase)+ ' de ' +Year2Str(dDataBase),oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2610,"Hora" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2600,Substr(Time(),1,5),oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2820,"Folha" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2840,Alltrim(Str(nPagina)),oFont16n,,CLR_WHITE)
	nLin += 200

	//-----------------------------------------------------------------------------------
	// Monta o bloco do cabeçalho fixo.
	//-----------------------------------------------------------------------------------
	//oRel:Box(nLin,nCol,nLin+100,nTLinhas)
	oRel:FillRect ( {nLin, nCol, nLin+60, nTLinhas}, oBrush1, "-2" )
	oRel:Say(nLin+40,nCol+20,"Emissão",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+250,"Pedido",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+500,"Rota",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+750,"Cliente",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+1000,"Nome/Razão Social:" ,oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+1500,"Quantidade",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+1850,"Grp.Econômico",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2400,"Município",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2750,"Potencial",oFont16n,,CLR_WHITE)

	RestArea(aSaveArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} fValidVendedor
Função responsável por validar o código do vendedor.

@Author   Davidson Carvalho
@Since    08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retorno da Static Function
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fValidVendedor(cCodVendedor)

	Local aSaveArea := GetArea()
	Local lRet      := .T.
	Local lContinua := .T.
	/*
	If cCodVendedor  "" .And. 
		
		lContinua := .F.
	EndIf 

	dbSelectArea("SA3")
	SA3->(dbSetOrder(1))
	If !dbSeek(xFilial("SA3")+cCodVendedor)

		MsgAlert("Rota inválida!!!!","Atenção!!")
		lRet := .F.
	EndIf
	*/
	RestArea(aSaveArea)

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} fValidPedido
Função responsável por validar o código do pedido de vendas.

@Author   Davidson Carvalho
@Since    08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retorno da Static Function
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fValidPedido(cNumPedido)

	Local aSaveArea := GetArea()
	Local lRet      := .T.

/*
	dbSelectArea("SC5")
	SC5->(dbSetOrder(1))
	If !dbSeek(xFilial("SC5")+cNumPedido)

		MsgAlert("Pedido inválido!!!!","Atenção!!")
		lRet := .F.
	EndIf
	*/
	RestArea(aSaveArea)

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} fImpDados()
Função responsável pela impressão dos registros

@Author   Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retorno da Static Function
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fImpDados()

	Local aSaveArea := GetArea()
	Local cVendAtu  := ""

	DbSelectArea("TMP")
	TMP->(DbGoTop())

	cVendAtu := TMP->C5_VEND1
	While TMP->(!Eof())

		While TMP->C5_VEND1 == cVendAtu

			oRel:Say(nLin+100,nCol+10,Dtoc(Stod(TMP->C5_EMISSAO)),oFont14n)
			oRel:Say(nLin+100,nCol+250,TMP->C5_NUM,oFont14n)
			oRel:Say(nLin+100,nCol+400,Substr(Posicione("SA3",1,xFilial("SA3")+TMP->C5_VEND1,"A3_NOME"),1,15),oFont14n)
			oRel:Say(nLin+100,nCol+750,TMP->C5_CLIENTE,oFont14n)"
			oRel:Say(nLin+100,nCol+1000,Substr(Posicione("SA1",1,xFilial("SA1")+TMP->C5_CLIENTE+TMP->C5_LOJACLI,"A1_NOME"),1,20),oFont14n)
			oRel:Say(nLin+100,nCol+1555,Alltrim(Transform(fGetQtdPv(TMP->C5_NUM,TMP->C5_CLIENTE,TMP->C5_LOJACLI),"@E 9999")),oFont14n)
			oRel:Say(nLin+100,nCol+1730,Substr(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZD"+Posicione('SA1',1,xFilial('SA1')+TMP->C5_CLIENTE+TMP->C5_LOJACLI,"A1_CODECO"),"X5_DESCRI")),1,30),oFont14n)
			oRel:Say(nLin+100,nCol+2400,Substr(Posicione('SA1',1,xFilial('SA1')+TMP->C5_CLIENTE+TMP->C5_LOJACLI,"A1_MUN"),1,20),oFont14n)
			oRel:Say(nLin+100,nCol+2755,Alltrim(Posicione('SA1',1,xFilial('SA1')+TMP->C5_CLIENTE+TMP->C5_LOJACLI,"A1_KNVPOTE"))+"-"+"Estrelas",oFont14n)

			nLin+=50
			TMP->(dbSkip())
		End

		//-----------------------------------------------------------------------------------
		// Encerra a linha por rota e totaliza a quantidade dos pedidos
		//-----------------------------------------------------------------------------------
		oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
		nLin+=50

		//-----------------------------------------------------------------------------------
		// Troca a rota atualizando a variavel
		//-----------------------------------------------------------------------------------
		cVendAtu := TMP->C5_VEND1

	End
	RestArea(aSaveArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} fGetQtdPv.
Função responsável por retornar a quantidade total do pedido de vendas
@Author   Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retonar a quantidade total do pedido de vendas.
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fGetQtdPv(cNum,cCodCli,ClojaCli)

	Local aSaveArea := GetArea()
	Local nQtdTotal := 0


	//-----------------------------------------------------------------------------------
	// Posiciona na SC6 para totalizar os itens do pedido de vendas
	//-----------------------------------------------------------------------------------
	dbSelectArea('SC6')
	SC6->(dbSetOrder(1))
	If dbSeek(xFilial('SC6')+cNum)

		While ! SC6->(Eof())

			If SC6->C6_NUM == cNum .And. SC6->C6_CLI == cCodCli;
					.And. SC6->C6_LOJA == ClojaCli

				nQtdTotal +=SC6->C6_QTDVEN
			EndIf

			dbSelectArea('SC6')
			SC6->(dbSkip())
		End
	EndIf

	RestArea(aSaveArea)
Return(nQtdTotal)



//-------------------------------------------------------------------
/*/{Protheus.doc} fTotalizaRota.
Função responsável por totalizar os pedidos por rota.

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retorno da Static Function
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fTotalizaRota()

	Local aSaveArea   := GetArea()
	Local aRotas      := {}
	Local cNum        := TMP->C5_NUM
	Local cCodCli     := TMP->C5_CLIENTE
	Local cLojaCli    := TMP->C5_LOJACLI
	Local nTotalRot   := 0
	Local nTotalGeral := 0
	Local nXi         := 0

	//-----------------------------------------------------------------------------------
	// Perccorre da tabela temporaria para pegar os pedidos listados.
	//-----------------------------------------------------------------------------------
	DbSelectArea("TMP")
	TMP->(DbGoTop())
	While TMP->(!Eof())

		cNum     := TMP->C5_NUM
		cCodCli  := TMP->C5_CLIENTE
		cLojaCli := TMP->C5_LOJACLI

		//-----------------------------------------------------------------------------------
		// Posiciona nos itens do pedido para totalizar os itens do pedido de vendas
		//-----------------------------------------------------------------------------------
		dbSelectArea('SC6')
		SC6->(dbSetOrder(1))
		If dbSeek(xFilial('SC6')+cNum)

			While ! SC6->(Eof()) .And. SC6->C6_CLI == cCodCli .And. SC6->C6_LOJA == cLojaCli

				nTotalGeral += SC6->C6_QTDVEN

				dbSelectArea('SC6')
				SC6->(dbSkip())
			End
		EndIf

		dbSelectArea('TMP')
		TMP->(dbSkip())
	End


	//-----------------------------------------------------------------------------------
	// Totaliza as quantidades por rota
	//-----------------------------------------------------------------------------------
	DbSelectArea("TMP")
	TMP->(DbGoTop())

	cVendRota := TMP->C5_VEND1
	While TMP->(!Eof())

		cNum      := TMP->C5_NUM
		cCodCli   := TMP->C5_CLIENTE
		cLojaCli  := TMP->C5_LOJACLI

		//-----------------------------------------------------------------------------------
		// Posiciona nos itens do pedido para totalizar os itens do pedido de vendas por rota
		//-----------------------------------------------------------------------------------
		If  TMP->C5_VEND1 == cVendRota

			dbSelectArea('SC6')
			SC6->(dbSetOrder(1))
			If dbSeek(xFilial('SC6')+cNum)

				While ! SC6->(Eof()) .And. SC6->C6_CLI == cCodCli .And. SC6->C6_LOJA == cLojaCli

					nTotalRot += SC6->C6_QTDVEN

					dbSelectArea('SC6')
					SC6->(dbSkip())
				End
			EndIf
		EndIf

		//-----------------------------------------------------------------------------------
		// Armazena os valores para futura impressão.
		//-----------------------------------------------------------------------------------
		Aadd(aRotas,{cVendRota,nTotalRot})

		dbSelectArea('TMP')
		TMP->(dbSkip())

		//-----------------------------------------------------------------------------------
		// Troca a rota atualizando a variavel
		//-----------------------------------------------------------------------------------
		cVendRota := TMP->C5_VEND1
		nTotalRot := 0
	End

	//-----------------------------------------------------------------------------------
	// Realiza a impressão do totalizador geral
	//-----------------------------------------------------------------------------------
	nLin+=250
	oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
	nLin+=100
	oRel:Say(nLin+100,nCol+100,"Total Geral: ",oFont14n)
	oRel:Say(nLin+100,nCol+1545,Alltrim(Transform(nTotalGeral,"@E 9999")),oFont14n)
	nLin+=50
	oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)

	//-----------------------------------------------------------------------------------
	// Realiza a impressão do totalizador por rota
	//-----------------------------------------------------------------------------------
	nLin+=50
	//oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
	//nLin+=100
	oRel:Say(nLin+100,nCol+100,"Total por Rota: ",oFont14n)
	nLin+=100
	oRel:Say(nLin+100,nCol+500,"Rota ",oFont14n)
	oRel:Say(nLin+100,nCol+1050,"Quantidade ",oFont14n)
	nLin+=50
	//oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
	
	For nXi := 1 to Len(aRotas)

		oRel:Say(nLin+100,nCol+200,aRotas[nXi][1],oFont14n)	
		oRel:Say(nLin+100,nCol+300," - "+Alltrim(Posicione('SA3',1,xFilial('SA3')+aRotas[nXi][1],"A3_NOME")),oFont14n)
		oRel:Say(nLin+100,nCol+1100,+Alltrim(Transform(aRotas[nXi][2],"@E 9999")),oFont14n)
		nLin+=50
	Next nXi

	RestArea(aSaveArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} fCloseArea.
Funcao para verificar se existe tabela e exclui-la

@Author   Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fCloseArea(pParTabe)

	If (Select(pParTabe)!= 0)
		dbSelectArea(pParTabe)

		dbCloseArea()
		If File(pParTabe+GetDBExtension())
			FErase(pParTabe+GetDBExtension())
		EndIf
	EndIf
Return



