*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | CADSZW | Autor |     SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 15/01/2024	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Função de apresentação do browse SZW na tela                |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 15/01/2024  |      Criação da funcao             |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*


//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//Variáveis Estáticas
Static cTitulo := "Central integração - TV"

/*/{Protheus.doc} CADSZW
Função de apresentação do browse SZW na tela 
@author Eduardo Vasconcelos
@since 15/01/2024
@version 1.0
	@return Nil, Função não tem retorno
	@example
/*/

User Function CADSZW()
	Local aArea   := GetArea()
	Local oBrowse
	Local cFunBkp := FunName()
	
	SetFunName("CADSZW")
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SZW")
	oBrowse:SetDescription(cTitulo)
	
	//Ativa a Browse
	oBrowse:Activate()
	
	SetFunName(cFunBkp)
	RestArea(aArea)
Return Nil



Static Function MenuDef()
	Local aRot := {}
	
	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.CADSZW' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.CADSZW' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.CADSZW' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.CADSZW' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Enviar Nota ao SAP'    ACTION 'VIEWDEF.CADSZW' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5

Return aRot



Static Function ModelDef()

	Local oModel := Nil
	Local oStSZW := FWFormStruct(1, "SZW")
	
	

	oModel := MPFormModel():New("CADSZWM",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
	oModel:AddFields("FORMSZW",/*cOwner*/,oStSZW)
	oModel:SetPrimaryKey({'SZW_FILIAL','SZW_NOTA'})
	oModel:SetDescription(cTitulo)
	oModel:GetModel("FORMSZW"):SetDescription("Formulário do Cadastro "+cTitulo)

Return oModel

Static Function ViewDef()
	Local aStruSZW	:= SZW->(DbStruct())
	Local oModel := FWLoadModel("CADSZW")
	Local oStSZW := FWFormStruct(2, "SZW")  
	Local oView := Nil


	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("VIEW_SZW", oStSZW, "FORMSZW")
	oView:CreateHorizontalBox("TELA",100)
	oView:EnableTitleView('VIEW_SZW', 'Dados - '+cTitulo )  
	oView:SetCloseOnOk({||.T.})
	oView:SetOwnerView("VIEW_SZW","TELA")
	
Return oView

