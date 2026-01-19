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
/*/{Protheus.doc} DW_POTENC.
Relatório de pedidos Potencial.

@Author  Davidson Carvalho
@Since 	   08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	n/t
@obs.......
Especifico Diwibom.
// Atualizações por Iatan em 21/05/2022
/*/
//--------------------------------------------------------------------
User Function DW_POTENC()

	Local oPanelBkg
	Local oNewPag
	Local oStepWiz   := nil
	Local oDlg       := nil

	Private oTGet5

	Private cGet1      := Space(150) //"000001"
	Private cGet2      := Space(10) //"000010"
	Private cGet3      := Space(150) //"000001"
	Private cGet4      := Space(10) //"000010"
	Private ordem     //Iatan em 21/05/2022 - Armazena a ordenação selecionada
	Private dGet5      := Ctod("01/01/2000")
	Private dGet6      := Ctod("31/12/2099")
	Private lHasButton := .T.

	//-----------------------------------------------------------------------------------
	// Objeto para definição de tamanho e tipo de fontes.
	//-----------------------------------------------------------------------------------
	oFont  := TFont():New('Courier new', , -14, .T.)
	oFont1 := TFont():New('Courier new', , -12, .T.)


	DEFINE DIALOG oDlg TITLE "Impressão da relação de pedidos potencial." PIXEL
	oDlg:nWidth  := 600
	oDlg:nHeight := 625
	oPanelBkg    := tPanel()         :New(000, 000, "", oDlg, , , , , , 300, 300)
	oStepWiz     := FWWizardControl():New(oPanelBkg) //Instancia a classe FWWizard
	oStepWiz:ActiveUISteps()


	//---------------------------------------------------
	// Cria a Pagina 1
	//-----------------------------------------------
	oNewPag := oStepWiz:AddStep("1")
	//Altera a descrição do step
	oNewPag:SetStepDescription("Parâmetros ")
	//Define o bloco de construção
	oNewPag:SetConstruction({|Panel|cria_pg1(Panel)})
	//Define o bloco ao clicar no botão Próximo
	oNewPag:SetNextAction({||valida_dados()}) //chama a regua de processamento do relatório.
	//Define o bloco ao clicar no botão Cancelar
	oNewPag:SetCancelAction({||oDlg:End(), .T.})


	//---------------------------------------------------------------------------------
	// Cria a Pagina 2
	//------------------------------------------------------------------------------
	oNewPag := oStepWiz:AddStep("2", {|Panel|})
	//oNewPag := oStepWiz:AddStep("2", {|Panel|cria_pn3(Panel)})
	oNewPag:SetStepDescription("Impressão")
	oNewPag:SetNextAction({|| oDlg:End(), .T.})
	oNewPag:SetCancelAction({|| oDlg:End(), .T.})
	oNewPag:SetPrevAction({||.T.}) //se permite voltar ou não
	oNewPag:SetCancelWhen({||.F.})
	oStepWiz:Activate()
	ACTIVATE DIALOG oDlg CENTER
	oStepWiz:Destroy()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} cria_pg1
Cria a pagina 1 

@Author   Davidson Carvalho
@Since    08/02/2022
@Version 	12.1.33
@param   	n/t
@return  	Retorno da Static Function
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function cria_pg1(oPanel)

	Local oTGet0
	Local oTGet1
	Local oTGet2
	Local oTGet3
	Local oTGet4

	Local oTGet6
	Local oTGet7
	Local oTGet8
	Local oTGet9
	Local oTGet10
	Local oTGet11
	Local oTGet12
	Local oTGet13
	Local oTGet14
	Local oTGet15
	Local oTGet16
	Local oTGet17
	Local oTGet18
	Local oTGet19
	Local oTGet20
	Local oTGet21
	Local oTGet22
	Local oTGet23
	Local nLin := 50

	Local cTexto1 := "Esta rotina tem como objetivo imprimir o relatório de Pedidos Potencial. "
	Local cTexto2 := ""
	Local cTexto3 := "Preencha os parâmetros abaixo para realizar a impressão:"
    Local aOrdem  := {"1-Potencial","2-Grupo Econômico","3-Cidade","4-Rota"}

	//---------------------------------------------------------------------------------------------------------------
	// Informações gerais da rotina
	//---------------------------------------------------------------------------------------------------------------
	oTGet0  := TSay():New(014, 005, {||cTexto1}, oPanel, ,oFont , , , , .T., CLR_HRED, CLR_WHITE,500, 020)
	oTGet18 := TSay():New(034 ,040, {||cTexto2}, oPanel, ,oFont, , , , .T., CLR_BLACK, CLR_WHITE, 500, 020)
	oTGet19 := TSay():New(040 ,060, {||cTexto3}, oPanel, ,oFont1, , , , .T., CLR_BLACK, CLR_WHITE, 500, 008)

	//---------------------------------------------------------------------------------------------------------------
	// Rota Inicial e Rota final
    // Iatan em 21/05/2022 - Acrescentado intervalo de rota não sequencial separado por ";" Ex.: 012;015;088
	//---------------------------------------------------------------------------------------------------------------
	oTGet1 := TSay():New(nLin+014, 030, {||"Rota.:"}                            , oPanel,    ,    ,   , ,  , .T.     , CLR_HBLUE, CLR_WHITE, 050, 008)
	oTGet2 := TGet():New(nLin+013, 060, {| u | If( PCount() == 0, cGet1, setCampoA(u)/*cGet1 := u*/ )} , oPanel, 200, 008, ,, 0, 16777215,          , .F.      ,    , .T., , .F., , .F., .F., , .F., .F., "SA3", "cGet1", , , , lHasButton, .F.)
	//oTGet3:=TSay():New(nLin+024,040,{||Posicione("SA3",1,xFilial("SA3")+cGet1,"A3_NOME")},oPanel,,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

	//oTGet4 := TSay():New(nLin+014, 165, {||"Rota Final:"}                              , oPanel,    ,    ,   ,                                                             ,  , .T.     , CLR_HBLUE, CLR_WHITE, 050, 008)
	//oTGet5 := TGet():New(nLin+013, 193, {| u | If( PCount() == 0, cGet2, cGet2 := u ) }, oPanel, 050, 008, "", {|u| IIF(Val(cGet2) < Val(cGet1),.F.,fValidVendedor(cGet2))}, 0, 16777215,          , .F.      ,    , .T., , .F., , .F., .F., , .F., .F., "SA3", "cGet2", , , , lHasButton, .F.)
	//oTGet6 := TSay():New(nLin+024, 175, {||Posicione("SA3",1,xFilial("SA3")+cGet2,"A3_NOME")},oPanel,    ,    ,   , ,  , .T.     , CLR_HGRAY, CLR_WHITE, 100, 008)

	//oTGet20 := TSay():New(nLin+039, 030, {||"Rota Intervalada:"}                        , oPanel,    ,    ,   ,                                                             ,  , .T.     , CLR_HBLUE, CLR_WHITE, 050, 008)
	//oTGet21 := TGet():New(nLin+038, 075, {| u | If( PCount() == 0, cGet5, cGet5 := u ) }, oPanel, 160, 008, "",                                                             , 0, 16777215,          , .F.      ,    , .T., , .F., , .F., .F., , .F., .F.,      , "cGet5", , , , lHasButton, .F.)


	//--------------------------------------------------------------------------------------------------------------
	// Pedido Inicial e Pedido final
	//--------------------------------------------------------------------------------------------------------------
	oTGet7:=TSay():New(nLin+044,030,{||"Pedido.:"},oPanel,,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
	oTGet8:=TGet():New(nLin+043,060,{ | u | If( PCount() == 0, cGet3, setCampoB(u)/*cGet3 := u*/ ) },oPanel,200, 008, "",{|u| fValidPedido(cGet3)}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SC5","cGet3",,,,lHasButton,.F. )
	//oTGet9:=TSay():New(nLin+074,040,{||Posicione("SA1",1,xFilial("SA1")+Posicione("SC5",1,xFilial("SC5")+cGet3,"C5_CLIENTE")+Posicione("SC5",1,xFilial("SC5")+cGet3,"C5_LOJACLI"),"A1_NOME")},oPanel,,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

	//oTGet10:=TSay():New(nLin+064,165,{||"Pedido Final:"},oPanel,,,,,,.T.,CLR_HBLUE,CLR_WHITE,050,008)
	//oTGet11:=TGet():New(nLin+063,198,{ | u | If( PCount() == 0, cGet4, cGet4 := u ) },oPanel,050, 008, "",{|u| IIF(Val(cGet4) < Val(cGet3),.F.,fValidPedido(cGet4))}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SC5","cGet4",,,,lHasButton,.F. )
	//oTGet12:=TSay():New(nLin+074,175,{||Posicione("SA1",1,xFilial("SA1")+Posicione("SC5",1,xFilial("SC5")+cGet4,"C5_CLIENTE")+Posicione("SC5",1,xFilial("SC5")+cGet4,"C5_LOJACLI"),"A1_NOME")},oPanel,,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)


	//-----------------------------------------------------------------------------------
	// Emissão Inicial e Emissão final
	//-----------------------------------------------------------------------------------
	oTGet12:=TSay():New(nLin+074,030,{||"Emissão Inicial:"},oPanel,,,,,,.T.,CLR_BLACK,CLR_WHITE,050,008)
	oTGet13:=TGet():New(nLin+073,070,{ | u | If( PCount() == 0, dGet5, dGet5 := u ) },oPanel,050, 008, "@D",, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dGet5",,,,lHasButton )
	oTGet14:=TSay():New(nLin+083,035,{||DiaSemana(dGet5,15,1)},oPanel,,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

	oTGet15:=TSay():New(nLin+074,165,{||"Emissão Final:"},oPanel,,,,,,.T.,CLR_BLACK,CLR_WHITE,050,008)
	oTGet16:=TGet():New(nLin+073,203,{ | u | If( PCount() == 0, dGet6, dGet6 := u ) },oPanel,050, 008, "@D",{|u| IIF(dGet6 < dGet5,.F.,.T.)}, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dGet6",,,,lHasButton )
	oTGet17:=TSay():New(nLin+083,170,{||DiaSemana(dGet6,15,1)},oPanel,,,,,,.T.,CLR_HGRAY,CLR_WHITE,100,008)

	//-----------------------------------------------------------------------------------
	// Iatan em 21/05/2022 - Filtros de Ordenação
	//-----------------------------------------------------------------------------------
	oTGet22 := TSay():New(nLin+104, 030, {||"Ordenação:"}                        , oPanel,    ,    ,   ,                                                             ,  , .T.     , CLR_HBLUE, CLR_WHITE, 050, 008)
    oTGet23 := TComboBox():New(nLin+102, 070,{|u|if(PCount()>0,ordem:=u,ordem)}, aOrdem,100,20,oPanel,,,,,,.T.,,,,,,,,,)

Return


/*
	Iatan em 24/05/2022 - Criado com a finalidade de replicar a operação de um campo do tipo "Range"
*/
Static Function setCampoA(texto)

	IF !EMPTY(ALLTRIM(texto))
		IF !EMPTY(ALLTRIM(cGet1))
			IF ALLTRIM(texto) $ ALLTRIM(cGet1)
				Return
			ELSE
				cGet1 := ALLTRIM(cGet1)+';'+"'"+ALLTRIM(texto)+"'"
			ENDIF
		ELSE
			cGet1 := "'"+ALLTRIM(texto)+"'"
		ENDIF
	ENDIF

Return


/*
	Iatan em 24/05/2022 - Criado com a finalidade de replicar a operação de um campo do tipo "Range"
*/
Static Function setCampoB(texto)

	IF !EMPTY(ALLTRIM(texto))
		IF !EMPTY(ALLTRIM(cGet3))
			IF ALLTRIM(texto) $ ALLTRIM(cGet3)
				Return
			ELSE
				cGet3 := ALLTRIM(cGet3)+';'+"'"+ALLTRIM(texto)+"'"
			ENDIF
		ELSE
			cGet3 := "'"+ALLTRIM(texto)+"'"
		ENDIF
	ENDIF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} valida_dados
Realiza a validação dos campos após preenchimento do usuário.

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return 
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function valida_dados()

	Local lRet := .T.

	//-----------------------------------------------------------------------------------
	// Realiza a validação dos campos -> Get1,cGet2,cGet3,cGet4,dGet5,dGet6
	//-----------------------------------------------------------------------------------
	//MsgInfo("Cliente: " + cNome + chr(13)+chr(10) + "Fornecedor: " + cFornec)
	fPrepPrint()

Return (lRet)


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

	//Local lContinua := .T.

	/*
	If !Empty(cCodVendedor) .Or. "ZZZZZ" $ cCodVendedor
	
		lContinua := .F.
	EndIf

	dbSelectArea("SA3")
	SA3->(dbSetOrder(1))
	If !dbSeek(xFilial("SA3")+cCodVendedor)
	
		lExiste := .F.
	EndIf

	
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
/*/{Protheus.doc} fPrepPrint
Função responsável pelos ajustes iniciais do relatório.

@Author  Davidson Carvalho
@Since 	08/02/2022
@Version 	12.1.33
@param   	n/t
@return 
xxxxx
/*/
//-----------------------------------------------------------------------------------------------------------
Static Function fPrepPrint()

	Local aSaveArea :=  GetArea()

	Set Century On

	//-----------------------------------------------------------------------------------
	// Variaveis utilizadas no relatório
	//-----------------------------------------------------------------------------------
	Private lAdjustToLegacy := .T.
	Private lDisableSetup   := .T.
	Private cDirSpool       := GetMv("MV_RELT")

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
	Private nLin     := 100
	Private nMaxLin  := 2350
	Private nPagina  := 01
	Private nTLinhas := 3000
	Private nCol     := 50
	Private aDados   := {}

	//-----------------------------------------------------------------------------------
	// Variaveis do conteudo do relatório
	//-----------------------------------------------------------------------------------
	Private cTitulo := "Pedidos Potencial"
	Private oRel

	//-----------------------------------------------------------------------------------
	// Seleciona os registros conforme parametros definidos.
	//-----------------------------------------------------------------------------------
	aDados:= fBuscaDados()

	If Len (aDados) > 0

		Processa({|| fImpRel(),'Gerando...'},'Processando Relatório...')
	Else

		Msginfo("Não foram encontrados registros com os parametos informados!!!")
	EndIf

	RestArea(aSaveArea)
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
	oRel:SetResolution(72)
	oRel:SetLandscape()
	oRel:SetPaperSize(DMPAPER_A4)
	//oRel:SetMargin(00,00,00,00) // nLeft nTop nRight  nBottom
	oRel:cPathPDF := cDirSpool

	IncProc("Imprimindo: Selecionando os dados")

	//-----------------------------------------------------------------------------------
	// Montagem do cabeçalho do relatório.
	//-----------------------------------------------------------------------------------
	fImpCabec()

	//-----------------------------------------------------------------------------------
	// Impressão dos dados
	//-----------------------------------------------------------------------------------
	Processa({|| fImpDados()}, "imprimindo...")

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

	nLin := 50

	oRel:SayBitmap( nLin+10,nCol+10,xLogoEmp,450,180)

	/*
	If nLastKey==27
		dbClearFilter()
	Return
	Endif*/
	
	//-----------------------------------------------------------------------------------
	// Monta o bloco de exibição do cabeçalho de apresentação
	//-----------------------------------------------------------------------------------
	oRel:FillRect ( {nLin,nCol+467,nLin+200,nTLinhas}, oBrush1, "-2" )
	oRel:Say(nLin+125,nCol+1000,"Pedidos Potencial" ,oFont34n,,CLR_WHITE)	
	oRel:Say(nLin+170,nCol+1050,"Grupo de empresa: "+Alltrim(SM0->M0_NOME)+" / "+"Filial: "+Alltrim(SM0->M0_FILIAL) ,oFont12,,CLR_WHITE)
	oRel:Say(nLin+170,nCol+1550," - RDIWI001" ,oFont12,,CLR_WHITE)
	oRel:Say(nLin+170,nCol+2140,Dtoc(dGet5)+" até "+Dtoc(dGet6) ,oFont12,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2240,"Emissão" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2090,Day2Str(dDataBase)+' de '+ MesExtenso(dDataBase)+ ' de ' +Year2Str(dDataBase),oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2610,"Hora" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2600,Substr(Time(),1,5),oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2820,"Folha" ,oFont14n,,CLR_WHITE)
	oRel:Say(nLin+90,nCol+2840,Alltrim(Str(nPagina)),oFont16n,,CLR_WHITE)
    nPagina++
	nLin += 200

	//-----------------------------------------------------------------------------------
	// Monta o bloco do cabeçalho fixo.
	//-----------------------------------------------------------------------------------
	//oRel:Box(nLin,nCol,nLin+100,nTLinhas)
	oRel:FillRect ( {nLin, nCol, nLin+60, nTLinhas}, oBrush1, "-2" )
	oRel:Say(nLin+40,nCol+20,"Emissão",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+250,"Pedido",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+450,"Rota",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+630,"Cliente",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+900,"Nome/Razão Social:" ,oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+1450,"Quantidade",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+1750,"Grp.Econômico",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2220,"Município",oFont16n,,CLR_WHITE)
	oRel:Say(nLin+40,nCol+2750,"Potencial",oFont16n,,CLR_WHITE)


	oRel:Line( 2450, 00, 2450, 603,0, "-2" ) //limite final da pagina
	RestArea(aSaveArea)

Return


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

	Local aSaveArea  := GetArea()
   Local cNome      := ""
   Local cMunicipio := ""
   Local cPotencial := ""
   Local cGrpEcom   := ""
   Local cDesGrupo  := ""
   Local nCont      := 0

   For nCont := 1 to Len (aDados)
      
      IncProc("Imprimindo.. " + cValToChar(nCont) + " de " + cValToChar(Len (aDados)) +"     Pedido: " +cValToChar(aDados[nCont][2]))

      dbSelectArea('SA1')
      SA1->(dbSetOrder(1))
      If dbSeek(xFilial('SA1')+aDados[nCont][4]+aDados[nCont][5])

         cNome      := SA1->A1_NOME
         cMunicipio := SA1->A1_MUN
         cPotencial := SA1->A1_KNVPOTE
         cGrpEcom   := SA1->A1_CODECO
      EndIf

      dbSelectArea('SX5')
      SX5->(dbSetOrder(1))
      If dbSeek(xFilial('SX5')+"ZD"+cGrpEcom)

         cDesGrupo := SX5->X5_DESCRI
      EndIf

      oRel:Say(nLin+100,nCol+10,Dtoc(Stod(aDados[nCont][3])),oFont14)
      oRel:Say(nLin+100,nCol+250,aDados[nCont][2],oFont14)
      oRel:Say(nLin+100,nCol+450,Substr(aDados[nCont][1],1,15),oFont14)
      oRel:Say(nLin+100,nCol+630,aDados[nCont][4],oFont14)"
      oRel:Say(nLin+100,nCol+880,Substr(cNome,1,25),oFont14)
      oRel:Say(nLin+100,nCol+1510,Alltrim(Transform(fGetQtdPv(aDados[nCont][2],aDados[nCont][4],aDados[nCont][5]),"@E 9999")),oFont14)
      oRel:Say(nLin+100,nCol+1760,Substr(cDesGrupo,1,20),oFont14)
      oRel:Say(nLin+100,nCol+2200,Substr(cMunicipio,1,40),oFont14)
      oRel:Say(nLin+100,nCol+2755,Alltrim(cPotencial)+"-"+"Estrelas",oFont14)

      //-----------------------------------------------------------------------------------
      // Finaliza e inicia uma nova página
      //-----------------------------------------------------------------------------------
      If nLin >= nMaxLin

         fImpCabec()
      Endif

		nLin+= 50         
   Next nCont

   //-----------------------------------------------------------------------------------
   // Encerra a linha por rota e totaliza a quantidade dos pedidos
   //-----------------------------------------------------------------------------------
   oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
   nLin+=50

	RestArea(aSaveArea)
Return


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
	Local aRotaTemp   := {}
   Local cNomeVend   := ""
   Local cVendTmp    := ""
   Local cVendAnt    := ""
   Local cVendAtu    := ""
	Local nTotalRot   := 0
	Local nSomaRota   := 0
	Local nTotalGeral := 0
	Local nXi         := 0
	Local nYi         := 0
   Local nPì         := 0
   Local nPj         := 0
   Local nPL         := 0
   Local lFirst      := .T.

	//-----------------------------------------------------------------------------------
	// Finaliza e inicia uma nova página
	//-----------------------------------------------------------------------------------
	If nLin >= 2000 //2000

		fImpCabec()
	Endif

   //-----------------------------------------------------------------------------------
	// Percorre o array de pedidos e realiza a totalização geral
	//-----------------------------------------------------------------------------------
	For nPì := 1 To Len(aDados)
      
      nTotalGeral += fGetQtdPv(aDados[nPì][2],aDados[nPì][4],aDados[nPì][5])
   Next nPì

   //-----------------------------------------------------------------------------------
	// Percorre o array de pedidos e realiza a totalização por rota 
	//-----------------------------------------------------------------------------------
	For nPj  := 1 To Len(aDados)
               
      cVendAtu  := aDados[nPj][1]

      If cVendAtu <> cVendAnt
      
         For nPL  := 1 To Len(aDados)
         
            If aDados[nPL][1] == cVendAtu
               
               nTotalRot += fGetQtdPv(aDados[nPL][2],aDados[nPL][4],aDados[nPL][5])
            EndIf         
         Next nPL 
         //-----------------------------------------------------------------------------------
         // Armazena os valores para futura impressão.
         //-----------------------------------------------------------------------------------
         aadd(aRotas, {aDados[nPj][1], nTotalRot})      
      EndIf
      
      cVendAnt := aDados[nPj][1]
      nTotalRot := 0
   Next nPj
	
   //-----------------------------------------------------------------------------------
	// Realiza a impressão do totalizador geral
	//-----------------------------------------------------------------------------------
	nLin+=250

	oRel:Line(nLin+100,nCol,nLin+100,nTLinhas)
	nLin+=100
	oRel:Say(nLin+100,nCol+100,"Total Geral: ",oFont14n)
	oRel:Say(nLin+100,nCol+1510,Alltrim(Transform(nTotalGeral,"@E 9999")),oFont14n)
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

	//-----------------------------------------------------------------------------------
	// Realiza a impressão de acordo com a rota definida.
	//-----------------------------------------------------------------------------------
	For nXi := 1 to Len(aRotas)

		dbSelectArea('SA3')
      SA3->(dbSetOrder(1))
      If dbSeek(xFilial('SA3')+aRotas[nXi][1])

         cNomeVend := SA3->A3_NOME
      EndIf

      oRel:Say(nLin+100,nCol+200,aRotas[nXi][1],oFont14n)
		oRel:Say(nLin+100,nCol+300," - "+Alltrim(cNomeVend),oFont14n)
		oRel:Say(nLin+100,nCol+1100,+Alltrim(Transform(aRotas[nXi][2],"@E 9999")),oFont14n)
		nLin+=50

	Next nXi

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
Static Function fBuscaDados()

   Local cQuery    := ""
   Local aPedidos := {}
   Local filtOrdem := ""
   
    /*
        Iatan em 21/05/2022 - Incluído Ordenação e rota intervalada
        Para a Ordanação.: Rota >> Vendedor, Cidade >> Municipio, Grupo economico >> A1_CODECO, Potencial >> A1_KNVPOTE
		{"1-Potencial","2-Grupo Econômico","3-Cidade","4-Rota"}
    */

	IF SUBSTR(ordem, 1, 1) == '1' 
		filtOrdem := " ORDER BY A1_KNVPOTE "
	ELSEIF SUBSTR(ordem, 1, 1) == '2'
		filtOrdem := " ORDER BY A1_CODECO "
	ELSEIF SUBSTR(ordem, 1, 1) == '3'
		filtOrdem := " ORDER BY A1_MUN "
	ELSEIF SUBSTR(ordem, 1, 1) == '4'
		filtOrdem := " ORDER BY C5_VEND1 "
	ENDIF

	cQuery := " SELECT C5_VEND1,C5_NUM,C5_EMISSAO,C5_CLIENTE,C5_LOJACLI,C5_LIBEROK, A1_CODECO, A1_MUN, A1_KNVPOTE "
	cQuery += " FROM "+RetSqlName("SC5")+" SC5 INNER JOIN "+RetSqlName("SA1")+" SA1 ON SC5.D_E_L_E_T_ <> '*' AND SA1.D_E_L_E_T_ <> '*' AND C5_CLIENTE = A1_COD AND C5_LOJACLI = A1_LOJA"
	cQuery += " WHERE C5_FILIAL = '"+xFilial("SC5")+"' "

	IF !EMPTY(ALLTRIM(cGet1))
		cQuery += "AND C5_VEND1 IN " + FORMATIN(REPLACE(ALLTRIM(cGet1), "'",""), ";")
	ENDIF

	IF !EMPTY(ALLTRIM(cGet3))
		cQuery += "AND C5_NUM IN " + FORMATIN(REPLACE(ALLTRIM(cGet3), "'", ""), ";")
	ENDIF

	cQuery += " AND C5_EMISSAO BETWEEN '"+Dtos(dGet5)+"' AND '"+Dtos(dGet6)+"' "
	cQuery += " AND C5_LIBEROK = 'S' AND C5_NOTA = ' ' "
	cQuery += " GROUP BY C5_VEND1,C5_NUM,C5_EMISSAO,C5_CLIENTE,C5_LOJACLI,C5_LIBEROK, A1_CODECO, A1_MUN, A1_KNVPOTE"
	cQuery += filtOrdem

	fCloseArea("TMP")

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMP", .T., .T.)

   //-----------------------------------------------------------------------------------
	// Perccorre da tabela temporaria para pegar os pedidos listados.
	//-----------------------------------------------------------------------------------
	DbSelectArea("TMP")
	TMP->(DbGoTop())
	While TMP->(!Eof())
              
         //-----------------------------------------------------------------------------------
			// Armazena os valores para futura impressão.
			//-----------------------------------------------------------------------------------
			Aadd(aPedidos,{TMP->C5_VEND1,TMP->C5_NUM,TMP->C5_EMISSAO,TMP->C5_CLIENTE,TMP->C5_LOJACLI,TMP->C5_LIBEROK})

     dbSelectArea('TMP')
		TMP->(dbSkip())
	End

Return(aPedidos)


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
   Local cQuery    := ""
 
	//-----------------------------------------------------------------------------------
	// Posiciona na SC6 para totalizar os itens do pedido de vendas
	//-----------------------------------------------------------------------------------
	cQuery := "SELECT SUM(C6_QTDVEN) AS TOTAL FROM "+RetSqlName("SC6")+" "
	cQuery += "WHERE C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery += "AND C6_NUM = '"+cNum+"' "
	cQuery += "AND C6_CLI = '"+cCodCli+"' "
	cQuery += "AND C6_LOJA = '"+ClojaCli+"' "
	cQuery += "AND D_E_L_E_T_ <> '*' "

	fCloseArea("TC6")

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TC6", .T., .T.)

   DbSelectArea("TC6")     
	TC6->(DbGoTop())
	nQtdTotal := TC6->TOTAL
	
	RestArea(aSaveArea)
Return(nQtdTotal)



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
