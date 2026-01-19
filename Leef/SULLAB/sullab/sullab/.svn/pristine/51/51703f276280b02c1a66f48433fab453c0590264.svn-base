#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA012  | Autor | Samuel Schneider    | Data 18/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Maquinas.				       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA012()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA012()

   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro de Máquinas"       
	Private cTitle    := "Cadastro"       
	Private cChaveAux := ""
 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SZA")        
	oBrowse:SetDescription( cCadastro )
	oBrowse:DisableReport()
	oBrowse:Activate()

	RestArea(aArea)

Return    

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Samuel Schneider    | Data 14/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Cricao do menu MVC                                         ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA012()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA012' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA012' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA012' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA012' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 18/02/2019   ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA012()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'SZA',,)
	
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA012',, {|oModel| A012POS(oModel) } )
	oModel:SetDescription('Cadastro de Máquinas')
	
	oModel:AddFields('SZAMASTER',/*cOwner*/,oStPai,)
	
	//Define a chave primaria utilizada pelo modelo
	oModel:SetPrimaryKey({'ZA_FILIAL', 'ZA_NUMERO','ZA_CODEQP' })
	
	//Setando as descrições
	oModel:SetDescription('Cadastro de Máquinas')
	oModel:GetModel('SZAMASTER'):SetDescription('Cadastro de Máquinas')                               
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ViewDef  | Autor | Samuel Schneider      | Data 18/02/2019  ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA012()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef() //FWLoadModel('SULA006',/*bPre*/ ,/*bPost*/ , )
	Local oStPai	:= FWFormStruct(2, "SZA")
	
	// Cria o objeto de View
	oView := FWFormView():New()
	
	// Define qual o Modelo de dados será utilizado
	oView:SetModel(oModel)
	
    //Adicionando os campos do cabeÃ§alho e o grid dos filhos
    oView:AddField('VIEW_SZA',oStPai,'SZAMASTER')
    
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'PAI', 100)
	
	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView('VIEW_SZA','PAI')
	oView:EnableTitleView('VIEW_SZA','Cadastro de Máquinas')
    oView:SetViewProperty('VIEW_SZA' , 'SETCOLUMNSEPARATOR', {10})
	
    //Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})
                                                        
Return oView 

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A012POS  | Autor | Samuel Schneider    | Data /02/2018      ||
||-------------------------------------------------------------------------||
|| Descricao |  Apos confimar cadastro	           						   ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA012()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

Static Function A012POS( oModel )
	Local lRet      := .T.    
	Local oModelSZA := oModel:GetModel('SZAMASTER')
	Local nOpc      := oModel:GetOperation()  
	Local cChave    := oModelSZA:GetValue('ZA_NUMERO')
 
 	FWSaveRows()
 
    If nOpc == MODEL_OPERATION_DELETE
    	dbSelectArea("ZE3")
    	dbSetOrder(1)
    	If (ZE2->(dbSeek(xFilial('ZE3')+cChave)))  
	   		Help( , ,"SULA012", ,"Registro já vinculado ao cadastro de Maquinas x Exames x Consumiveis.",1,0,,,,,,{ "Ação não permitida" })
	    	lRet := .F.
		EndIf 
	EndIf   
		
	FWRestRows()
 
Return(lRet)      
