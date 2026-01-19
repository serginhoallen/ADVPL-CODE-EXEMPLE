#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA803  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela DE-PARA do projeto SPED500.               ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA803()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Financeiro SULra                                            ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA803()
    
   	Local aArea		:= GetArea()
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Campos DE-PARA Sped500"       
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "ZAE" )
	
   	//Setando Filtro         
	oBrowse:SetDescription( "Campos DE-PARA Sped500" ) 
	oBrowse:DisableReport()
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)

Return

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do menu MVC                                        ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA803()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA803' OPERATION MODEL_OPERATION_VIEW		ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA803' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'u_A803ALT' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA803' OPERATION MODEL_OPERATION_DELETE	ACCESS 144
	
Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                    ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA803()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStZAE	:= FWFormStruct(1, 'ZAE')                 
 
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA803m')
	
	oModel:AddFields('ZAEMASTER',/*cOwner*/,oStZAE)
	
	oModel:SetPrimaryKey({"ZAE_FILIAL", "ZAE_ROTINA", "ZAE_LP"})
	  
	//Setando as descrições
	oModel:SetDescription("Campos DE-PARA Sped500")
	oModel:GetModel('ZAEMASTER'):SetDescription('Campos')
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA803()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= FWLoadModel('SULA803')
	Local oStZAE	:= FWFormStruct(2, "ZAE")
    
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)               
    
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_ZAE',oStZAE,'ZAEMASTER')
   
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('TELA',100)
    
    //Força o fechamento da janela na confirmação
    //oView:SetCloseOnOk({||.T.})
    
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_ZAE','TELA')
                                                               
Return oView   

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao de alteração personalizada                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA803()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function A803ALT(cAlias, nReg, nOpc)

	AxAltera(cAlias, nReg, nOpc, , { "ZAE_PARA", "ZAE_DESC"})

Return    