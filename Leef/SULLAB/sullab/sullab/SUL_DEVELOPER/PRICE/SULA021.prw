#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA021  | Autor | Samuel Schneider    | Data 18/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Maquinas.				       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA021()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA021()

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
|| Sintaxe   | U_SULA021()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA021' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA021' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA021' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA021' OPERATION MODEL_OPERATION_DELETE	ACCESS 0    
	
Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 18/02/2019   ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA021()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'SZA',,)
	Local oStFilho	:= FWFormStruct(1, 'SZE',,)
	
	aadd(aTrigger,{"ZE_CONSUM",'ZE_DESCON','SB1->B1_DESC ',.T.,"SB1",1,'xFilial("SB1")+M->ZE_CONSUM',Nil,'01',oStFilho})   
    U_CreateTrigger(aTrigger) //Cria os Gatilhos 
	
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA021m',, {|oModel| A021POS(oModel) } )
	oModel:SetDescription('Cadastro de Máquinas')
	
	oModel:AddFields('SZAMASTER',/*cOwner*/,oStPai,)
	oModel:AddGrid("SZECONTDET",'SZAMASTER',oStFilho,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
	//Define a chave primaria utilizada pelo modelo
	oModel:SetPrimaryKey({'ZA_FILIAL', 'ZA_NUMERO','ZA_CODEQP' })
	
	//Setando as descrições
	oModel:SetDescription('Cadastro de Máquinas')
	oModel:GetModel('SZAMASTER'):SetDescription('Cadastro de Máquinas') 
	oModel:GetModel('SZECONTDET'):SetDescription('Acessórios') 
	
	oModel:GetModel("SZECONTDET"):SetOptional( .T. )   
	oModel:GetModel("SZECONTDET"):SetUniqueLine({"ZE_CONSUM"})

	oModel:SetRelation("SZECONTDET",{ {"ZE_FILIAL","ZA_FILIAL"},;
									  {"ZE_NUMERO","ZA_NUMERO"}},SZE->( IndexKey(1))) 
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ViewDef  | Autor | Samuel Schneider      | Data 18/02/2019  ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA021()                                                 ||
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
	Local oStFilho	:= FWFormStruct(2, "SZE")

	oStFilho:RemoveField('ZE_NUMERO') 
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
    oView:AddField('VIEW_SZA',oStPai,'SZAMASTER')
	oView:AddGrid("VIEW_ITE",oStFilho, "SZECONTDET")
	oView:CreateHorizontalBox('PAI',60)
	oView:SetOwnerView('VIEW_SZA','PAI')
	oView:CreateHorizontalBox("FILHO",40)
	oView:SetOwnerView("VIEW_ITE","FILHO") 
	oView:EnableTitleView('VIEW_SZA','Cadastro de Máquinas')  
	oView:EnableTitleView('VIEW_ITE','Acessórios') 
	oView:AddIncrementField("VIEW_ITE"  , "ZE_ITEM")
    oView:SetViewProperty('VIEW_SZA' , 'SETCOLUMNSEPARATOR', {10})
	
	oView:SetCloseOnOk({||.T.})
                                                        
Return oView 

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A012POS  | Autor | Samuel Schneider    | Data /02/2018      ||
||-------------------------------------------------------------------------||
|| Descricao |  Apos confimar cadastro	           						   ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA021()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

Static Function A021POS( oModel )
	Local lRet      := .T.    
	Local oModelSZA := oModel:GetModel('SZAMASTER')
	Local nOpc      := oModel:GetOperation()  
	Local cChave    := oModelSZA:GetValue('ZA_NUMERO')
 
 	FWSaveRows()
 
    If nOpc == MODEL_OPERATION_DELETE
    	dbSelectArea("ZE3")
    	dbSetOrder(1)
    	If (ZE2->(dbSeek(xFilial('ZE3')+cChave)))  
	   		Help( , ,"SULA021", ,"Registro já vinculado ao cadastro de Maquinas x Exames x Consumiveis.",1,0,,,,,,{ "Ação não permitida" })
	    	lRet := .F.
		EndIf 
	EndIf   
		
	FWRestRows()
 
Return(lRet)      
