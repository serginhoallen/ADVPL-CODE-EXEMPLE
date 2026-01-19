#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FILEIO.CH'
	#INCLUDE "FWBROWSE.CH"
	#INCLUDE 'FONT.CH'
	#INCLUDE 'COLORS.CH'
	#include 'topconn.ch'
	#include 'parmtype.ch'
	#DEFINE cUrl1 "api/latest/worklog/updated?since="          // Lista WorklogID´1   Retorna Array com lista
// Propria API do Plugin do TEMPO , lista até 1000 Id a partir de uma data.
	#DEFINE cUrl2 "tempo-timesheets/4/worklogs/%IDWORKLOG%"    //  ex: worklogs/659040  + o numero do WORKLOGID
// Propria API do Plugin do TEMPO - Consulta ID
	#DEFINE cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber"
	#DEFINE cUrl4 "api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%"
// Propria API do Plugin do TEMPO - Consulta ID
// Maioria dos dados necessários para tabela SZ8.
	#DEFINE cUrl5 "tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)
	#DEFINE cUrl6 "tempo-timesheets/4/worklogs/search"   // Lista WorkLog por data de Criação.
// Definições de Tipos de mensagem

/*/{Protheus.doc} 
Painel de solcita??o de coleta para o WMS SPARK 
@type function
@version 1.0
@author Carlos Galimberti
@since 20/09/2020
@return return_type, nulo
/*/

User Function JIRAMON()

	Local bKeyF12
	// Declaracoes Local para FWmBrowse E FWLayer
	Local aCoors := FWGetDialogSize( oMainWnd )
	Local oPanel     as object
	Local oLayer := FWLayer():new() as Object
	Local nPos       as numeric
	Local bFilterOri as array
	Local aIndex     as array

	//Quando ? selecionada uma view com um filtro relacional (acessa outra tabela), o filtro anterior n?o ? removido. Desta forma, caso seja selecionada uma View relacional primeiro remove a view anterior antes de aplicar
	Local lAtuView := .T., bAtuView := {|| If(lAtuView .And. ValType(oBrwJira:oBrowseUI:oViewWidget:getviewactive()) == "O" .And. aScan(aViewsRelacionais, (cId:= oBrwJira:oBrowseUI:oViewWidget:getviewactive():cId)) > 0, (lAtuView := .F., oBrwJira:oBrowseUI:oViewWidget:selectview("FWNOVIEW"), oBrwJira:oBrowseUI:oViewWidget:selectview(cID), lAtuView := .T.), Nil) }

	Private cQry as string
	Private cQryNE as string
	cQryNE

	Private aViewsRelacionais as array
	Private oMarca := AF900Mark():New() as Object
	Private oBrwJira as object
	Private bTotaliza := {|| MsAguarde({|| Totaliza() }, "totalizando....") } //"Totalizando parcelas"
	Private oColumn    as object
	Private oColStat   as Object
	Private aMarcados  as array
	Private aSZ8Locks  as array
	Private aCmpZ8     as array
	Private cQrCmpZ8   as string
	Private cNmCmpZ8   as strin
	Private cQuery     as string

	Private oDlg       as object

	//Objetos dos totalizadores (devem ser private para atualiza??o posterior)
	Private oTotVol   as object
	Private oTotPes   as object
	Private oTotItens as object

	//Vari?veis com os valores a serem exibidos nos totalizadores (devem ser private para atualiza??o posterior)

	Private nTotVol    as numeric
	Private nTotPes    as numeric
	Private nTotItens  as numeric

    /*
        Bloco que define a query para mostrar os pedidos dispon?veis para coleta.
    */
	Private cQryAlias                     as string

	nTotVol    := 0
	nTotPes    := 0
	nTotItens  := 0

	Private aSZ8Locks  := {}
	Private aMatriz := {}

	cQryAlias  := GetNextAlias()

    // #################################################################################################
	// ####  CAMPOS DA TABELA  BASE  PARA MONTAGEM DOS CMPOS DA QUERY QUEM SERA O BROWSER PRINCIPAL ####
	// #################################################################################################
    // #################################################################################################
	// ####  CAMPOS DA TABELA  BASE  PARA MONTAGEM DOS CMPOS DA QUERY QUEM SERA O BROWSER PRINCIPAL ####
	cQrCmpZ8 := "Z8_WORKLOG;Z8_PRODUTO;Z8_CONTRAT;Z8_REVISA;Z8_EC09;Z8_ROLE;ROUND(Z8_HORAS,2);Z8_CC;Z8_CLASSE;Z8_ITEM;Z8_CATCODE;Z8_EC05;Z8_EC06;Z8_EC07;Z8_EC08;Z8_EC10;Z8_DATA;Z8_DTINI;Z8_DTFIM;Z8_ONCALL;SZ8.R_E_C_N_O_;Z8_CLIENTE;Z8_LOJA;Z8_PROMED;Z8_HRSMED;Z8_CLORCD;Z8_CLORCC;Z8_OPERD;Z8_OPERC;Z8_UNIDORC;Z8_HRSOVER"
	// #### ALIAS DOS CAMPOS NA QUERY , QUANDO == NAO USA ALIAS                                     ####
	cNmCmpZ8 := "Z8_WORKLOG;Z8_PRODUTO;Z8_CONTRAT;Z8_REVISA;Z8_EC09;Z8_ROLE;Z8_HORAS         ;Z8_CC;Z8_CLASSE;Z8_ITEM;Z8_CATCODE;Z8_EC05;Z8_EC06;Z8_EC07;Z8_EC08;Z8_EC10;Z8_DATA;Z8_DTINI;Z8_DTFIM;Z8_ONCALL;SZ8REC        ;Z8_CLIENTE;Z8_LOJA;Z8_PROMED;Z8_HRSMED;Z8_CLORCD;Z8_CLORCC;Z8_OPERD;Z8_OPERC;Z8_UNIDORC;Z8_HRSOVER"
	// #################################################################################################
	
	// ##############################################################
	// #### GERA AS 2 ARRAYS, CAMPO E ALISES                     ####
	// ##############################################################
	aZ8FQry :=Strtokarr2(cQrCmpZ8,';',.T.)
	aZ8TQry :=Strtokarr2(cNmCmpZ8,';',.T.) 
	// ##############################################################

	// ############################################################################
	// #### CRIA ARRAY MATRIZ E COM AEVAL CONCATENA A LISTA DE CAMPOS DA QUERY #### 
	// ####EM VARIAVEL TEXTO PARA USO DA CRIACAO DA QUERY                      #### 
	// ############################################################################
	cQry := ""
	For nCount := 1 To len(aZ8FQry)
		AAdd( aMatriz,{aZ8FQry[nCount],iif(alltrim(aZ8FQry[nCount]) == alltrim(aZ8TQry[nCount]),'',alltrim(aZ8TQry[nCount]))})
    	cQry +=aMatriz[nCount,1] + ' ' + aMatriz[nCount,2]+ ', '
	Next nCount
	cQry := alltrim(cQry)
	if right(cQry,1) == ','
		cQry := left(cQry,(len(cQry)-1))
	endif
//#############################################################################

// ### BLOCO QUERY PARA FILTRAR NAO INTEGRADOS ####  
	cQryNE := " AND NOT EXISTS (
	cQryNE += " SELECT R_E_C_N_O_ RECSZ2,'01' EMPRESA "
	cQryNE += " FROM  SZ2010  SZ21 "
	cQryNE += " WHERE SZ21.Z2_WORKLOG = SZ8.Z8_WORKLOG AND SZ21.D_E_L_E_T_<>'*' "
	cQryNE += " UNION "
	cQryNE += " SELECT R_E_C_N_O_ RECSZ2,'02' EMPRESA "
	cQryNE += " FROM  SZ2020 SZ22 "
	cQryNE += " WHERE SZ22.Z2_WORKLOG = SZ8.Z8_WORKLOG AND SZ22.D_E_L_E_T_<>'*' "
	cQryNE += " UNION "
	cQryNE += " SELECT R_E_C_N_O_ RECSZ2,'05' EMPRESA "
	cQryNE += " FROM  SZ2050 SZ25 "
	cQryNE += " WHERE SZ25.Z2_WORKLOG = SZ8.Z8_WORKLOG AND SZ25.D_E_L_E_T_<>'*' )"


// #### BASE INICIAL  - MONTANDO A QUERY 
	cQuery := " SELECT " + cQry
	cQuery += " FROM " + RetSqlName("SZ8") + " SZ8 " + CRLF
	cQuery += " WHERE SZ8.Z8_FILIAL  = '" + xFilial("SZ8") + "' " + CRLF


	//     cQuery += "   AND SZ8.Z8_CLIENTE = '" + _cClient + "' " + CRLF
	//     cQuery += "   AND SZ8.Z8_LOJA    = '" + _cLoja + "' " + CRLF
	//     cQuery += "   AND SZ8.Z8_EC10    = '" + _cAccoutID + "' " + CRLF
	//     cQuery += "   AND SZ8.Z8_MEDICAO = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
	//     cQuery += "   AND SZ8.Z8_PEDIDO  = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
	//     cQuery += "   AND SZ8.Z8_GERAME ='1' " + CRLF	// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
	//     cQuery += "   AND SZ8.Z8_PROMED <> ' ' " + CRLF	// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
	//     cQuery += "   AND Z8_CONTRAT<>''" + CRLF	// MANOEL 10/10
	//	   cQuery += "   AND Z8_DATA BETWEEN '"+dTos(dDtaIni)+"' AND '"+Dtos(dDtaFim)+"'" + CRLF

//  ################## PARTE FINAL ##########################
	cQuery += "   AND SZ8.D_E_L_E_T_ <> '*' " + CRLF
//  ##########################################################


	MemoWrite("\ECOA021.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cQryAlias,.F.,.T. )
	TcSetField(cQryAlias,"Z8_DATA","D",8,0)
	TcSetField(cQryAlias,"Z8_DTINI","D",8,0)
	TcSetField(cQryAlias,"Z8_DTFIM","D",8,0)
	MemoWrite("worklogecore.sql", cQry)
	aIndex := {"Z8_WORKLOG","Z8_CONTRAT"}

	//Cria a tela principal, sem bordas, t?tulos ou bot?es
	oDlg := MSDialog():New(aCoors[1],aCoors[2],aCoors[3],aCoors[4],"Monitor Worklog Jira->Protheus",,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T.,,,,)

	//Cria o objeto visual principal, que ser? divido entre browse e totais
	oLayer:Init(oDlg,.F.)
	oLayer:AddCollumn('COL_MAIN',100,.F.)
	oCol := oLayer:getColPanel ('COL_MAIN')

	//Define o percentual para o rodap? de acordo com o tamanho m?nimo para exibi??o dos campos: 75 pxls
	nPercBottom := (75 / oCol:nClientHeight)*100

	//Cria as divis?es entre browse e rodap?. O tamanho percentual do rodap? ser? o calculado acima e do browse ser? o espa?o restante
	oLayer:AddWindow('COL_MAIN','WIN_TOP',"WorkLogs Jira",100-nPercBottom,.T.,.f.) //"Parcelas de Cambio"
	oLayer:AddWindow('COL_MAIN','WIN_DOWN', "Problemas",nPercBottom,.T.,.f.) //"Totais"

	//Cria o objeto do browse das parcelas na por??o superior
	oBrwJira := FWmBrowse():New()
	oBrwJira:SetOwner(oLayer:getWinPanel ('COL_MAIN','WIN_TOP'))
	oBrwJira:SetDescription("WorkLogs do Jira - e-Core")
	oBrwJira:SetDataQuery(.t.)
	//oBrwJira:SetTemporary(.T.)

	oBrwJira:SetQuery(cQry)
	oBrwJira:SetQueryIndex(aIndex)

	oBrwJira:DisableDetails()
	oBrwJira:DisableLocate()
	oBrwJira:DisableReport()
	//oBrwJira:DisableFilter()
	oBrwJira:DisableConfig()
	//bStartFilter	:= { || FWMsgRun( ,{||LoadNwData(@oBrwJira,cQry)},,"Atualizando Informa??es do browse") }
    /*
    BLOCO PARA ATUALIZACAO EM EXECUCAO DO FWMBROWSE
	If !Empty(cQuery)
		_oMBrowse:CleanFilter(.T.) // Limpa o Filtro
		_oMBrowse:SetQuery(cQuery) // Seta um nova query
		_oMBrowse:UpdateBrowse() // Atualiza os itens do browser
		_oMBrowse:Refresh() // Aplica o Refresh no browser
	EndIf
    */
	bKeyF4  := SetKey( VK_F4, { || SetPrior(aMarcados,cQryAlias,@oBrwJira) } )
	//bKeyF5  := SetKey( VK_F5, { || SPKMarkPed(cQryAlias,.f.,(cQryAlias)->Z8_WORKLOG) } )
	// bKeyF6 := SetKey( VK_F6, { || FWMsgRun( ,{||LoadLTDiff((cQryAlias)->C9_PRODUTO,(cQryAlias)->Z8_WORKLOG)},,"Analisando Lotes desbalanceados...") } )
	// bKeyF12 := SetKey( VK_F12, { || FWMsgRun( ,{||LoadNwData(@oBrwJira,cQry)},,"Atualizando Informa??es do browse") } )
	ADD STATUSCOLUMN oColStat DATA { || StatusWKL() };
		DOUBLECLICK { |oBrwJira| /* Fun??o executada no duplo clique na coluna*/ } OF oBrwJira   //Configura as legendas

//Cria a coluna do marca/desmarca
	ADD MARKCOLUMN oColumn DATA { || If(JiraMrkd(aMarcados,cQryAlias),'LBOK','LBNO') };
		DOUBLECLICK {|| JraMrk( cQryAlias, @aSZ8Locks) } HEADERCLICK {||  FWMsgRun( , {|| JraMarkAll(cQryAlias)},;
		"WorkLogs","Selecionando Itens..."  ) } OF oBrwJira
//oColumn := oBrwJira:AddMarkColumns({||If(.T./*Fun??o de Marca/desmaca*/,'LBNO','LBOK')},{|oBrwJira| JraMrk(cQryAlias)},{|oBrwJira|JraMarkAll(cQryAlias)})

	oBrwJira:SetColumns(QryCols(cQryAlias))
	oBrwJira:SetAlias(cQryAlias)
//oBrwJira:SetMenuDef("MenuDef")
	oBrwJira:DisableDetails()//Desabilita a exibi??o dos detalhes do registro

//Cria o filtro padr?o para o Browse. Devem ser exibidas todas as parcelas exceto: Adiantamentos da Fase de Cliente, Pedido e Fornencedor e c?mbio tipo 4
//oBrwJira:AddFilter ("Pedidos a Coletar", "C9_BLEST = '  ' .and. B9_BLCRED = '  ' ", .T., .T.)  //"Parcelas de C?mbio"


	aLegendas := GetLegenda(cQryAlias,.T.)
	aEval(aLegendas, {|x| oBrwJira:AddLegend(x[1], x[2], x[3]) })

//Habilita a exibi??o de vis?es e gr?ficos
oBrwJira:SetAttach( .T. )

//Configura as vis?es padr?o
oBrwJira:SetViewsDefault(GetVisions(cQry,cQryAlias,aIndex))

//Define a op??o de marca??o como a op??o padr?o do browse no duplo clique sobre os registros
	If (nPos := aScan(Menudef(), {|x| x[2] == "U_VWORDERS" })) > 0
		oBrwJira:SetExecuteDef(nPos)
	EndIf

//For?a a exibi??o do bot?o fechar o browse para fechar a tela
//oBrwJira:ForceQuitButton()

   /* Campos usados na pesquisa */
	aSeek := {}
	aFilter:= {}
	aCmpZ8:= {"Z8_WORKLOG","Z8_CONTRAT","Z8_REVISA","Z8_PRODUTO","Z8_CLIENTE","Z8_EC09"}
	for kk:=1 to len(aCmpZ8)
		AAdd(aSeek, {GetSx3Cache(aCmpZ8[kk],'X3_TITULO')   ,;
			{{"", GetSx3Cache(aCmpZ8[kk],'X3_TIPO')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_TAMANHO')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_DECIMAL')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_TITULO')}},	})
		aFilter:= {}
		AAdd(aFilter, {aCmpZ8[kk]    , ;
			GetSx3Cache(aCmpZ8[kk],'X3_TITULO'),;
			GetSx3Cache(aCmpZ8[kk],'X3_TIPO')  , ;
			GetSx3Cache(aCmpZ8[kk],'X3_TAMANHO')    , ;
			GetSx3Cache(aCmpZ8[kk],'X3_DECIMAL'), ""})

	Next kk
	oBrwJira:SetFieldFilter(aFilter)
	oBrwJira:SetUseFilter()
	oBrwJira:SetLocate()
	oBrwJira:SetUseCaseFilter(.T.)
	oBrwJira:SetSeek(,aSeek)
	//oBrwJira:bVldExecFilter	:= { || FWMsgRun( ,{||LoadNwData(@oBrwJira,cQry)},,"Atualizando Informa??es do browse") } // Bloco de c?digo invocado ao clicar no bot?o do filtro, sendo responsavel por montar o filtro
//bOnStartFilter
//Ativa o Browse
	oBrwJira:Activate()

//Cria os objetos dos totalizadores
//	CriaTotalizador(oLayer:getWinPanel ('COL_MAIN','WIN_DOWN'),cQryAlias,.F.)

//Inicializa os valores dos totalizadores
//	Eval(bTotaliza)
/*

COMENTADO PARA TESTE DE PERFORMANCE
//Ajusta o codeblock do filtro para for?ar a execu??o do totalizador ap?s filtrar/remover filtros
	bFilterOri := oBrwJira:oFwFilter:bFilter
	oBrwJira:oFwFilter:setExecute(&("{ || Eval(bFilterOri), Eval(bTotaliza) }"))

//Altera o codeblock de altera??o das vis?es para avaliar os casos de filtro relacional e executar o totalizador
	bExecVOri := oBrwJira:oBrowseUI:oViewWidget:bRefresh
	oBrwJira:oBrowseUI:oViewWidget:SetBRefresh(&("{|| Eval(bAtuView), Eval(bExecVOri), Eval(bTotaliza) }"))
*/

	ACTIVATE MSDIALOG oDlg CENTERED

	DBSelectArea("SZ8")
	MSunlockAll()

Return Nil


/*
Objetivo   : Define as op??es dos bot?es do Browse
*/
Static Function MenuDef()
	Local aRotina := {} as array
	// Local aRotAdic

	aAdd(aRotina, {"Atualiza WorkLog","U_JIRUPDT",0,4})
//	aAdd(aRotina, {"Estorna Coleta","U_SPK100EST",0,5})
//	aAdd(aRotina, {"Visual Pedido","U_VWORDERS",0,4})
	aAdd(aRotina, {"Legenda","U_MJELeg",0,4})
	aAdd(aRotina, {"Marca/Desmarca","JraMarkAll",0,4})

Return aRotina


/*
    Fun??o     : MJELeg
    Objetivo   : Exibe tela com o detalhamento das legendas do browse
*/
User Function MJELeg()
Return BrwLegenda("Monitor WorkLogs e-Core", "Legendas", GetLegenda(cQryAlias,.T.))

/*
Fun??o     : GetLegenda
Objetivo   : Retorna as op??es de legenda para o browse
Par?metro  : lFiltro - Indica se deve retornar as condi??es de filtro, al?m das informa??es das cores e t?tulos (Default Falso)
*/
Static Function GetLegenda(cAlias, lFiltro)

	Local aArea := {}
	Local aLegenda := {}

	Default lFiltro := .F.

	DBSelectArea(cAlias)
	aArea := GetArea()

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_NINTEGRADO"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_VERDE")
	aAdd(aLegenda[Len(aLegenda)], "WorkLog Integrado no Protheus" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_PROBLEMA") )
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_AMARELO")
	aAdd(aLegenda[Len(aLegenda)], "Coleta n?o Iniciada no WMS" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_INICIADO"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_LARANJA")
	aAdd(aLegenda[Len(aLegenda)], "Coleta Iniciada" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_PERECIVEL"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_AZUL")
	aAdd(aLegenda[Len(aLegenda)], "Coleta Perec?vel" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_CONCLUIDO"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_CINZA")
	aAdd(aLegenda[Len(aLegenda)], "Coleta Conclu?da" )
	//

	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_CONCLUIDO") )
	EndIf
/*    aAdd(aLegenda[Len(aLegenda)], "BR_VERMELHO")
    aAdd(aLegenda[Len(aLegenda)], "Coleta Encerrada" )
*/
	RestArea(aArea)
Return aLegenda

/* Fun??o  : GetVisions()
    Objetivo   : Retorna as vis?es definidas para o Browse
*/
Static Function GetVisions(cQuery,cQryAlias,aIndex)

	Local oDSView  as object
	Local aVisions := {}
/* Z8_WORKLOG,C9_ITEM,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3) WMS_INF ,"
    cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, C9_QTDLIB*B1_PESBRU PESOPEDIDO, C9_PRCVEN*C9_QTDLIB AS TOT, "
    cQry += " C6_ENTREG,C9_LOTECTL, C9_PRODUTO, C9_SEQUEN "*/
	
Local aColunas := {NIL,"Z8_WORKLOG","Z8_PRODUTO","Z8_CONTRAT","Z8_REVISA","Z8_EC09"}  //revisar
Local aContextos := {"COL_INTEGRADO","COL_NINTEGRADO", "COL_PROBLEMA"}
Local cFiltro  as string
Local i        as numeric

Local oTable   := FwTableAtt():New()
 
    oTable:SetAlias( cQryAlias )
    
	For i := 1 To Len(aContextos)
            oDSView    := FWDSView():New()
            oDSView:SetName(AllTrim(Str(i)) + "-" + RetFilter(aContextos[i], .T.))
            oDSView:SetPublic(.T.)
            oDSView:SetCollumns(aColunas)
            oDSView:SetOrder(1)
            oDSView:AddFilter(AllTrim(Str(i)) + "-" + RetFilter(aContextos[i], .T.), RetFilter(aContextos[i], .F.))
            oDSView:SetID(AllTrim(Str(i)))
            //oDsView:SetLegend(.T.)

            oTable:addview(oDSView)
            aAdd(aVisions, oDSView)
	Next

Return oTable:aViews //aVisions


/*
Fun??o     : RetFilter(cTipo)
Objetivo   : Retorna a chave ou nome do filtro da tabela EEQ de acordo com o contexto desejado
Par?metros : cTipo - C?digo do Contexto
             lNome - Indica que deve ser retornado o nome correspondente ao filtro (default .f.)
*/
Static Function RetFilter(cTipo, lNome)
	Local cRet := ""
	Default lNome := .F.

	Do Case
	Case cTipo == "COL_NINTEGRADO" .And. !lNome
		cRet := "Z8_INTEGRA = 'NAO' "
	Case cTipo == "COL_NINTEGRADO" .And. lNome
		cRet := "WorkLog Não Integrado no Protheus"
	Case cTipo == "COL_INTEGRADO" .And. !lNome
		cRet := "Z8_INTEGRA = 'SIM' "
	Case cTipo == "COL_INTEGRADO" .And. lNome
		cRet := "WorkLog Integrado no Protheus"
	Case cTipo == "COL_PROBLEMA" .And. !lNome
		cRet := "alltrim(Z8_PROBLEM) == ''"
	Case cTipo == "COL_PROBLEMA" .And. lNome
		cRet := "Problemas na Integração"
	EndCase

Return cRet


/*
Fun??o     : Totaliza()
Objetivo   : Totaliza os valores do Pedido de vendas selecionado para a coleta WMS
*/
Static Function Totaliza(cAlias,lMark)

    /*nTotVol    := 0
    nTotPes    := 0
    nTotItens  := 0*/


    oTotVol:Refresh()
    oTotPes:Refresh()
    oTotItens:Refresh()

Return Nil

/*
Fun??o   : CriaTotalizador(oLayer)
Objetivo : Criar os objetos com os totalizadores da tela
Par?metro: oPanel - Painel onde os objetos ser?o criados
*/
Static Function CriaTotalizador(oPanel,cAlias,lMark)
	Local nCol :=2, nLine := 2
	Local nIdx as numeric
	Local nRegs as numeric
	Local aQryArea := (cAlias)->(GetArea())

	Default lMark := .f.

	//alert("entrou")
	@ nLine, nCol SAY "Volume:" of oPanel Pixel SIZE 30,08 //"Moeda:"
	nCol += 20
	@ nLine-1, nCol MSGET oTotVol VAR nTotVol  Size 35, 08 Picture "@E 9,999,999.99"  Pixel of oPanel READONLY
	nCol += 37
	@ nLine, nCol SAY "Peso Liquido" of oPanel Pixel SIZE 30,08 //"A Receber"
	nCol += 28
	@ nLine-1, nCol MSGET oTotPes Var nTotPes SIZE 50,08 Picture "@E 9,999,999.99" Pixel of oPanel READONLY
	nCol += 52
	@ nLine, nCol SAY "Itens" of oPanel Pixel SIZE 30,08 //"A Liquidar"
	nCol += 28
	@ nLine-1, nCol MSGET oTotItens Var nTotItens SIZE 50,08 Picture "@R 9,999,999" Pixel of oPanel READONLY
	nCol += 52
	DBSelectArea(cAlias)
	DBGotop()
	COUNT TO nRegs
	RestArea(aQryArea)

	aMarcados := {} //Controla as marcacoes da coluna markbrowse

	For nIdx:= 1 to nRegs
		aadd(aMarcados,{(cAlias)->SZ8REC,lMark})
		dbskip()
	Next
	RestArea(aQryArea)
Return Nil

/*/{Protheus.doc} QryCols
Inclui campos no grid da FWmBrowse
@type function
@version 12.1.27
@author tevez
@since 20/09/2020
@param cAlias, character, param_description
@return return_type, return_description
/*/
Static Function QryCols(cAlias)
	Local aColumns := {}

/* Z8_WORKLOG,C9_ITEM,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3) WMS_INF ,"
    cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, C9_QTDLIB*B1_PESBRU PESOPEDIDO, C9_PRCVEN*C9_QTDLIB AS TOT, "
    cQry += " C6_ENTREG,C9_LOTECTL, C9_PRODUTO, C9_SEQUEN "*/
   
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->Z8_WORKLOG} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_WORKLOG','X3_TITULO')) // T?tulo da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||STOD((cAlias)->Z8_CONTRAT)} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_CONTRAT','X3_TITULO')) // T?tulo da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->Z8_EC09} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_EC09','X3_TITULO')) // T?tulo da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->Z8_CC} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_CC','X3_TITULO')) // T?tulo da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->Z8_DTINI} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_DTINI','X3_TITULO'))// T?tulo da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->Z8_ITEM} ) // Dado que ir? popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('Z8_ITEM','X3_TITULO')) // T?tulo da coluna

    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->C5_MAVISO} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_MENNOTA','X3_TITULO')) // T?tulo da coluna
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->A3_NREDUZ} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_VEND1','X3_TITULO')) // T?tulo da coluna
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_ITEM} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C9_ITEM','X3_TITULO')) // T?tulo da coluna
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->B1_DESC} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('B1_DESC','X3_TITULO')) // T?tulo da coluna
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_QTDLIB} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C6_QTDVEN','X3_TITULO')) // T?tulo da coluna
	//   aColumns[Len(aColumns)]:SetPicture("@R 999,999,999.99")
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_PRCVEN} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C6_PRCVEN','X3_TITULO')) // T?tulo da coluna
	//   aColumns[Len(aColumns)]:SetPicture("@E 999,999,999.99")
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->TOT} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle('Valor Total') // T?tulo da coluna
	//   aColumns[Len(aColumns)]:SetPicture("@E 999,999,999.99")
//   
    //   AAdd(aColumns,FWBrwColumn():New())
    //   aColumns[Len(aColumns)]:SetData( {||(cAlias)->C5_PWMS} ) // Dado que ir? popular o campo
    //   aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_PWMS','X3_TITULO')) // T?tulo da coluna


Return aColumns

/*
Fun??o  : SPK100MarkA
Objetivo: Marca Todos os itens do browse 
*/
Static Function JraMarkAll(cAlias,lMark)
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Default lMark := .t.

	DBSelectArea(cAlias)
	DBGotop()

	While !eof()
		if JiraMrkd(aMarcados,cAlias) .and. !lMark  // apenas vai inverter respeitando o parametro lMark.
			JraMrk(cAlias,@aSZ8Locks)
		elseif lMark
			JraMrk(cAlias,@aSZ8Locks)
		endif
		DBSkip()
	Enddo

	oTotVol:Refresh()
	oTotPes:Refresh()
	oTotItens:Refresh()

	oBrwJira:Refresh()
	RestArea(aQryArea)
Return lRet


/*
Fun??o  : SPK100MarkA
Objetivo: Marca Todos os itens do browse 
*/
Static Function SPKMarKPed(cAlias,lMark,cPedido)
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Default lMark := .t.

	DBSelectArea(cAlias)
	DBSeek(cPedido)

	While !eof() .and. (cAlias)->Z8_WORKLOG = cPedido
		if JiraMrkd(aMarcados,cAlias) .and. !lMark  // apenas vai inverter respeitando o parametro lMark.
			JraMrk(cAlias)
		elseif lMark
			JraMrk(cAlias)
		endif
		DBSkip()
	Enddo

	oTotVol:Refresh()
	oTotPes:Refresh()
	oTotItens:Refresh()

	oBrwJira:Refresh()
	RestArea(aQryArea)
Return lRet

/*
Fun??o  : SPK100Mark
Objetivo: Marca  itens do browse 
*/
Static Function JraMrk(cAlias,aSZ8Locks)

	Local aSZ8area := SZ8->(GetArea() )
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Local aArea   := GetArea()
	//Alert(STR((calias)->SZ8REC)+ " - "+(cAlias)->Z8_WORKLOG+"/"+(cAlias)->C9_ITEM)

	SZ8->( DBGoto( (calias)->SZ8REC ) )

	nPos :=  aScan(aMarcados, {|x| x[1] == (calias)->SZ8REC})
	// reexecu??o da query se identificar mudan?as entre o objeto e a base de dados
	if nPos = 0 .or. SZ8->( Deleted() )//(calias)->SZ8REC <> SZ8->( Recno() )
		if SZ8->( Deleted() )
			aadd( aMarcados, {(calias)->SZ8REC,.f.})
			lRet := .f.
		elseif nPos = 0

			/*
			Bloco que faz LOCK no pedido de vendas quando selecionado no GRID
			*/

			if aScan(aSZ8Locks, {|x| x[1] == (calias)->c5_NUM}) > 0
				aadd( aMarcados, {(calias)->SZ8REC,.t.})
				lRet := .t.
			else
				DBSelectArea("SZ8")
				DBGoto( (cAlias)->SZ8REC )
				If Reclock("SC5",.F.)
					aadd(aSC5Locks,{SC5->C5_NUM,SC5->(Recno())})
					lRet := .t.
				else
					MsgAlert("Pedido de vendas em uso por outro usu?rio, solcite que liberem o acesso para continuar.")
					lRet := .f.
				Endif

			endif
		endif

		nPos := len(aMarcados )

		//FWMsgRun( ,{||ChkNwData(@oBrwJira,cQry) },,"Atualizando Informa??es do browse") //Atualiza Objeto
		return .f.
	endif

	nPos :=  aScan(aMarcados, {|x| x[1] == (calias)->SZ8REC})
	if StatusWKL() $ "BR_VERDE/BR_AMARELO/BR_LARANJA/BR_AZUL" ///BR_CINZA"
		if !aMarcados[nPos,2]

			/*
			Bloco que controla que faz lock no pedido de vendas quando selecionado no GRID
			*/
			nPSC5Lock := aScan(aSC5Locks, {|x| x[1] == (calias)->C5_NUM})
			if nPSC5Lock > 0
				aadd( aMarcados, {(calias)->SZ8REC,.t.})
				aSC5Locks[nPSC5Lock,3] := aSC5Locks[nPSC5Lock,3] +1
				lRet := .t.
			else
				DBSelectArea("SC5")
				DBGoto( (cAlias)->SC5REC )
				If Reclock("SC5",.F.)
					aadd(aSC5Locks,{SC5->C5_NUM,SC5->(Recno()),0})
					lRet := .t.
				else
					MsgAlert("Pedido de vendas em uso por outro usu?rio, solcite que liberem o acesso para continuar.")
					lRet := .f.
				Endif

			endif

			nTotPes += (calias)->PESOPEDIDO
			nTotVol += (cAlias)->VOLUMES
			nTotItens += 1
			//oBrwJira:markrec() //acolumns[2]:bdata := {||'LBOK'} //if(aMarcados[nPos,2],"'LBNO'","'LBOK'")

			aMarcados[nPos,2] := .t.
			//lret := .t.
		else
			// oBrwJira:markrec()  //acolumns[2]:bdata := {||'LBNO'}
			nTotPes -= (calias)->PESOPEDIDO
			nTotVol -= (cAlias)->VOLUMES
			nTotItens -= 1

			/*
			Bloco que controla que faz lock no pedido de vendas quando selecionado no GRID
			*/
			if (nPSC5Lock := aScan(aSC5Locks, {|x| x[1] == (calias)->C5_NUM})) > 0
				if aSC5Locks[nPSC5Lock,3] > 1
					aadd( aMarcados, {(calias)->SZ8REC,.t.})
					aSC5Locks[nPSC5Lock,3] := aSC5Locks[nPSC5Lock,3] - 1

				else
					DBSelectArea("SC5")
					MSUnlock()
					aDel(aSC5Locks,nPSC5Lock)
					ASIZE(aSC5Locks,LEN(aSC5Locks)-1)
				endif

			endif

			aMarcados[nPos,2] := .f.
			//lret := .f.
		endif


	endif

	RestArea( aSZ8area )
	RestArea( aQryArea)
	RestArea( aArea )
Return lRet


/*
Fun??o  : SPK100Mark
Objetivo: Retorno do status da marcacao do registro
*/
Static Function JiraMrkd(aMark,cAlias)
	Local lRet := .f. //colocado valor default por assumir poder ter recnos que n?o estao no array aMarcados


	nPos :=  aScan(aMark, {|x| x[1] == (calias)->SZ8REC})
	if nPos > 0
		lRet := aMarcados[nPos,2]
	endif

Return lRet


User Function VwOrders()

	Local	aAreaOld	:= GetArea()

	Private	ALTERA		:= .F.
	Private	INCLUI		:= .F.

	DbSelectArea("SC5")
	DbSetOrder(1)

	If DbSeek(xFilial("SC5")+(cQryAlias)->Z8_WORKLOG)
		FWMsgRun( , {||  MATA410(/*xAutoCab*/,/*xAutoItens*/,2/*nOpcAuto*/,/*lSimulacao*/,"A410Visual"/*cRotina*/,/*cCodCli*/,/*cLoja*/) },;
			"Pedido de Venda","Visualizando Pedido de Venda"  )

	Endif

	RestArea(aAreaOld)

Return

User Function JIRUPDT()
	Local aPedidos as array
	Local cErro    as string
	Local aArea := (cQryAlias)->(GetArea())
	Local i2,nRegs, nRecMark, nRecPed as numeric
	cWhere := ""
	For nRegs := 1 to Len(aMarcados)
		if aMarcados[nRegs,2]
			DBSelectArea("SZ8")
			DBGoto( aMarcados[nRegs,1])
			cWhere += alltrim(SZ8->Z8_WORKLOG) + ","
		endif
	Next
	cWhere := Substr(cWhere,1,len(cWhere)-1)
	//cWhere := FormatIn(cWhere,",")
	if len(LoadLTDiff(cWhere)) > 0
		if !MsgYesNo("H? itens marcados que est?o com diverg?ncia entre lotes do SPARK e o PROTHEUS")
			oBrwJira:UpdateBrowse(.F.,.T.) // Atualiza os itens do browser
			oBrwJira:Refresh(.t.) // Aplica o Refresh no browser
			return
		endif
	endif

	aPedidos := {}

	DBSelectArea(cQryAlias)
	DBgotop()

	While !eof()

		DbSelectArea("SC5")
		DbSetOrder(1)

		DbSeek(xFilial("SC5")+(cQryAlias)->Z8_WORKLOG)
		SC6->( DBSetOrder(1))


		cZ8_WORKLOG  :=  (cQryAlias)->Z8_WORKLOG
		cC9_Filial  :=  (cQryAlias)->C9_FILIAL
		cC9_Cliente :=  (cQryAlias)->C9_CLIENTE
		Cc9_loja    :=  (cQryAlias)->C9_LOJA

		aSaldoLib := {}  // valida saldo Qtde Saldo Liberada entre SC6 X SZ8
		aProdDupl := {}  // Valida se ha o mesmo codigo de produto no mesmo pedido de vendas
		lProdDupl := .f.
		cItensDupl := ""
		lRastro   :=  .f.

		While !eof() .and. (cQryAlias)->C9_FILIAL = cC9_FILIAL .and. ;
				(cQryAlias)->Z8_WORKLOG = cZ8_WORKLOG .and.;
				(cQryAlias)->C9_CLIENTE = cC9_CLIENTE .and.;
				(cQryAlias)->C9_LOJA = Cc9_loja

        	    /*0 bruto (ainda nao pode ser separado, o wms nao selecionou os estoques)
			    300 modific?vel (pode ser separado)
		    	500 iniciado (come?ou a separa??o)
		    	550 pendente
		    	600 coletado (totalmente separado)
		    	700 finalizado (foi feito o expedir)
		    	800 cancelado
		    	*/
			SC6->( DBSeek( xFilial("SC6") +(cQryAlias)->Z8_WORKLOG + (cQryAlias)->C9_ITEM))

			If  (nPos :=  aScan(aMarcados, {|x| x[1] == (cQryalias)->SZ8REC})) > 0 .and. aMarcados[nPos,2]
				aadd(aPedidos,{StatusWKL()/*Status*/,;
					if(aScan(aMarcados, {|x| x[1] == (cQryAlias)->SZ8REC}/*lMarcados*/) >0,.t.,.f.),;
						(cQryAlias)->Z8_WORKLOG+"/"+(cQryAlias)->C9_ITEM,;
						SC5->C5_EMISSAO,;
						(cQryAlias)->C9_QTDLIB,;
						(cQryAlias)->C9_LOTECTL,;
						(cQryAlias)->C9_PRODUTO,;
						(cQryAlias)->C6_ENTREG,;
						" M.Nf:"+Alltrim(SC5->C5_MAVISO),;
						(cQryAlias)->C9_SEQUEN,;
						(cQryAlias)->TOT,;
						(cQryAlias)->PESOPEDIDO,;
						(cQryAlias)->VOLUMES,;
						(cQryAlias)->C9_ORDSEP,;
						(cQryAlias)->SC6REC,;
						})

					if (nPos := ascan(aSaldoLib,{|x| x[1] == (cQryAlias)->Z8_WORKLOG + (cQryAlias)->C9_ITEM }) ) > 0
						aSaldoLib[ nPos, 2 ] += (cQryAlias)->C9_QTDLIB
					else
						aadd(aSaldoLib,{(cQryAlias)->Z8_WORKLOG + (cQryAlias)->C9_ITEM/*chave:pedido+item*/,(cQryAlias)->C9_QTDLIB/*Qtde Liberada*/})
					endif

					//Valida se h? o mesmo produto em itens diferentes no PV quando utiliza controle de lote
					/*if (nPos := ascan(aProdDUPL,{|x| x[3] ==  SC6->C6_PRODUTO  }) ) > 0 .and. !Posicione("SB1",1,xFilial("SB1") + SC6->C6_PRODUTO, "B1_RASTRO") $ "N/ " .and. Empty(SC6->C6_LOTECTL)
						if aProdDupl[ nPos, 5 ] <> SC6->( Recno() )
							lProdDupl := .t.
							cItensDupl += " " +SC6->C6_ITEM
							exit
						endif
					else
						aadd(aProdDupl,{SC6->C6_NUM, SC6->C6_ITEM,SC6->C6_PRODUTO, SC6->C6_LOTECTL,SC6->(RECNO())})
					endif*/
					lRastro := Rastro((cQryAlias)->C9_PRODUTO)

				endif

				DBSelectArea(cQryAlias)
				DBSkip()

			Enddo //enquanto estiver no mesmo pedido

			lEnvia :=  .f.
			cMsg   := ""
			For i2 := 1 to Len(aSaldoLib)
				SC6->( DBSeek( xFilial("SC6") + Substr(aSaldoLib[ i2, 1],1,6) + Substr(aSaldoLib[ i2 ,1 ],7,2) ) )
				if aSaldoLib[i2,1] == SC6->C6_NUM + SC6->C6_ITEM

					if aSaldoLib[ i2, 2] <= (SC6->C6_QTDVEN - SC6->C6_QTDENT)
						lEnvia :=  .t.
					else
						lEnvia := .f.
						cMsg   := " O pedido :" + SC6->C6_NUM + "-"+ SC6->C6_ITEM +"cont?m quantidade liberada maior que dispon?vel para faturamento. "
						Exit
					endif
				endif
			Next

			//Verifica se todos os itens est?o marcados
			if len(aPedidos) > 0
				aSZ8area := SZ8->( GetArea() )
				For nRecMark :=1 to len(aMarcados)

					if aMarcados[nRecMark, 2 ]
						DBSelectArea("SZ8")
						DBGoto( aMarcados[nRecMark, 1 ] )
						cPedVen := SZ8->Z8_WORKLOG

						For nRecPed := 1 to Len(aMarcados)
					
							DBSelectArea("SZ8")
							DBGoto( aMarcados[nRecPed, 1 ] )
					
							if !aMarcados[nRecPed,2] .and. SZ8->Z8_WORKLOG == cPedven
							   lEnvia := .f.
							   MsgAlert("Encontrado itens que est?o marcados parcialmente no Pedido: " + cPedVen)
							   exit	
							endif
						Next
					endif
					if !lEnvia .and. len(aPedidos) > 0
						exit
					endif
				Next
				RestArea( aSZ8area )
			endif

			// P.E. para validar se pode continuar com o processamento
			if ExistBlock("FT100TUDOK")
				lEnvia := ExecBlock("FT100TUDOK",.f.,.f.,{cQryAlias,aMarcados})
				if !lEnvia
					exit
				endif
			endif

			//aSZ8,cCliente,cLoja,cTransp,cMensagem,cErro,cOrdSep)
			if (len(aPedidos) >0 .and. lenvia /*.and. !lProdDupl */ .and. lRastro ) .or. ;
					(len(aPedidos) >0 .and. lenvia .and. !lRastro )
				FWMsgRun( , {||  u_SendToSPK(aPedidos,SC5->C5_CLIENTE,SC5->C5_LOJAENT,SC5->C5_TRANSP,;
					SC5->C5_MENNOTA,@cErro,SC5->C5_ESTRAT,(cQryAlias)->A1_MDIAVLT,SC5->C5_TIPO) },;
					"Solicita??o de Coletas","Enviando o Pedido " + cZ8_WORKLOG + " para o WMS"  )
				aPedidos := {}
			elseif len(aPedidos) > 0 .and. !lEnvia
				MsgAlert(cMsg+ "O processo ser? abortado.","Falha de Integridade")
				exit

			/*Elseif ( lRastro  .and. lProdDupl ) //.or.  !lRastro
				MsgAlert("H? o mesmo produto em linhas no detalhe do pedido de venda: " + cItensDupl +". Corriga o Pedido ou gere ordem de separacao diferentes.","Inconsistencia")
				exit*/
			endif
			DBSelectArea(cQryAlias)

		Enddo

		//FWMsgRun( ,{||LoadNwData(@oBrwJira,cQry) },,"Atualizando Informa??es do browse") //Atualiza Objeto
		if lEnvia
			aPedidos   := {}
			aMarcados  := {}
			nTotVol    := 0
			nTotPes    := 0
			nTotItens  := 0

			DBSelectArea("SC5")
			MsUnlockAll()
		Endif


		oTotVol:Refresh()
		oTotPes:Refresh()
		oTotItens:Refresh()

		RestArea(aArea)
		//oBrwJira:refresh()
		//if lEnvia
			FWMsgRun( ,{||ChkNwData(@oBrwJira,cQry)  },,"Atualizando Informa??es do browse ") //Atualiza Objeto
		//endif
		//oDlg:end()
		Return


/*
Retorna Status WMS dos pedidos de venda
*/
Static Function StatusWKL()
	Local cRet as string
	Local aArea := (cQryAlias)->(GetArea())

	DBSelectArea("SZ8")
	DBGoto((cQryAlias)->SZ8REC)
	IF Alltrim(SZ8->Z8_INTEGRA) = "NAO"
		cRet := "BR_VERMELHO"
	else
		cRet := "BR_VERDE"
	endif

	RestArea(aArea)
Return cRet

User Function SPK100EST()


	FWMsgRun( , {||  CancelProc() },;
		"Estorno da Ordem","Cancelando a Ordem de Separa??o: " + (cQryAlias)->C9_ORDSEP )
Return

Static Function CancelProc

	Local aArea := (cQryAlias)->(GetArea())
	Local cItens as string

	DBSelectArea(cQryAlias)
	DBGotop()

	cItens := ""
	While !eof()
		If  (nPos :=  aScan(aMarcados, {|x| x[1] == (cQryalias)->SZ8REC})) > 0 .and.;
				aMarcados[nPos,2]
			if StatusWKL() $ "BR_VERMELHO/BR_VERDE/BR_AZUL"
				cItens += (cQryAlias)->Z8_WORKLOG + "-"+(cQryAlias)->C9_ITEM +"/"
			else
				// Efetua o cancelamento da ordem
				if u_CheckOrderStatus(cFilAnt+"."+(cQryAlias)->Z8_WORKLOG +"."+(cQryAlias)->C9_ORDSEP) < "500"
					U_SPKCancelOrder(cFilAnt+"."+(cQryAlias)->Z8_WORKLOG +"."+(cQryAlias)->C9_ORDSEP)
				endif

				if u_CheckOrderStatus(cFilAnt+"."+(cQryAlias)->Z8_WORKLOG +"."+(cQryAlias)->C9_ORDSEP) == "800"

					BEGIN TRANSACTION

						nStatus := TCSqlExec("UPDATE "+ RetSQLName("ZX4") + " SET ZX4_STATUS = '9' " +;
							"WHERE SUBSTRING(ZX4_CHAVE,1,4) = '"+ cFilAnt + "' AND  SUBSTRING(ZX4_CHAVE,5,6) = '"+ (cQryAlias)->Z8_WORKLOG +"' "+;
							" AND SUBSTRING(ZX4_CHAVE,11,2) = '"+(cQryAlias)->C9_ITEM +"' AND SUBSTRING(ZX4_CHAVE,13,15) = '"+(cQryAlias)->C9_PRODUTO+"' AND D_E_L_E_T_ = '' ")

						if nStatus < 0
							Alert("Falha na atualizacao do estorno :" + TCSqlError())
						EndIf

						nStatus := TCSqlExec("UPDATE "+ RetSQLName("SZ8") +;
							" SET C9_ORDSEP = '', C9_BLWMS = '30',C9_BLINF = '0-Aguardando Integracao WMS' WHERE R_E_C_N_O_ = " +alltrim(str((cQryAlias)->SZ8REC)) )

						if nStatus < 0
							Alert("Falha na atualizacao do estorno :" + TCSqlError())
						EndIf

						DBSelectArea("CB7")
						DBSetOrder(1)
						If DBSeek( xFilial("CB7")+ (cQryAlias)->C9_ORDSEP)
							RecLock("CB7",.F.)
							CB7->CB7_STATUS := "9"
							MsUnlock()
						Endif

						DBSelectArea("CB8")
						DBOrderNickName("CB8PV")  //CB8_FILIAL+CB8_ORDSEP+CB8_PEDIDO+CB8_ITEM+ CB8_LOTEL +CB8_SEQUEN
						IF DBSeek(xFilial("CB8")+ (cQryAlias)->C9_ORDSEP + (cQryAlias)->Z8_WORKLOG + (cQryAlias)->C9_ITEM )

							RecLock("CB8",.F.)
							CB8->CB8_SALDOS := CB8->CB8_SALDOS - (cQryAlias)->C9_QTDLIB
							CB8->CB8_SALDOE:= CB8->CB8_SALDOE - (cQryAlias)->C9_QTDLIB
							CB8->CB8_QTECAN:= CB8->CB8_QTECAN + (cQryAlias)->C9_QTDLIB
							MsUnlock()

						Endif


					END TRANSACTION
				else
					cItens += (cQryAlias)->Z8_WORKLOG + "-"+(cQryAlias)->C9_ITEM +"/"
				Endif
			endif
		Endif

		DBSelectArea(cQryAlias)
		DBSkip()
	Enddo

	if !empty(cItens)
		Alert("Os pedidos/itens a seguir n?o poder?o ser estornados: " + cItens+;
			"Efetue o cancelamento manualmente")
	EndIf

	RestArea(aArea)

	oBrwJira:refresh()
	//oDlg:end()
Return



/*/{Protheus.doc} WSWMSStartTask
Fun??o para iniciar a tarefa de coleta do WMS

@param cPedido: Numero do pedido do protheus e referencia no WMS
@param cCliente: Codido cliente
@param aCols: Array contendo os detalhes do pedido de vendas
@param aHeader: Array contendo os labels dos detalhes do pedido de venda
@return nil.

@author Carlos Galimberti
@since 09/10/2019
@version P12.1.17
/*/

User Function SendToSPK(aSZ8,cCliente,cLoja,cTransp,cMensagem,cErro,cEstrategy,nMinVlt,cTipoPV)

//	Local cAliasQry := "QSC6"
//	Local cQuery
	Local cRotina   := PROCNAME()
	Local cMsgDet as string
	Local cMsgCab as string
	Local nIdxCols, i1, nR as numeric
	Local oWsdl as Object

//	Local cC9Seq
//
	//Local nPDeleted	:= Len( aHeader ) + 1

	//  Local cURLSpark   := SuperGetMV("MV_URLSPAR",.F.,"http://100.27.32.87:8080")
	//  Local cLgnSpark   := SuperGetMV("MV_SPKLGN",.F.,"admin")
	//  Local cPswSpark   := SuperGetMV("MV_SPKPSW",.F.,"spk123#")
	//  Local cClientSPK  := SuperGetMV("MV_SPKClie",.F.,"system")

	//if CheckOrderStatus(cPedido) .and. SPKCancelOrder(cPedido)
	cPedido :=  Left(aSZ8[1,3],6)
	oWsdl := TWsdlManager():New()
	oWsdl:nTimeout       := SuperGetMV("MV_SPKTMO",.F.,"1800")
	oWsdl:lverbose       := SuperGetMV("LF_SPKVRB",.F.,.F.)
	oWsdl:bNoCheckPeerCert := .T.
	oWsdl:SetAuthentication(cLgnSpark,cPswSpark)

	xRet := oWsdl:ParseURL(alltrim(cURLSpark)+"/webservice/SparkOrderkBean?wsdl")
	if !xRet
		//Efetua at? 60 tentativas em obter o parseURL
		For nR := 1 to 60
			xRet    := oWsdl:ParseURL(cURLSpark+"/webservice/SparkOrderkBean?wsdl")
			Conout("Tentativa "+CValToChar(nR) +" de 60 para obter o PARSEURL... "+cPedido)
			//oMsgTXT:SetText("Tentativa(s) de conex?o "+CValToChar(nR) +"/60 para o pedido:" + cPedido)

			if xRet .or. !Empty(oWsdl:cFaultCode)
				exit
			endif

			U_GravaZX3("SC6","4",oWsdl:cFaultString,xFilial("SC6")+ cPedido , ProcName(0))
			Sleep(5000)
		Next
	endif
	if !xRet
		IF IsBlind()
			conout("Erro ParseURL: " + oWsdl:cError)
		else
			Alert("Houve uma falha de conexao com o WMS: "+  oWsdl:cError)
		endif
		Return
	endif

	// Define a opera??o
	lRet := oWsdl:SetOperation("orderSt")
	If lRet == .F.
		conout("Erro SetOperation: " + oWsdl:cError)
		return
	EndIf
	conout( oWsdl:cCurrentOperation )

	// Lista os tipos simples da mensagem de input envolvida na opera??o
	/* aSimple := oWsdl:SimpleInput()
	varinfo( "", aSimple )
	*/
	lProcess := .f.
	//varinfo( "", aSZ8 )


	if len(aSZ8) > 0

		//varinfo("MT410STTS", aSZ8)
		cNextCB7 := GetSXENum("CB7","CB7_ORDSEP")
		cMsgDet := ""

		For nIdxCols :=  1 to Len(aSZ8)
			cItem   :=  alltrim(Substr(aSZ8[nIdxCols,3],8,4))

			// cMsgCab := WSDLCab(cMsgCab,left(aSZ8[nIdxCols,3],TamSX3("Z8_WORKLOG")[1]),iif(!empty(aSZ8[nIdxCols,14]),aSZ8[nIdxCols,14],cNextCB7))

			DBSelectArea("SC6")
			DBGoto( aSZ8[nIdxCols,15] )

			DBSelectArea("SB1")
			DBSetOrder(1)
			DBSeek( xFilial("SB1") + Padr(aSZ8[nIdxCols,7],TamSx3("B1_COD")[1]))

			if alltrim(aSZ8[nIdxCols,1]) $ "BR_VERDE/BR_AMARELO/BR_AZUL"
				cMsgDet += '		         <positions>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <clientRef>'+cClientSPK+'</clientRef>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <batchRef>'+alltrim(Posicione("SC6",1,xFilial("SC6")+ Left(aSZ8[nIdxCols,3],TamSX3("Z8_WORKLOG")[1])+;
					Substr(aSZ8[nIdxCols,3],8,TamSX3("C9_ITEM")[1] ),"C6_LOTECTL"))+'</batchRef>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <articleRef>'+alltrim(aSZ8[nIdxCols,7])+'</articleRef>'
				cMsgDet += '		            <!--Optional:-->'

				if nMinVlt > 0 .and. SB1->B1_TIPO $ SuperGetMV("LF_VLCURTA","") .and. SC6->C6_LTFIXO <> "L"
					cMsgDet += '		            <minimumResidualDays>'+ Alltrim(CValToChar(nMinVlt))+'</minimumResidualDays>'
					cMsgDet += '		            <!--Optional:-->'
				endif

				cMsgDet += '		            <additionalContent>'+SUBSTR(aSZ8[nIdxCols,3],8,2)+'|'+aSZ8[nIdxCols,10]+'|</additionalContent>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <amount>'+alltrim(str(aSZ8[nIdxCols,5]))+'</amount>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <madeToOrder></madeToOrder>'
				cMsgDet += '		         </positions>'
				lProcess := .t.
			Endif
			dEntrega :=  stod(aSZ8[nIdxCols,8])
			cMsgDet := DecodeUTF8(EncodeUtf8(cMsgDet)/*,"cp1252"*/) //DecodeUTF8(cMsgDet,"cp1252")

		Next

		cMsg := cMsgCab + cMsgDet
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <documentUrl></documentUrl>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <labelUrl></labelUrl>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <destination></destination>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <shipment>'+ LFRemEsp(Alltrim(Posicione("SA4",1,xFilial("SA4")+cTransp,"A4_NREDUZ"))) +'</shipment>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <orderStrategyName>'+ alltrim(cEstrategy) +'</orderStrategyName>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <deliveryDate>'+iif(!empty(dEntrega),dtosxml(dEntrega),'')+'</deliveryDate>'  //solicitado pelo Leonardo para somar 30 dias devido as regras priorizacao
		cMsg += '		         <prio>'+alltrim(SC5->C5_PWMS)+'</prio>'
		cMsg += '		         <startPicking>false</startPicking>'
		cMsg += '		         <completeOnly>true</completeOnly>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <comment>'+ LFRemEsp(u_UpdComments(cPedido,cTransp,cCliente,cLoja,cMensagem,cTipoPV))+'</comment>'
		cMsg += '		         <separatedByCluster>false</separatedByCluster>'
		cMsg += '		         <isVAS>false</isVAS>'
		cMsg += '		         <!--Optional:-->'
		//cMsg += '		         <shipment></shipment>'
		cMsg += '		         <!--Optional:-->'
		cMsg += '		         <printStrategy></printStrategy>'
		cMsg += '		      </spar:orderSt>'
		cMsg += '		   </soapenv:Body>'
		cMsg += '		   </soapenv:Envelope>'

		cMsg := DecodeUTF8(EncodeUtf8(cMsg)/*,"cp1252"*/)

		// Envia uma mensagem SOAP personalizada ao servidor
		if lProcess
			conout(cMsg)
			lRet := oWsdl:SendSoapMsg( cMsg )
			If lRet == .F.
				u_GravaZX3("SC6","4",oWsdl:cFaultString,xFilial("SC6")+ cPedido , cRotina)

				// 1 - Transmitido
				// 2 - Rejeitado
				/*RecLock("ZX4",.F.)
				ZX4->ZX4_STATUS := "2" //Rejeitado
				MSUnlock()*/

				conout( "Erro SendSoapMsg: " + oWsdl:cError )
				conout( "Erro SendSoapMsg FaultCode: " + oWsdl:cFaultCode )
				cErro := oWsdl:cFaultString
				MSgInfo("Erro SendSoapMsg FaultCode: " + oWsdl:cFaultString )
			Else
				cMsgRet := oWsdl:GetSoapResponse()
				conout( cMsgRet )
				cChvRet := GetSimples(cMsgRet,"return","/return")

				// 1 - Transmitido
				// 2 - Rejeitado
				/*ZX4->(DBGoto(QNFE->RECZX4))
				RecLock("ZX4",.F.)
				ZX4->ZX4_STATUS := "1" // Tramisitido
				ZX4->ZX4_CHVRET := cChvRet
				MSUnlock()*/

				u_GravaZX3("SC6","6",oWsdl:cFaultString,xFilial("SC6")+ cPedido , cRotina)

				BEGIN TRANSACTION

					lFirst := .t.
					For i1 := 1 to Len(aSZ8)
						if aSZ8[I1,2]/*lMark*/ .and. alltrim(aSZ8[i1,1]) $ "BR_VERDE/BR_AZUL" .and. ;
                           !Empty(aSZ8[I1,13])/*Ordem de Separacao*/

							If lFirst
								DBSelectArea("SZ8")
								DBSetOrder(1)
						
								DbSelectArea("CB7")
								RecLock("CB7",.T.)
								CB7->CB7_FILIAL 	:= xFilial("CB7")
								CB7->CB7_ORDSEP 	:= cNextCB7   		// Numero Ordem
								CB7->CB7_PEDIDO		:= SC5->C5_NUM		// Pedido Venda
								CB7->CB7_CLIENT		:= SC5->C5_CLIENTE		// Cliente
								CB7->CB7_LOJA		:= SC5->C5_LOJACLI			// Loja Cliente
								CB7->CB7_LOJENT		:= SC5->C5_LOJAENT		// Loja Entrega
								CB7->CB7_DTEMIS		:= dDatabase			// Data Emiss?o
								//CB7->CB7_LOCAL		:= QRP->C9_LOCAL		// Armaz?m
								CB7->CB7_HREMIS		:= Time()			    // Hora Emiss?o
								CB7->CB7_STATUS		:= "0"				 	// Status 				0-Inicio;1-Separando;2-Sep.Final;3-Embalando;4-Emb.Final;5-Gera Nota;6-Imp.nota;7-Imp.Vol;8-Embarcado;9-Embarque Finalizado
								CB7->CB7_ORIGEM		:= "1"					// Origem separa??o		1=Pedido;2=Nota Fiscal;3=Producao
								CB7->CB7_TIPEXP		:= "00-Separacao"		// Tipo Expedi??o		00-Separcao,01-Separacao/Embalagem,02-Embalagem,03-Gera Nota 04-embarque
								CB7->CB7_TRANSP		:= SC5->C5_TRANSP		// Transportadora
								CB7->CB7_COND		:= SC5->C5_CONDPAG		// Condi??o Pagamento
								CB7->CB7_VOLEMI		:= "0"					// Volume Emitido		0=Nao;1=Sim
								MsUnlock()
								ConfirmSX8()
								lFirst := .f.
							Endif

							DBSelectArea("SZ8")
							DBSetOrder(1)
							IF DBSeek( xFilial("SZ8")+ Left(aSZ8[i1,3],TamSX3("Z8_WORKLOG")[1])+;
													   Substr(aSZ8[i1,3],8,TamSX3("C9_ITEM")[1])+;
													   aSZ8[i1,10]/*C9_SEQUEN*/+ aSZ8[i1,7]/*C9_PRODUTO*/)
								SC6->( DBGoto(aSZ8[ i1, 15 ]) )

								DbSelectArea("CB8")
								RecLock("CB8",.T.)
								CB8->CB8_FILIAL		:= xFilial("CB8")
								CB8->CB8_ORDSEP		:=	CB7->CB7_ORDSEP		// Numero Ordem
								CB8->CB8_ITEM		:= 	SZ8->C9_ITEM		// Item Pedido
								CB8->CB8_PEDIDO		:= 	SZ8->Z8_WORKLOG		// Pedido de Venda
								CB8->CB8_PROD		:= 	SZ8->C9_PRODUTO		// C?digo Produto
								CB8->CB8_LOCAL		:= 	SZ8->C9_LOCAL		// Armaz?m
								CB8->CB8_QTDORI		:= 	SZ8->C9_QTDLIB		// Quantidade Original
								CB8->CB8_SALDOS		:= 	SZ8->C9_QTDLIB		// Saldo a Separar
								CB8->CB8_SALDOE		:= 	SZ8->C9_QTDLIB		// Saldo a embalar
								CB8->CB8_SEQUEN		:= 	SZ8->C9_SEQUEN		// Sequencia
								CB8->CB8_QTECAN		:= 	0					// Quantidade Cancelada
								CB8->CB8_LOTECT		:=  SC6->C6_LOTECTL		// Lote
                    	        CB8->CB8_ORIGEM     :=  "SENDTOSPK"
 								MsUnlock()

								// Verifica o limite de 999 itens, por causa do tamanho do campo.
								If CB7->CB7_NUMITE < 999
									RecLock("CB7",.F.)
									CB7->CB7_NUMITE   += 1
									MsUnlock()
								Endif
					
								/*Grava bloqueio de WMS para evitar novos envios do mesmo registro.
							     3A = Coleta nao Iniciada
							     3B = Coleta Iniciada
							     3C = Coleta Encerrada
								*/
				Reclock("SZ8",.F.)
				SZ8->C9_ORDSEP  := CB7->CB7_ORDSEP
				SZ8->C9_BLWMS   := "3A"
				MsUnlock()

				SC6->( DBGoto(aSZ8[ i1, 15 ]) )
				//Gera fila de processamento
				u_IncluiZX4("SC6",SC6->C6_FILIAL +SC6->C6_NUM +SC6->C6_ITEM + SC6->C6_PRODUTO+;
					cNextCB7,sc6->(Recno()))

			Endif
		endif

	Next
END TRANSACTION
Endif
Endif
Endif  //aSZ8
Return lret


/*
Monta cabecalho do envelope de acordo com a ordem de separacao
*/

/*/{Protheus.doc} LFRemEsp
description
@type function
@version  
@author tevez
@since 11/01/2021
@param cWord, character, param_description
@return return_type, return_description
/*/

Static Function LFRemEsp(cWord)
	cWord := OemToAnsi(AllTrim(cWord))
	cWord := FwNoAccent(cWord)
	cWord := FwCutOff(cWord,.T.)
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,"%","")
	cWord := strtran(cWord,"*","")
	cWord := strtran(cWord,"&","")
	cWord := strtran(cWord,"$","")
	cWord := strtran(cWord,"#","")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"@"," ")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","O")
	cWord := strtran(cWord,"?","U")
	cWord := strtran(cWord,"?",".")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,""+'"'+"","")
	cWord := strtran(cWord,"?","")

Return(cWord)
/*/{Protheus.doc} LoadNwData
Atualiza o objeto com a reexecu??o da query
@type function
@version  
@author tevez
@since 26/08/2021
@param _oMBrowse, variant, param_description
@param cQuery, character, param_description
@return variant, return_description
/*/
Static Function LoadNwData(_oMBrowse,cQuery)
	//oBrwJira:CleanFilter(.T.) // Limpa o Filtro
	//oBrwJira:SetQuery(cQuery) // Seta um nova query
	//oBrwJira:SetColumns(QryCols(cQryAlias))
	//oBrwJira:SetAlias(cQryAlias)
	oBrwJira:UpdateBrowse(.T.) // Atualiza os itens do browser
	//aMarcados := {}
	//aSC5Locks := {}
	//JraMarkAll(cQryAlias,.f.)
	oBrwJira:Refresh() // Aplica o Refresh no browser

	//aMarcados := {} //Controla as marcacoes da coluna markbrowse

	While !eof()
		nPos := ascan(aMarcados, {|x| x[1] == (cQryAlias)->SZ8REC })
		if nPos == 0
			aadd(aMarcados,{(cQryAlias)->SZ8REC,.f.})
		endif

		dbskip()
	Enddo

Return
/*/{Protheus.doc} ChkNwData
Reexecuta a query e atualiza o objeto
@type function
@version  
@author tevez
@since 26/08/2021
@param _oMBrowse, variant, param_description
@param cQuery, character, param_description
@return variant, return_description
/*/
Static Function ChkNwData(_oMBrowse,cQuery)
	Local aQryarea := {} //(cQryAlias)->( GetArea() )
	//oBrwJira:CleanFilter(.T.) // Limpa o Filtro
	oBrwJira:SetQuery(cQuery) // Seta um nova query
	//oBrwJira:SetColumns(QryCols(cQryAlias))
	//oBrwJira:SetAlias(cQryAlias)
	oBrwJira:UpdateBrowse(.T.) // Atualiza os itens do browser

	oBrwJira:Refresh() // Aplica o Refresh no browser

	aQryarea := (cQryAlias)->( GetArea() )
	DBSelectArea(cQryAlias)
	DBGotop()



	//aMarcados := {} //Controla as marcacoes da coluna markbrowse

	While !eof()
		nPos := ascan(aMarcados, {|x| x[1] == (cQryAlias)->SZ8REC })
		if nPos == 0
			aadd(aMarcados,{(cQryAlias)->SZ8REC,.f.})
		endif

		dbskip()
	Enddo
	oBrwJira:GoTo(1,.t.)
	RestArea( aQryArea )
Return

/*/{Protheus.doc} DtosXML
Fun??o para obter a data no formato AAAA-MM-DD

@param dData: informa a data para realizar a conversao
@return reotno em string

@author Carlos Galimberti
@since 25/08/2019
@version P12.1.17
/*/
static function dtosxml(dData)
	dData := iif(valtype(ddata)== "C",stod(ddata),ddata)
return LEFT(dtos(dData),4)+'-'+Substr(dtos(dData),5,2)+'-'+substr(dtos(dData),7,2)

/*/{Protheus.doc} SetPrior
Fun??o para definir a prioridade de execu??o para todos os pedidos selecionados em tela.

@param dData: informa a data para realizar a conversao
@return Retorno o conte?do esperado.

@author Carlos Galimberti
@since 25/08/2019
@version P12.1.17
/*/
Static function SetPrior(aMark,cAlias,oBrowse)

	Local aItems as array
	Local nLevelP as numeric
	Local nOpca as numeric
	Local aQryArea as array
	Local aSC5Area as array
	Local aArea    as array

	Private oSetPrior as Object

	if  aScan(aMark, {|x| x[2] == .T.}) <= 0
		Aviso("Prioridade","N?o h? itens selecionados no grid. Por favor, marque os itens que deseja definir prioridade.",{"OK"},3)
		Return
	ENDIF


	aItems := {}
	For nLevelP := 1 to 100
		aadd(aItems,"Grau "+ Alltrim(Strzero(nLevelP,3)))
	NEXT

	DEFINE DIALOG oSetPrior TITLE "Definir Grau de Prioridade" FROM 180,180 TO 450,700 PIXEL
	// Usando New
	cCombo1:= Right(aItems[1],3)
	oCombo1 := TComboBox():New(50,02,{|u|if(PCount()>0,cCombo1:=Right(u,3),cCombo1)},;
		aItems,250,20,oSetPrior,,{||/*MsgAlert(cCombo1)*/};
		,,,,.T.,,,,,,,,,'cCombo1')

	ACTIVATE DIALOG oSetPrior CENTERED ON INIT ( EnchoiceBar( oSetPrior, { || oSetPrior:End(), nOpca := 1 }, { ||  oSetPrior:End(), nOpca := 2 },,  ) )

	if nOpca == 1 // Bot?o confirmar.

		aArea    := GetArea()
		aQryArea := (cAlias)->(GetArea())
		aSC5Area := SC5->( GetArea() )

		DBSelectArea(cAlias)
		DbGotop()
		While !eof()

			if (nPos := aScan(aMark, {|x| x[1] == (cAlias)->SZ8REC})) > 0

				if aMark[nPos,2] // Foi Selecionado

					DBSelectArea("SC5")
					DBSetOrder(1)
					If DBSeek(xFilial("SC5") + (cAlias)->Z8_WORKLOG )
						/*Desabilitado lock neste bloco, pois estah lockado quando ? selecionado*/
						RecLock("SC5",.F.)
						SC5->C5_PWMS := cCombo1
						//MsUnlock()
					Endif

					Reclock(cAlias,.f.)
					(calias)->C5_PWMS := cCombo1
					MsUnlock()

				Endif
			Endif
			DBSelectArea(cAlias)
			DBSkip()

		Enddo
		oBrwJira:UpdateBrowse(.F.,.T.) // Atualiza os itens do browser
		oBrwJira:Refresh() // Aplica o Refresh no browser

		RestArea(aQryArea)
		RestArea(aSC5Area)
		RestArea(aArea)
	Endif
return

Static Function LoadLTDiff(cINProd,cINPedido)

	Local cQry as string
	Local aLotesDiff as array
	Local cQryAlias  as string
	Private oLotesDIFF as object
	Private oDlgLotesDif as object
	Private oFont       as object

	cQry :=  "SELECT * FROM [dbo].[vw_estoque_spark_leef] "
	if AT(",",cINProd) = 0
		cQry +=  " WHERE B1_COD = '" + cINProd + "' "
	else
		cINProd := FormatIN(cINProd,",")
		cQry +=  " WHERE B1_COD IN " + cINProd
	endif

	cQry += " AND SALDO_PROTHEUS > SALDO_SPARK "
	cQryAlias := GetNextAlias()

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cQryAlias,.T.,.T.)

	aLotesDiff := {}
	While !eof()

		aadd(aLotesDiff,{LEFT((cQryAlias)->LOTE_SPARK,20),(cQryAlias)->SALDO_SPARK,(cQryAlias)->VALIDADE_SPARK,;
			(cQryAlias)->LOTE_PROTHEUS,(cQryAlias)->SALDO_PROTHEUS,(cQryAlias)->VALIDADE_PROTHEUS,;
			(cQryAlias)->SALDO_GERAL,(cQryAlias)->DIVERGENCIA_VALIDADE})
		DBSkip()
	End
	(cQryAlias)->( DBCloseArea() )

	If  Len(aLotesDiff) > 0 .and. !empty(cINPedido)

		DEFINE DIALOG oDlgLotesDif TITLE "Diverg?ncia de Lotes - PEDIDO: "+ cInPedido +" Produto: " +cInProd FROM 0,0 To 40,150
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgLotesDif, oDlgLotesDif:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oLotesDiff ;
			FIELDS	"" ;
			HEADER	"Lote SPARK","Saldo SPARK",;  //	1
		"Validade SPARK",;			// 2
		"Lote PROTHEUS",;			//	3
		"Saldo PROTHEUS",;			// 	4
		"Validade PROTHEUS",;		// 5
		"Divergencia Saldo",;			// 	6
		"Divergencia Validade";		// 7
		SIZE 242, 110 OF oPanelMeio PIXEL
		oLotesDIFF:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aLotesDiff[oLotesDiff:nAt] }

		oLotesDiff:SetArray( aLotesDiff )
		oLotesDiff:bLine := bLine

		ACTIVATE MSDIALOG oDlgLotesDif CENTERED ON INIT ( EnchoiceBar( oDlgLotesDif, { || oDlgLotesDif:End() }, { ||  oDlgLotesDif:End() },,  ) )

	Endif
Return aLotesDiff








// ################################################   TELAmonitor tocsv  #############COMMAND

User Function LF2CSV22
	Local cPerg := PadR( "JAPI01", 10 )
	Local nOpcA		:= 0
	local nX := 0
	Private cCadastro	:= 'Leitura WorkLog'
	Private  dDataIni,dDataFim,lEnd
	Private oTable := Nil
	Private cTrabSZ2
	Private aStruct	:= SZ2->(DbStruct())
	Private aFields := {}
	aAdd(aFields, {'Z8_INTEGRA','C',3,0}) 	// Está Integrado ?
	aAdd(aFields, {'Z8_EMPRE','C',2,0}) 	// Grupo de Empresa
	aAdd(aFields, {'Z8_PROBLEM','C',150,0}) // Problema/Motivo da Não Integrção
	For nX := 1 To Len(aStruct)
		aAdd(aFields,{aStruct[nX][1], aStruct[nX][2], aStruct[nX][3], aStruct[nX][4]} )
	Next nX
	aStruct:=aFields

	u_MyPutSx1( cPerg ,{"01","Data Inicla WorkLog   ? " ,"Data inicio            ? ","Start Date            ? "  ,"mv_ch1","D", 8,0,"G","   " ,"mv_par01"})
	u_MyPutSx1( cPerg ,{"02","Data Final  WorkLog   ? " ,"Data finale            ? ","End  Date            ? "  ,"mv_ch2","D", 8,0,"G","   " ,"mv_par02"})
	Pergunte(cPerg,.F.)
	FormBatch( cCadastro, {'Esta rotina tem por objetivo consumir API do JIRA/TEMPO/AD.',;
		'Deve ser informada a Data inicial de leitura:',;
		'Ex.: 01/11/21' }, ;
		{{ 5, .T., {|o| Pergunte( cPerg, .t. ) }}, ;
		{ 1, .T., {|o| nOpcA:=1, o:oWnd:End() }}, ;
		{ 2, .T., {|o| o:oWnd:End() }}} )
	If ( nOpcA == 1 )
		dDataIni		:= mv_par01
		dDataFim:=mv_par02
		if  Empty( dDataIni )
			MsgStop( 'Informe  a data inicial !', cCadastro )
			Return
		EndIf
		If oTable <> Nil
			oTable:Delete()
			oTable := Nil
		Endif
		oTable := FWTemporaryTable():New()
		oTable:SetFields(aFields)
		oTable:AddIndex("01", {"Z8_WORKLOG"} )
		oTable:Create()
		cTrabSZ2 := oTable:GetAlias()
		aRetIt:={}
		// Processa( {|lEnd| aRetIt := ApiJira(dDataIni,dDataFim,@lEnd) }, cCadastro, 'Processando JIra Monitor ...' )
		MsAguarde({|lEnd| ApiJira(dDataIni,dDataFim,@lEnd) }, "Aguarde...", "Processando Registros...")

		WLBROW(aStruct)
		If oTable <> Nil
			oTable:Delete()
			oTable := Nil
		Endif
	EndIf
return

Static Function WLBROW(aStruct)
	Local nX
	local ACOLUMNS := {}
	dbSelectArea( cTrabSZ2 )
	(cTrabSZ2)->(DbGoTop())
	aColumns := {}
	aFilter  := {}
	For nX := 1 To Len(aStruct)
		//Columns
		If	alltrim(aStruct[nX][1]) $'Z8_INTEGRA|Z8_EMPRE|Z8_WORKLOG|Z8_PROBLEM|Z8_EC10|Z8_USERID|Z8_ROLE'
			if "Z8_PROBLEM"$aStruct[nX][1]
				cTitulo := "Problemas"
				cPicU	:= "@!"
			elseif "Z8_EMPRE"$aStruct[nX][1]
				cTitulo := "Empresa"
				cPicU	:= '@!'
			elseif "Z8_INTEGRA"$aStruct[nX][1]
				cTitulo := "INTEGRADO?"
				cPicU	:= '@!'
			else
				cTitulo := RetTitle(aStruct[nX][1])
				cPicU	:= PesqPict("SZ2",aStruct[nX][1])
			endif
//              Aadd(aColumns, {&("cTitulo" ),;
//                      &("'aStruct[" + cvaltochar(nX) + "][1]'") ,;
//                      &("'"+cPicU+"'" ) ,;
//                      &("'aStruct[" + cvaltochar(nX) + "][3]'"),;
//                      &("'aStruct[" + cvaltochar(nX) + "][4]'"),;   
//                      &("'aStruct[" + cvaltochar(nX) + "][2]'"),;
//                      ".T."})     

			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &("{||"+aStruct[nX][1]+"}") )
			aColumns[Len(aColumns)]:SetTitle(cTitulo)
			aColumns[Len(aColumns)]:SetSize(aStruct[nX][3])
			aColumns[Len(aColumns)]:SetDecimal(aStruct[nX][4])
			aColumns[Len(aColumns)]:SetPicture(cPicU)
			aColumns[Len(aColumns)]:SetID(aStruct[nX][1] )
			//Filters
			//	aAdd(aFilter, {aStruct[nX][1],cTitulo, aStruct[nX][2], aStruct[nX][3], aStruct[nX][4], cPicU} )
		endif
	Next nX





	//oDlg = TDialog():New(0, 0, 600, 800,,,,,,,,,,.T.)
	//DEFINE MSDIALOG oDlg FROM 0,0 TO oMainWnd:nClientHeight - 70, oMainWnd:nClientWidth - 10 OF oMainWnd PIXEL TITLE "Monitor / Comparador - WorkLogs "

	oBrowse := FWMBrowse():New()
	dbSelectArea( cTrabSZ2 )
	oBrowse:SetTemporary(.T.) //Using Temporary Table
	oBrowse:SetAlias(cTrabSZ2) //Temporary Table Alias
//    oBrowse:SetFields(aColumns)
	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'SIM'", "GREEN", "Integrado")
	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'NAO'", "RED", "Somente Jira")
	oBrowse:SetColumns(aColumns)

	oBrowse:SetOnlyFields({'Z8_INTEGRA','Z8_EMPRE','Z8_WORKLOG','Z8_PROBLEM','Z8_EC10','Z8_USERID','Z8_ROLE'})


	oBrowse:setMenuDef('WLBROW')


	//oBrowse:SetUseFilter(.T.) //Using Filter
	//oBrowse:OptionReport(.F.) //Disable Report Print
	// oBrowse:SetOwner()
	oBrowse:SetDescription('Jira2eCore')
	//oBrowse:SetFieldFilter(aFilter) //Set Filters
	//oBrowse:SetFields(aColumns)
	oBrowse:DisableDetails()
	oBrowse:ForceQuitButton()

	oBrowse:Activate()

	//ACTIVATE MSDIALOG oDlg CENTERED

	If oTable <> Nil
		oTable:Delete()
		oTable := Nil
	Endif
Return

static Function ApiJira(dDataIni,dDataFim,lEnd)
	Local cWkLgList:=''
	Local lRet := .T.
	Local kk
	Local lWLcontinua:=.T.
	Local oIssue
	Local cIssue
	Local lenJson
	Local cGerame
	Local oGerame
	Local cCatCod
	Local oProdu
	Local cProdu
	Local cProduto
	Local ixi
	Local cWorklogId:=''
	Local cIssueId  :=''
	Local cUserId   :=''
	Local nDis :=1
	Local aJsonRET:={}
	default dDataIni := ctod('01/11/2021')
	private aJiraDePa :=  {}
	private cListaSem := ''
	dDtaTmp:=dDataIni
	nDis:=dDataFim-dDataIni
	if nDis<=0
		nDis:=1
	endif
	aJsonRET:={}
	While dDtaTmp<=dDataFim
		conout("##AMonitor Jira - Lendo dia  " + dtoc(dDtaTmp))


		cDtaFin:=dtos(dDtaTmp)
		cDtaFin:=left(cDtaFin,4)+'-'+substr(cDtaFin,5,2)+'-'+right(cDtaFin,2)
		xHora:=SubHoras(time(),'01:00:00')
		xdec:=((xhora-int(xHora))*100)
		xHora:=strzero(int(xHora),2)+":"+strzero(xdec,2)+":00"
		cMilSeg:=FWTimeStamp(4,dDataIni,xHora)+'000'
		cUrl1a := cUrl1+cMilSeg
	/* CONSULTA   cUrl1 'api/latest/worklog/updated?since=' + cMilSeg  */ 
		// conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO URL " +cNextPg+" ##### ")
		//aWkLgList:=U_e_Rest(cUrl1a)
		aWkLgList:=U_e_Rest(cUrl6,'{"from":"'+cDtaFin+'","to":"'+cDtaFin+'"}',"POST")
		cWkLgList:=aWkLgList[1,1]
		oWLJson := JsonObject():New()
		cError:= oWLJson:FromJson(cWkLgList)
		IF !Empty(cError)
			conout("##APILEEFJIRA - REST - GET - cWkLgList  ## Erro  =  "+cError)
			ConErr(cError)
			FreeObj(oWLJson)
			lRet := .F.
		else
			lenJson := len(oWLJson)
			if lenJson > 0

				aJsonID:={}
				for ixi := 1 to lenJson
					cWorklogId:=alltrim(cValtoChar(oWLJson[ixi]['originId']))
					dWorklogId:=cValtoChar(iif(Valtype(oWLJson[ixi]['dateUpdated'])<>'U',oWLJson[ixi]['dateUpdated'],0))
					dWorklogId:=stod(strtran(left(dWorklogId,10),'-',''))
					// conout("Monitor Jira - No dia " + dtoc(dDtaTmp) + " lendo " + ALLTRIM(CVALTOCHAR( IXI )) +"/"+alltrim(CVALTOCHAR( lenJson ))  + ") id("+cWorklogId+") Updt("+dtoc(dWorklogId)+")" )
					if dWorklogId < (date()-31 )
						loop
					endif
					nRecSZ2:= 0
					cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z8_DATA ,'01' EMPRESA "
					cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
					cQry += " WHERE SZ21.Z8_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*'"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z8_DATA,'02' EMPRESA "
					cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
					cQry += " WHERE SZ22.Z8_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*'"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z8_DATA,'05' EMPRESA "
					cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
					cQry += " WHERE SZ25.Z8_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*'"
					If Select("TMP") <> 0
						DBSelectArea("TMP")
						TMP->( DBCloseArea() )
					EndIf
					TCQUERY cQry NEW ALIAS "TMP"
					dbSelectArea("TMP")
					nRecSZ2:= TMP->RECSZ2
					if nRecSZ2 == 0
						//aadd(aJsonID,{cWorklogId,IXI,TMP->EMPRESA,iif(nRecSZ2>0,.T.,.F.),''})
						//              #1       #2        #3                #4          #5
						MsProcTxt("("+dtoc(dDtaTmp)+")  ID  " + cValToChar(cWorklogId) + " ("+cValToChar(IXI) +" de " + cValToChar(lenJson) + ")")
						dbSelectArea( cTrabSZ2 )
						RecLock(cTrabSZ2,.T.)
						//	aadd(aJsonID,{cWorklogId,IXI,TMP->EMPRESA,iif(nRecSZ2>0,.T.,.F.),''})
						(cTrabSZ2)->Z8_WORKLOG:=cWorklogId
						(cTrabSZ2)->Z8_EMPRE:=TMP->EMPRESA
						(cTrabSZ2)->Z8_INTEGRA:=iif(nRecSZ2>0,"SIM","NAO")
//					(cTrabSZ2)->Z8_FILIAL:=xFilial()
						MSUNLOCK()
					endif
					TMP->( dbCloseArea() )
				Next IXI
				// conout("Irá listar aJsonID com -> "+cvaltochar(len(aJsonID))+" de "+cvaltochar(lenJson))
				for ixi := 1 to lenJson
					cListaSem:=''
					lWLcontinua:=.T.
					cWorklogId:=alltrim(cValtoChar(oWLJson[ixi]['originId']))
					dbSelectArea( cTrabSZ2 )
					DbSetorder(1)
					if !((cTrabSZ2)->(DbSeek(cWorklogId)))
						loop
					endif

					//MsProcTxt("("+dtoc(dDtaTmp)+")Leitura do WorkLog ID  " + cValToChar(cWorklogId) + " ("+cValToChar(IXI) +" de " + cValToChar(lenJson) + ")")
					if val(cWorklogId) > 0
						if !(oWLJson[ixi]:HasProperty("attributes"))
							cListaSem := " Falta Attributes(IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)

							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								endif
								MSUNLOCK()
							endif
							loop
						endif
						if !(oWLJson[ixi]:HasProperty("issue"))
							cListaSem := " Falta Issue(IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								endif
								MSUNLOCK()
							endif
							loop
						endif
						jattri:= oWLJson[ixi]['attributes']
						jissue:= oWLJson[ixi]['issue']
						if !(jissue:HasProperty('id'))
							cListaSem := " Falta [issue][id](IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								endif
								MSUNLOCK()
							endif
							loop
						else
							cIssueId  :=cValtochar(oWLJson[ixi]['issue']['id'])
						endif
						if !(jissue:HasProperty('accountKey'))
							cListaSem := " Falta [issue][accountKey](IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								endif
								MSUNLOCK()
							endif
							loop
						else
							cAccKey   :=cValtochar(oWLJson[ixi]['issue']['accountKey'])
						endif
						if !(jattri:HasProperty('_OnCall_'))
							cListaSem := " Falta  [attributes][_OnCall_] (IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							loop
						else
							cOnCall   :=lower(cValtochar(oWLJson[ixi]['attributes']['_OnCall_']['value']))
						endif
						if !(jattri:HasProperty('_Role_'))
							cListaSem := " Falta  [attributes][_Role_] (IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							loop
						else
							cOnRole   :=lower(cValtochar(oWLJson[ixi]['attributes']['_Role_']['value']))
						endif
						if !(oWLJson[ixi]:HasProperty('started'))
							cListaSem := " Falta  [started] (IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							loop
						else
							cDataIni  :=left(cValtochar(oWLJson[ixi]['started']),10)
						endif
						if !(oWLJson[ixi]:HasProperty('billableSeconds'))
							cListaSem := " Falta  [billableSeconds] (IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							loop
						else
							cTempoBil :=strzero(((oWLJson[ixi]['billableSeconds']/60)/60),5,2)
						endif
						if !(oWLJson[ixi]:HasProperty('timeSpentSeconds'))
							cListaSem := " Falta  [timeSpentSeconds] (IT Team) "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							loop
						else
							cTempoSpt :=strzero(((oWLJson[ixi]['timeSpentSeconds']/60)/60),5,2)
						endif
						cListaSem := ''
						cCliente  :=left(cAccKey,6)
						dbSelectArea( cTrabSZ2 )
						(cTrabSZ2)->(DbSetorder(1))
						if (cTrabSZ2)->(DbSeek(cWorklogId))
							if RecLock(cTrabSZ2,.F.)
								(cTrabSZ2)->Z8_EC10:=cAccKey
								(cTrabSZ2)->Z8_CLIENTE:=cCliente
								(cTrabSZ2)->Z8_DATA:=stod(strtran(cDataIni,'-',''))
								(cTrabSZ2)->Z8_ROLE:=upper(cOnRole)
								(cTrabSZ2)->Z8_HORAS:=val(cTempoBil)
								(cTrabSZ2)->Z8_ONCALL:=iif(cOnCall=='false','2','1')
								(cTrabSZ2)->Z8_GERAME:=iif(cGerame=='false','2','1')
								(cTrabSZ2)->Z8_CATCODE:=iif(cCatCod=='false','2','1')
								(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								MSUNLOCK()
							endif
						endif
						cCliente  :=left(cAccKey,6)
						cCodEmp:=''
						cCodFil:=''
						aQryAcId:= U_QryAcID(cAccKey,cDataIni)
						cQry    := aQryAcId[1]
						cCodEmp	:= aQryAcId[2]
						cCodFil	:= aQryAcId[3]
						if !Empty(cCodEmp)
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_EMPRE:=cCodEmp
									MSUNLOCK()
								endif
							endif
							//conout("WorkLog ID " + cWorklogId + " na lista para ser adicionado na Empresa "+ cCodEmp + " Filial "+cCodFil)
							cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
							aWkLgList:= U_e_Rest(cURLWL)
							cGeratxt:=aWkLgList[1,1]
							oGerame := JsonObject():New()
							aResult:={}
							cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
							if Empty(cError)
								if aScan(aResult,"['category']['categorytype']['name']")<>0
									//if (type("oGerame['category']['categorytype']['name']") <> 'U')
									if Valtype(oGerame['category']['categorytype']['name']) <> 'U'
										cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABLE','true','false')
										cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
										if upper(cGerame) == "FALSE"  .and. upper(oGerame['category']['categorytype']['name']) == ("INTERNO" .or. "INTERNAL")
											cCatCod:=oGerame['category']['key']
										endif
									else
										cListaSem := "  AccountID "+cAccKey+ " Não encontrado "
										dbSelectArea( cTrabSZ2 )
										DbSetorder(1)
										if (cTrabSZ2)->(DbSeek(cWorklogId))
											if RecLock(cTrabSZ2,.F.)
												(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
											endif
											MSUNLOCK()
										endif
										lWLcontinua:=.F.
										cGerame:='false'
										cCatCod:='false'
									endif
								else
									cListaSem := "  AccountID "+cAccKey+ " Json ERRO -(IT TEAM) "
									dbSelectArea( cTrabSZ2 )
									DbSetorder(1)
									if (cTrabSZ2)->(DbSeek(cWorklogId))
										if RecLock(cTrabSZ2,.F.)
											(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
										endif
										MSUNLOCK()

									endif
									lWLcontinua:=.F.
									cGerame:='false'
									cCatCod:='false'
								endif
							else
								cListaSem := "  AccountID "+cAccKey+ " Json ERRO -(IT TEAM) URL-> "+cURLWL
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
								lWLcontinua:=.F.
								cGerame:='false'
								cCatCod:='false'
							endif
							if cCatCod = '0000'    // 0000 = interno.  empresa 01 , filial 0101
								cCodEmp:='01'
								cCodFil:='0101'
							endif
							FreeObj(oGerame)
							if lWLcontinua
								cURLWL:=strtran(cUrl4 ,'%IDWORKLOG%',cWorklogId)
								cURLWL:=strtran(cURLWL ,'%IDISSUE%',cIssueId)
								aWkLgList:=U_e_Rest(cURLWL)
								cIssue:=aWkLgList[1,1]
								if !("errorMessages"$cIssue)
									oIssue := JsonObject():New()
									cError:= oIssue:FromJson(cIssue)
									if Empty(cError)
										cUserId:=oIssue['author']['name']
										for kk:=1 to len(aJiraDePa)
											if aJiraDePa[kk,1] == alltrim(cUserId)
												cUserId := aJiraDePa[kk,2]
												exit
											endif
										Next

									else
										cUserId:=''
									endif
									FreeObj(oIssue)
									if !(cUserId == '')   //CatCod == 'true'
										cURLWL:=strtran(cUrl3 ,'%VARIAVELNOME%',cUserId)   // consulta do worklogid
										aWkLgList:=U_e_Rest(cURLWL)
										cProduto :=aWkLgList[1,1]
										oProdu := JsonObject():New()
										cError:= oProdu:FromJson(cProduto)
										if Empty(cError)
											cProdu:=oProdu['employeeNumber']
										else
											cProdu:=''
										endif
										FreeObj(oProdu)
									else
										cProdu:= cOnRole
									endif
								else
									cListaSem := "  ,IssueID "+cIssueId+", AccountID "+cAccKey+ " (IT TEAM) ERRO JsonRetorno:  " + cIssue +" "
									dbSelectArea( cTrabSZ2 )
									DbSetorder(1)
									if (cTrabSZ2)->(DbSeek(cWorklogId))
										if RecLock(cTrabSZ2,.F.)
											(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
										endif
										MSUNLOCK()
									endif
								endif
							endif
						else
							cListaSem += " ,IssueID "+cIssueId+", AccountID "+cAccKey+ " não existe contrato válido no Protheus "
							dbSelectArea( cTrabSZ2 )
							DbSetorder(1)
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z8_PROBLEM := alltrim((cTrabSZ2)->Z8_PROBLEM) +  cListaSem
								endif
								MSUNLOCK()
							endif
						endif
					endif
				Next
				FreeObj(oWLJson)
			endif
		endif
		// dDtaTmp:=dDataFim
		dDtaTmp++
	enddo
Return()








//  User Function ACC00004()
//  
//  Local aArea   := GetArea()
//  Local oBrowse
//  Local aColCnx := AddFields()
//      oBrowse := FWMBrowse():New()
//      DBSelectArea(cTrabSZ2)   
//  	(cTrabSZ2)->(DBGoTop()) 
//  	oBrowse:SetAlias(cTrabSZ2)
//      oBrowse:setMenuDef('ACC00004')    
//  	oBrowse:SetOnlyFields({'Z8_WORKLOG','Z8_PROBLEM','Z8_EMPRE','Z8_EC10','Z8_USERID','Z8_INTEGRA'})
//  	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'SIM'", "GREEN", "Integrado")
//  	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'NAO'", "RED", "Somente Jira")    
//  	oBrowse:SetDescription('Monitor / Comparador WorkLog Jira - > Protheus(e-Core)')
//  	oBrowse:DisableDetails()
//      oBrowse:ForceQuitButton()
//  
//  	//oBrowse:ColumnsFields(aColumns)
//  	
//       RestArea(aArea)
//  return oBrowse
//  


// #include 'protheus.ch'
// #include 'fwmvcdef.ch'
// 
// /*/{Protheus.doc} ACC00004
//     Tela de log de integração
//     @type User Function
//     @author Fernando Oliveira Feres
//     @since 22/10/2020
//     @version 1.0
//     @param param, param_type, param_descr
//     @return return, return_type, return_description
//     @example
//     (examples)
//     @see (links_or_references)
//     /*/
// User Function ACC00004()
// 
// Local aArea   := GetArea()
// Local oBrowse
// Local aColCnx := AddFields()
//     
//     DBSelectArea("ZKV")
//     ZKV->(DBSetIndex(RetSqlName("ZKV")+"2"))
//     ZKV->(DBSetOrder(2))
//     OrdDescend(2,RetSqlName("ZKV")+"2" , .T.)
//     ZKV->(DBGoTop())
// 
//     oBrowse := FWMBrowse():New()
//     DBSelectArea("ZKV")    
// 
//     oBrowse:SetAlias("ZKV")
//     oBrowse:SetFields(aColCnx)
//     oBrowse:setMenuDef('ACC00004')    
// 
//     oBrowse:SetOnlyFields({'ZKV_ID','ZKV_LAYOUT','ZKV_ETAPA','ZKV_DATAIN','ZKV_HORAIN','ZKV_HRINI2','ZKV_HRINI3','ZKV_HRINI4','ZKV_HRINI5','ZKV_NUMPAR'})
// 
//     oBrowse:AddLegend("ZKV_ETAPA == '1'", "BLUE", "Requisitando")
//     oBrowse:AddLegend("ZKV_ETAPA == '2'", "ORANGE","Preparando dados")
//     oBrowse:AddLegend("ZKV_ETAPA == '3'", "PINK", "Enviando")
//     oBrowse:AddLegend("ZKV_ETAPA == '4'", "YELLOW", "Processando")
//     oBrowse:AddLegend("ZKV_ETAPA == '5'", "GREEN", "Concluído")
//     
// 	oBrowse:SetDescription('Log de Integracao')
// 	oBrowse:DisableDetails()
//     oBrowse:ForceQuitButton()
// 
//    // oBrowse:Activate()
// 
//      RestArea(aArea)
// return oBrowse
// 
// Static Function AddFields()
// 
//     Local aColumns 	:= {}
//     Local cDic      := "SX3"
//     Local cAliasTmp := "SX3TST"
//     Local cFiltro   := ""
// 
//     cFiltro := "X3_CAMPO == 'ZKV_ID'     .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_LAYOUT' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_ETAPA'  .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_DATAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HORAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI2' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI3' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI4' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI5' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_NUMPAR' "
// 
//     cAliasTmp := "SX3TST"
//     
//     OpenSXs(NIL, NIL, NIL, NIL, NIL, cAliasTmp, cDic, NIL, .F.)
//     (cAliasTmp)->(DbSetFilter({|| &(cFiltro)}, cFiltro))
//     (cAliasTmp)->(DbGoTop())
//     
//     While ! (cAliasTmp)->(Eof())
//         If X3Uso( &("(cAliasTmp)->X3_USADO")) .And. cNivel >= &("(cAliasTmp)->X3_NIVEL")
//         
//             Aadd(aColumns, {&("(cAliasTmp)->X3_TITULO"),;
//                     &("(cAliasTmp)->X3_CAMPO"),;
//                     &("(cAliasTmp)->X3_PICTURE"),;
//                     &("(cAliasTmp)->X3_TAMANHO"),;
//                     &("(cAliasTmp)->X3_DECIMAL"),;   
//                     &("(cAliasTmp)->X3_TIPO"),;
//                     ".T."})     
//                                         
//         EndIf        
//         
//         (cAliasTmp)->(dbSkip())
//     EndDo
// 
// Return(aColumns)





Function U_EGETWK(dLFDtIni )

Default d
	xHora:=SubHoras(time(),'01:00:00')
	xdec:=((xhora-int(xHora))*100)
	xHora:=strzero(int(xHora),2)+":"+strzero(xdec,2)+":00"
	conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO A PARTIR DE :" +cvaltochar(xHora)+" ##### ")
	cMilSeg:=FWTimeStamp(4,dDtaIni,xHora)+'000'
	cUrl1a := cUrl1+cMilSeg
	cNextPg:=cUrl1a
	/* CONSULTA   cUrl1 'api/latest/worklog/updated?since=' + cMilSeg  */ 
	conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO URL " +cNextPg+" ##### ")
	While !(Empty(cNextPg)) .and. !(lEnd)
		aWkLgList:=U_e_Rest(cNextPg)    //  #### CONSUMO URL1  - Parametro SINCE ?  
		cWkLgList:=aWkLgList[1,1]

		oJson := JsonObject():New()
		cError:= oJson:FromJson(cWkLgList)
		IF Empty(cError)
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## VAI TESTAR O JSON "+cNextPg)
			aArrWL:= iif(Valtype(oJson['values'])<>'U',oJson['values'],Nil)
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## passou o objeto para -> oArrWL - com "+alltrim(cValtochar(len(aArrWL)))+" elementos")
			cNextPg :=oJson['nextPage']
			lLastPg :=oJson['lastPage']
			if !(lLastPg)
				cNextPg:= STRTRAN(cNextPg,"https://jira.e-core.com/rest/",'')
			else
				cNextPg:=''
			endif
			cUrl1a:=cNextPg
			aDatah:=u_xTimeStamp(right(alltrim(cUrl1a),13))
		else
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## Erro  =  "+cError)
			ConErr(cError)
			setRestFault(400)
			lLastPg := .T.
			lRet := .F.
		endif
		FreeObj(oJson)
		if lRet
			For nCountWL := 1 to len(aArrWL)
				If lEnd
					//Alert("Processamento cancelado!")
					Exit
				Endif
				oArrWL:=aArrWL[nCountWL]
				cWorklogId:=cValtoChar(iif(Valtype(oArrWL['worklogId'])<>'U',oArrWL['worklogId'],0))
				dWorklogId:=cValtoChar(iif(Valtype(oArrWL['updatedTime'])<>'U',oArrWL['updatedTime'],0))
				aDatah:=u_xTimeStamp(dWorklogId)
				if aDatah[1] > dDtaFim
					nCountWL :=len(aArrWL)
					cNextPg:=''
					exit
				endif
				if val(cWorklogId) > 0
					conout("##APILEEFJIRA - REST - UPDATE SCHEDULE  WORKLOGID "+cWorklogId+"  in " + dWorklogId )
			        /* CONSULTA   cUrl2 'tempo-timesheets/4/worklogs/%IDWORKLOG%' */
					cURLWL:=strtran(cUrl2 ,'%IDWORKLOG%',cWorklogId)   // consulta do worklogid
					aWkLgList:=U_e_Rest(cURLWL)
					cOWorklog:=aWkLgList[1,1]
					oJson := JsonObject():new()
					oJson:fromJson(cOWorklog)
					if oJson == NIL
						MsgAlert("Falha ao popular JsonObject do ID " + cWorklogId, " Leitura Jira")
						loop
					endif
					if (oJson:HasProperty("attributes"))
						jRet:= oJson:GetJsonObject("attributes")
						if !(jRet:HasProperty("_OnCall_"))
							cListaSem+="Não Existe _OnCall_ no Json do ID " + cWorklogId + CRLF
							conout("cListaSem -> " + cListaSem)
							MsgAlert("Não Existe _OnCall_ no Json do ID " + cWorklogId, " Leitura Jira")
							loop
						endif
						if !(jRet:HasProperty("_Role_"))
							cListaSem+="Não Existe _Role_ no Json do ID " + cWorklogId + CRLF
							conout("cListaSem -> " + cListaSem)
							MsgAlert("Não Existe _Role_ no Json do ID " + cWorklogId, " Leitura Jira")
							loop
						endif
					endif

					if !('errorMessages'$cOWorklog)
						if (FWJsonDeserialize(cOWorklog,@oWorklog))
							if !(oJson:HasProperty("attributes"))
								cListaSem+="FAlta [attributes] no JIRA  -> " + cWorklogId + CRLF + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							endif
							if !(oJson:HasProperty("issue"))
								cListaSem+="Falta [issue] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							endif
							jattri:= oJson['attributes']
							jissue:= oJson['issue']
							if !(jissue:HasProperty('id'))
								cListaSem+="Falta [issue][id] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cIssueId  :=cValtochar(oJson['issue']['id'])
							endif
							if !(jissue:HasProperty('accountKey'))
								cListaSem+="Falta [issue][accountKey] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cAccKey   :=cValtochar(oJson['issue']['accountKey'])
							endif
							if !(jattri:HasProperty('_OnCall_'))
								cListaSem+="Falta [attributes][_OnCall_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cOnCall   :=lower(cValtochar(oJson['attributes']['_OnCall_']['value']))
							endif
							if !(jattri:HasProperty('_Role_'))
								cListaSem+="Falta [attributes][_Role_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cOnRole   :=lower(cValtochar(oJson['attributes']['_Role_']['value']))
							endif
							if !(oJson:HasProperty('started'))
								cListaSem+="Falta [started] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cDataIni  :=left(cValtochar(oJson['started']),10)
							endif
							if !(oJson:HasProperty('billableSeconds'))
								cListaSem+="Falta [billableSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cTempoBil :=strzero(((oJson['billableSeconds']/60)/60),5,2)
							endif
							if !(oJson:HasProperty('timeSpentSeconds'))
								cListaSem+="Falta [timeSpentSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cTempoSpt :=strzero(((oJson['timeSpentSeconds']/60)/60),5,2)
							endif
							FreeObj(oWorklog)
							cCliente  :=left(cAccKey,6)
							cCodEmp:=''
							cCodFil:=''
							aQryAcId:= U_QryAcID(cAccKey,cDataIni)
							cQry    := aQryAcId[1]
							cCodEmp	:= aQryAcId[2]
							cCodFil	:= aQryAcId[3]
							if !Empty(cCodEmp)
                            /* CONSULTA  cUrl5 "https://jira.e-core.com/rest/tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)*/
								cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
								aWkLgList:=U_e_Rest(cURLWL)
								cGeratxt:= aWkLgList[1,1]
								oGerame := JsonObject():New()
								aResult:={}
								cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
//								cError:= oGerame:FromJson(cGeratxt)
								if Empty(cError) //  (FWJsonDeserialize(cIssue,@oIssue))
									if aScan(aResult,"['category']['categorytype']['name']")<>0
										if Valtype(oGerame['category']['categorytype']['name'])<>'U'
											cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABLE','true','false')
											cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
											if upper(cGerame) == "FALSE"  .and. upper(oGerame['category']['categorytype']['name']) == ("INTERNO" .or. "INTERNAL")
												cCatCod:=oGerame['category']['key']
											endif
										else
											cXmsgErr+="Não encontrado a categorytype do AccountKey "+cAccKey + CRLF
											cGerame:='false'
											cCatCod:='false'
										endif
									else
										conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json ERRO - categorytype do AccountKey")
										cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json ERRO - categorytype do AccountKey" + CRLF
										lWLcontinua:=.F.
										cGerame:='false'
										cCatCod:='false'
									endif
								else
									cGerame:='false'
									cCatCod:='false'
								endif
								if cCatCod = '0000'    // 0000 = interno.  empresa 01 , filial 0101
									cCodEmp:='01'
									cCodFil:='0101'
								endif
								FreeObj(oGerame)
                       		/* CONSULTA  cUrl4 'api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%` */
								cURLWL:=strtran(cUrl4 ,'%IDWORKLOG%',cWorklogId)
								cURLWL:=strtran(cURLWL ,'%IDISSUE%',cIssueId)
								aWkLgList:=U_e_Rest(cURLWL)
								cIssue:=aWkLgList[1,1]
								if !("errorMessages"$cIssue)
									oIssue := JsonObject():New()
									cError:= oIssue:FromJson(cIssue)
									if Empty(cError)
										cUserId:=oIssue['author']['name']
										for kk:=1 to len(aJiraDePa)
											if aJiraDePa[kk,1] == alltrim(cUserId)
												cUserId := aJiraDePa[kk,2]
												exit
											endif
										Next

									else
										cUserId:=''
									endif
									FreeObj(oIssue)
									if !(cUserId == '')   //CatCod == 'true'
			            				/* CONSULTA  cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber" */
										cURLWL:=strtran(cUrl3 ,'%VARIAVELNOME%',cUserId)   // consulta do worklogid
										aWkLgList:=U_e_Rest(cURLWL)
										cProduto :=aWkLgList[1,1]
										oProdu := JsonObject():New()
										cError:= oProdu:FromJson(cProduto)
										if Empty(cError)
											cProdu:=oProdu['employeeNumber']
										else
											cProdu:=''
										endif
										FreeObj(oProdu)
									else
										cProdu:= cOnRole
									endif
									Reclock((__cArqTrab),.T.)
									(__cArqTrab)->Z2_EMPRE:=cCodEmp
									(__cArqTrab)->Z2_FILIAL:=cCodFil
									(__cArqTrab)->Z2_ACCOUNT:=cAccKey
									(__cArqTrab)->Z2_CLIENTE:=cCliente
									(__cArqTrab)->Z2_DATA:=stod(strtran(cDataIni,'-',''))
									(__cArqTrab)->Z2_ROLE:=upper(cOnRole)
									(__cArqTrab)->Z2_USERID:=cUserId
									(__cArqTrab)->Z2_WORKLOG:=cWorklogId
									(__cArqTrab)->Z2_HORAS:=val(cTempoBil)
									(__cArqTrab)->Z2_ONCALL:=iif(cOnCall=='false','2','1')
									(__cArqTrab)->Z2_GERAME:=iif(cGerame=='false','2','1')
									(__cArqTrab)->Z2_CATCODE:=iif(cCatCod=='false','2','1')
									(__cArqTrab)->Z2_PRODUTO:=cProdu
									(__cArqTrab)->Z2_DTENV:=date()
									MSUNLOCK()
								else
									conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ cIssue)
									cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue + CRLF

								endif
							else
								conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus")
								cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus" + CRLF
							endif
						endif
					else
						cRetErr+="WorkLog ID " + cWorklogId + " Messagem de Erro no retorno do Json." + CRLF
					endif
				endif
			Next
		endif
	enddo
