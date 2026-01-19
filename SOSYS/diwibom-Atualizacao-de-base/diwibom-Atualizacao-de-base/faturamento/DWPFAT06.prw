//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "RWMAKE.CH"
#INCLUDE "tbiconn.CH"
//Variáveis Estáticas
Static cTitulo := "Restricoes Venda Produto x Cliente"
/*/{Protheus.doc} DWPFAT06
Função para cadastro de Grupo de Produtos (SZ1) e Produtos (SZ3), exemplo de Modelo 3 em MVC
@author Santin
@since 22/02/2018
@version 1.0
@return Nil, Função não tem retorno
@example
u_DWPFAT06()
@obs Não se pode executar função MVC dentro do fórmulas
/*/
User Function DWPFAT06()
	Local aArea		:= GetArea()
	Local oBrowse
	Private cZIPOT	:= ""

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()
	//Setando a tabela de cadastro de Autor/Interprete
	oBrowse:SetAlias("ZZS")
	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)
	//Legendas
	//Ativa a Browse
	oBrowse:SetMenuDef('DWPFAT06')
	oBrowse:Activate()
	RestArea(aArea)
Return Nil
/*---------------------------------------------------------------------*
| Func:  MenuDef                                                      |
| Autor: Marcos Santin                                                |
| Data:  22/02/2018                                                   |
| Desc:  Criação do menu MVC                                          |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/
Static Function MenuDef()
	Private aRot := {}
	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar'       ACTION 'VIEWDEF.DWPFAT06'         OPERATION 1 ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'          ACTION 'VIEWDEF.DWPFAT06'         OPERATION 3 ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'          ACTION 'VIEWDEF.DWPFAT06'         OPERATION 4 ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'          ACTION 'VIEWDEF.DWPFAT06'         OPERATION 5 ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Copiar' 	         ACTION 'VIEWDEF.DWPFAT06'         OPERATION 9 ACCESS 0 //OPERATION 9
Return aRot
/*---------------------------------------------------------------------*
| Func:  ModelDef                                                     |
| Autor: Marcos Santin                                                |
| Data:  22/02/2018                                                   |
| Desc:  Criação do modelo de dados MVC                               |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/
Static Function ModelDef()
	//Blocos de código nas validações
	Local bVldPos	:= {|| u_ZZSPos()} //Validação ao clicar no Confirmar
	Local oModel	:= Nil
	Local oStCabe 	:= FWFormStruct(1, 'ZZS')
	Local oStItem	:= FWFormStruct(1, 'ZZT')
	Local aZZSRel	:= {}
	Local aZZTRel	:= {}
	
	ChkFile("ZZS")
	ChkFile("ZZT")

	//Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
	//oModel := MPFormModel():New('DWPFAT5M', bVldPre, bVldPos,/*bVldCom*/ , bVldCan)
	oModel := MPFormModel():New('DWPFAT6M',,bVldPos)

	oModel:AddFields('ZZSMASTER',/*cOwner*/,oStCabe)
	oModel:AddGrid('ZZTDETAIL','ZZSMASTER',oStItem,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	
	//Fazendo o relacionamento entre o Pai e Filho
	aAdd(aZZTRel, {'ZZT_FILIAL',	'ZZS_FILIAL'} )
	aAdd(aZZTRel, {'ZZT_COD',	'ZZS_COD'}) 
	oModel:SetRelation('ZZTDETAIL', aZZTRel, ZZT->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
	oModel:GetModel('ZZTDETAIL'):SetUniqueLine({"ZZT_CODPRO"})	//Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}

	oModel:SetPrimaryKey({})
	oStItem:SetProperty('ZZT_COD',MODEL_FIELD_OBRIGAT, .F.)
	
	/*
	oStProc:SetProperty('Z1_CLIENTE',MODEL_FIELD_VALID, FwBuildFeature(STRUCT_FEATURE_VALID, 'ExistCpo("SA1",M->Z1_CLIENTE)'))
	oStProc:SetProperty('Z1_EXPORTA',MODEL_FIELD_VALID, FwBuildFeature(STRUCT_FEATURE_VALID, 'ExistCpo("SA2",M->Z1_EXPORTA)'))
	oStItem:SetProperty('Z3_PRODUTO',MODEL_FIELD_VALID, FwBuildFeature(STRUCT_FEATURE_VALID, 'ExistCpo("SB1",M->Z3_PRODUTO)'))
	oStItem:SetProperty('Z3_TES'    ,MODEL_FIELD_VALID, FwBuildFeature(STRUCT_FEATURE_VALID, 'ExistCpo("SF4",M->Z3_TES)'))
	oStItem:SetProperty('Z3_TES',MODEL_FIELD_OBRIGAT, .T.)
	oStItem:SetProperty('Z3_NUM',MODEL_FIELD_OBRIGAT, .F.)
	*/
	
	//Setando as descrições
	oModel:SetDescription("Produto x Cliente")
	oModel:GetModel('ZZSMASTER'):SetDescription('Cabecalho')
	oModel:GetModel('ZZTDETAIL'):SetDescription('Produtos')
	oModel:GetModel('ZZTDETAIL'):SetOptional( .T. )
	
Return oModel



/*---------------------------------------------------------------------*
| Func:  ViewDef                                                      |
| Autor: Marcos Santin                                                |
| Data:  22/02/2018                                                   |
| Desc:  Criação da visão MVC                                         |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/

Static Function ViewDef()

	Local oView		:= Nil
	Local oModel	:= FWLoadModel('DWPFAT06')
	Local oStCabe	:= FWFormStruct(2, 'ZZS')
	Local oStItem	:= FWFormStruct(2, 'ZZT')

	//Criando a View
	oView := FWFormView():New()
	oView:SetModel(oModel)
	//Adicionando os campos do cabeçalho e o grid dos filhos
	oView:AddField('VIEW_ZZS',oStCabe,'ZZSMASTER')
	oView:AddGrid('VIEW_ZZT',oStItem,'ZZTDETAIL')
	//Setando o dimensionamento de tamanho ocupado na tela em %
	oView:CreateHorizontalBox('CABE',60)
	oView:CreateHorizontalBox('ITEM',40)
	//Criando um botão
	//oView:AddUserButton( 'Gera Pedido', '', {|oView| U_GeraPed()} ) 

	//Amarrando a view com as box
	oView:SetOwnerView('VIEW_ZZS','CABE')
	oView:SetOwnerView('VIEW_ZZT','ITEM')
	
	//Adiciona um campo para ser AutoIncremental em um FormGrid.
	//oView:AddIncrementField('VIEW_SZ3','Z3_SEQ')
	//oView:AddIncrementField('VIEW_SZ2','Z2_SEQ')
	
	//Habilitando título
	oView:EnableTitleView('VIEW_ZZS','Cabecalho')
	oView:EnableTitleView('VIEW_ZZT','Itens')
	
	oStItem:RemoveField('ZZT_COD')
	
	/*aItens	:= oStCabe:GetFields()
	aItens2	:= oStCabe2:GetFields()*/
Return oView

User Function ZZSPos()
	Local lRet		:= .F.
	Local oModelPad	:= FWModelActive()
	// Campos referente aos clientes
	Local cCodCli	:= oModelPad:GetValue('ZZSMASTER','ZZS_CODCLI')
	Local cLojCli	:= oModelPad:GetValue('ZZSMASTER','ZZS_LOJCLI')
	Local cSegmen	:= oModelPad:GetValue('ZZSMASTER','ZZS_SEGMEN')
	Local cTipNeg	:= oModelPad:GetValue('ZZSMASTER','ZZS_TPNEG')
	Local cGrpVen	:= oModelPad:GetValue('ZZSMASTER','ZZS_GRPECO')
	Local cGrpEco	:= oModelPad:GetValue('ZZSMASTER','ZZS_POTEN')
	Local cPotenc	:= oModelPad:GetValue('ZZSMASTER','ZZS_WCLASV')
	Local cCanal 	:= oModelPad:GetValue('ZZSMASTER','ZZS_CLIESP')
	Local cClasVi	:= oModelPad:GetValue('ZZSMASTER','ZZS_GRPVEN')
	Local cCliEsp	:= oModelPad:GetValue('ZZSMASTER','ZZS_CANAL')	
	//Campos referente aos produtos
	Local cGrupo	:= oModelPad:GetValue('ZZSMASTER','ZZS_GRUPO')
	Local cSubgrp	:= oModelPad:GetValue('ZZSMASTER','ZZS_SUBGRP')
	Local cProdVen	:= oModelPad:GetValue('ZZSMASTER','ZZS_PRODVE')
	//Grid de produtos
	Local cProd		:= oModelPad:GetValue ('ZZTDETAIL','ZZT_CODPRO')

	If ((!Empty(cCodCli) .AND. !Empty(cLojCli)) .OR. !Empty(cSegmen) .OR. !Empty(cTipNeg) .OR. !Empty(cGrpVen) .OR. !Empty(cGrpEco) .OR.;
	     !Empty(cPotenc) .OR. !Empty(cCanal) .OR. !Empty(cClasVi) .OR. !Empty(cCliEsp))
		lRet := .T.
	Else
		MsgAlert("Ao menos um dos dados referente aos clientes deve ser preenchido","Aviso!")
	EndIf
	
	If (!Empty(cGrupo) .OR. !Empty(cSubgrp) .OR. !Empty(cProdVen)) .OR. !Empty(cProd)
		lRet := .T.
	Else
		lRet := .F.
		MsgAlert("Ao menos um dos dados referente aos produtos deve ser preenchido","Aviso!")
	EndIf
	

Return lRet