//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "RWMAKE.CH"
#INCLUDE "tbiconn.CH"
#INCLUDE "totvs.ch"
//Variáveis Estáticas
Static cTitulo := "Sugestão de Venda x Produto"
/*/{Protheus.doc} WBPWMW01
Função para cadastro de Grupo de Produtos (ZZV) e Produtos (ZZW), exemplo de Modelo 3 em MVC
@author Marchi
@since 10/11/2020
@version 1.0
@return Nil, Função não tem retorno
@example
u_WBPWMW01()
@obs Não se pode executar função MVC dentro do fórmulas
/*/
User Function WBPWMW01()
	Local aArea		:= GetArea()
	Local oBrowse
	Private cZIPOT	:= ""

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()
	//Setando a tabela de cadastro de Autor/Interprete
	oBrowse:SetAlias("ZZV")
	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)
	//Legendas
	//Ativa a Browse
	oBrowse:SetMenuDef('WBPWMW01')
	oBrowse:Activate()
	RestArea(aArea)
Return Nil
/*---------------------------------------------------------------------*
| Func:  MenuDef                                                      |
| Autor: Marchi                                                |
| Data:  10/11/2020                                                  |
| Desc:  Criação do menu MVC                                          |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/
Static Function MenuDef()
	Private aRot := {}
	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar'       ACTION 'VIEWDEF.WBPWMW01'         OPERATION 1 ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'          ACTION 'VIEWDEF.WBPWMW01'         OPERATION 3 ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'          ACTION 'VIEWDEF.WBPWMW01'         OPERATION 4 ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'          ACTION 'VIEWDEF.WBPWMW01'         OPERATION 5 ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Copiar' 	         ACTION 'VIEWDEF.WBPWMW01'         OPERATION 9 ACCESS 0 //OPERATION 9
Return aRot
/*---------------------------------------------------------------------*
| Func:  ModelDef                                                     |
| Autor: Marchi                                                |
| Data:  10/11/2020                                                   |
| Desc:  Criação do modelo de dados MVC                               |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/
Static Function ModelDef()
	//Blocos de código nas validações
	//Local bVldPre := {|| u_VldPre()} //Antes de abrir a Tela
	
	Local bVldCom := {|| u_zM1bCom()} //Commit da Função, exige controle no reclock
	Local bVldCan := {|| u_zM1bCan()} //Função chamadao ao cancelar
	*/
	//Local bVldPos	:= {|| u_zM1bPos()} //Validação ao clicar no Confirmar
	Local oModel	:= Nil
	Local oStCabe 	:= FWFormStruct(1, 'ZZV')
	Local oStItem	:= FWFormStruct(1, 'ZZW')
	Local aZZVRel	:= {}
	Local aZZWRel	:= {}
	
	ChkFile("ZZV")
	ChkFile("ZZW")

	//Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
	//oModel := MPFormModel():New('DWPFAT5M', bVldPre, bVldPos,/*bVldCom*/ , bVldCan)
	oModel := MPFormModel():New('WBPWMW0M',,) //bVldPos)

	oModel:AddFields('ZZVMASTER',/*cOwner*/,oStCabe)
	oModel:AddGrid('ZZWDETAIL','ZZVMASTER',oStItem,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	
	//Fazendo o relacionamento entre o Pai e Filho
	aAdd(aZZWRel, {'ZZW_FILIAL',	'ZZV_FILIAL'} )
	aAdd(aZZWRel, {'ZZW_SUGVEN',	'ZZV_SUGVEN'}) 
	oModel:SetRelation('ZZWDETAIL', aZZWRel, ZZW->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
	oModel:GetModel('ZZWDETAIL'):SetUniqueLine({"ZZW_SUGVEN"})	//Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}

	oModel:SetPrimaryKey({})

	//Setando as descrições
	oModel:SetDescription("Sugestão de Venda x Produto")
	oModel:GetModel('ZZVMASTER'):SetDescription('Cabecalho')
	oModel:GetModel('ZZWDETAIL'):SetDescription('Produtos')
	oModel:GetModel('ZZWDETAIL'):SetOptional( .T. )
	
Return oModel



/*---------------------------------------------------------------------*
| Func:  ViewDef                                                      |
| Autor: Marchi                                                |
| Data:  10/11/2020                                                   |
| Desc:  Criação da visão MVC                                         |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/

Static Function ViewDef()

	Local oView		:= Nil
	Local oModel	:= FWLoadModel('WBPWMW01')
	Local oStCabe	:= FWFormStruct(2, 'ZZV')
	Local oStItem	:= FWFormStruct(2, 'ZZW')

	//Criando a View
	oView := FWFormView():New()
	oView:SetModel(oModel)
	//Adicionando os campos do cabeçalho e o grid dos filhos
	oView:AddField('VIEW_ZZV',oStCabe,'ZZVMASTER')
	oView:AddGrid('VIEW_ZZW',oStItem,'ZZWDETAIL')
	//Setando o dimensionamento de tamanho ocupado na tela em %
	oView:CreateHorizontalBox('CABE',60)
	oView:CreateHorizontalBox('ITEM',40)
	//Criando um botão
	//oView:AddUserButton( 'Gera Pedido', '', {|oView| U_GeraPed()} ) 

	//Amarrando a view com as box
	oView:SetOwnerView('VIEW_ZZV','CABE')
	oView:SetOwnerView('VIEW_ZZW','ITEM')
	
	//Adiciona um campo para ser AutoIncremental em um FormGrid.
	//oView:AddIncrementField('VIEW_SZ3','Z3_SEQ')
	//oView:AddIncrementField('VIEW_SZ2','Z2_SEQ')
	
	//Habilitando título
	oView:EnableTitleView('VIEW_ZZV','Cabecalho')
	oView:EnableTitleView('VIEW_ZZW','Itens')
	
	oStItem:RemoveField('ZZW_SUGVEN')
	/*aItens	:= oStCabe:GetFields()
	aItens2	:= oStCabe2:GetFields()*/
Return oView

/*
User Function VldPre()
	Local oModelPad  := FWModelActive()
	Local nOpc       := oModelPad:GetOperation()
	Local lRet       := .T.

Return lRet 

/*
User Function zM1bPos()
	Local lRet		:= .F.
	Local oModelPad	:= FWModelActive()
	// Campos referente aos clientes
	Local cCodCli	:= oModelPad:GetValue('ZZQMASTER','ZZQ_CODCLI')
	Local cLojCli	:= oModelPad:GetValue('ZZQMASTER','ZZQ_LOJCLI')
	Local cSegmen	:= oModelPad:GetValue('ZZQMASTER','ZZQ_SEGMEN')
	Local cTipNeg	:= oModelPad:GetValue('ZZQMASTER','ZZQ_TPNEG')
	Local cGrpVen	:= oModelPad:GetValue('ZZQMASTER','ZZQ_GRPECO')
	Local cGrpEco	:= oModelPad:GetValue('ZZQMASTER','ZZQ_POTEN')
	Local cPotenc	:= oModelPad:GetValue('ZZQMASTER','ZZQ_WCLASV')
	Local cCanal 	:= oModelPad:GetValue('ZZQMASTER','ZZQ_CLIESP')
	Local cClasVi	:= oModelPad:GetValue('ZZQMASTER','ZZQ_GRPVEN')
	Local cCliEsp	:= oModelPad:GetValue('ZZQMASTER','ZZQ_CANAL')	
	//Campos referente aos produtos
	Local cGrupo	:= oModelPad:GetValue('ZZQMASTER','ZZQ_GRUPO')
	Local cSubgrp	:= oModelPad:GetValue('ZZQMASTER','ZZQ_SUBGRP')
	Local cProdVen	:= oModelPad:GetValue('ZZQMASTER','ZZQ_PRODVE')
	Local nQtde		:= oModelPad:GetValue('ZZQMASTER','ZZQ_QTDE')
	//Grid de produtos
	Local cProd		:= oModelPad:GetValue ('ZZRDETAIL','ZZR_CODPRO')
	Local nQtdeGrid	:= oModelPad:GetValue ('ZZRDETAIL','ZZR_QTDE')

	If ((!Empty(cCodCli) .AND. !Empty(cLojCli)) .OR. !Empty(cSegmen) .OR. !Empty(cTipNeg) .OR. !Empty(cGrpVen) .OR. !Empty(cGrpEco) .OR.;
	     !Empty(cPotenc) .OR. !Empty(cCanal) .OR. !Empty(cClasVi) .OR. !Empty(cCliEsp))
		lRet := .T.
	Else
		MsgAlert("Ao menos um dos dados referente aos clientes deve ser preenchido","Aviso!")
	EndIf
	
	If ((!Empty(cGrupo) .OR. !Empty(cSubgrp) .OR. !Empty(cProdVen)) .AND. nQtde > 0) .OR. (!Empty(cProd) .AND. nQtdeGrid > 0)
		lRet := .T.
	ElseIf nQtde < 1 .OR. nQtdeGrid < 1
		lRet := .F.
		MsgAlert("A quantidade referente aos produtos deve se preenchida","Aviso!")	
	Else
		lRet := .F.
		MsgAlert("Ao menos um dos dados referente aos produtos deve ser preenchido","Aviso!")
	EndIf
	

Return lRet
*/