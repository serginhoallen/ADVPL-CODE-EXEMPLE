#include 'protheus.ch'
#include "FWMVCDEF.CH"
#include "TopConn.ch"

#Define PL Chr(13)+Chr(10)

/*/OFINP001 
Rotina de Recalculo de Imposto PIS e COFINS, Cumulativo e Não Cumulativo     
Author: Cleiton Costa  
Since : 07/03/2025 
/*/
User Function OFINP001() 
	Local aArea     := GetArea()
	Private oBrowse := FwMBrowse():New()

	oBrowse:SetAlias('ZZJ') 		//<== Digite a Tabela  
	oBrowse:SetMenuDef('OFINP001')  //<== Digite o nome do menu(o Arquivo do Font Precisa ter o mesmo nome).

	//Descrição da Parte Superior Esquerda do Browse
	oBrowse:SetDescripton("Cadastro de Recalculo de Imposto")  //<== Titulo da Pagina

	oBrowse:Refresh() //<== Atualiza a pagina
	
	///Legenda <== Condição , Cor, Descrição  
	oBrowse:AddLegend( 'ZZJ_STATUS == "1"','DISABLE'   ,'Lançamento Contabilizado' ) // Contabilizado
	oBrowse:AddLegend( 'ZZJ_STATUS == "0"','ENABLE'    ,'Lançamento Disponivel'    ) // Disponivel

	oBrowse:DisableDetails() //<== Desabilita os Detalhes da parte inferior do Browse

	oBrowse:Activate()       //<== Ativa o Browse 

	RestArea(aArea)
	
Return()

  ///////////////
 /// MENUDEF ///
///////////////
Static Function MenuDef()

	Local aRotina := {}

	//ADD OPTION aRotina TITLE 'Incluir'         ACTION 'VIEWDEF.OFINP001'  OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Visualizar'      ACTION 'VIEWDEF.OFINP001'  OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'         ACTION 'VIEWDEF.OFINP001'  OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE 'Excluir'         ACTION 'VIEWDEF.OFINP001'  OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE 'Import. Dados'   ACTION 'U_OFINX001()'      OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Legenda'         ACTION 'eval(oBrowse:aColumns[1]:GetDoubleClick())'  OPERATION 6 ACCESS 0
	ADD OPTION aRotina TITLE 'Recalc. Contab.' ACTION 'U_OFINX002()'      OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Dados Periodo'    ACTION 'U_OFINP002()'      OPERATION 3 ACCESS 0

Return aRotina


  ////////////////
 /// ModelDef ///
////////////////
Static Function ModelDef()

	Local oModel    := Nil
	Local oStPai    := FWFormStruct(1,'ZZJ', /*bAvalCampo*/, /*lViewUsado*/) //Retorna a Estrutura do Alias passado como Parametro (1=Model,2=View)

	//Instancia do Objeto de Modelo de Dados
	oModel := MpFormModel():New('MDOFINP001',,{|oModel| TudoOK(oModel)},)
	oModel:AddFields('PAI_OFINP001', /*cOwner*/   , oStPai,)

	oModel:SetPrimaryKey({})

	//Setando as descrições
	oModel:SetDescription("Cadastro de Recalculo de Imposto")
	oModel:GetModel('PAI_OFINP001'):SetDescription('Dados do Lançamento')

	///Validar ZZJ
	//oStPai:SetProperty( "ZZJ_STATUS" , MODEL_FIELD_VALID   , {|| U_VLDSTS(oModel) })
	
	///Bloqueia Edição dos Campos
	//oStPai:SetProperty( "ZZJ_DESCRI" , MODEL_FIELD_WHEN, {|| .F.} )
	
	///Campos Obrigatórios
	//oStPai:SetProperty( "ZZJ_NOME" , MODEL_FIELD_OBRIGAT , {|| .T. })

	oModel:SetVldActive( { | oModel | fAlterar( oModel ) } )

Return(oModel)

  ////////////////
 /// ViewDef  ///
////////////////
Static Function ViewDef()

	Local oView         := Nil
	Local oModel        := FWLoadModel('OFINP001')
	Local oStPai        := FWFormStruct(2, 'ZZJ')

	//Criando a View
	oView := FWFormView():New()
	oView :SetModel(oModel)

	//Adicionando os campos do cabeçalho
	oView:AddField('VIEW_PAI',oStPai,'PAI_OFINP001')

	//Setando o dimensionamento de tamanho
	oView:CreateHorizontalBox('CABEC',100)

	//Amarrando a view com as box
	oView:SetOwnerView('VIEW_PAI','CABEC')

	oView:EnableTitleView('VIEW_PAI' , 'Dados' )

	//Habilitando título
	oView:SetCloseOnOk({ || .T. })

Return oView

  ////////////////
 /// TudoOK   ///
////////////////
Static Function TudoOK(oModel)

	Local nOpc       := oModel:GetOperation()
	Local lRetFin    := .T.

	Private lMsErroAuto := .F.

	If nOpc == 3  .And. nOpc == 4 //Se for inclusão ou alteração, valida dados
		lRetFin := VldDados(oModel)
	EndIf

Return lRetFin

  ////////////////  
 /// fAlterar ///   
////////////////
Static Function fAlterar( oModel )
	
	Local lRet       := .T.
	Local aArea      := GetArea()
	Local nDiasAlt   := SuperGetMV("OC_DIASALT",.F.,31)
	Public nOpere    := oModel:GetOperation()

	/*/
	If nOpere == 3 //<== Se for Inclusão
		///Adicionar Condições
	EndIf
	/*/

	If nOpere == 4 //<== Se for alteração

		///Valida data para alteração
		if DateDiffMonth(ZZJ->ZZJ_DATA,Date()) > nDiasAlt
			MsgAlert("Não pode alterar registro com mais de "+AllTrim(Str(nDiasAlt))+" dias","Atenção")
			lRet := .F.
		Endif
	EndIf

	/*/
	If nOpere == 5 //<== Se for Exclusão
		///Verificar se Inspetor já realizou alguma auditoria, caso sim, não pode ser excluido, apenas inativado
	EndIf
	/*/

	RestArea(aArea)

Return lRet

  /////////////////   
 /// VldDados  ///
/////////////////
Static Function VldDados(oModel)
	Local lRet       := .T.
	Local nI         := 0
	Local oModelZZJ  := oModel:GetModel('PAI_OFINP001')


Return lRet

/*/ZZJNUM
Função que controla numeração da tabela ZZJ
@Author: Cleiton Costa - MultiSoluction a Solução que você precisa.
@Since 07/03/2025
/*/
User Function ZZJNUM()

	Local cZZJNum := '' //Número do Titulo
	Local cQryZZJ := ""

	///Se a tabela estiver aberta, fecha tabela
	if Select('QRYZZJ') > 0 
		QRYZZJ->(DBclosearea())
	Endif

	cQryZZJ := " SELECT MAX(ZZJ_COD) AS COD "
	cQryZZJ += " FROM " + RetSQLTab('ZZJ')
	cQryZZJ += " WHERE D_E_L_E_T_ = '' "
	cQryZZJ := ChangeQuery(cQryZZJ)

	TcQuery cQryZZJ New Alias "QRYZZJ"
	
	if QRYZZJ->(!EOF())
		cZZJNum := SOMA1(QRYZZJ->COD)
	Else
		cZZJNum := StrZero(1,10,0)
	Endif

Return cZZJNum
