
#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SULA013
Rotina para cadastro da quantidade de km por municipio
@author  Samuel Schneider
@since   27/05/19
@version 1.0
/*/
//-------------------------------------------------------------------

User Function SULA013()
  	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina   := MenuDef()
  
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "ZE7" )
	
   	//Setando Filtro         
	oBrowse:SetDescription(  "Municípios x Km"  )
	oBrowse:DisableReport()
	
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)
Return()

/*/{Protheus.doc} MenuDef()
    (long_description)
    @type  Static Function
    @author Samuel Schneider
    @since 27/05/19
    @version 1.0
    @param nill, nill, nill
    @return aRotina, Array, Vetor com os Menus
    @example
    (examples)
    @see (links_or_references)
    /*/
 Static Function MenuDef()

	Local aRotina := {}

	//Adicionando opções
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA013' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA013' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA013' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA013' OPERATION MODEL_OPERATION_DELETE	ACCESS 0
	
Return aRotina

/*/{Protheus.doc} ModelDef
    (long_description)
    @type  Static Function
    @author Samuel Schneider
    @since 27/05/19
    @version 1.0
    @param nill, nill, nill
    @return oModel, Object, Retorna o modelo de dados da Rotina
    @example
    (examples)
    @see (links_or_references)
    /*/
 Static Function ModelDef
    
    Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'ZE7',,)
    Local bPre      := {|oModel| SULA013V(oModel) }
    Local bLoad     := {|oModel|A013LOAD(oModel)}
    Local aTrigger  := {}

    aadd(aTrigger,{'ZE7_EST'   ,'ZE7_ESTADO','SX5->X5_DESCRI'           ,.T.,"SX5",1,'xFilial("SX5")+"12"+M->ZE7_EST'         ,Nil,'01',oStPai}) 
    aadd(aTrigger,{'ZE7_EST'   ,'ZE7_CODMUN','CRIAVAR("ZE7_CODMUN",.F.)',.F.,"",,''                                           ,Nil,'02',oStPai}) 
    aadd(aTrigger,{'ZE7_CODMUN','ZE7_MUN'   ,'CC2->CC2_MUN'             ,.T.,"CC2",1,'xFilial("CC2")+M->ZE7_EST+M->ZE7_CODMUN',Nil,'03',oStPai}) 
    
    U_CreateTrigger(aTrigger) //Cria os Gatilhos

	oModel := MPFormModel():New('SULA013m',,/*bPre*/ )
	oModel:SetDescription('Municípios x Km')
	
	oModel:AddFields('ZE7MASTER',/*cOwner*/,oStPai, /*bLoad*/ )
	oModel:SetPrimaryKey({'ZE7_FILIAL', 'ZE7_EST','ZE7_CODMUN'})
	oModel:SetDescription('Municípios x Km')
	oModel:GetModel('ZE7MASTER'):SetDescription('Municípios x Km')

Return oModel

/*/{Protheus.doc} ViewDef
    (long_description)
    @type  Static Function
    @author Samuel Schneider
    @since 27/05/19
    @version 1.0
    @param nill, nill, nill
    @return oView, Object, Retorna a View de dados da Rotina
    @example
    (examples)
    @see (links_or_references)
    /*/

    Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef() 
	Local oStPai	:= FWFormStruct(2, "ZE7")

	oView := FWFormView():New()
	oView:SetModel(oModel)
    oView:AddField('VIEW_ZE7',oStPai,'ZE7MASTER')
	oView:CreateHorizontalBox( 'PAI', 100)
	oView:SetOwnerView('VIEW_ZE7','PAI')
	oView:EnableTitleView('VIEW_ZE7','Cadastro')
    oView:SetViewProperty('VIEW_ZE7' , 'SETCOLUMNSEPARATOR', {10})
	
	oView:SetCloseOnOk({||.T.})
                                                               
Return oView    