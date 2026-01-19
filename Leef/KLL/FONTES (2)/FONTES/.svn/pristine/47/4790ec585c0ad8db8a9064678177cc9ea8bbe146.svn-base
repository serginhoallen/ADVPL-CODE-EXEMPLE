#INCLUDE "PROTHEUS.CH"
#INCLUDE "Topconn.ch"
#INCLUDE "WMSA500.ch"

#DEFINE WMSA50001 "WMSA50001"
#DEFINE WMSA50002 "WMSA50002"
#DEFINE WMSA50003 "WMSA50003"
#DEFINE WMSA50004 "WMSA50004"
#DEFINE WMSA50005 "WMSA50005"
#DEFINE WMSA50006 "WMSA50006"
#DEFINE WMSA50007 "WMSA50007"
#DEFINE WMSA50008 "WMSA50008"
#DEFINE WMSA50009 "WMSA50009"
#DEFINE WMSA50010 "WMSA50010"
#DEFINE WMSA50011 "WMSA50011"
#DEFINE WMSA50012 "WMSA50012"

//-----------------------------------------------------------
// Embarques
/*/{Protheus.doc} WMSAKLL
Separação de Requisições para o WMS
Personalização baseada na WMSA500 Original

@author  Rafael Scheibler
@version P12.1.17
@Since	06/06/2019
@version 1.0

Rotina original tem Alias fixos, foram substituidos por GetNextAlias.
Rotina original usa Saldo da SB2 - personalizado para uso da SBF.
Rotina original mostra o saldo no armazém da OP, mas foi ajustado para
mostrar o saldo do B1_LOCPAD.

OPs do 40 podem solicitar produtos no 40 ou no 10 (apropriacao indireta).

/*/
//-----------------------------------------------------------
User Function WMSAKLL()

	Local aCoors := FWGetDialogSize(oMainWnd)
	Local oFWLayerMAS
	Local oPnlCapa , oPnlDetail
	Local aColsSX3   := {}

	Local lMarcar    := .F.
	Local aColsSD4   := {}
	Local aColsPRD   := {}
	Local lWmsNew    := SuperGetMv("MV_WMSNEW",.F.,.F.)

	//Alteração Variaveis de Alias para Private
	Private cAliasSD4  := 'WMSSD4'
	Private cAliasProd := 'WMSPROD'

	Private aCamposSD4 := {}
	Private aCamposProd := {}
	Private oDlgPrinc
	Private oBrwSD4, oBrwPRD

	If GetVersao(.F.) >= "12" .Or. ( GetVersao(.F.) == "11" .And. lWmsNew )
		// Cria tabela temporária dos produtos acumulados e das requisições
		createTemp()

		// Pergunte
		If Pergunte('WMSAKLL',.T.)

			// Carrega os dados na tabela temporária de requisições
			CargaTemp()

			// Trata a altura da janela de acordo com a resolução
			Define MsDialog oDlgPrinc Title "REQUISIÇÕES EMPENHADAS - KLL" From aCoors[1], aCoors [2] To aCoors[3], aCoors[4] Pixel

			// Cria conteiner para os browses
			oFWLayerMAS := FWLayer():New()
			oFWLayerMAS:Init(oDlgPrinc, .F., .T.)

			// Define painel Master
			oFWLayerMAS:AddLine('UP',36, .T.)
			oPnlCapa := oFWLayerMAS:GetLinePanel('UP')

			// Campos adicionais
			aColsSD4:= {;
					{buscarSX3('D4_OP'     ,,aColsSX3)	,{|| (cAliasSD4)->D4_OP}     ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Ordem de Producao
					{buscarSX3('DCF_DOCTO' ,,aColsSX3)  ,{|| (cAliasSD4)->D4_DOCTO}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Documento WMS
					{buscarSX3('D4_LOCAL'  ,,aColsSX3)  ,{|| (cAliasSD4)->D4_LOCAL}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Armazem
					{buscarSX3('D4_COD'    ,,aColsSX3)  ,{|| (cAliasSD4)->D4_COD}    ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Produto
					{buscarSX3('B1_DESC'   ,,aColsSX3)  ,{|| (cAliasSD4)->D4_DESC}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Descricao Produto
					{buscarSX3('D4_LOTECTL',,aColsSX3)  ,{|| (cAliasSD4)->D4_LOTECTL},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Lote
					{buscarSX3('D4_NUMLOTE',,aColsSX3)  ,{|| (cAliasSD4)->D4_NUMLOTE},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Sub-Lote
					{buscarSX3('D4_DATA'   ,,aColsSX3)  ,{|| (cAliasSD4)->D4_DATA}   ,'D',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Data Empenho
					{buscarSX3('D4_QUANT'  ,,aColsSX3)  ,{|| (cAliasSD4)->D4_QUANT}  ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Quantidade Empenho
					{buscarSX3('D4_QTSEGUM',,aColsSX3)  ,{|| (cAliasSD4)->D4_QTSEGUM},'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Quantidade 2 unidade Empenho
					{buscarSX3('D4_CODLAN' ,,aColsSX3)  ,{|| (cAliasSD4)->D4_CODLAN} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Codigo Lancamento
					{buscarSX3('D4_TRT'    ,,aColsSX3)  ,{|| (cAliasSD4)->D4_TRT}    ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1};  // Sequencia Estrutura
			}

			oBrwSD4 := FWMarkBrowse():New()
			oBrwSD4:SetDescription("REQUISIÇÕES EMPENHADAS - KLL") // Requisições Empenhadas
			oBrwSD4:SetAlias(cAliasSD4) // Alias da tabela utilizada
			oBrwSD4:SetFields(aColsSD4)
			oBrwSD4:SetOwner(oPnlCapa)
			oBrwSD4:SetFieldMark('D4_MARK')
			oBrwSD4:SetAmbiente(.F.)
			oBrwSD4:SetWalkThru(.F.)
			oBrwSD4:SetAfterMark({|| AfterMark() }) // Função para o Check
			oBrwSD4:bAllMark := {|| SetMarkAll(oBrwSD4:Mark(),lMarcar := !lMarcar),oBrwSD4:Refresh(.T.)}
			oBrwSD4:SetMenuDef('WMSA500')
			oBrwSD4:ForceQuitButton(.T.)
			oBrwSD4:AddLegend("('"+cAliasSD4+"')->D4_SITU == '1'",'RED'    ,STR0002) // Não Solicitadas
			oBrwSD4:AddLegend("('"+cAliasSD4+"')->D4_SITU == '2'",'BLUE'   ,STR0003) // Não iniciadas
			oBrwSD4:AddLegend("('"+cAliasSD4+"')->D4_SITU == '3'",'YELLOW' ,STR0004) // Em Andamento
			oBrwSD4:AddLegend("('"+cAliasSD4+"')->D4_SITU == '4'",'GREEN'  ,STR0005) // Finalizadas
			oBrwSD4:DisableDetails()
			oBrwSD4:DisableFilter()
			oBrwSD4:oBrowse:SetFixedBrowse(.T.)
			oBrwSD4:AddButton(STR0006,{|| Processa({|| U_WMSA500MNU("1") }) },,,,.F.,1) // Estornar
			oBrwSD4:AddButton(STR0025,{|| Selecao() },,,,.F.,1) // Selecionar
			oBrwSD4:SetProfileID('1')

			// Define painel Detail
			oFWLayerMAS:AddLine('DOWN', 64, .T.)
			oPnlDetail := oFWLayerMAS:GetLinePanel('DOWN')

			// Campos adicionais
			aColsPRD:= {;
					{buscarSX3('D4_COD'    ,,aColsSX3)        ,{|| (cAliasProd)->D4_COD}    ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Codigo Produto
					{buscarSX3('B1_DESC'   ,,aColsSX3)        ,{|| (cAliasProd)->D4_DESC}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Descrição Produto
					{buscarSX3('D4_LOCAL'  ,,aColsSX3)        ,{|| (cAliasProd)->D4_LOCAL}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Local - Origem
					{buscarSX3('D4_LOTECTL',,aColsSX3)        ,{|| (cAliasProd)->D4_LOTECTL},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Lote
					{buscarSX3('D4_NUMLOTE',,aColsSX3)        ,{|| (cAliasProd)->D4_NUMLOTE},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Sub-lote
					{buscarSX3('D4_QUANT'  ,,aColsSX3)        ,{|| (cAliasProd)->D4_QUANT}  ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Qtdade sumarizada das requisições
					{buscarSX3('D4_QTSEGUM',,aColsSX3)        ,{|| (cAliasProd)->D4_QTSEGUM},'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Qtdade da segunda unidade sumarizada
					{buscarSX3('D4_QTDEORI',STR0007,aColsSX3) ,{|| (cAliasProd)->D4_SALDO}  ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Saldo
					{buscarSX3('D4_TRT'    ,,aColsSX3)        ,{|| (cAliasProd)->D4_TRT}     ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;  // Sequencia Estrutura
					{buscarSX3('B5_SERVREQ',,aColsSX3)        ,{|| (cAliasProd)->D4_SERVIC} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Servico
					{buscarSX3('B5_ENDREQ' ,,aColsSX3)        ,{|| (cAliasProd)->D4_ENDREQ} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Endereço destino
					{buscarSX3('BE_ESTFIS' ,,aColsSX3)        ,{|| (cAliasProd)->D4_ESTFIS} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Estrutura Fisica
					{buscarSX3('DCF_REGRA' ,,aColsSX3)        ,{|| (cAliasProd)->D4_REGRA}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1};  // Regra WMS
			}

			oBrwPRD := FWMarkBrowse():New()
			oBrwPRD:SetAlias(cAliasProd)
			oBrwPRD:SetOwner(oPnlDetail)
			oBrwPRD:SetFields(aColsPRD)
			oBrwPRD:SetFieldMark('D4_MARK')
			oBrwPRD:bAllMark := {|| MarkAllPro(oBrwPRD:Mark(),lMarcar := !lMarcar), oBrwPRD:Refresh(.T.)}
			oBrwPRD:SetMenuDef('')
			oBrwPRD:SetWalkThru(.F.)
			oBrwPRD:SetAmbiente(.F.)
			oBrwPRD:oBrowse:SetFixedBrowse(.T.)
			oBrwPRD:SetDescription(STR0008) // Produtos Requisição
			oBrwPRD:AddButton(STR0015,{|| Alterar() },,,,.F.,1) // Alterar
			oBrwPRD:AddButton(STR0009,{|| Processa({|| U_WMSA500MNU("2")} )},,,,.F.,1) // Solicitar

			oBrwPRD:AddLegend("('"+cAliasProd+"')->D4_SALDO <  ('"+cAliasProd+"')->D4_QUANT",'RED'   ,STR0010) // Sem Saldo
			oBrwPRD:AddLegend("('"+cAliasProd+"')->D4_SALDO >= ('"+cAliasProd+"')->D4_QUANT",'GREEN' ,STR0011) // Com Saldo

			oBrwSD4:Activate()
			oBrwPRD:Activate()

			Activate MsDialog oDlgPrinc Center

			delTabTmp(cAliasSD4)
			delTabTmp(cAliasProd)
		EndIf
	EndIf

Return(Nil)
//-----------------------------------------------------------
// Menu
/*/{Protheus.doc} WMSA500MNU
Menu das requisições

@author  Felipe Machado de Oliveira
@version P12
@Since	23/05/14
@version 1.0
@obs

/*/
//-----------------------------------------------------------
User Function WMSA500MNU(cAcao)
Local bFunc := ""
	If cAcao == "1" // Estornar
		bFunc += "Estornar()"
	ElseIf cAcao == "2" // Solicitar
		bFunc += "RequestReq()"
	EndIf
	Processa( {|| ProcRegua(100), IncProc(STR0031),&bFunc ,IncProc(STR0031) } , STR0032, "..." + '...', .F.)
Return

//-----------------------------------------------------------
// Embarques
/*/{Protheus.doc} createTemp
Cria a tabela temporaria para as requisições empenhadas

@author  Tiago Filipe da Silva
@version P12
@Since	02/04/14
@version 1.0
@obs

/*/
//-----------------------------------------------------------
Static Function createTemp()
Local aColsSX3    := {}

	// Check da SD4
	AAdd(aCamposSD4,{'D4_MARK' ,'C',2,0})

	// Situação da SD4
	AAdd(aCamposSD4,{'D4_SITU' ,'C',1,0})

	// Ordem de Producao
	buscarSX3('D4_OP',,aColsSX3)
	AAdd(aCamposSD4,{'D4_OP' ,'C',aColsSX3[3],aColsSX3[4]})

	// Armazem
	buscarSX3('D4_LOCAL',,aColsSX3)
	AAdd(aCamposSD4,{'D4_LOCAL' ,'C',aColsSX3[3],aColsSX3[4]})

	// Produto
	buscarSX3('D4_COD',,aColsSX3)
	AAdd(aCamposSD4,{'D4_COD' ,'C',aColsSX3[3],aColsSX3[4]})

	// Descricao Produto
	buscarSX3('B1_DESC',,aColsSX3)
	AAdd(aCamposSD4,{'D4_DESC' ,'C',aColsSX3[3],aColsSX3[4]})

	// Lote
	buscarSX3('D4_LOTECTL',,aColsSX3)
	AAdd(aCamposSD4,{'D4_LOTECTL' ,'C',aColsSX3[3],aColsSX3[4]})

	// Sub-Lote
	buscarSX3('D4_NUMLOTE',,aColsSX3)
	AAdd(aCamposSD4,{'D4_NUMLOTE' ,'C',aColsSX3[3],aColsSX3[4]})

	// Data Empenho
	buscarSX3('D4_DATA',,aColsSX3)
	AAdd(aCamposSD4,{'D4_DATA' ,'D',aColsSX3[3],aColsSX3[4]})

	// Quantidade Empenho
	buscarSX3('D4_QUANT',,aColsSX3)
	AAdd(aCamposSD4,{'D4_QUANT' ,'N',aColsSX3[3],aColsSX3[4]})

	// Quantidade Segunda UM
	buscarSX3('D4_QTSEGUM',,aColsSX3)
	AAdd(aCamposSD4,{'D4_QTSEGUM' ,'N',aColsSX3[3],aColsSX3[4]})

	// Codigo Lancamento
	buscarSX3('D4_CODLAN',,aColsSX3)
	AAdd(aCamposSD4,{'D4_CODLAN' ,'C',aColsSX3[3],aColsSX3[4]})

	// Sequencia Estrutura
	buscarSX3('D4_TRT',,aColsSX3)
	AAdd(aCamposSD4,{'D4_TRT' ,'C',aColsSX3[3],aColsSX3[4]})

	// Documento
	buscarSX3('DCF_DOCTO',,aColsSX3)
	AAdd(aCamposSD4,{'D4_DOCTO' ,'C',aColsSX3[3],aColsSX3[4]})

	// Indice: Ordem de Produção, Local, Produto, Lote, Sub-Lote, Data Empenho, Codigo Lancamento
	criaTabTmp(aCamposSD4,{'D4_OP+D4_LOCAL+D4_COD+D4_LOTECTL+D4_NUMLOTE+DTOS(D4_DATA)+D4_CODLAN'},cAliasSD4)

	// Check do Resumo
	AAdd(aCamposProd,{'D4_MARK' ,'C',2,0})

	// Situação do Produto
	AAdd(aCamposProd,{'D4_SITU' ,'C',1,0})

	// Codigo Produto
	buscarSX3('D4_COD',,aColsSX3)
	AAdd(aCamposProd,{'D4_COD'  ,'C',aColsSX3[3],aColsSX3[4]})

	// Descrição Produto
	buscarSX3('B1_DESC',,aColsSX3)
	AAdd(aCamposProd,{'D4_DESC' ,'C',aColsSX3[3],aColsSX3[4]})

	// Lote
	buscarSX3('D4_LOTECTL',,aColsSX3)
	AAdd(aCamposProd,{'D4_LOTECTL' ,'C',aColsSX3[3],aColsSX3[4]})

	// Sub-lote
	buscarSX3('D4_NUMLOTE',,aColsSX3)
	AAdd(aCamposProd,{'D4_NUMLOTE' ,'C',aColsSX3[3],aColsSX3[4]})

	// Qtdade sumarizada das requisições
	buscarSX3('D4_QUANT',,aColsSX3)
	AAdd(aCamposProd,{'D4_QUANT' ,'N',aColsSX3[3],aColsSX3[4]})

	// Qtdade da segunda unidade sumarizada
	buscarSX3('D4_QTSEGUM',,aColsSX3)
	AAdd(aCamposProd,{'D4_QTSEGUM' ,'N',aColsSX3[3],aColsSX3[4]})

	// Saldo do Produto
	buscarSX3('D4_QUANT',"Saldo",aColsSX3)
	AAdd(aCamposProd,{'D4_SALDO' ,'N',aColsSX3[3],aColsSX3[4]})

	// Endereço destino
	buscarSX3('B5_ENDREQ',,aColsSX3)
	AAdd(aCamposProd,{'D4_ENDREQ' ,'C',aColsSX3[3],aColsSX3[4]})

	// Servico de requisicao
	buscarSX3('B5_SERVREQ',,aColsSX3)
	AAdd(aCamposProd,{'D4_SERVIC' ,'C',aColsSX3[3],aColsSX3[4]})

	// Estrutura Fisica
	buscarSX3('BE_ESTFIS',,aColsSX3)
	AAdd(aCamposProd,{'D4_ESTFIS' ,'C',aColsSX3[3],aColsSX3[4]})

	// Regra WMS
	buscarSX3('DCF_REGRA',,aColsSX3)
	AAdd(aCamposProd,{'D4_REGRA' ,'C',aColsSX3[3],aColsSX3[4]})

	// Local
	buscarSX3('D4_LOCAL',,aColsSX3)
	AAdd(aCamposProd,{'D4_LOCAL' ,'C',aColsSX3[3],aColsSX3[4]})

	// Sequencia Estrutura
	buscarSX3('D4_TRT',,aColsSX3)
	AAdd(aCamposProd,{'D4_TRT' ,'C',aColsSX3[3],aColsSX3[4]})

	// Indice: Produto, Lote, Sub-Lote
	criaTabTmp(aCamposProd,{'D4_COD+D4_LOTECTL+D4_NUMLOTE'},cAliasProd)
Return .T.

//-----------------------------------------------------------
// Embarques
/*/{Protheus.doc} CargaTemp
Carrega a tabela temporaria conforme o parametro e
determina a situação das requisições

@author  Tiago Filipe da Silva
@version P12
@Since	02/04/14
@version 1.0
@obs

/*/
//-----------------------------------------------------------
Static Function CargaTemp()
Local aAreaSD4   := SD4->(GetArea())
Local aArraySD4  := {}
Local cAliasSD4x := GetNextAlias()
Local cDocto     := ""
Local nSituSD4   := 0
Local nPos       := 0
Local lOk        := .T.

	//Query com Inner Join com SB5 para pegar somente os produtos que possuem serviço de Requisição e Endereço de Requisição
	//e que não são produtos de ressuprimento.
	//Rafael Scheibler - SOLUTIO IT - Projeto WMS
	cQuery := "SELECT SD4.D4_FILIAL,SD4.D4_OP,SD4.D4_TRT,SD4.D4_LOTECTL,SD4.D4_NUMLOTE,SD4.R_E_C_N_O_ RECNOSD4, SB1.B1_DESC"
	cQuery += " FROM " +RETSQLNAME("SD4")+ " SD4 " 
	cQuery += " INNER JOIN "+RetSqlName("SB5")+" SB5 ON SB5.B5_COD = SD4.D4_COD "
	cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD4.D4_COD AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE SD4.D4_FILIAL = '"+xFilial("SD4")+"'"
	cQuery += " AND SD4.D4_OP BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += " AND SD4.D4_COD BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " AND SD4.D4_COD NOT IN (SELECT DISTINCT ZZB_PRODUT FROM "+RetSqlName("ZZB")+" WHERE D_E_L_E_T_ <> '*') " //IGNORA OS PRODUTOS DE RESSUPRIMENTO
	cQuery += " AND SB5.B5_FILIAL = '"+xFilial("SB5")+"' "
	cQuery += " AND SB5.B5_SERVREQ <> ' ' AND SB5.B5_ENDREQ <> ' ' " //IGNORA OS PRODUTOS SEM SERVIÇO DE REQUISIÇÃO E SEM ENDEREÇO DE REQUISIÇÃO
	cQuery += " AND SD4.D_E_L_E_T_ <> '*' AND SB5.D_E_L_E_T_ <> '*' "
	cQuery += " AND SD4.D4_LOCAL <> '40' AND D4_QUANT > 0  AND D4_QTDEORI <> 0 "

	//PEGA APENAS OS EMPENHOS DO 40, INDEPENDENTE SE HÁ OU NÃO SERVIÇO DE REQUISIÇÃO
	cQuery += "UNION SELECT SD4.D4_FILIAL,SD4.D4_OP,SD4.D4_TRT,SD4.D4_LOTECTL,SD4.D4_NUMLOTE,SD4.R_E_C_N_O_ RECNOSD4, SB1.B1_DESC "
	cQuery += " FROM " +RETSQLNAME("SD4")+ " SD4 "
	cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD4.D4_COD AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE SD4.D4_FILIAL = '"+xFilial("SD4")+"'"
	cQuery += " AND SD4.D4_OP BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += " AND SD4.D4_COD BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " AND SD4.D_E_L_E_T_ <> '*' "
	cQuery += " AND SD4.D4_LOCAL = '40' AND D4_QUANT > 0 AND D4_QTDEORI <> 0 "

	cQuery += "ORDER BY D4_FILIAL,D4_OP,D4_TRT,D4_LOTECTL,D4_NUMLOTE "
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSD4x,.F.,.T.)

	(cAliasSD4x)->(DBGotop())

	While(cAliasSD4x)->(!Eof())
		SD4->(dbGoTo((cAliasSD4x)->RECNOSD4))

		dbSelectArea("SDC")
		SDC->(dbSetOrder(2)) // DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
		If SDC->(dbSeek(xFilial("SDC")+SD4->D4_COD+SD4->D4_LOCAL+SD4->D4_OP+SD4->D4_TRT+SD4->D4_LOTECTL+SD4->D4_NUMLOTE)) .AND. Empty(SD4->D4_IDDCF)
			lOk := .F.
		EndIf

		If lOk
			cDocto := ""

			// Retorna a situação conforme o status na DCF e SDB e o documento correspondente
			Situacao(@nSituSD4,@cDocto)

			// Verifica a se o parametro passado é 5 (Todos) ou se a situação da requisição é a mesma do parametro
			If MV_PAR07 == 5 .OR. nSituSD4 == MV_PAR07

				// Procura se a Ordem de Prod./Local/Produto/Lote/Sub-lote já existe no array
				nPos := aScan(aArraySD4, {|x| x[3]+x[4]+x[5]+x[7]+x[8]+x[13] == SD4->D4_OP+SD4->D4_LOCAL+SD4->D4_COD+SD4->D4_LOTECTL+SD4->D4_NUMLOTE+SD4->D4_TRT})

				If nPos == 0
					// Grava os dados na matriz para posteriormente gravar na tabela temporária
					aAdd(aArraySD4,;
							{'',;
							NtoC(nSituSD4,10),;
							SD4->D4_OP,;
							SD4->D4_LOCAL,;
							SD4->D4_COD,;
							(cAliasSD4x)->B1_DESC,;
							SD4->D4_LOTECTL,;
							SD4->D4_NUMLOTE,;
							SD4->D4_DATA,;
							SD4->D4_QUANT,;
							SD4->D4_QTSEGUM,;
							SD4->D4_CODLAN,;
							SD4->D4_TRT,;
							cDocto})
				Else
					// Atualiza a situacao da requisicao
					aArraySD4[nPos][2] :=  NtoC(nSituSD4,10)
				EndIf
			EndIf
		EndIf

		lOk := .t. //Retorno o lOk para .t. - senão demais itens não aparecem
		
		(cAliasSD4x)->(dbSkip())
	EndDo

	// Ordena as informações de acordo com o indice
	//aSort(aArraySD4,,, { |x,y| y[3]+y[4]+y[5]+y[7]+y[8]+DTOS(y[9]) > x[3]+x[4]+x[5]+x[7]+x[8]+DTOS(x[9])})

	(cAliasSD4x)->(dbCloseArea())

	aArrayProd := {}
	MntCargDad(cAliasSD4,aArraySD4,aCamposSD4)
	MntCargDad(cAliasProd,aArrayProd,aCamposProd)
	RestArea(aAreaSD4)

Return .T.

//-----------------------------------------------------------
// Embarques
/*/{Protheus.doc} AfterMark
Função para carga das informações para o segundo browse

@author  Tiago Filipe da Silva
@version P12
@Since	07/04/14
@version 1.0
@obs

/*/
//-----------------------------------------------------------
Static Function AfterMark()
Local aArea := (cAliasSD4)->(GetArea())
Local aArrayProd := {}
Local nSituSD4    := 0
Local cDocto     := ""
Local cEndReq    := ""
Local cServReq   := ""
Local cEstFis    := ""
Local nPos       := 0
Local nSaldo     := 0

Local cGRPKits	 := GETMV("ES_GRPKITS")
Local _cEndSep   := Alltrim( GetMV("ES_ENDSEP") )

Local _cLocalR   := ""

	dbSelectArea(cAliasSD4)
	(cAliasSD4)->(dbSetOrder(1))
	(cAliasSD4)->(dbGoTop())

	While (cAliasSD4)->(!Eof())

		// Considera se o registro estiver marcado (check)
		If !EMPTY((cAliasSD4)->D4_MARK) //AllTrim((cAliasSD4)->D4_MARK) != ''

			dbSelectArea("SD4")
			SD4->(dbSetOrder(1))
			SD4->(dbSeek(xFilial('SD4')+(cAliasSD4)->D4_COD+(cAliasSD4)->D4_OP+(cAliasSD4)->D4_TRT+(cAliasSD4)->D4_LOTECTL+(cAliasSD4)->D4_NUMLOTE))

			// Retorna a situação conforme o status na DCF e SDB e o documento correspondente
			Situacao(@nSituSD4,@cDocto)

			// Não há Empenho e não há solicitação no WMS,  1 - Nao solicitada
			If nSituSD4 == 1

				//Rafael Scheibler - Verificação Origem da OP
				DBSelectArea("SC2")
				DBSetOrder(1)
				DBSeek(xFilial("SC2")+(cAliasSD4)->D4_OP)

				IF !SC2->C2_LOCAL $ ("20;40")
					MsgAlert("OP não pertence aos armazéns 20 ou 40. Verifique com o PCP em caso de erro!", "ALERTA")
				ENDIF

				// RAFAEL SCHEIBLER - SOLUTIO IT - PERSONALIZAÇÃO WMS KLL
				DBSelectArea("SB1")
				DBSetOrder(1)
				DBSeek(xFilial("SB1")+SD4->D4_COD)

				_LIndireta := SB1->B1_APROPRI == "I"
				_cLocPAD := SB1->B1_LOCPAD
				_lGRPkit := ALLTRIM(SB1->B1_GRUPO) $ cGRPKits

				nDif	 := 0

				IF SD4->D4_LOCAL = '20'
					//Apropriacao INDIRETA - Empenho - Solicito no B1_LOCPROC
					If _LIndireta

						_cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
						_cLocaliz := Padr( " " , TamSx3("DC_LOCALIZ")[1] )
						_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
						_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

						//Consulta o saldo do produto no endereço - independente do lote
						nSaldoSBF := U_KLLSldSBF(_cLocPAD,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
						nSaldoRF  := U_KLLSldSBF(_cLocPAD,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
						nSaldo 	  := nSaldoSBF + nSaldoRF

						_cLocalR := _cLocPAD

					//Apropriacao DIRETA - Empenho - Solicito no D4_LOCAL
					Else

						_cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
						_cLocaliz := Padr( " " , TamSx3("DC_LOCALIZ")[1] )
						_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
						_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

						//Consulta o saldo do produto no endereço - independente do lote
						nSaldoSBF := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
						nSaldoRF  := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
						nSaldo    := nSaldoSBF + nSaldoRF

						_cLocalR := SD4->D4_LOCAL
					endif

				ELSEIF SD4->D4_LOCAL = '40'

					lRessuprim := .f.

					DBSelectArea("ZZB")
					DBSetOrder(1) //ZZB_FILIAL+ZZB_PRODUT+ZZB_LOCAL+ZZB_LOCALI
					IF DBSeek(xFilial("ZZB")+SD4->D4_COD+SD4->D4_LOCAL)
						lRessuprim := .t.
					ENDIF

					//Apropriacao INDIRETA - Empenho - Solicito no B1_LOCPROC (NÃO É RESSUPRIMENTO)
					If _LIndireta .and. !lRessuprim

						_cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
						_cLocaliz := Padr( " " , TamSx3("DC_LOCALIZ")[1] )
						_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
						_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

						//Consulta o saldo do produto no endereço - independente do lote
						nSaldoSBF := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
						nSaldoRF  := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
						nSaldo    := nSaldoSBF + nSaldoRF

						if nSaldo < SD4->D4_QUANT
							nDif 	 := SD4->D4_QUANT - nSaldo
							_cLocalR := SD4->D4_LOCAL	//Vai pedir no 40 também
						else
							_cLocalR := SD4->D4_LOCAL	//Vai pedir 40 apenas
						endif

					//Apropriacao DIRETA - Empenho - Solicito no D4_LOCAL
					Elseif !_LIndireta .or. lRessuprim

						_cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
						_cLocaliz := Padr( " " , TamSx3("DC_LOCALIZ")[1] )
						_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
						_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

						//Consulta o saldo do produto no endereço - independente do lote
						nSaldoSBF := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
						nSaldoRF  := U_KLLSldSBF(SD4->D4_LOCAL,_cLocaliz,SD4->D4_COD,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
						nSaldo    := nSaldoSBF + nSaldoRF

						_cLocalR := SD4->D4_LOCAL
					EndIf
				ENDIF

				// Verifica se já existe o produto/lote/sublote no array, se existir, soma, caso contrario cria uma nova posicao
				nPos := aScan(aArrayProd, {|x| x[3]+x[5]+x[6]+x[15]== SD4->D4_COD+SD4->D4_LOTECTL+SD4->D4_NUMLOTE+SD4->D4_TRT})

				// Cria uma nova posição com os valores
				If nPos == 0

					IF SC2->C2_LOCAL == "20"

						DBSelectArea("SB5")
						DBSetOrder(1)
						DBSeek(xFilial("SB5")+SB1->B1_COD)

						cEndReq := SB5->B5_ENDREQ
						cEstFis := ""
						cServReq := SB5->B5_SERVREQ

						dbSelectArea("SBE")
						SBE->(dbSetOrder(1))
						If SBE->(dbSeek(xFilial("SBE")+SD4->D4_LOCAL+cEndReq))
							cEstFis := SBE->BE_ESTFIS
						EndIf

						//Insiro os dados do apanhe conforme necessário
						aAdd(aArrayProd,;
							 	{'',;
								 NtoC(nSituSD4,10),;
								 SD4->D4_COD,;
								 SB1->B1_DESC,;
								 SD4->D4_LOTECTL,;
								 SD4->D4_NUMLOTE,;
								 SD4->D4_QUANT,;
								 ConvUm(SD4->D4_COD,SD4->D4_QUANT,0,2),;
								 nSaldo,;
								 cEndReq,;
								 cServReq,;
								 cEstFis,;
								 '',;
								 _cLocalR,;
								 SD4->D4_TRT})

					ELSEIF SC2->C2_LOCAL == "40"

						IF nDif > 0 //Se há diferença, busco o que tem no 40 e o resto do LOCPAD

							nQuant40 := nSaldo

							cEndReq := _cEndSep
							cEstFis := ""

							IF _lGRPkit
								cServReq := "904"
							ELSE
								cServReq := "905"
							ENDIF

							dbSelectArea("SBE")
							SBE->(dbSetOrder(1))
							If SBE->(dbSeek(xFilial("SBE")+SD4->D4_LOCAL+cEndReq))
								cEstFis := SBE->BE_ESTFIS
							EndIf

							aAdd(aArrayProd,;
								 	{'',;
									 NtoC(nSituSD4,10),;
									 SD4->D4_COD,;
									 SB1->B1_DESC,;
									 SD4->D4_LOTECTL,;
									 SD4->D4_NUMLOTE,;
									 nQuant40,;
									 ConvUm(SD4->D4_COD,nQuant40,0,2),;
									 nSaldo,;
									 cEndReq,;
									 cServReq,;
									 cEstFis,;
									 '',;
									 _cLocalR,;
									 SD4->D4_TRT})

							//PEÇO O RESTO NO LOCPAD

							DBSelectArea("SB5")
							DBSetOrder(1)
							DBSeek(xFilial("SB5")+SB1->B1_COD)

							cEndReq := SB5->B5_ENDREQ
							cEstFis := ""
							cServReq := SB5->B5_SERVREQ

							dbSelectArea("SBE")
							SBE->(dbSetOrder(1))
							If SBE->(dbSeek(xFilial("SBE")+_cLocPAD+cEndReq))
								cEstFis := SBE->BE_ESTFIS
							EndIf

							//Vejo o que ná ho 40 antes
							SB2->(dbSeek(xFilial("SB2")+SD4->D4_COD+_cLocPAD))
							nSldLP := SB2->B2_QATU - SB2->B2_RESERVA - SB2->B2_QEMP - SB2->B2_QACLASS

							aAdd(aArrayProd,;
								 	{'',;
									 NtoC(nSituSD4,10),;
									 SD4->D4_COD,;
									 SB1->B1_DESC,;
									 SD4->D4_LOTECTL,;
									 SD4->D4_NUMLOTE,;
									 nDif,;
									 ConvUm(SD4->D4_COD,nDif,0,2),;
									 nSldLP,;
									 cEndReq,;
									 cServReq,;
									 cEstFis,;
									 '',;
									 _cLocPAD,;
									 SOMA1(SD4->D4_TRT)})
						ELSE

							cEndReq := _cEndSep
							cEstFis := ""

							IF _lGRPkit
								cServReq := "904"
							ELSE
								cServReq := "905"
							ENDIF

							dbSelectArea("SBE")
							SBE->(dbSetOrder(1))
							If SBE->(dbSeek(xFilial("SBE")+SD4->D4_LOCAL+cEndReq))
								cEstFis := SBE->BE_ESTFIS
							EndIf

							aAdd(aArrayProd,;
								 	{'',;
									 NtoC(nSituSD4,10),;
									 SD4->D4_COD,;
									 SB1->B1_DESC,;
									 SD4->D4_LOTECTL,;
									 SD4->D4_NUMLOTE,;
									 SD4->D4_QUANT,;
									 ConvUm(SD4->D4_COD,SD4->D4_QUANT,0,2),;
									 nSaldo,;
									 cEndReq,;
									 cServReq,;
									 cEstFis,;
									 '',;
									 _cLocalR,;
									 SD4->D4_TRT})

						ENDIF

					ENDIF

				Else
					// Soma a quantidade do produto
					aArrayProd[nPos][7] += SD4->D4_QUANT //SD4->D4_QUANT   		// Qtdade sumarizada das requisições
					aArrayProd[nPos][8] += ConvUm(SD4->D4_COD,SD4->D4_QUANT,0,2)// Qtdade da segunda unidade sumarizada
					aArrayProd[nPos][9] := nSaldo          						// Saldo
				EndIf
			EndIf
		EndIf

		(cAliasSD4)->(dbSkip())
	EndDo

	// Ordena as informações de acordo com o indice
	//aSort(aArrayProd,,, { |x,y| y[3]+y[5]+y[6]+y[15] > x[3]+x[5]+x[6]+x[15] } )

	MntCargDad(cAliasProd,aArrayProd,aCamposProd)

	oBrwPRD:Refresh(.T.)

	RestArea(aArea)
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} SetMarkAll
Função para marcar todas as requisições

@author Tiago Filipe da Silva
@since 08/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function SetMarkAll(cMarca,lMarcar)
	Local aAreaSD4  := (cAliasSD4)->(GetArea())

	dbSelectArea(cAliasSD4)
	(cAliasSD4)->(dbGoTop())
	While (cAliasSD4)->(!Eof())
		RecLock((cAliasSD4), .F.)
		(cAliasSD4)->D4_MARK := IIf(lMarcar,cMarca,'')
		MsUnLock()
		(cAliasSD4)->(dbSkip())
	EndDo

	AfterMark()

	RestArea(aAreaSD4)
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} MarkAllPro
Função para marcar todas as requisições no segundo browse

@author Tiago Filipe da Silva
@since 08/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarkAllPro(cMarca,lMarcar)
	Local aAreaAnt := GetArea()

	dbSelectArea(cAliasProd)
	(cAliasProd)->(dbGoTop())

	While (cAliasProd)->(!Eof())
		RecLock((cAliasProd), .F.)
		(cAliasProd)->D4_MARK := IIf(lMarcar,cMarca,'')
		MsUnLock()
		(cAliasProd)->(dbSkip())
	EndDo

	RestArea(aAreaAnt)
Return .T.

//-----------------------------------------------------------
// Embarques
/*/{Protheus.doc} Situacao
Função para definição da situação das requisições

@author  Tiago Filipe da Silva
@version P12
@Since	07/04/14
@version 1.0
@obs

/*/
//-----------------------------------------------------------
Static Function Situacao(nSituSD4,cDocto)
Local aAreaDCF  := DCF->(GetArea())
Local aAreaSDC  := SDC->(GetArea())
Local aAreaSD4  := SD4->(GetArea())
Local cAliasDCF := GetNextAlias()
Local cAliasTMP := GetNextAlias()
Local lEmpenho  := .F.

Default cDocto := ""

	dbSelectArea("SDC")
	SDC->(dbSetOrder(1))
	lEmpenho := SDC->(dbSeek(xFilial("SDC")+SD4->D4_COD+SD4->D4_LOCAL+SD4->D4_OP+SD4->D4_TRT+SD4->D4_LOTECTL+SD4->D4_NUMLOTE))

	If Empty(SD4->D4_IDDCF)
		If lEmpenho
			// Ha Empenho de endereço não será considerado
			nSituSD4 := 0
		Else
			// Não há Empenho e não há solicitação no WMS,  1 - Nao solicitada
			nSituSD4 := 1
		EndIf
	Else
		dbSelectArea("DCF")
		DCF->(dbSetOrder(9))

		cQuery := "SELECT DCF.DCF_STSERV,DCF.DCF_ID, DCF.DCF_DOCTO, DCF.DCF_SEQUEN "
		cQuery +=  " FROM "+RETSQLNAME("DCF")+" DCF"
		cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=   " AND DCF.DCF_ID = '"+SD4->D4_IDDCF+"'"
		cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
		If DCF->(dbSeek(xFilial("DCF")+SD4->D4_IDDCF))
			cDocto := DCF->DCF_DOCTO

			If (cAliasDCF)->DCF_STSERV <> '3'
				// Solicitado no WMS mas não foi executado, 2 - Nao iniciado
				nSituSD4 := 2
			Else
				cAliasTMP := GetNextAlias()

				cQuery := " SELECT SDB.DB_STATUS"
				cQuery += " FROM "+RETSQLNAME("SDB")+" SDB"
				cQuery += " WHERE SDB.DB_FILIAL = '"+xFilial("SDB")+" '"
				cQuery += " AND SDB.DB_IDDCF IN (SELECT DCR.DCR_IDORI "
				cQuery +=                      " FROM "+RETSQLNAME("DCR")+" DCR"
				cQuery +=                      " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
				cQuery +=                      " AND DCR.DCR_IDDCF = '"+DCF->DCF_ID+"')"
				cQuery += " AND SDB.DB_ESTORNO <> 'S'"
				cQuery += " AND SDB.DB_STATUS <> '1'" // Se é diferente de 'Executada'
				cQuery += " AND SDB.DB_ATUEST = 'N'"
				cQuery += " AND SDB.D_E_L_E_T_ = ' '"
				cQuery += " AND SDB.DB_DOC = '"+cDocto+"' "

				cQuery := ChangeQuery(cQuery)
				DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)

				If (cAliasTMP)->(!Eof()) // Se algum ainda estiver diferente de 'Executada'
					nSituSD4 := 3         // 3-Em Andamento
				Else                     // Se todas já foram executadas
					nSituSD4 := 4         // 4-Finalizadas
				EndIf
				(cAliasTMP)->(dbCloseArea())
			EndIf
		EndIf
	EndIf
	RestArea(aAreaDCF)
	RestArea(aAreaSD4)
	RestArea(aAreaSDC)
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} RequestReq
Função de solicitacao das requisicoes

@author Tiago Filipe da Silva
@since 09/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RequestReq()
Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local aColsSX3   := {}
Local cDoctoDCF  := ""
Local cResumo    := ""
Local lRet       := .T.
Local lSB5       := .T.
Local lOk        := .F.
Local nSituSD4   := 0
Local nPosDCF    := 0

Local _aEtiq	 := {}

Private aParam150 := {}


	DBSelectArea(cAliasProd)
	(cAliasProd)->(dbGoTop())

	// Verifica se há alguma requisição selecionada
	While (cAliasProd)->(!Eof())
		If AllTrim((cAliasProd)->D4_MARK) != ''
			lOk := .T.

			// Verifica se há alguma requisição que não tenha Serviço/Endereço informado
			If (AllTrim((cAliasProd)->D4_SERVIC) == '' .OR. AllTrim((cAliasProd)->D4_ENDREQ) == '')
				lSB5 := .F.
			EndIf
		EndIf

		(cAliasProd)->(dbSkip())
	EndDo

	// Se houver alguma requisição selecionada prossegue
	If lOk
		If !lSB5
			WmsMessage(STR0012,WMSA50001,5/*MSG_HELP*/) // Há itens selecionados que não possuem Código Serviço e/ou Endereço destino informado. Favor verificar.
		Else

			cDoctoDCF 	:= ""
			_aEtiq 		:= {}

			// Cabecalho do resumo
			cResumo   :=  	AllTrim(buscarSX3('D4_OP'     ,,aColsSX3)) + '|' + ;
							AllTrim(buscarSX3('D4_COD'    ,,aColsSX3)) + "|" + ;
							AllTrim(buscarSX3('D4_LOTECTL',,aColsSX3)) + "|" + ;
							AllTrim(buscarSX3('D4_NUMLOTE',,aColsSX3)) + "|" + ;
							AllTrim(buscarSX3('D4_QUANT'  ,,aColsSX3)) + ":" + chr(10)

			(cAliasProd)->(dbGoTop())

			While (cAliasProd)->(!Eof())
				If AllTrim((cAliasProd)->D4_MARK) != ''

					(cAliasProd)->D4_QUANT   := 0
					(cAliasProd)->D4_QTSEGUM := 0

					dbSelectArea(cAliasSD4)
					(cAliasSD4)->(dbGoTop())

					// Atualiza a situacao e os saldos, caso houve concorrencia de processos
					While (cAliasSD4)->(!Eof())
						If (cAliasSD4)->D4_COD == (cAliasProd)->D4_COD .And.;
							(cAliasSD4)->D4_LOTECTL == (cAliasProd)->D4_LOTECTL .AND.;
							(cAliasSD4)->D4_NUMLOTE == (cAliasProd)->D4_NUMLOTE .AND.;
							 AllTrim((cAliasSD4)->D4_MARK) != ''

							dbSelectArea('SD4')
							SD4->(dbSetOrder(1))
							SD4->(dbSeek(xFilial('SD4')+(cAliasSD4)->D4_COD+(cAliasSD4)->D4_OP+(cAliasSD4)->D4_TRT+(cAliasSD4)->D4_LOTECTL+(cAliasSD4)->D4_NUMLOTE))

							// Retorna a situação conforme o status na DCF e SDB e o documento correspondente
							Situacao(@nSituSD4)

							If nSituSD4 == 1
								(cAliasProd)->D4_QUANT   += (cAliasSD4)->D4_QUANT
								(cAliasProd)->D4_QTSEGUM += (cAliasSD4)->D4_QTSEGUM
							EndIf
						EndIf
						(cAliasSD4)->(dbSkip())
					EndDo
					// Se ainda houver quantidade do produto requisitado, é criado a DCF
					If (cAliasProd)->D4_QUANT > 0

						//SERVICO DO APANHEVL PRECISA TER NRO DO DOC = PEDIDO ASSOCIADO A OP
						IF "905" $ (cAliasProd)->D4_SERVIC .OR. "904" $ (cAliasProd)->D4_SERVIC
							DBSelectArea("SC2")
							DBSetOrder(1)
							DBSeek(xFilial("SC2")+MV_PAR01)

							cDoctoDCF := SC2->C2_PEDIDO
						ENDIF

						// Criacao da DCF
						If (Empty(cDoctoDCF))
							cDoctoDCF := GetSX8Num('DCF','DCF_DOCTO')

							DBSelectArea("DCF")
                    		dbOrderNickName("DCFDOC")
                    		MsSeek(xFilial("DCF")+cDoctoDCF)

							While Found()
								If ( __lSx8 )
									ConfirmSx8()
								EndIf
								// Se já existe essa numeração, deverá pegar um novo
								cDoctoDCF := GetSX8Num('DCF','DCF_DOCTO')
								MsSeek(xFilial("DCF")+cDoctoDCF)
							EndDo
							
						EndIf

						aParam150     := Array(32)
						aParam150[01] := (cAliasProd)->D4_COD
						aParam150[02] := (cAliasProd)->D4_LOCAL
						aParam150[03] := cDoctoDCF
						aParam150[05] := ""
						aParam150[06] := (cAliasProd)->D4_QUANT
						aParam150[07] := dDatabase
						aParam150[09] := (cAliasProd)->D4_SERVIC
						aParam150[17] := "SD4"
						aParam150[18] := (cAliasProd)->D4_LOTECTL
						aParam150[19] := (cAliasProd)->D4_NUMLOTE
						aParam150[22] := (cAliasProd)->D4_REGRA
						aParam150[26] := (cAliasProd)->D4_ENDREQ
						aParam150[27] := (cAliasProd)->D4_ESTFIS
						CriaDCF('SD4',,,,aParam150,@nPosDCF)

						_cAltTRT	:= (cAliasProd)->D4_TRT

						ConfirmSx8()

						cResumo += MV_PAR01 + "|" + (cAliasProd)->D4_COD + "|" + (cAliasProd)->D4_LOTECTL + "|" + (cAliasProd)->D4_NUMLOTE + "|" + NToC((cAliasProd)->D4_QUANT,10) + chr(10)

						dbSelectArea('DCF')
						DCF->(DbGoTo(nPosDCF))

						cAliasD4N := GetNextAlias()

						cqrySD4 := "SELECT D4_FILIAL,D4_COD,D4_LOCAL,D4_OP,D4_DATA,SUM(D4_QTDEORI) D4_QTDEORI,SUM(D4_QUANT) D4_QUANT,MAX(D4_TRT) D4_TRT,D4_PRODUTO,D4_ROTEIRO,D4_OPERAC,D4_LOTECTL,D4_NUMLOTE "
						cqrySD4 += "FROM "+RetSqlName("SD4")+" WHERE D4_OP = '"+MV_PAR01+"' AND D4_COD = '"+(cAliasProd)->D4_COD+"' AND D4_IDDCF = ' ' AND D_E_L_E_T_ <> '*'
						cqrySD4 += "   AND D4_LOTECTL = '"+(cAliasProd)->D4_LOTECTL+"' "
						cqrySD4 += "   AND D4_NUMLOTE = '"+(cAliasProd)->D4_NUMLOTE+"' "
						cqrySD4 += "GROUP BY D4_FILIAL,D4_COD,D4_LOCAL,D4_OP,D4_DATA,D4_PRODUTO,D4_ROTEIRO,D4_OPERAC,D4_LOTECTL,D4_NUMLOTE "
						cqrySD4 := ChangeQuery(cqrySD4)
						DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cqrySD4),cAliasD4N,.F.,.T.)

						(cAliasD4N)->(DBGotop())

						While (cAliasD4N)->(!EOF())

							IF (cAliasD4N)->D4_TRT == _cAltTRT //Req do registro corrente

								nDiferenca := (cAliasD4N)->D4_QUANT - (cAliasProd)->D4_QUANT

								//Acerto o SD4 atual
								DBSelectArea("SD4")
								DBSetOrder(1)
								SD4->(dbSeek((cAliasD4N)->D4_FILIAL+(cAliasD4N)->D4_COD+(cAliasD4N)->D4_OP+(cAliasD4N)->D4_TRT+(cAliasD4N)->D4_LOTECTL+(cAliasD4N)->D4_NUMLOTE))

								Reclock("SD4",.f.)
									IF nDiferenca > 0
										SD4->D4_QUANT 	:= SD4->D4_QUANT 	- (cAliasProd)->D4_QUANT
										SD4->D4_QTDEORI := SD4->D4_QTDEORI	- (cAliasProd)->D4_QUANT
									ENDIF
									SD4->D4_IDDCF	:= DCF->DCF_ID
								MsUnlock()

								IF nDiferenca > 0
									//Crio novo registro com a diferença
									RecLock("SD4",.t.)
										SD4->D4_FILIAL	:= (cAliasD4N)->D4_FILIAL
										SD4->D4_COD		:= (cAliasD4N)->D4_COD
										SD4->D4_LOCAL	:= (cAliasD4N)->D4_LOCAL
										SD4->D4_OP		:= (cAliasD4N)->D4_OP
										SD4->D4_DATA	:= STOD((cAliasD4N)->D4_DATA)
										SD4->D4_TRT		:= SOMA1((cAliasD4N)->D4_TRT)
										SD4->D4_PRODUTO	:= (cAliasD4N)->D4_PRODUTO
										SD4->D4_ROTEIRO	:= (cAliasD4N)->D4_ROTEIRO
										SD4->D4_OPERAC	:= (cAliasD4N)->D4_OPERAC
										//Quantidade será a diferença do solicitado x original
										SD4->D4_QUANT	:= nDiferenca
										SD4->D4_QTDEORI	:= nDiferenca
									MsUnlock()
								ENDIF

							ELSE //Crio um novo registro com a quant solicitada e acerto a diferença para o original

								nDiferenca := (cAliasD4N)->D4_QUANT - (cAliasProd)->D4_QUANT

								RecLock("SD4",.t.)
									SD4->D4_FILIAL	:= (cAliasD4N)->D4_FILIAL
									SD4->D4_COD		:= (cAliasD4N)->D4_COD
									SD4->D4_LOCAL	:= (cAliasD4N)->D4_LOCAL
									SD4->D4_OP		:= (cAliasD4N)->D4_OP
									SD4->D4_DATA	:= STOD((cAliasD4N)->D4_DATA)
									SD4->D4_TRT		:= SOMA1((cAliasD4N)->D4_TRT)
									SD4->D4_PRODUTO	:= (cAliasD4N)->D4_PRODUTO
									SD4->D4_ROTEIRO	:= (cAliasD4N)->D4_ROTEIRO
									SD4->D4_OPERAC	:= (cAliasD4N)->D4_OPERAC
									//Quantidade será a diferença do solicitado x original
									SD4->D4_QUANT	:= (cAliasProd)->D4_QUANT
									SD4->D4_QTDEORI	:= (cAliasProd)->D4_QUANT
									SD4->D4_IDDCF	:= DCF->DCF_ID

								MsUnlock()

								//Acerto a diferença para o registro (max) - somente pode ter 2 registros ...
								DBSelectArea("SD4")
								DBSetOrder(1)
								SD4->(dbSeek((cAliasD4N)->D4_FILIAL+(cAliasD4N)->D4_COD+(cAliasD4N)->D4_OP+(cAliasD4N)->D4_TRT+(cAliasD4N)->D4_LOTECTL+(cAliasD4N)->D4_NUMLOTE))

								IF EMPTY(SD4->D4_IDDCF) //Somente se não foi feito um serviço antes ...
									Reclock("SD4",.f.)
										SD4->D4_QUANT 	:= nDiferenca
										SD4->D4_QTDEORI := nDiferenca
									MsUnlock()
								ENDIF

							ENDIF
							(cAliasD4N)->(DBSkip())
						Enddo

						//Disparo automático da tarefa
						U_DISPSRV(.f.,nPosDCF)

						dbSelectArea("DCF")
						DCF->(DbGoTo(nPosDCF))

						//query fultro SDB conforme registro DCF
						_cQrySDB := " SELECT * FROM " + RetSqlName("SDB") + " " + chr(13)
						_cQrySDB += " WHERE D_E_L_E_T_ <> '*' AND DB_SERVIC = '902' AND DB_IDDCF = '" + DCF->DCF_ID + "' AND DB_TM = '501' AND DB_ESTORNO <> 'S' AND DB_ORIGEM = 'SD4' "
						TcQuery _cQrySDB New Alias "TSDB"

						Do While !TSDB->( Eof() )

							aAdd(_aEtiq, { MV_PAR01 ,  TSDB->DB_PRODUTO , TSDB->DB_QUANT , TSDB->DB_LOTECTL , TSDB->DB_LOCAL , TSDB->DB_ENDDES , TSDB->DB_IDDCF , 1 , Alltrim(TSDB->DB_DOC)   } )

						TSDB->(dbSkip())
						EndDo

						TSDB->(DBClosearea())

					EndIf //QUANT > 0

				EndIf

				(cAliasProd)->(dbSkip())
			EndDo

			//... imprime etiqueta para cada item SDB - etiqueta de requisicao WMSAKLL
			//Ao final de todo o processo, faz a impressão de etiquetas de todas as requisições efetuadas
			//na rotina WMSAKLL
			If ( Len(_aEtiq) > 0 )
				//imprime etiquetas
				u_KLLE018( .T. , _aEtiq )
			EndIf

			WmsExeServ() //Rotina original nova WMSA500 = 30/04/2021

			If WmsMessage(cResumo,WMSA50003,10,,{STR0020}) == 1 // Ok
				// Carrega os dados na tabela temporária de requisições
				CargaTemp()
				AtualBrw()
			EndIf

		EndIf
	Else
		WmsMessage(STR0013,WMSA50004,5/*MSG_HELP*/) // Não há itens selecionados. Favor verificar.
	EndIf
	RestArea(aAreaDCF)
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------------------------
/*/{Protheus.doc} Alterar
Funcao para alteracao do Servico/End. Destino

@author Tiago Filipe da Silva
@since 10/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function Alterar()
	Local aAreaSBE   := SBE->(GetArea())
	Local aColsSX3   := {}
	Local cServ      := ""
	Local cEnd       := ""
	Local cRegra     := ""
	Local cServDes   := ""
	Local cEndDes    := ""
	Local cRegDes    := ""
	Local cEstrut    := ""
	Local nOpc       := 0
	Local lRet       := .T.
	Local oDlg
	Local aRegra     := {STR0026,STR0027,STR0028,STR0029,STR0030}

	cServDes := buscarSX3('DCF_SERVIC',,aColsSX3)
	cEndDes  := buscarSX3('BE_LOCALIZ',,aColsSX3)
	cRegDes  := buscarSX3('DCF_REGRA',,aColsSX3)

	// Busca o servico da tabela temporaria para mostrar em tela
	cServ  := (cAliasProd)->D4_SERVIC
	cEnd   := (cAliasProd)->D4_ENDREQ

	// Retorna a posição da opcao em tela
	cRegra := aScan(aRegra, {|x| (cAliasProd)->D4_REGRA $ x})

	DEFINE MSDIALOG oDlg TITLE STR0014 From 50,50 to 195,270 PIXEL  // Alterar Servico/End. Destino

	@ 06,05 SAY cServDes+':' SIZE 50,8 OF oDlg PIXEL  // Cod. Servico:
	@ 05,50 MSGET oGet VAR cServ F3 "DC5" SIZE 50,06 WHEN .T. PICTURE "@!" OF oDlg PIXEL VALID WMSA500SER(cServ)

	@ 24,05 SAY AllTrim(cEndDes)+':' SIZE 50,8 OF oDlg PIXEL  // Endereco Destino:
	@ 23,50 MSGET oGet VAR cEnd F3 "SBE" SIZE 50,06 WHEN .T. PICTURE "@!" OF oDlg PIXEL VALID WMSA500END(cEnd)

	@ 42,05 SAY AllTrim(cRegDes)+':' SIZE 50,8 OF oDlg PIXEL  // Regra WMS:
	@ 41,50 COMBOBOX cRegra ITEMS aRegra SIZE 50,06 PIXEL OF oDlg

	DEFINE SBUTTON FROM 58,040 TYPE 1 ACTION (nOpc := 1,oDlg:End()) ENABLE Of oDlg  // OK
	DEFINE SBUTTON FROM 58,073 TYPE 2 ACTION (nOpc := 2,oDlg:End()) ENABLE Of oDlg  // Cancela

	ACTIVATE DIALOG oDlg CENTERED

	If nOpc == 1 .And. !Empty(cServ) .And. !Empty(cEnd)
		dbSelectArea("SBE")
		SBE->(dbSetOrder(1))

		// Retorna a estrutura fisica
		If SBE->(dbSeek(xFilial("SBE")+(cAliasProd)->D4_LOCAL+cEnd))
			cEstrut := SBE->BE_ESTFIS
		EndIf

		// Retorna o conteudo da regra no array para gravação no banco
		If ValType(cRegra) != "C"
			cRegra := aRegra[cRegra]
		EndIf

		RecLock(cAliasProd, .F.)
		(cAliasProd)->D4_SERVIC := cServ
		(cAliasProd)->D4_ENDREQ := cEnd
		(cAliasProd)->D4_ESTFIS := cEstrut
		(cAliasProd)->D4_REGRA  := SubStr(cRegra,1,1)
		MsUnLock()
	EndIf

	RestArea(aAreaSBE)
	oBrwPRD:oBrowse:LineRefresh()
Return lRet
//--------------------------------------------------------------------
/*/{Protheus.doc} Servico
Validacao do campo Servico

@author Tiago Filipe da Silva
@since 14/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function WMSA500SER(cServ)
	Local aAreaDC5 := DC5->(GetArea())
	Local lRet    := .F.
	Default cServ := ""

	dbSelectArea("DC5")
	DC5->(dbSetOrder(1))

	If DC5->(dbSeek(xFilial("DC5")+cServ))
		If DC5->DC5_TIPO == '2'
			lRet := .T.
		Else
			WmsMessage(STR0017,WMSA50005,5/**/) // Tipo do serviço deve ser '2-Saida'. Favor verificar.
			lRet := .F.
		EndIf
	Else
		WmsMessage(STR0016,WMSA50006,5/**/) // Serviço inválido. Favor verificar.
		lRet := .F.
	EndIf
	RestArea(aAreaDC5)
Return lRet
//--------------------------------------------------------------------
/*/{Protheus.doc} Endereco
Validacao do campo Endereco

@author Tiago Filipe da Silva
@since 14/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function WMSA500END(cEnd)
	Local aAreaAnt := GetArea()
	Local lRet   := .F.
	Default cEnd := ""

	dbSelectArea("SBE")
	SBE->(dbSetOrder(1))

	If dbSeek(xFilial("SBE")+(cAliasProd)->D4_LOCAL+cEnd)
		lRet := .T.
	Else
		WmsMessage(STR0019,WMSA50007,5/**/) // Endereco invalido. Favor verificar.
		lRet := .F.
	EndIf
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------------------------
/*/{Protheus.doc} Estornar
Estorno das requisições selecionadas

@author Tiago Filipe da Silva
@since 15/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function Estornar()
Local aAreaDCF  := DCF->(GetArea())
Local nSituSD4  := 0
Local aColsSX3  := {}
Local cDocto    := ""
Local cResumo   := ""
Local lSit      := .F.
Local lOk       := .F.
Local lRet      := .T.
Local lEstorno  := .F.

	dbSelectArea((cAliasSD4))
	(cAliasSD4)->(dbSetOrder(1))
	(cAliasSD4)->(dbGoTop())

		// Varre a tabela temporaria de requisições
		While (cAliasSD4)->(!Eof())
			// Considera se o registro estiver marcado (check)
			If AllTrim((cAliasSD4)->D4_MARK) != ''
				lOk := .T.

				dbSelectArea("SD4")
				SD4->(dbSetOrder(1))
				SD4->(dbSeek(xFilial('SD4')+(cAliasSD4)->D4_COD+(cAliasSD4)->D4_OP+(cAliasSD4)->D4_TRT+(cAliasSD4)->D4_LOTECTL+(cAliasSD4)->D4_NUMLOTE))

				// Retorna a situação conforme o status na DCF e SDB e o documento correspondente
				Situacao(@nSituSD4,@cDocto)

				If nSituSD4 == 2
					lSit := .T.
					Exit
				EndIf
			EndIf
			(cAliasSD4)->(dbSkip())
		EndDo

		If lOk
			If lSit
				(cAliasSD4)->(dbGoTop())

				cResumo := AllTrim(buscarSX3('D4_OP',,aColsSX3))+ '|' + AllTrim(buscarSX3('D4_COD',,aColsSX3)) + "|" +;
							  AllTrim(buscarSX3('D4_LOTECTL',,aColsSX3)) +  "|" + AllTrim(buscarSX3('D4_NUMLOTE',,aColsSX3)) + "|" +;
							  AllTrim(buscarSX3('D4_QUANT',,aColsSX3)) + ":" + chr(10)

				While (cAliasSD4)->(!Eof())
					If AllTrim((cAliasSD4)->D4_MARK) != ''
						dbSelectArea('SD4')
						SD4->(dbSetOrder(1))
						If SD4->(dbSeek(xFilial('SD4')+(cAliasSD4)->D4_COD+(cAliasSD4)->D4_OP+(cAliasSD4)->D4_TRT+(cAliasSD4)->D4_LOTECTL+(cAliasSD4)->D4_NUMLOTE))
							cResumo += SD4->D4_OP + "|" + SD4->D4_COD + "|" + SD4->D4_LOTECTL + "|" + SD4->D4_NUMLOTE + "|" + NToC(SD4->D4_QUANT,10) + chr(10)

								dbSelectArea("DCF")
								DCF->(dbSetOrder(9))
								If DCF->(dbSeek(xFilial("DCF")+SD4->D4_IDDCF))
									// Se a quantidade a ser estornada zera a quantidade da DCF, o registro da DCF é excluido
									RecLock('DCF',.F.)
									If DCF->DCF_QUANT - SD4->D4_QUANT == 0
										DCF->(dbDelete())
									Else
										DCF->DCF_QUANT  -= SD4->D4_QUANT
										DCF->DCF_QTSEUM -= SD4->D4_QTSEGUM
									EndIf
									DCF->(MsUnLock())
								EndIf

							If lRet
								// Apaga a IDDCF da SD4
								RecLock('SD4',.F.)
									SD4->D4_IDDCF := ''
								SD4->(MsUnLock())

								lEstorno := .T.
							EndIf
						EndIf
					EndIf
					(cAliasSD4)->(dbSkip())
				EndDo
				If lEstorno
					WmsMessage(cResumo,WMSA50010,10,,{STR0020}) // Ok
					
				EndIf
			Else
				WmsMessage(STR0021,WMSA50011,5/*MSG_HELP*/) // Status não permite o estorno. Favor verificar
			EndIf
		Else
			WmsMessage(STR0013,WMSA50012,5/*MSG_HELP*/) // Não há itens selecionados. Favor verificar.
		EndIf

	MsUnLockAll()
	// Carrega os dados na tabela temporária de requisições
	CargaTemp()
	AtualBrw()
	
	RestArea(aAreaDCF)
Return Nil
//--------------------------------------------------------------------
/*/{Protheus.doc} Selecao
Função para chamada do Pergunte e atualização dos dados

@author Tiago Filipe da Silva
@since 16/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function Selecao()
	If Pergunte('WMSAKLL',.T.)
		CargaTemp()
		AtualBrw()
	EndIf
Return .T.
//--------------------------------------------------------------------
/*/{Protheus.doc} AtualBrw
Atualiza browses

@author Tiago Filipe da Silva
@since 16/04/14
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AtualBrw()
	oBrwPRD:Refresh(.T.)
	oBrwSD4:Refresh(.T.)
Return .T.


//----------------------------------------------------------
/*/{Protheus.doc} MntCargKLL
Carrega dados da tabela temporária

@param   cAliasTab      (Obrigatório)     Alias da tabela temporária
@param   aDados     (Obrigatório)     Array de dados
@param   aCampos    (Obrigatório)     Array da estrutura da tabela temporária

@author  Alexsander Burigo Corrêa
@version P11
@Since   16/05/12
@obs     Carrega dados da tabela temporária

/*/
//----------------------------------------------------------
Static Function MntCargKLL(cAliasTab,aDados,aCampos,cAliasQry,lZap)
Local nX := 0
Local nY   := 0
Local nLen := 0
Default cAliasQry := ""
Default lZap      := .T.

	//-------------------------------------------------------------------
	// Limpa tabela temporária
	//-------------------------------------------------------------------
	dbSelectArea(cAliasTab)
	(cAliasTab)->( dbgotop() )
	If lZap
		ZAP
	EndIf

	//-------------------------------------------------------------------
	// Carga de dados
	//-------------------------------------------------------------------
	If Empty(cAliasQry)
		For nX := 1 To Len(aDados)
			RecLock(cAliasTab,.T.)
			For nY := 1 To Len(aCampos)
				(cAliasTab)->( FieldPut( nY, aDados[nX,nY] ) )
			Next
			MsUnLock(cAliasTab)
		Next
	Else
		nLen := Iif(!Empty(aCampos),Len(aCampos),(cAliasQry)->(FCount()))
		(cAliasQry)->(dbGoTop())
		While((cAliasQry)->(!Eof()))
			RecLock(cAliasTab,.T.)
			For nY := 1 To nLen
				(cAliasTab)->( FieldPut( nY , (cAliasQry)->( FieldGet( nY ) ) ) )
			Next
			MsUnLock(cAliasTab)
			(cAliasQry)->(DbSkip())
		EndDo
	EndIf
	(cAliasTab)->(dbGoTop())
Return cAliasTab
