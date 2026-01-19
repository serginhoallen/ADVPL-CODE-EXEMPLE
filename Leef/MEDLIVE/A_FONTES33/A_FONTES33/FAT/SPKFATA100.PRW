#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "parmtype.ch"

/*/{Protheus.doc} SPKFATA100
Painel de solcitação de coleta para o WMS SPARK 
@type function
@version 1.0
@author Carlos Galimberti
@since 20/09/2020
@return return_type, nulo
/*/

User Function SPKFATA100()

	Local bKeyF12

	// Declaracoes Local para FWmBrowse E FWLayer
	Local aCoors := FWGetDialogSize( oMainWnd )
	Local oPanel     as object
	Local oLayer := FWLayer():new() as Object
	Local nPos       as numeric
	Local bFilterOri as array
	Local aIndex     as array
	Local cTpProdInt as string

	//Quando é selecionada uma view com um filtro relacional (acessa outra tabela), o filtro anterior não é removido. Desta forma, caso seja selecionada uma View relacional primeiro remove a view anterior antes de aplicar
	Local lAtuView := .T., bAtuView := {|| If(lAtuView .And. ValType(obrwColeta:oBrowseUI:oViewWidget:getviewactive()) == "O" .And. aScan(aViewsRelacionais, (cId:= obrwColeta:oBrowseUI:oViewWidget:getviewactive():cId)) > 0, (lAtuView := .F., obrwColeta:oBrowseUI:oViewWidget:selectview("FWNOVIEW"), obrwColeta:oBrowseUI:oViewWidget:selectview(cID), lAtuView := .T.), Nil) }

	Private cQry as string
	Private aViewsRelacionais as array
	Private oMarca := AF900Mark():New() as Object
	Private obrwColeta as object
	Private bTotaliza := {|| MsAguarde({|| Totaliza() }, "totalizando....") } //"Totalizando parcelas"
	Private oColumn    as object
	Private oColStat   as Object
	Private aMarcados  as array
	Private aSC5Locks  as array
	Private oDlg       as object

	//Objetos dos totalizadores (devem ser private para atualização posterior)
	Private oTotVol   as object
	Private oTotPes   as object
	Private oTotItens as object

	//Variáveis com os valores a serem exibidos nos totalizadores (devem ser private para atualização posterior)

	Private nTotVol    as numeric
	Private nTotPes    as numeric
	Private nTotItens  as numeric

    /*
        Bloco que define a query para mostrar os pedidos disponíveis para coleta.
    */
	Private cQryAlias                     as string

	nTotVol    := 0                      
	nTotPes    := 0                      
	nTotItens  := 0                       

	Private aSC5Locks  := {}                     

	cQryAlias  := GetNextAlias()          
	lSPKOn     := SuperGETMV("MV_SPARK")
	cTpProdInt := SuperGETMV("MV_SPKTIP")
    cArmIntSpk := SuperGETMV("MV_SPKARM")

	if !lSpkOn 
		MsgAlert("A integração SPARK x Protheus não está habilitada nesta filial")
		return
	endif

	cQry := ""
	cQry += "SELECT C9_FILIAL, C9_PEDIDO, C9_ITEM, C9_CLIENTE, C9_LOJA, A1_NREDUZ, A1_MUN, A1_EST, C9_ORDSEP, C9_CARGA, SUBSTRING(C9_BLINF,1,3) WMS_INF, A1_MDIAVLT, B1_TERMOLA, "
	cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, ROUND(C9_QTDLIB*B1_PESBRU,2) PESOPEDIDO, C9_PRCVEN, ROUND(C9_PRCVEN*C9_QTDLIB,2) AS TOT, C5_MAVISO, C5_TRANSP, C5_VEND1,"
	cQry += " C6_ENTREG,C9_LOTECTL, C9_BLCRED, C9_BLEST, C9_BLWMS, C5_PWMS, C9_PRODUTO, C9_SEQUEN, C9.R_E_C_N_O_ SC9REC, C6.R_E_C_N_O_ SC6REC, C5.R_E_C_N_O_ SC5REC, "
	cQry += " A3_NREDUZ, A4_NREDUZ, C5_NUM, C5_TIPO, B1_DESC, "
	cQry += " (SELECT ISNULL(MAX(ZA4_DATA),'') as DATA "
	cQry += " FROM " + RetSQLName("ZA4") +" WHERE ZA4_FILIAL = C9_FILIAL AND ZA4_PEDIDO = C9_PEDIDO AND ZA4010.D_E_L_E_T_ = '' AND LEFT(ZA4_ETAPA,9) = 'Liberacao') as ZA4_DATA, "

	cQry += " (SELECT ISNULL(MAX(ZA4_HORA),'  :  :  ') as HORA "
	cQry += "FROM " + RetSQLName("ZA4") +" WHERE ZA4_FILIAL = C9_FILIAL AND ZA4_PEDIDO = C9_PEDIDO  AND ZA4010.D_E_L_E_T_ = '' AND LEFT(ZA4_ETAPA,9) = 'Liberacao') as ZA4_HORA "

	cQry += " FROM " + RetSQLName("SC5") +" C5 (NOLOCK) "
	cQry +=     "INNER JOIN " + RetSQLName("SC6") + " C6  (NOLOCK) ON (C5_FILIAL = C6_FILIAL AND C5_NUM = C6_NUM) "
	cQry +=     "INNER JOIN " + RetSQLName("SC9") + " C9 ( NOLOCK) ON (C6_FILIAL = C9_FILIAL AND C6_NUM = C9_PEDIDO AND C6_ITEM = C9_ITEM ) "
	cQry +=		"INNER JOIN " + RetSQLName("SF4") + " F4  (NOLOCK) ON (F4_FILIAL = '" + xFilial("SF4") + "' AND C6_TES = F4_CODIGO ) "
	cQry +=		"INNER JOIN " + RetSQLName("SA1") + " A1  (NOLOCK) ON (A1_FILIAL = '" + xFilial("SA1") + "' AND A1_COD = C5_CLIENTE AND A1_LOJA = C5_LOJACLI) "
	cQry +=		"INNER JOIN " + RetSQLName("SB1") + " B1  (NOLOCK) ON (B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = C9_PRODUTO   ) "
	cQry +=		"LEFT JOIN " + RetSQLName("SA4") + " A4  (NOLOCK) ON (A4_FILIAL = '" + xFilial("SA4") + "' AND A4_COD = C5_TRANSP   ) "
	cQry +=		"LEFT JOIN " + RetSQLName("SA3") + " A3  (NOLOCK) ON (A3_FILIAL = '" + xFilial("SA3") + "' AND A3_COD = C5_VEND1   ) "
	//cQry +=		"LEFT JOIN " + RetSQLName("ZA4") + " ZA4  (NOLOCK) ON (ZA4_FILIAL = '" + xFilial("ZA4") + "' AND ZA4_PEDIDO = C9_PEDIDO  AND ZA4_ITPED = C9_ITEM ) "
	//filtro produtos
	cQry +=  "WHERE B1.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND B1_INTSPK = 'S' "
	//filtro pedidos
	cQry +=  "  AND C5_FILIAL = '" + xFilial("SC5") + "' "
	cQry +=  "  AND C5.D_E_L_E_T_ <> '*' "

	if SuperGetMV("LF_SPKC5BL",.F.) 
		cQry +=  "  AND C5_BLCRED = '  ' "
		cQry +=  "  AND C5_BLEST = '  ' "
	endif

	cQry +=  "  AND C5_BLQ = ' ' "
	cQry +=  "  AND C5_TIPO = 'N' "
	cQry +=  "  AND C5.D_E_L_E_T_ = '' "
	//Itens de Pedido de Vendas
	//AND C6_PRODUTO = C9_PRODUTO
	cQry +=  "  AND C6.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND C9_FILIAL = '" + xFilial("SC9") + "' "
	cQry +=  "  AND C9_BLCRED = '  ' "
	cQry +=  "  AND C9_BLEST = '  ' "
	cQry +=  "  AND C9.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND C9_NFISCAL = '         ' "
	cQry +=  "  AND C9_SERIENF = '' "
	// Tracker
	//cQry +=  "  AND ZA4.D_E_L_E_T_ = '' "
	//cQry +=  "  AND ZA4_ETAPA = 'Inclusao de Pedido' "
	cQry +=  "  AND A3.D_E_L_E_T_ = '' "
	cQry +=  "  AND A4.D_E_L_E_T_ = '' "
	//cQry +=  "  AND C9_LOCAL IN ('01') "
	If !empty(cArmIntSpk)
		cQry += 		"   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"/")
	Endif

	cQry +=  "  AND C9_BLWMS = ' ' "
	cQry +=  "  AND C9_ORDSEP = '' "
	//cQry +=  "  AND C6_QTDVEN > (C6_QTDENT - C6_QTDEMP - C6_QTDENT) "
	//filtro Clientes
	cQry +=  "  AND A1_FILIAL = '" + xFilial("SA1")+ "' "
	cQry +=  "  AND A1.D_E_L_E_T_ <> '*' "
	//filtro TES
	cQry +=  "  AND F4_ESTOQUE = 'S' "
	cQry +=  "  AND F4.D_E_L_E_T_ <> '*' "


	cQry += 		"   AND C9_BLWMS = ' ' " // Somente envia pedidos sem bloqueio de WMS para evitar conflitos
	cQry += " UNION ALL "

	// Pedidos de devolucao
	cQry += "SELECT C9_FILIAL, C9_PEDIDO, C9_ITEM, C9_CLIENTE, C9_LOJA, A2_NREDUZ A1_NREDUZ, A2_MUN A1_MUN, A2_EST A1_EST, C9_ORDSEP, C9_CARGA, SUBSTRING(C9_BLINF,1,3) WMS_INF, '' A1_MDIAVLT, B1_TERMOLA, "
	cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, ROUND(C9_QTDLIB*B1_PESBRU,2) PESOPEDIDO, C9_PRCVEN, ROUND(C9_PRCVEN*C9_QTDLIB,2) AS TOT, C5_MAVISO, C5_TRANSP, C5_VEND1,"
	cQry += " C6_ENTREG,C9_LOTECTL, C9_BLCRED, C9_BLEST, C9_BLWMS, C5_PWMS, C9_PRODUTO, C9_SEQUEN, C9.R_E_C_N_O_ SC9REC, C6.R_E_C_N_O_ SC6REC, C5.R_E_C_N_O_ SC5REC, "
	cQry += " '' A3_NREDUZ, A4_NREDUZ, C5_NUM, C5_TIPO, B1_DESC, "
	cQry += " (SELECT ISNULL(MAX(ZA4_DATA),'') as DATA "
	cQry += " FROM " + RetSQLName("ZA4") +" WHERE ZA4_FILIAL = C9_FILIAL AND ZA4_PEDIDO = C9_PEDIDO AND ZA4_ITPED = C9_ITEM AND ZA4010.D_E_L_E_T_ = '' AND LEFT(ZA4_ETAPA,9) = 'Liberacao') as ZA4_DATA, "

	cQry += " (SELECT ISNULL(MAX(ZA4_HORA),'  :  :  ') as HORA "
	cQry += "FROM " + RetSQLName("ZA4") +" WHERE ZA4_FILIAL = C9_FILIAL AND ZA4_PEDIDO = C9_PEDIDO AND ZA4_ITPED = C9_ITEM AND ZA4010.D_E_L_E_T_ = '' AND LEFT(ZA4_ETAPA,9) = 'Liberacao') as ZA4_HORA "

	cQry += " FROM " + RetSQLName("SC5") +" C5 (NOLOCK) "
	cQry +=     "INNER JOIN " + RetSQLName("SC6") + " C6  (NOLOCK) ON (C5_FILIAL = C6_FILIAL AND C5_NUM = C6_NUM) "
	cQry +=     "INNER JOIN " + RetSQLName("SC9") + " C9 ( NOLOCK) ON (C6_FILIAL = C9_FILIAL AND C6_NUM = C9_PEDIDO AND C6_ITEM = C9_ITEM ) "
	cQry +=		"INNER JOIN " + RetSQLName("SF4") + " F4  (NOLOCK) ON (F4_FILIAL = '" + xFilial("SF4") + "' AND C6_TES = F4_CODIGO ) "
	cQry +=		"INNER JOIN " + RetSQLName("SA2") + " A2  (NOLOCK) ON (A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = C5_CLIENTE AND A2_LOJA = C5_LOJAENT) "
	cQry +=		"INNER JOIN " + RetSQLName("SB1") + " B1  (NOLOCK) ON (B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = C9_PRODUTO   ) "
	cQry +=		"LEFT JOIN " + RetSQLName("SA4") + " A4  (NOLOCK) ON (A4_FILIAL = '" + xFilial("SA4") + "' AND A4_COD = C5_TRANSP   ) "
	//cQry +=		"LEFT JOIN " + RetSQLName("ZA4") + " ZA4  (NOLOCK) ON (ZA4_FILIAL = '" + xFilial("ZA4") + "' AND ZA4_PEDIDO = C9_PEDIDO  AND ZA4_ITPED = C9_ITEM ) "
	//filtro produtos
	cQry +=  "WHERE B1.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND B1_INTSPK = 'S' "
	//filtro pedidos
	cQry +=  "  AND C5_FILIAL = '" + xFilial("SC5") + "' "
	cQry +=  "  AND C5.D_E_L_E_T_ <> '*' "

	if SuperGetMV("LF_SPKC5BL",.F.) 
		cQry +=  "  AND C5_BLCRED = '  ' "
		cQry +=  "  AND C5_BLEST = '  ' "
	endif
	cQry +=  "  AND C5_BLQ = ' ' "
	cQry +=  "  AND C5_TIPO = 'D' "
	cQry +=  "  AND C5.D_E_L_E_T_ = '' "
	//Itens de Pedido de Vendas
	//AND C6_PRODUTO = C9_PRODUTO
	cQry +=  "  AND C6.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND C9_FILIAL = '" + xFilial("SC9") + "' "
	cQry +=  "  AND C9_BLCRED = '  ' "
	cQry +=  "  AND C9_BLEST = '  ' "
	cQry +=  "  AND C9.D_E_L_E_T_ <> '*' "
	cQry +=  "  AND C9_NFISCAL = '         ' "
	cQry +=  "  AND C9_SERIENF = '' "
	// Tracker
	//cQry +=  "  AND ZA4.D_E_L_E_T_ = '' "
	//cQry +=  "  AND ZA4_ETAPA = 'Inclusao de Pedido' "
	cQry +=  "  AND A4.D_E_L_E_T_ = '' "
	//cQry +=  "  AND C9_LOCAL IN ('01') "
	If !empty(cArmIntSpk)
		cQry += 		"   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"/")
	Endif

	cQry +=  "  AND C9_BLWMS = ' ' "
	cQry +=  "  AND C9_ORDSEP = '' "
	//cQry +=  "  AND C6_QTDVEN > (C6_QTDENT - C6_QTDEMP - C6_QTDENT) "
	//filtro Clientes
	cQry +=  "  AND A2_FILIAL = '" + xFilial("SA2")+ "' "
	cQry +=  "  AND A2.D_E_L_E_T_ <> '*' "
	//filtro TES
	cQry +=  "  AND F4_ESTOQUE = 'S' "
	cQry +=  "  AND F4.D_E_L_E_T_ <> '*' "
	cQry += "   AND C9_BLWMS = ' ' " // Somente envia pedidos sem bloqueio de WMS para evitar conflitos

	cQry +=         " ORDER BY C9_CLIENTE,C9_LOJA, C9_PEDIDO,C9_ITEM "

	//cQryAlias := FwExecCachedQuery():OpenQuery( cQry , cQryAlias, /*<aSetField>*/ , /*<cDriver>*/ , "120" , "60" )
	
	MemoWrite("spkfata100.sql", cQry)
	aIndex := {"C9_PEDIDO","C9_ITEM"}

	//Cria a tela principal, sem bordas, títulos ou botões
	oDlg := MSDialog():New(aCoors[1],aCoors[2],aCoors[3],aCoors[4],"Solicitação de Coleta no WMS",,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T.,,,,) //"Painel de Operações de Câmbio Exportação"

	//Cria o objeto visual principal, que será divido entre browse e totais
	oLayer:Init(oDlg,.F.)
	oLayer:AddCollumn('COL_MAIN',100,.F.)
	oCol := oLayer:getColPanel ('COL_MAIN')

	//Define o percentual para o rodapé de acordo com o tamanho mínimo para exibição dos campos: 75 pxls
	nPercBottom := (75 / oCol:nClientHeight)*100

	//Cria as divisões entre browse e rodapé. O tamanho percentual do rodapé será o calculado acima e do browse será o espaço restante
	oLayer:AddWindow('COL_MAIN','WIN_TOP',"Solicitação de Coleta",100-nPercBottom,.T.,.f.) //"Parcelas de Cambio"
	oLayer:AddWindow('COL_MAIN','WIN_DOWN', "Totais",nPercBottom,.T.,.f.) //"Totais"

	//Cria o objeto do browse das parcelas na porção superior
	obrwColeta := FWmBrowse():New()
	obrwColeta:SetOwner(oLayer:getWinPanel ('COL_MAIN','WIN_TOP'))
	obrwColeta:SetDescription("Solicitação de Coleta - WMS")
	obrwColeta:SetDataQuery(.t.)
	//obrwColeta:SetTemporary(.T.)

	obrwColeta:SetQuery(cQry)
	obrwcoleta:SetQueryIndex(aIndex)

	obrwColeta:DisableDetails()
	obrwColeta:DisableLocate()
	obrwColeta:DisableReport()
	//obrwColeta:DisableFilter()
	obrwColeta:DisableConfig()
	//bStartFilter	:= { || FWMsgRun( ,{||LoadNwData(@oBrwColeta,cQry)},,"Atualizando Informações do browse") }
    /*
    BLOCO PARA ATUALIZACAO EM EXECUCAO DO FWMBROWSE
	If !Empty(cQuery)
		_oMBrowse:CleanFilter(.T.) // Limpa o Filtro
		_oMBrowse:SetQuery(cQuery) // Seta um nova query
		_oMBrowse:UpdateBrowse() // Atualiza os itens do browser
		_oMBrowse:Refresh() // Aplica o Refresh no browser
	EndIf
    */
	bKeyF4  := SetKey( VK_F4, { || SetPrior(aMarcados,cQryAlias,@oBrwColeta) } )
	//bKeyF5  := SetKey( VK_F5, { || SPKMarkPed(cQryAlias,.f.,(cQryAlias)->C9_PEDIDO) } )
	bKeyF6 := SetKey( VK_F6, { || FWMsgRun( ,{||LoadLTDiff((cQryAlias)->C9_PRODUTO,(cQryAlias)->C9_PEDIDO)},,"Analisando Lotes desbalanceados...") } )
	bKeyF12 := SetKey( VK_F12, { || FWMsgRun( ,{||LoadNwData(@oBrwColeta,cQry)},,"Atualizando Informações do browse") } )
	ADD STATUSCOLUMN oColStat DATA { || StatusWMS() };
		DOUBLECLICK { |oBrwColeta| /* Função executada no duplo clique na coluna*/ } OF oBrwColeta   //Configura as legendas

//Cria a coluna do marca/desmarca
	ADD MARKCOLUMN oColumn DATA { || If(SPKMarked(aMarcados,cQryAlias),'LBOK','LBNO') };
		DOUBLECLICK {|| SPKMark( cQryAlias, @aSC5Locks) } HEADERCLICK {||  FWMsgRun( , {|| SPKMarkAll(cQryAlias)},;
		"Solicitação de Coleta","Selecionando Itens..."  ) } OF obrwColeta
//oColumn := oBrwColeta:AddMarkColumns({||If(.T./*Função de Marca/desmaca*/,'LBNO','LBOK')},{|oBrwColeta| SPKMark(cQryAlias)},{|obrwColeta|SPKMarkAll(cQryAlias)})

	oBrwColeta:SetColumns(QryCols(cQryAlias))
	obrwColeta:SetAlias(cQryAlias)
//obrwColeta:SetMenuDef("MenuDef")
	obrwColeta:DisableDetails()//Desabilita a exibição dos detalhes do registro

//Cria o filtro padrão para o Browse. Devem ser exibidas todas as parcelas exceto: Adiantamentos da Fase de Cliente, Pedido e Fornencedor e câmbio tipo 4
//obrwColeta:AddFilter ("Pedidos a Coletar", "C9_BLEST = '  ' .and. B9_BLCRED = '  ' ", .T., .T.)  //"Parcelas de Câmbio"


	aLegendas := GetLegenda(cQryAlias,.T.)
	aEval(aLegendas, {|x| obrwColeta:AddLegend(x[1], x[2], x[3]) })

//Habilita a exibição de visões e gráficos
	obrwColeta:SetAttach( .T. )

//Configura as visões padrão
	obrwColeta:SetViewsDefault(GetVisions(cQry,cQryAlias,aIndex))

//Define a opção de marcação como a opção padrão do browse no duplo clique sobre os registros
	If (nPos := aScan(Menudef(), {|x| x[2] == "U_VWORDERS" })) > 0
		obrwColeta:SetExecuteDef(nPos)
	EndIf

//Força a exibição do botão fechar o browse para fechar a tela
//obrwColeta:ForceQuitButton()

   /* Campos usados na pesquisa */
	aSeek := {}

	AAdd(aSeek, {GetSx3Cache('C9_PEDIDO','X3_TITULO')   ,;
		{{"", GetSx3Cache('C9_PEDIDO','X3_TIPO')    ,;
		GetSx3Cache('C9_PEDIDO','X3_TAMANHO')    ,;
		GetSx3Cache('C9_PEDIDO','X3_DECIMAL')    ,;
		GetSx3Cache('C9_PEDIDO','X3_TITULO');
		}},;
		})


// AAdd(aSeek, {AvSx3("D1_FORNECE", AV_TITULO), {{"", AvSx3("D1_FORNECE", AV_TIPO), AvSx3("D1_FORNECE", AV_TAMANHO), AvSx3("D1_FORNECE", AV_DECIMAL), AvSx3("D1_FORNECE", AV_TITULO)}}})


   /* Campos usados no filtro */
	aFilter:= {}
	AAdd(aFilter, {'C9_FILIAL'    , ;
		GetSx3Cache('C9_FILIAL','X3_TITULO'),;
		GetSx3Cache('C9_FILIAL','X3_TIPO')  , ;
		GetSx3Cache('C9_FILIAL','X3_TAMANHO')    , ;
		GetSx3Cache('C9_FILIAL','X3_DECIMAL'), ""})

	AAdd(aFilter, {'C9_PEDIDO'    , ;
		GetSx3Cache('C9_PEDIDO','X3_TITULO'),;
		GetSx3Cache('C9_PEDIDO','X3_TIPO')  , ;
		GetSx3Cache('C9_PEDIDO','X3_TAMANHO')    , ;
		GetSx3Cache('C9_PEDIDO','X3_DECIMAL'), ""})

	AAdd(aFilter, {'C9_ITEM'    , ;
		GetSx3Cache('C9_ITEM','X3_TITULO'),;
		GetSx3Cache('C9_ITEM','X3_TIPO')  , ;
		GetSx3Cache('C9_ITEM','X3_TAMANHO')    , ;
		GetSx3Cache('C9_ITEM','X3_DECIMAL'), ""})

	AAdd(aFilter, {'A1_NREDUZ'    , ;
		GetSx3Cache('C9_CLIENTE','X3_TITULO'),;
		GetSx3Cache('C9_CLIENTE','X3_TIPO')  , ;
		GetSx3Cache('A1_NREDUZ','X3_TAMANHO')    , ;
		GetSx3Cache('A1_NREDUZ','X3_DECIMAL'), ""})

	AAdd(aFilter, {'C9_ORDSEP'    , ;
		GetSx3Cache('C9_ORDSEP','X3_TITULO'),;
		GetSx3Cache('C9_ORDSEP','X3_TIPO')  , ;
		GetSx3Cache('C9_ORDSEP','X3_TAMANHO')    , ;
		GetSx3Cache('C9_ORDSEP','X3_DECIMAL'), ""})

	AAdd(aFilter, {'A1_MUN'    , ;
		GetSx3Cache('A1_MUN','X3_TITULO'),;
		GetSx3Cache('A1_MUN','X3_TIPO')  , ;
		GetSx3Cache('A1_MUN','X3_TAMANHO')    , ;
		GetSx3Cache('A1_MUN','X3_DECIMAL'), ""})

	AAdd(aFilter, {'A4_NREDUZ'    , ;
		'Nome da Transportadora',;
		GetSx3Cache('A4_NREDUZ','X3_TIPO')  , ;
		GetSx3Cache('A4_NREDUZ','X3_TAMANHO')    , ;
		GetSx3Cache('A4_NREDUZ','X3_DECIMAL'), ""})

	AAdd(aFilter, {'A3_NREDUZ'    , ;
		'Nome do Vendedor',;
		GetSx3Cache('A3_NREDUZ','X3_TIPO')  , ;
		GetSx3Cache('A3_NREDUZ','X3_TAMANHO')    , ;
		GetSx3Cache('A3_NREDUZ','X3_DECIMAL'), ""})

	AAdd(aFilter, {'ZA4_DATA'    , ;
		'Data de Liberacao',;
		GetSx3Cache('ZA4_DATA','X3_TIPO')  , ;
		GetSx3Cache('ZA4_DATA','X3_TAMANHO')    , ;
		GetSx3Cache('ZA4_DATA','X3_DECIMAL'), ""})

	AAdd(aFilter, {'ZA4_HORA'    , ;
		'Hora de Liberacao',;
		GetSx3Cache('ZA4_HORA','X3_TIPO')  , ;
		GetSx3Cache('ZA4_HORA','X3_TAMANHO')    , ;
		GetSx3Cache('ZA4_HORA','X3_DECIMAL'), ""})

	obrwColeta:SetFieldFilter(aFilter)
	obrwColeta:SetUseFilter()
	obrwColeta:SetLocate()
	obrwColeta:SetUseCaseFilter(.T.)
	obrwColeta:SetSeek(,aSeek)
	//oBrwColeta:bVldExecFilter	:= { || FWMsgRun( ,{||LoadNwData(@oBrwColeta,cQry)},,"Atualizando Informações do browse") } // Bloco de código invocado ao clicar no botão do filtro, sendo responsavel por montar o filtro
//bOnStartFilter
//Ativa o Browse
	obrwColeta:Activate()

//Cria os objetos dos totalizadores
	CriaTotalizador(oLayer:getWinPanel ('COL_MAIN','WIN_DOWN'),cQryAlias,.F.)
//Inicializa os valores dos totalizadores
	Eval(bTotaliza)
/*

COMENTADO PARA TESTE DE PERFORMANCE
//Ajusta o codeblock do filtro para forçar a execução do totalizador após filtrar/remover filtros
	bFilterOri := obrwColeta:oFwFilter:bFilter
	obrwColeta:oFwFilter:setExecute(&("{ || Eval(bFilterOri), Eval(bTotaliza) }"))

//Altera o codeblock de alteração das visões para avaliar os casos de filtro relacional e executar o totalizador
	bExecVOri := obrwColeta:oBrowseUI:oViewWidget:bRefresh
	obrwColeta:oBrowseUI:oViewWidget:SetBRefresh(&("{|| Eval(bAtuView), Eval(bExecVOri), Eval(bTotaliza) }"))
*/

	ACTIVATE MSDIALOG oDlg CENTERED

	DBSelectArea("SC5")
	MSunlockAll()
	
Return Nil


/*
Objetivo   : Define as opções dos botões do Browse
*/
Static Function MenuDef()
	Local aRotina := {} as array
	Local aRotAdic

	aAdd(aRotina, {"Envia Coleta","U_SPK100SND",0,4})
	aAdd(aRotina, {"Estorna Coleta","U_SPK100EST",0,5})
	aAdd(aRotina, {"Visual Pedido","U_VWORDERS",0,4})
	aAdd(aRotina, {"Legenda","U_SPK100LEG",0,4})
	aAdd(aRotina, {"Marca/Desmarca","SPK100MARK",0,4})

Return aRotina


/*
    Função     : SPK100Leg
    Objetivo   : Exibe tela com o detalhamento das legendas do browse
*/
User Function SPK100Leg()
Return BrwLegenda("Solicitação de Coleta", "Legendas", GetLegenda())

/*
Função     : GetLegenda
Objetivo   : Retorna as opções de legenda para o browse
Parâmetro  : lFiltro - Indica se deve retornar as condições de filtro, além das informações das cores e títulos (Default Falso)
*/
Static Function GetLegenda(cAlias, lFiltro)

	Local aArea := {}
	Local aLegenda := {}

	Default lFiltro := .F.

	DBSelectArea(cAlias)
	aArea := GetArea()

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_DISPONIVEL"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_VERDE")
	aAdd(aLegenda[Len(aLegenda)], "Disponível p/ Coleta" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_NOTINIC") )
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_AMARELO")
	aAdd(aLegenda[Len(aLegenda)], "Coleta não Iniciada no WMS" )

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
	aAdd(aLegenda[Len(aLegenda)], "Coleta Perecível" )

	aAdd(aLegenda, {})
	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_CONCLUIDO"))
	EndIf
	aAdd(aLegenda[Len(aLegenda)], "BR_CINZA")
	aAdd(aLegenda[Len(aLegenda)], "Coleta Concluída" )
	//

	If lFiltro
		aAdd(aLegenda[Len(aLegenda)], RetFilter("COL_CONCLUIDO") )
	EndIf
/*    aAdd(aLegenda[Len(aLegenda)], "BR_VERMELHO")
    aAdd(aLegenda[Len(aLegenda)], "Coleta Encerrada" )
*/
	RestArea(aArea)
Return aLegenda

/* Função  : GetVisions()
    Objetivo   : Retorna as visões definidas para o Browse
*/
Static Function GetVisions(cQuery,cQryAlias,aIndex)

	Local oDSView  as object
	Local aVisions := {}
/* C9_PEDIDO,C9_ITEM,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3) WMS_INF ,"
    cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, C9_QTDLIB*B1_PESBRU PESOPEDIDO, C9_PRCVEN*C9_QTDLIB AS TOT, "
    cQry += " C6_ENTREG,C9_LOTECTL, C9_PRODUTO, C9_SEQUEN "*/
Local aColunas := {NIL,NIL,"C9_PEDIDO","C9_ITEM","C9_PRODUTO","C9_BLINF","C9_QTDLIB","C6_ENTREG","PESOPEDIDO","TOT"}  //revisar
Local aContextos := {"COL_DISPONIVEL", "COL_NOTINIC", "COL_INICIADO", "COL_ENCERRADO"}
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
Função     : RetFilter(cTipo)
Objetivo   : Retorna a chave ou nome do filtro da tabela EEQ de acordo com o contexto desejado
Parâmetros : cTipo - Código do Contexto
             lNome - Indica que deve ser retornado o nome correspondente ao filtro (default .f.)
*/
Static Function RetFilter(cTipo, lNome)
	Local cRet := ""
	Default lNome := .F.

	Do Case
	Case cTipo == "COL_DISPONIVEL" .And. !lNome
		cRet := "C9_ORDSEP = '      ' "
	Case cTipo == "COL_DISPONIVEL" .And. lNome
		cRet := "Disponível para Coleta"
	Case cTipo == "COL_NOTINIC" .And. !lNome
		cRet := "C9_BLWMS = '3A'"
	Case cTipo == "COL_NOTINIC" .And. lNome
		cRet := "Coleta não Iniciada"
	Case cTipo == "COL_INICIADO" .And. !lNome
		cRet := "C9_BLWMS = '3B'"
	Case cTipo == "COL_INICIADO" .And. lNome
		cRet := "Coleta Iniciada"
	Case cTipo == "COL_PERECIVEL" .And. !lNome
		cRet := "B1_TERMOLA='S' "
	Case cTipo == "COL_ENCERRADO" .And. !lNome
		cRet := "C9_BLEST $ '  /10' .AND. C9_BLCRED $ '  /10'"
	Case cTipo == "COL_ENCERRADO" .And. lNome
		cRet := "Coleta Encerrada/Finalizada"

	EndCase

Return cRet


/*
Função     : Totaliza()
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
Função   : CriaTotalizador(oLayer)
Objetivo : Criar os objetos com os totalizadores da tela
Parâmetro: oPanel - Painel onde os objetos serão criados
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
      /*@ nLine, nCol SAY STR0026 of oPanel Pixel SIZE 30,08 //"Liquidado"
      nCol += 28
      @ nLine-1, nCol MSGET oTotLiq Var nTotLiq SIZE 50,08 Picture cPicVal Pixel of oPanel READONLY
      nCol += 52
      @ nLine, nCol SAY STR0027 of oPanel Pixel SIZE 30,08 //"A Pagar"
      nCol += 25
      @ nLine-1, nCol MSGET oTotaPag Var nTotaPag SIZE 50,08 Picture cPicVal Pixel of oPanel READONLY
      nCol += 52
      @ nLine, nCol SAY STR0028 of oPanel Pixel SIZE 30,08 //"Pago"
      nCol += 20
      @ nLine-1, nCol MSGET oTotPag Var nTotPag SIZE 50,08 Picture cPicVal Pixel of oPanel READONLY
      nCol += 52
      @ nLine, nCol SAY STR0029 of oPanel Pixel SIZE 30,08 //"Marcados"
      nCol += 28
      @ nLine, nCol SAY oMoeMarcado VAR oMarca:cMoeda of oPanel Pixel SIZE 30,08
      nCol += 18
      @ nLine-1, nCol MSGET oTotMarcado Var nTotMarcado SIZE 50,08 Picture cPicVal Pixel of oPanel READONLY
*/



	DBSelectArea(cAlias)
	DBGotop()
	COUNT TO nRegs
	RestArea(aQryArea)

	aMarcados := {} //Controla as marcacoes da coluna markbrowse

	For nIdx:= 1 to nRegs
		aadd(aMarcados,{(cAlias)->SC9REC,lMark})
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

/* C9_PEDIDO,C9_ITEM,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3) WMS_INF ,"
    cQry += " C9_QTDLIB, C9_QTDLIB VOLUMES, C9_QTDLIB*B1_PESBRU PESOPEDIDO, C9_PRCVEN*C9_QTDLIB AS TOT, "
    cQry += " C6_ENTREG,C9_LOTECTL, C9_PRODUTO, C9_SEQUEN "*/

   
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_PEDIDO} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C9_PEDIDO','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||STOD((cAlias)->ZA4_DATA)} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('ZA4_DATA','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->ZA4_HORA} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('ZA4_HORA','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->A1_NREDUZ} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_CLIENTE','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->A1_MUN} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle('Cidade') // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->A1_EST} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle('Estado') // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->A4_NREDUZ} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_TRANSP','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C5_MAVISO} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_MENNOTA','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->A3_NREDUZ} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_VEND1','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_ITEM} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C9_ITEM','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->B1_DESC} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('B1_DESC','X3_TITULO')) // Título da coluna

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_QTDLIB} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C6_QTDVEN','X3_TITULO')) // Título da coluna
	aColumns[Len(aColumns)]:SetPicture("@R 999,999,999.99")

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C9_PRCVEN} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C6_PRCVEN','X3_TITULO')) // Título da coluna
	aColumns[Len(aColumns)]:SetPicture("@E 999,999,999.99")

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->TOT} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle('Valor Total') // Título da coluna
	aColumns[Len(aColumns)]:SetPicture("@E 999,999,999.99")

    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cAlias)->C5_PWMS} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('C5_PWMS','X3_TITULO')) // Título da coluna


Return aColumns

/*
Função  : SPK100MarkA
Objetivo: Marca Todos os itens do browse 
*/
Static Function SPKMarKAll(cAlias,lMark)
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Default lMark := .t.

	DBSelectArea(cAlias)
	DBGotop()

	While !eof()
		if SpkMarked(aMarcados,cAlias) .and. !lMark  // apenas vai inverter respeitando o parametro lMark.
			SPKMark(cAlias,@aSC5Locks)
		elseif lMark
			SPKMark(cAlias,@aSC5Locks)
		endif
		DBSkip()
	Enddo

	oTotVol:Refresh()
	oTotPes:Refresh()
	oTotItens:Refresh()

	oBrwColeta:Refresh()
	RestArea(aQryArea)
Return lRet


/*
Função  : SPK100MarkA
Objetivo: Marca Todos os itens do browse 
*/
Static Function SPKMarKPed(cAlias,lMark,cPedido)
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Default lMark := .t.

	DBSelectArea(cAlias)
	DBSeek(cPedido)

	While !eof() .and. (cAlias)->C9_PEDIDO = cPedido
		if SpkMarked(aMarcados,cAlias) .and. !lMark  // apenas vai inverter respeitando o parametro lMark.
			SPKMark(cAlias)
		elseif lMark
			SPKMark(cAlias)
		endif
		DBSkip()
	Enddo

	oTotVol:Refresh()
	oTotPes:Refresh()
	oTotItens:Refresh()

	oBrwColeta:Refresh()
	RestArea(aQryArea)
Return lRet

/*
Função  : SPK100Mark
Objetivo: Marca  itens do browse 
*/
Static Function SPKMarK(cAlias,aSC5Locks)

	Local aSC9area := SC9->(GetArea() )
	Local lRet := .f.
	Local aQryArea := (cAlias)->(GetArea())
	Local aArea   := GetArea()
	//Alert(STR((calias)->SC9REC)+ " - "+(cAlias)->C9_PEDIDO+"/"+(cAlias)->C9_ITEM)

	SC9->( DBGoto( (calias)->SC9REC ) )

	nPos :=  aScan(aMarcados, {|x| x[1] == (calias)->SC9REC})
	// reexecução da query se identificar mudanças entre o objeto e a base de dados
	if nPos = 0 .or. SC9->( Deleted() )//(calias)->SC9REC <> sc9->( Recno() )
		if SC9->( Deleted() )
			aadd( aMarcados, {(calias)->SC9REC,.f.})
			lRet := .f.
		elseif nPos = 0

			/*
			Bloco que faz LOCK no pedido de vendas quando selecionado no GRID
			*/

			if aScan(aSC5Locks, {|x| x[1] == (calias)->c5_NUM}) > 0
				aadd( aMarcados, {(calias)->SC9REC,.t.})
				lRet := .t.
			else
				DBSelectArea("SC5")
				DBGoto( (cAlias)->SC5REC )
				If Reclock("SC5",.F.)
					aadd(aSC5Locks,{SC5->C5_NUM,SC5->(Recno())})
					lRet := .t.
				else
					MsgAlert("Pedido de vendas em uso por outro usuário, solcite que liberem o acesso para continuar.")
					lRet := .f.
				Endif

			endif
		endif

		nPos := len(aMarcados )

		//FWMsgRun( ,{||ChkNwData(@oBrwColeta,cQry) },,"Atualizando Informações do browse") //Atualiza Objeto
		return .f.
	endif

	nPos :=  aScan(aMarcados, {|x| x[1] == (calias)->SC9REC})
	if StatusWMS() $ "BR_VERDE/BR_AMARELO/BR_LARANJA/BR_AZUL" ///BR_CINZA"
		if !aMarcados[nPos,2]

			/*
			Bloco que controla que faz lock no pedido de vendas quando selecionado no GRID
			*/
			nPSC5Lock := aScan(aSC5Locks, {|x| x[1] == (calias)->C5_NUM})
			if nPSC5Lock > 0
				aadd( aMarcados, {(calias)->SC9REC,.t.})
				aSC5Locks[nPSC5Lock,3] := aSC5Locks[nPSC5Lock,3] +1
				lRet := .t.
			else
				DBSelectArea("SC5")
				DBGoto( (cAlias)->SC5REC )
				If Reclock("SC5",.F.)
					aadd(aSC5Locks,{SC5->C5_NUM,SC5->(Recno()),0})
					lRet := .t.
				else
					MsgAlert("Pedido de vendas em uso por outro usuário, solcite que liberem o acesso para continuar.")
					lRet := .f.
				Endif

			endif

			nTotPes += (calias)->PESOPEDIDO
			nTotVol += (cAlias)->VOLUMES
			nTotItens += 1
			//oBrwColeta:markrec() //acolumns[2]:bdata := {||'LBOK'} //if(aMarcados[nPos,2],"'LBNO'","'LBOK'")

			aMarcados[nPos,2] := .t.
			//lret := .t.
		else
			// oBrwColeta:markrec()  //acolumns[2]:bdata := {||'LBNO'}
			nTotPes -= (calias)->PESOPEDIDO
			nTotVol -= (cAlias)->VOLUMES
			nTotItens -= 1

			/*
			Bloco que controla que faz lock no pedido de vendas quando selecionado no GRID
			*/
			if (nPSC5Lock := aScan(aSC5Locks, {|x| x[1] == (calias)->C5_NUM})) > 0 
				if Len(aSC5Locks[nPSC5Lock]) > 2
					if aSC5Locks[nPSC5Lock,3] > 1
						aadd( aMarcados, {(calias)->SC9REC,.t.})
						aSC5Locks[nPSC5Lock,3] := aSC5Locks[nPSC5Lock,3] - 1

					else
						DBSelectArea("SC5")
						MSUnlock()
						aDel(aSC5Locks,nPSC5Lock)
						ASIZE(aSC5Locks,LEN(aSC5Locks)-1)
					endif
				Else
					DBSelectArea("SC5")
					MSUnlock()
					aDel(aSC5Locks,nPSC5Lock)					
				endif
			endif

			aMarcados[nPos,2] := .f.
			//lret := .f.
		endif


	endif

	RestArea( aSC9area )
	RestArea( aQryArea)
	RestArea( aArea )
Return lRet


/*
Função  : SPK100Mark
Objetivo: Retorno do status da marcacao do registro
*/
Static Function SPKMarKed(aMark,cAlias)
	Local lRet := .f. //colocado valor default por assumir poder ter recnos que não estao no array aMarcados


	nPos :=  aScan(aMark, {|x| x[1] == (calias)->SC9REC})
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

	If DbSeek(xFilial("SC5")+(cQryAlias)->C9_PEDIDO)
		FWMsgRun( , {||  MATA410(/*xAutoCab*/,/*xAutoItens*/,2/*nOpcAuto*/,/*lSimulacao*/,"A410Visual"/*cRotina*/,/*cCodCli*/,/*cLoja*/) },;
			"Pedido de Venda","Visualizando Pedido de Venda"  )

	Endif

	RestArea(aAreaOld)

Return

User Function SPK100SND()
	Local aPedidos as array
	Local cErro    as string
	Local aArea := (cQryAlias)->(GetArea())
	Local i2,nRegs, nRecMark, nRecPed as numeric

	cWhere := ""

	For nRegs := 1 to Len(aMarcados)
		if aMarcados[nRegs,2]

			DBSelectArea("SC9")
			DBGoto( aMarcados[nRegs,1])
			cWhere += alltrim(SC9->C9_PRODUTO) + ","
		endif
	Next
	cWhere := Substr(cWhere,1,len(cWhere)-1)
	//cWhere := FormatIn(cWhere,",")

	if len(LoadLTDiff(cWhere)) > 0
		if !MsgYesNo("Há itens marcados que estão com divergência entre lotes do SPARK e o PROTHEUS")
			obrwColeta:UpdateBrowse(.F.,.T.) // Atualiza os itens do browser
			ObrwColeta:Refresh(.t.) // Aplica o Refresh no browser
			return
		endif
	endif

	aPedidos := {}

	DBSelectArea(cQryAlias)
	DBgotop()

	While !eof()

		DbSelectArea("SC5")
		DbSetOrder(1)

		DbSeek(xFilial("SC5")+(cQryAlias)->C9_PEDIDO)
		SC6->( DBSetOrder(1))


		cC9_PEDIDO  :=  (cQryAlias)->C9_PEDIDO
		cC9_Filial  :=  (cQryAlias)->C9_FILIAL
		cC9_Cliente :=  (cQryAlias)->C9_CLIENTE
		Cc9_loja    :=  (cQryAlias)->C9_LOJA

		aSaldoLib := {}  // valida saldo Qtde Saldo Liberada entre SC6 X SC9
		aProdDupl := {}  // Valida se ha o mesmo codigo de produto no mesmo pedido de vendas
		lProdDupl := .f.
		cItensDupl := ""
		lRastro   :=  .f.

		While !eof() .and. (cQryAlias)->C9_FILIAL = cC9_FILIAL .and. ;
				(cQryAlias)->C9_PEDIDO = cC9_PEDIDO .and.;
				(cQryAlias)->C9_CLIENTE = cC9_CLIENTE .and.;
				(cQryAlias)->C9_LOJA = Cc9_loja

        	    /*0 bruto (ainda nao pode ser separado, o wms nao selecionou os estoques)
			    300 modificável (pode ser separado)
		    	500 iniciado (começou a separação)
		    	550 pendente
		    	600 coletado (totalmente separado)
		    	700 finalizado (foi feito o expedir)
		    	800 cancelado
		    	*/
			SC6->( DBSeek( xFilial("SC6") +(cQryAlias)->C9_PEDIDO + (cQryAlias)->C9_ITEM))

			If  (nPos :=  aScan(aMarcados, {|x| x[1] == (cQryalias)->SC9REC})) > 0 .and. aMarcados[nPos,2]
				aadd(aPedidos,{StatusWMS()/*Status*/,;
					if(aScan(aMarcados, {|x| x[1] == (cQryAlias)->SC9REC}/*lMarcados*/) >0,.t.,.f.),;
						(cQryAlias)->C9_PEDIDO+"/"+(cQryAlias)->C9_ITEM,;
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

					if (nPos := ascan(aSaldoLib,{|x| x[1] == (cQryAlias)->C9_PEDIDO + (cQryAlias)->C9_ITEM }) ) > 0
						aSaldoLib[ nPos, 2 ] += (cQryAlias)->C9_QTDLIB
					else
						aadd(aSaldoLib,{(cQryAlias)->C9_PEDIDO + (cQryAlias)->C9_ITEM/*chave:pedido+item*/,(cQryAlias)->C9_QTDLIB/*Qtde Liberada*/})
					endif

					//Valida se há o mesmo produto em itens diferentes no PV quando utiliza controle de lote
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
						cMsg   := " O pedido :" + SC6->C6_NUM + "-"+ SC6->C6_ITEM +"contém quantidade liberada maior que disponível para faturamento. "
						Exit
					endif
				endif
			Next

			//Verifica se todos os itens estão marcados
			if len(aPedidos) > 0
				aSC9area := SC9->( GetArea() )
				For nRecMark :=1 to len(aMarcados)

					if aMarcados[nRecMark, 2 ]
						DBSelectArea("SC9")
						DBGoto( aMarcados[nRecMark, 1 ] )
						cPedVen := SC9->C9_PEDIDO

						For nRecPed := 1 to Len(aMarcados)
					
							DBSelectArea("SC9")
							DBGoto( aMarcados[nRecPed, 1 ] )
					
							if !aMarcados[nRecPed,2] .and. SC9->C9_PEDIDO == cPedven
							   lEnvia := .f.
							   MsgAlert("Encontrado itens que estão marcados parcialmente no Pedido: " + cPedVen)
							   exit	
							endif
						Next
					endif
					if !lEnvia .and. len(aPedidos) > 0
						exit
					endif
				Next
				RestArea( aSC9area )
			endif

			// P.E. para validar se pode continuar com o processamento
			if ExistBlock("FT100TUDOK")
				lEnvia := ExecBlock("FT100TUDOK",.f.,.f.,{cQryAlias,aMarcados})
				if !lEnvia
					exit
				endif
			endif

			//aSC9,cCliente,cLoja,cTransp,cMensagem,cErro,cOrdSep)
			if (len(aPedidos) >0 .and. lenvia /*.and. !lProdDupl */ .and. lRastro ) .or. ;
					(len(aPedidos) >0 .and. lenvia .and. !lRastro )
				FWMsgRun( , {||  u_SendToSPK(aPedidos,SC5->C5_CLIENTE,SC5->C5_LOJAENT,SC5->C5_TRANSP,;
					SC5->C5_MENNOTA,@cErro,SC5->C5_ESTRAT,(cQryAlias)->A1_MDIAVLT,SC5->C5_TIPO) },;
					"Solicitação de Coletas","Enviando o Pedido " + cC9_PEDIDO + " para o WMS"  )
				aPedidos := {}
			elseif len(aPedidos) > 0 .and. !lEnvia
				MsgAlert(cMsg+ "O processo será abortado.","Falha de Integridade")
				exit

			/*Elseif ( lRastro  .and. lProdDupl ) //.or.  !lRastro
				MsgAlert("Há o mesmo produto em linhas no detalhe do pedido de venda: " + cItensDupl +". Corriga o Pedido ou gere ordem de separacao diferentes.","Inconsistencia")
				exit*/
			endif
			DBSelectArea(cQryAlias)

		Enddo

		//FWMsgRun( ,{||LoadNwData(@oBrwColeta,cQry) },,"Atualizando Informações do browse") //Atualiza Objeto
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
		//oBrwColeta:refresh()
		//if lEnvia
			FWMsgRun( ,{||ChkNwData(@oBrwColeta,cQry)  },,"Atualizando Informações do browse ") //Atualiza Objeto
		//endif
		//oDlg:end()
		Return


/*
Retorna Status WMS dos pedidos de venda
*/
Static Function StatusWMS()
	Local cRet as string
	Local aArea := (cQryAlias)->(GetArea())

	DBSelectArea("SC9")
	DBGoto((cQryAlias)->SC9REC)
	//Alert(SC9->C9_BLWMS + " - "+ str((cQryAlias)->SC9REC))
	IF Alltrim(SC9->C9_BLWMS) = "3A"
		cRet := "BR_AMARELO"
	ElseIf Alltrim(SC9->C9_BLWMS) = "3B"
		cRet := "BR_LARANJA"
	ElseIf !EMPTY(SC9->C9_LOTECTL) .AND. !EMPTY(SC9->C9_ORDSEP)
		cRet := "BR_CINZA"
	elseif Alltrim((cQryAlias)->C9_BLEST) = "10"
		cRet := "BR_VERMELHO"
	elseif !EMPTY(SC9->C9_ORDSEP)
		cRet := "BR_AMARELO"
	elseif !EMPTY((cQryAlias)->B1_TERMOLA ="S")
		cRet := "BR_AZUL"
	else
		cRet := "BR_VERDE"
	endif

	RestArea(aArea)
Return cRet

User Function SPK100EST()


	FWMsgRun( , {||  CancelProc() },;
		"Estorno da Ordem","Cancelando a Ordem de Separação: " + (cQryAlias)->C9_ORDSEP )
Return

Static Function CancelProc

	Local aArea := (cQryAlias)->(GetArea())
	Local cItens as string

	DBSelectArea(cQryAlias)
	DBGotop()

	cItens := ""
	While !eof()
		If  (nPos :=  aScan(aMarcados, {|x| x[1] == (cQryalias)->SC9REC})) > 0 .and.;
				aMarcados[nPos,2]
			if StatusWMS() $ "BR_VERMELHO/BR_VERDE/BR_AZUL"
				cItens += (cQryAlias)->C9_PEDIDO + "-"+(cQryAlias)->C9_ITEM +"/"
			else
				// Efetua o cancelamento da ordem
				if u_CheckOrderStatus(cFilAnt+"."+(cQryAlias)->C9_PEDIDO +"."+(cQryAlias)->C9_ORDSEP) < "500"
					U_SPKCancelOrder(cFilAnt+"."+(cQryAlias)->C9_PEDIDO +"."+(cQryAlias)->C9_ORDSEP)
				endif

				if u_CheckOrderStatus(cFilAnt+"."+(cQryAlias)->C9_PEDIDO +"."+(cQryAlias)->C9_ORDSEP) == "800"

					BEGIN TRANSACTION

						nStatus := TCSqlExec("UPDATE "+ RetSQLName("ZX4") + " SET ZX4_STATUS = '9' " +;
							"WHERE SUBSTRING(ZX4_CHAVE,1,4) = '"+ cFilAnt + "' AND  SUBSTRING(ZX4_CHAVE,5,6) = '"+ (cQryAlias)->C9_PEDIDO +"' "+;
							" AND SUBSTRING(ZX4_CHAVE,11,2) = '"+(cQryAlias)->C9_ITEM +"' AND SUBSTRING(ZX4_CHAVE,13,15) = '"+(cQryAlias)->C9_PRODUTO+"' AND D_E_L_E_T_ = '' ")

						if nStatus < 0
							Alert("Falha na atualizacao do estorno :" + TCSqlError())
						EndIf

						nStatus := TCSqlExec("UPDATE "+ RetSQLName("SC9") +;
							" SET C9_ORDSEP = '', C9_BLWMS = '30',C9_BLINF = '0-Aguardando Integracao WMS' WHERE R_E_C_N_O_ = " +alltrim(str((cQryAlias)->SC9REC)) )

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
						IF DBSeek(xFilial("CB8")+ (cQryAlias)->C9_ORDSEP + (cQryAlias)->C9_PEDIDO + (cQryAlias)->C9_ITEM )

							RecLock("CB8",.F.)
							CB8->CB8_SALDOS := CB8->CB8_SALDOS - (cQryAlias)->C9_QTDLIB
							CB8->CB8_SALDOE:= CB8->CB8_SALDOE - (cQryAlias)->C9_QTDLIB
							CB8->CB8_QTECAN:= CB8->CB8_QTECAN + (cQryAlias)->C9_QTDLIB
							MsUnlock()

						Endif


					END TRANSACTION
				else
					cItens += (cQryAlias)->C9_PEDIDO + "-"+(cQryAlias)->C9_ITEM +"/"
				Endif
			endif
		Endif

		DBSelectArea(cQryAlias)
		DBSkip()
	Enddo

	if !empty(cItens)
		Alert("Os pedidos/itens a seguir não poderão ser estornados: " + cItens+;
			"Efetue o cancelamento manualmente")
	EndIf

	RestArea(aArea)

	oBrwColeta:refresh()
	//oDlg:end()
Return



/*/{Protheus.doc} WSWMSStartTask
Função para iniciar a tarefa de coleta do WMS

@param cPedido: Numero do pedido do protheus e referencia no WMS
@param cCliente: Codido cliente
@param aCols: Array contendo os detalhes do pedido de vendas
@param aHeader: Array contendo os labels dos detalhes do pedido de venda
@return nil.

@author Carlos Galimberti
@since 09/10/2019
@version P12.1.17
/*/

User Function SendToSPK(aSC9,cCliente,cLoja,cTransp,cMensagem,cErro,cEstrategy,nMinVlt,cTipoPV)

	Local cAliasQry := "QSC6"
	Local cQuery
	Local cRotina   := PROCNAME()
	Local cMsgDet as string
	Local cMsgCab as string
	Local nIdxCols, i1, nR as numeric
	Local oWsdl as Object

	Local cC9Seq

	//Local nPDeleted	:= Len( aHeader ) + 1

	Local cURLSpark   := SuperGetMV("MV_URLSPAR",.F.,"http://100.27.32.87:8080")
	Local cLgnSpark   := SuperGetMV("MV_SPKLGN",.F.,"admin")
	Local cPswSpark   := SuperGetMV("MV_SPKPSW",.F.,"spk123#")
	Local cClientSPK  := SuperGetMV("MV_SPKClie",.F.,"system")

	//if CheckOrderStatus(cPedido) .and. SPKCancelOrder(cPedido)
	cPedido :=  Left(aSC9[1,3],6)
	oWsdl := TWsdlManager():New()
	oWsdl:nTimeout       := SuperGetMV("MV_SPKTMO",.F.,"1800")
	oWsdl:lverbose       := SuperGetMV("LF_SPKVRB",.F.,.F.)
	oWsdl:bNoCheckPeerCert := .T.
	oWsdl:SetAuthentication(cLgnSpark,cPswSpark)

	xRet := oWsdl:ParseURL(alltrim(cURLSpark)+"/webservice/SparkOrderkBean?wsdl")
	if !xRet
			//Efetua até 60 tentativas em obter o parseURL
			For nR := 1 to 60
				xRet    := oWsdl:ParseURL(cURLSpark+"/webservice/SparkOrderkBean?wsdl")
				Conout("Tentativa "+CValToChar(nR) +" de 60 para obter o PARSEURL... "+cPedido)
				//oMsgTXT:SetText("Tentativa(s) de conexão "+CValToChar(nR) +"/60 para o pedido:" + cPedido)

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

	// Define a operação
	lRet := oWsdl:SetOperation("orderSt")
	If lRet == .F.
		conout("Erro SetOperation: " + oWsdl:cError)
		return
	EndIf
	conout( oWsdl:cCurrentOperation )

	// Lista os tipos simples da mensagem de input envolvida na operação
	/* aSimple := oWsdl:SimpleInput()
	varinfo( "", aSimple )
	*/
	lProcess := .f.
	//varinfo( "", aSC9 )


	if len(aSC9) > 0

		//varinfo("MT410STTS", aSC9)
		cNextCB7 := GetSXENum("CB7","CB7_ORDSEP")
		cMsgDet := ""

		For nIdxCols :=  1 to Len(aSC9)
			cItem   :=  alltrim(Substr(aSC9[nIdxCols,3],8,4))

			cMsgCab := WSDLCab(cMsgCab,left(aSC9[nIdxCols,3],TamSX3("C9_PEDIDO")[1]),iif(!empty(aSC9[nIdxCols,14]),aSC9[nIdxCols,14],cNextCB7))

			DBSelectArea("SC6")
			DBGoto( aSC9[nIdxCols,15] )

			DBSelectArea("SB1")
			DBSetOrder(1)
			DBSeek( xFilial("SB1") + Padr(aSC9[nIdxCols,7],TamSx3("B1_COD")[1]))

			if alltrim(aSC9[nIdxCols,1]) $ "BR_VERDE/BR_AMARELO/BR_AZUL"
				cMsgDet += '		         <positions>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <clientRef>'+cClientSPK+'</clientRef>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <batchRef>'+alltrim(Posicione("SC6",1,xFilial("SC6")+ Left(aSC9[nIdxCols,3],TamSX3("C9_PEDIDO")[1])+;
					Substr(aSC9[nIdxCols,3],8,TamSX3("C9_ITEM")[1] ),"C6_LOTECTL"))+'</batchRef>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <articleRef>'+alltrim(aSC9[nIdxCols,7])+'</articleRef>'
				cMsgDet += '		            <!--Optional:-->'

				if nMinVlt > 0 .and. SB1->B1_TIPO $ SuperGetMV("LF_VLCURTA",.f.,"") .and. SC6->C6_LTFIXO <> "L"
					cMsgDet += '		            <minimumResidualDays>'+ Alltrim(CValToChar(nMinVlt))+'</minimumResidualDays>'
					cMsgDet += '		            <!--Optional:-->'
				endif

				cMsgDet += '		            <additionalContent>'+SUBSTR(aSC9[nIdxCols,3],8,2)+'|'+aSC9[nIdxCols,10]+'|</additionalContent>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <amount>'+alltrim(str(aSC9[nIdxCols,5]))+'</amount>'
				cMsgDet += '		            <!--Optional:-->'
				cMsgDet += '		            <madeToOrder></madeToOrder>'
				cMsgDet += '		         </positions>'
				lProcess := .t.
			Endif
			dEntrega :=  stod(aSC9[nIdxCols,8])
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
					For i1 := 1 to Len(aSC9)
						if aSC9[I1,2]/*lMark*/ .and. alltrim(aSC9[i1,1]) $ "BR_VERDE/BR_AZUL" .and. ;
                           !Empty(aSC9[I1,13])/*Ordem de Separacao*/

							If lFirst
								DBSelectArea("SC9")
								DBSetOrder(1)
						
								DbSelectArea("CB7")
								RecLock("CB7",.T.)
								CB7->CB7_FILIAL 	:= xFilial("CB7")
								CB7->CB7_ORDSEP 	:= cNextCB7   		// Numero Ordem
								CB7->CB7_PEDIDO		:= SC5->C5_NUM		// Pedido Venda
								CB7->CB7_CLIENT		:= SC5->C5_CLIENTE		// Cliente
								CB7->CB7_LOJA		:= SC5->C5_LOJACLI			// Loja Cliente
								CB7->CB7_LOJENT		:= SC5->C5_LOJAENT		// Loja Entrega
								CB7->CB7_DTEMIS		:= dDatabase			// Data Emissão
								//CB7->CB7_LOCAL		:= QRP->C9_LOCAL		// Armazém
								CB7->CB7_HREMIS		:= Time()			    // Hora Emissão
								CB7->CB7_STATUS		:= "0"				 	// Status 				0-Inicio;1-Separando;2-Sep.Final;3-Embalando;4-Emb.Final;5-Gera Nota;6-Imp.nota;7-Imp.Vol;8-Embarcado;9-Embarque Finalizado
								CB7->CB7_ORIGEM		:= "1"					// Origem separação		1=Pedido;2=Nota Fiscal;3=Producao
								CB7->CB7_TIPEXP		:= "00-Separacao"		// Tipo Expedição		00-Separcao,01-Separacao/Embalagem,02-Embalagem,03-Gera Nota 04-embarque
								CB7->CB7_TRANSP		:= SC5->C5_TRANSP		// Transportadora
								CB7->CB7_COND		:= SC5->C5_CONDPAG		// Condição Pagamento
								CB7->CB7_VOLEMI		:= "0"					// Volume Emitido		0=Nao;1=Sim
								MsUnlock()
								ConfirmSX8()
								lFirst := .f.
							Endif

							DBSelectArea("SC9")
							DBSetOrder(1)
							IF DBSeek( xFilial("SC9")+ Left(aSC9[i1,3],TamSX3("C9_PEDIDO")[1])+;
													   Substr(aSC9[i1,3],8,TamSX3("C9_ITEM")[1])+;
													   aSC9[i1,10]/*C9_SEQUEN*/+ aSC9[i1,7]/*C9_PRODUTO*/)
								SC6->( DBGoto(aSC9[ i1, 15 ]) )

								DbSelectArea("CB8")
								RecLock("CB8",.T.)
								CB8->CB8_FILIAL		:= xFilial("CB8")
								CB8->CB8_ORDSEP		:=	CB7->CB7_ORDSEP		// Numero Ordem
								CB8->CB8_ITEM		:= 	SC9->C9_ITEM		// Item Pedido
								CB8->CB8_PEDIDO		:= 	SC9->C9_PEDIDO		// Pedido de Venda
								CB8->CB8_PROD		:= 	SC9->C9_PRODUTO		// Código Produto
								CB8->CB8_LOCAL		:= 	SC9->C9_LOCAL		// Armazém
								CB8->CB8_QTDORI		:= 	SC9->C9_QTDLIB		// Quantidade Original
								CB8->CB8_SALDOS		:= 	SC9->C9_QTDLIB		// Saldo a Separar
								CB8->CB8_SALDOE		:= 	SC9->C9_QTDLIB		// Saldo a embalar
								CB8->CB8_SEQUEN		:= 	SC9->C9_SEQUEN		// Sequencia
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
								Reclock("SC9",.F.)
								SC9->C9_ORDSEP  := CB7->CB7_ORDSEP
								SC9->C9_BLWMS   := "3A"
								MsUnlock()

								SC6->( DBGoto(aSC9[ i1, 15 ]) )
								//Gera fila de processamento
								u_IncluiZX4("SC6",SC6->C6_FILIAL +SC6->C6_NUM +SC6->C6_ITEM + SC6->C6_PRODUTO+;
											cNextCB7,sc6->(Recno()))

							Endif
						endif

					Next
				END TRANSACTION
			Endif
		Endif
	Endif  //aSC9
Return lret


/*
Monta cabecalho do envelope de acordo com a ordem de separacao
*/
Static Function WSDLCab(cMsgCab,cPedido, cNextCB7)

	Local cURLSpark   := SuperGetMV("MV_URLSPAR",.F.,"http://100.27.32.87:8080")
	Local cLgnSpark   := SuperGetMV("MV_SPKLGNK",.F.,"admin")
	Local cPswSpark   := SuperGetMV("MV_SPKPSWK",.F.,"spk123#")
	Local cClientSPK  := SuperGetMV("MV_SPKClie",.F.,"system")

	cMsgCab := '<?xml version="1.0" encoding="UTF-8"?>'
	cMsgCab += ' <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_createorderfull.ws.inventory.los.linogistix.de/"> '
	cMsgCab += '	   <soapenv:Header/> '
	cMsgCab += '		   <soapenv:Body>'
	cMsgCab += '		      <spar:orderSt>'
	cMsgCab += '		         <!--Optional:-->'
	cMsgCab += '		         <username>'+cLgnSpark+'</username>'
	cMsgCab += '		         <!--Optional:-->'
	cMsgCab += '		         <password>'+cPswSpark+'</password>'
	cMsgCab += '		         <!--Optional:-->'
	cMsgCab += '         <clientRef>'+Alltrim(cClientSPK) +'</clientRef>'
	cMsgCab += '		         <!--Optional:-->'
	cMsgCab += '		         <orderRef>'+cFilAnt+"."+cPedido+"."+ cNextCB7+'</orderRef>'
	cMsgCab += '		         <orderID>'+cPedido+'</orderID>'
	cMsgCab += '		         <!--Zero or more repetitions:-->'
	cMsgCab := DecodeUTF8(EncodeUtf8(cMsgCab)/*,"cp1252"*/)
Return cMsgCab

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
	cWord := strtran(cWord,"ã","a")
	cWord := strtran(cWord,"º","")
	cWord := strtran(cWord,"%","")
	cWord := strtran(cWord,"*","")
	cWord := strtran(cWord,"&","")
	cWord := strtran(cWord,"$","")
	cWord := strtran(cWord,"#","")
	cWord := strtran(cWord,"§","")
	cWord := strtran(cWord,"ä","a")
	cWord := strtran(cWord,"Á","A")
	cWord := strtran(cWord,"á","a")
	cWord := strtran(cWord,"@"," ")
	cWord := strtran(cWord,"Â","A")
	cWord := strtran(cWord,"Ã","A")
	cWord := strtran(cWord,"Ô","O")
	cWord := strtran(cWord,"Ú","U")
	cWord := strtran(cWord,"°",".")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,""+'"'+"","")
	cWord := strtran(cWord,"?","")
	
Return(cWord)
/*/{Protheus.doc} LoadNwData
Atualiza o objeto com a reexecução da query
@type function
@version  
@author tevez
@since 26/08/2021
@param _oMBrowse, variant, param_description
@param cQuery, character, param_description
@return variant, return_description
/*/
Static Function LoadNwData(_oMBrowse,cQuery)
	//oBrwColeta:CleanFilter(.T.) // Limpa o Filtro
	//ObrwColeta:SetQuery(cQuery) // Seta um nova query
	//oBrwColeta:SetColumns(QryCols(cQryAlias))
	//obrwColeta:SetAlias(cQryAlias)
	ObrwColeta:UpdateBrowse(.T.) // Atualiza os itens do browser
	//aMarcados := {}
	//aSC5Locks := {}
	//SPKMarKAll(cQryAlias,.f.)
	ObrwColeta:Refresh() // Aplica o Refresh no browser

	//aMarcados := {} //Controla as marcacoes da coluna markbrowse

	While !eof()
		nPos := ascan(aMarcados, {|x| x[1] == (cQryAlias)->SC9REC })
		if nPos == 0
			aadd(aMarcados,{(cQryAlias)->SC9REC,.f.})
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
	//oBrwColeta:CleanFilter(.T.) // Limpa o Filtro
	ObrwColeta:SetQuery(cQuery) // Seta um nova query
	//oBrwColeta:SetColumns(QryCols(cQryAlias))
	//obrwColeta:SetAlias(cQryAlias)
	ObrwColeta:UpdateBrowse(.T.) // Atualiza os itens do browser

	ObrwColeta:Refresh() // Aplica o Refresh no browser

	aQryarea := (cQryAlias)->( GetArea() )
	DBSelectArea(cQryAlias)
	DBGotop()



	//aMarcados := {} //Controla as marcacoes da coluna markbrowse

	While !eof()
		nPos := ascan(aMarcados, {|x| x[1] == (cQryAlias)->SC9REC })
		if nPos == 0
			aadd(aMarcados,{(cQryAlias)->SC9REC,.f.})
		endif

		dbskip()
	Enddo
	oBrwColeta:GoTo(1,.t.)
	RestArea( aQryArea )
Return

/*/{Protheus.doc} DtosXML
Função para obter a data no formato AAAA-MM-DD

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
Função para definir a prioridade de execução para todos os pedidos selecionados em tela.

@param dData: informa a data para realizar a conversao
@return Retorno o conteúdo esperado.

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
		Aviso("Prioridade","Não há itens selecionados no grid. Por favor, marque os itens que deseja definir prioridade.",{"OK"},3)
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

	if nOpca == 1 // Botão confirmar.

		aArea    := GetArea()
		aQryArea := (cAlias)->(GetArea())
		aSC5Area := SC5->( GetArea() )

		DBSelectArea(cAlias)
		DbGotop()
		While !eof()

			if (nPos := aScan(aMark, {|x| x[1] == (cAlias)->SC9REC})) > 0

				if aMark[nPos,2] // Foi Selecionado

					DBSelectArea("SC5")
					DBSetOrder(1)
					If DBSeek(xFilial("SC5") + (cAlias)->C9_PEDIDO )
						/*Desabilitado lock neste bloco, pois estah lockado quando é selecionado*/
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
		oBrwColeta:UpdateBrowse(.F.,.T.) // Atualiza os itens do browser
		oBrwColeta:Refresh() // Aplica o Refresh no browser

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

		DEFINE DIALOG oDlgLotesDif TITLE "Divergência de Lotes - PEDIDO: "+ cInPedido +" Produto: " +cInProd FROM 0,0 To 40,150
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
