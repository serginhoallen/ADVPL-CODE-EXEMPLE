#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA009  | Autor | Samuel Schneider    | Data 14/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Exames.				       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA009()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA009() 

   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro de Exames"       
	Private cTitle    := "Cadastro de Exames"       
	Private cChaveAux := ""
 

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("ZE1")
	
   	//Setando Filtro         
	oBrowse:SetDescription( cCadastro )
	oBrowse:DisableReport()
	
	//Ativa objeto browse
	oBrowse:Activate()
   
	RestArea(aArea)
   
Return    

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Samuel Schneider    | Data 14/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Cricao do menu MVC                                         ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA009()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA009' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA009' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA009' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA009' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 12/02/2019   ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA009()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ModelDef()

	Local oModel		:= Nil
	Local aTrigger  	:= {}
	Local cCpoZE1Cab	:= "ZE1_FILIAL|ZE1_CODIGO|ZE1_DESC|ZE1_OBS|"
	Local bAvCpoCab		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZE1Cab} 
	Local cCpoZE1Ite	:= "ZE2_FILIAL|ZE2_ITEM|ZE2_CODFAM|ZE2_DESCFA|"
	Local bAvCpoIte		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZE1Ite}
	Local oStructCAB 	:= FWFormStruct(1,"ZE1",bAvCpoCab)
	Local oStructITE 	:= FWFormStruct(1,"ZE2",bAvCpoIte) 
	Local aTrigger      := {}     
	Local bPos      	:= {|oModel|A009POS(oModel)}
	
	aadd(aTrigger,{'ZE2_CODFAM','ZE2_DESCFA','SZ3->Z3_DESCRIC ',.T.,"SZ3",1,'xFilial("SZ3")+M->ZE2_CODFAM',Nil,'01',oStructITE})   
    
    U_CreateTrigger(aTrigger) //Cria os Gatilhos 
    
    oModel := MPFormModel():New("SULA009M",/*bPreValidacao*/,bPos/*bPosValid*/,/*bCommit*/,/*bCancel*/)	
	oModel:SetDescription(cTitle)
	
	oModel:AddFields("ZE1MASTER",/*cOwner*/,oStructCAB,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/) 
	oModel:AddGrid("ZE2CONTDET","ZE1MASTER",oStructITE,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
	
	oModel:SetPrimaryKey({'ZE1_FILIAL', 'ZE1_CODIGO'})
	
	oModel:GetModel("ZE2CONTDET"):SetOptional( .T. )   
	oModel:GetModel("ZE2CONTDET"):SetUniqueLine({"ZE2_CODFAM"})

	oModel:SetRelation("ZE2CONTDET",{ {"ZE2_FILIAL","ZE1_FILIAL"},;
									  {"ZE2_CODIGO","ZE1_CODIGO"}},ZE2->( IndexKey(1))) 
	                                
	
	oModel:SetDescription('Cadastro de Exames')
	oModel:GetModel('ZE1MASTER'):SetDescription(cTitle)
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ViewDef  | Autor | Samuel Schneider      | Data 12/02/2019  ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA009()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

    Local oView       	:= Nil
	Local oModel		:= ModelDef()
	Local cCpoZE1Cab	:= "ZE1_FILIAL|ZE1_CODIGO|ZE1_DESC|ZE1_OBS|"
	Local bAvCpoCab		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZE1Cab} 
	Local cCpoZE1Ite	:= "ZE2_FILIAL|ZE2_ITEM|ZE2_CODFAM|ZE2_DESCFA|"
	Local bAvCpoIte		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZE1Ite}
	Local oStructCAB 	:= FWFormStruct(2,"ZE1",bAvCpoCab)
	Local oStructITE 	:= FWFormStruct(2,"ZE2",bAvCpoIte)
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	 
	oView:AddField("VIEW_CAB",oStructCAB,"ZE1MASTER")
	oView:AddGrid("VIEW_ITE",oStructITE, "ZE2CONTDET")
	
	oView:CreateHorizontalBox("VIEW_TOP",60)
	oView:SetOwnerView("VIEW_CAB","VIEW_TOP")
	
	oView:CreateHorizontalBox("VIEW_DET",40)
	oView:SetOwnerView("VIEW_ITE","VIEW_DET") 
	
	oView:AddIncrementField("VIEW_ITE"  , "ZE2_ITEM")
    oView:SetViewProperty("VIEW_CAB" , 'SETCOLUMNSEPARATOR', {10})
	
	oView:SetCloseOnOk({||.T.})
                                                               
Return oView  


/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A009POS | Autor | Samuel Schneider    | Data /02/2018       ||
||-------------------------------------------------------------------------||
|| Descricao |  Apos confimar cadastro	           						   ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA009()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

Static Function A009POS( oModel )
	Local lRet      := .T.    
	Local oModelZE1 := oModel:GetModel('ZE1MASTER')
	Local nOpc      := oModel:GetOperation()  
	Local cChave    := oModelZE1:GetValue('ZE1_CODIGO')
 
 	FWSaveRows()
 
    If nOpc == MODEL_OPERATION_DELETE
    	dbSelectArea("ZE3")
    	dbSetOrder(1)
    	If (ZE3->(dbSeek(xFilial('ZE3')+cChave)))  
	   		Help( , ,"SULA009", ,"Registro já vinculado ao cadastro de Maquinas x Exames x Consumiveis.",1,0,,,,,,{ "Ação não permitida" })
	    	lRet := .F.
		EndIf 
	EndIf   
		
	FWRestRows()
 
Return(lRet)   
