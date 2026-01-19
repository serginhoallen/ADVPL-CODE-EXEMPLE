//Bibliotecas
#Include "Totvs.ch"
#Include "FWMVCDef.ch"

//Variveis Estaticas
Static cTitulo    := "Filiais x Fornecedores"
Static cCamposChv := "ZC1_CNPJ;ZC1_CODFOR;ZC1_LOJFOR;"
Static cTabPai    := "ZC1"

/*/{Protheus.doc} User Function ForFilC
Filiais x Fornecedores
@author PAULO MACHADO
@since 23/12/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

User Function ForFilC()
	Local aArea   := FWGetArea()
	Local oBrowse
	Private aRotina := {}

	//Definicao do menu
	aRotina := MenuDef()

	//Instanciando o browse
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias(cTabPai)
	oBrowse:SetDescription(cTitulo)
	oBrowse:DisableDetails()

	//Ativa a Browse
	oBrowse:Activate()

	FWRestArea(aArea)
Return Nil

/*/{Protheus.doc} MenuDef
Menu de opcoes na funcao ForFilC
@author PAULO MACHADO
@since 23/12/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

Static Function MenuDef()
	Local aRotina := {}

	//Adicionando opcoes do menu
	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ForFilC" OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir" ACTION "VIEWDEF.ForFilC" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar" ACTION "VIEWDEF.ForFilC" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir" ACTION "VIEWDEF.ForFilC" OPERATION 5 ACCESS 0

Return aRotina

/*/{Protheus.doc} ModelDef
Modelo de dados na funcao ForFilC
@author PAULO MACHADO
@since 23/12/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

Static Function ModelDef()
	Local oStruPai   := FWFormStruct(1, cTabPai, {|cCampo| Alltrim(cCampo) $ cCamposChv})
	Local oStruFilho := FWFormStruct(1, cTabPai)
	Local aRelation := {}
	Local oModel
	Local bPre := Nil
	Local bPos := Nil
	Local bCommit := Nil
	Local bCancel := Nil


	//Cria o modelo de dados para cadastro
	oModel := MPFormModel():New("ForFilCM", bPre, bPos, bCommit, bCancel)
	oModel:AddFields("ZC1MASTER", /*cOwner*/, oStruPai)
	oModel:AddGrid("ZC1DETAIL","ZC1MASTER",oStruFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)
	oModel:SetDescription("Modelo de dados - " + cTitulo)
	oModel:GetModel("ZC1MASTER"):SetDescription( "Dados de - " + cTitulo)
	oModel:GetModel("ZC1DETAIL"):SetDescription( "Grid de - " + cTitulo)
	oModel:SetPrimaryKey({})

	//Fazendo o relacionamento
	aAdd(aRelation, {"ZC1_FILIAL", "FWxFilial('ZC1')"} )
	aAdd(aRelation, {"ZC1_CNPJ", "ZC1_CNPJ"})
	aAdd(aRelation, {"ZC1_CODFOR", "ZC1_CODFOR"})
	aAdd(aRelation, {"ZC1_LOJFOR", "ZC1_LOJFOR"})
	oModel:SetRelation("ZC1DETAIL", aRelation, ZC1->(IndexKey(1)))

Return oModel

/*/{Protheus.doc} ViewDef
Visualizacao de dados na funcao ForFilC
@author PAULO MACHADO
@since 23/12/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

Static Function ViewDef()
	Local oModel     := FWLoadModel("ForFilC")
	Local oStruPai   := FWFormStruct(2, cTabPai, {|cCampo| Alltrim(cCampo) $ cCamposChv})
	Local oStruFilho := FWFormStruct(2, cTabPai, {|cCampo| ! Alltrim(cCampo) $ cCamposChv})
	Local oView

	//Cria a visualizacao do cadastro
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("VIEW_ZC1", oStruPai, "ZC1MASTER")
	oView:AddGrid("GRID_ZC1",  oStruFilho,  "ZC1DETAIL")

	//Partes da tela
	oView:CreateHorizontalBox("CABEC", 30)
	oView:CreateHorizontalBox("GRID", 70)
	oView:SetOwnerView("VIEW_ZC1", "CABEC")
	oView:SetOwnerView("GRID_ZC1", "GRID")

	//Titulos
	oView:EnableTitleView("VIEW_ZC1", "Cabecalho - ZC1")
	oView:EnableTitleView("GRID_ZC1", "Grid - ZC1")

	//Adicionando campo incremental na grid
	oView:AddIncrementField("GRID_ZC1", "ZC1_ID")

Return oView
