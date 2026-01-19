#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/-----------------------------------------------------------
{Protheus.doc} AMBA040()
Estrutura Contabil

Uso: AMBIPAR

@sample
//AMBA040()

@author Experfite         
@since 17/02/2014
@version 1.0
-----------------------------------------------------------/*/
User Function AMBA040()    

Local   oBrowse  := Nil

oBrowse := FWMBrowse():New()   
oBrowse:SetAlias("SZ9")			    // Alias da tabela utilizada
oBrowse:SetMenuDef("AMBA040")     // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription("Estrutura Contábil")
oBrowse:Activate()

Return Nil

//---------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  ACTION "AxPesqui"        OPERATION 1 ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.AMBA040" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.AMBA040" OPERATION 3 ACCESS 0 // "Incluir"
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.AMBA040" OPERATION 4 ACCESS 0 // "Alterar"
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.AMBA040" OPERATION 5 ACCESS 0 // "Excluir"

Return aRotina

//---------------------------------------------------------
Static Function ModelDef()

Local oModel 	  := Nil
Local oStruSZ9   := FWFormStruct( 1, "SZ9" )
Local oStruSZA   := FWFormStruct( 1, "SZA" )
Local oStruSZB   := FWFormStruct( 1, "SZB" )
Local cNameGrd1  := "040_SZA"             
Local cNameGrd2  := "040_SZB"             

oModel := MPFormModel():New( "AMA40_SZ9",/*bPre*/,/*bPos*/, /*bCommit*/, /*bCancel*/ )

oModel:AddFields( "040_SZ9", /*cOwner*/, oStruSZ9,/*bPre*/,/*bPost*/,/*bLoad*/ )

oModel:GetModel( "040_SZ9" ):SetDescription( "Estrutura Contábil" )

//-- GRID Item Contabil
oModel:AddGrid( cNameGrd1, "040_SZ9", oStruSZA, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ ) 

oModel:SetRelation( cNameGrd1,{ {'ZA_FILIAL','xFilial( "SZA" )'},{'ZA_FILENT','Z9_FILENT'},{'ZA_CC','Z9_CC'} }, SZA->(IndexKey(1)) ) 

oModel:GetModel( cNameGrd1 ):SetUniqueLine( { "ZA_ITEMCTA" } ) 

oModel:SetPrimaryKey( {"ZA_FILIAL", "ZA_FILENT", "ZA_CC", "ZA_ITEM" } )            

//-- GRID Classe de Valor
oModel:AddGrid( cNameGrd2, cNameGrd1, oStruSZB, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ ) 

oModel:SetRelation( cNameGrd2,{ {'ZB_FILIAL','xFilial( "SZB" )'},{'ZB_FILENT','Z9_FILENT'},{'ZB_CC','Z9_CC'},{'ZB_ITEMCTA','ZA_ITEMCTA'} }, SZB->(IndexKey(1)) ) 

oModel:GetModel( cNameGrd2 ):SetUniqueLine( { "ZB_CLVL" } ) 

oModel:SetPrimaryKey( {"ZB_FILIAL", "ZB_FILENT", "ZB_CC", "ZB_ITEMCTA", "ZB_ITEM" } )            

Return oModel    

//---------------------------------------------------------

Static Function ViewDef() 

Local oModel     := FWLoadModel("AMBA040")
Local oStruSZ9   := FWFormStruct( 2, "SZ9" )
Local oStruSZA   := FWFormStruct( 2, "SZA" )
Local oStruSZB   := FWFormStruct( 2, "SZB" )
Local cNameGrd1  := "040_SZA"             
Local cNameGrd2  := "040_SZB"             
Local cViewCab   := "VIEW_SZ9"
Local cViewGrd1  := "VIEW_SZA"
Local cViewGrd2  := "VIEW_SZB"
Local oView      := Nil

oStruSZA:RemoveField( "ZA_FILENT" )     
oStruSZA:RemoveField( "ZA_CC" )     

oStruSZB:RemoveField( "ZB_FILENT" )     
oStruSZB:RemoveField( "ZB_CC" )     
oStruSZB:RemoveField( "ZB_ITEMCTA" )

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField( cViewCab   ,  oStruSZ9 , "040_SZ9" )
oView:EnableTitleView( "040_SZ9" )

oView:CreateHorizontalBox( "CABEC" , 30 )	
oView:CreateHorizontalBox( "GRD1"  , 35 )
oView:CreateHorizontalBox( "GRD2"  , 35 )
      
oView:AddGrid( cViewGrd1, oStruSZA, cNameGrd1 )
oView:AddIncrementField( cNameGrd1, "ZA_ITEM" )

oView:AddGrid( cViewGrd2, oStruSZB, cNameGrd2 )
oView:AddIncrementField( cNameGrd2, "ZB_ITEM" )

oView:SetOwnerView( cViewCab   , "CABEC"  )  
oView:SetOwnerView( cViewGrd1  , "GRD1"   )  
oView:SetOwnerView( cViewGrd2  , "GRD2"   )  

Return oView

/*/--------------------------------------------------------
{Protheus.doc} AMA40Vld()  

@sample
//AMBA040()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA40Vld(cCampo)

Local aGetArea  := GetArea()
Local lRet    	 := .T. 
Local cFilEnt   := ''
Local cFilBkp   := ''
Local	oModel    := FwModelActive()
Default cCampo  := Alltrim( Readvar() )    

If 'Z9_FILENT' $ cCampo
	SM0->(dbSetOrder(1))
	If SM0->(dbSeek(cEmpAnt+M->Z9_FILENT))
		M->Z9_NOMFIL := AllTrim(SM0->M0_NOME)+" "+AllTrim(SM0->M0_FILIAL) 
	Else
		Help('',1,'REGNOIS')
		lRet := .F.
	EndIf								
ElseIf 'Z9_CC' $ cCampo
	SZ9->(dbSetOrder(1))
	If SZ9->(dbSeek(xFilial('SZ9')+M->Z9_FILENT+M->Z9_CC))
		Help('',1,'JAGRAVADO')         
		lRet := .F.
	Else		
		cFilEnt := M->Z9_FILENT
		cFilBkp := cFilAnt
		cFilAnt := cFilEnt
		CTT->(dbSetOrder(1))
		If CTT->(dbSeek(xFilial('CTT')+M->Z9_CC))
			M->Z9_DESCC := CTT->CTT_DESC01
		Else		 
			Help('',1,'REGNOIS')         
			lRet := .F.
		EndIf
		cFilAnt := cFilBkp		
	EndIf
ElseIf 'ZA_ITEMCTA' $ cCampo
	cFilEnt := M->Z9_FILENT
	cFilBkp := cFilAnt
	cFilAnt := cFilEnt
	CTD->(dbSetOrder(1))
	If CTD->(dbSeek(xFilial('CTD')+M->ZA_ITEMCTA))
		oModel:GetModel('040_SZA'):SetValue( 'ZA_DESCTA', CTD->CTD_DESC01 ) 
	Else
		Help('',1,'REGNOIS')
		lRet := .F.
	EndIf
	cFilAnt := cFilBkp		
ElseIf 'ZB_CLVL' $ cCampo
	cFilEnt := M->Z9_FILENT
	cFilBkp := cFilAnt
	cFilAnt := cFilEnt
	CTH->(dbSetOrder(1))
	If CTH->(dbSeek(xFilial('CTH')+M->ZB_CLVL))
		oModel:GetModel('040_SZB'):SetValue( 'ZB_DESCLVL', CTH->CTH_DESC01 ) 
	Else
		Help('',1,'REGNOIS')
		lRet := .F.
	EndIf
	cFilAnt := cFilBkp		
EndIf

Return( lRet ) 

/*/--------------------------------------------------------
{Protheus.doc} AMA40Ent()  

@sample
//AMBA040()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA40Ent(cAcao)  

Local lRet    := .F.
Local cFilEnt := M->Z9_FILENT
Local cFilBkp := cFilAnt
Local	oModel  := FwModelActive()

cFilAnt := cFilEnt 

If Empty(M->Z9_FILENT)
	MsgAlert('É necessário preencher o campo '+AllTrim(RetTitle('Z9_FILENT'))+'!')
Else
	If cAcao == '1'
		If ConPad1(,,,"CTT")
			lRet    := .T.
			VAR_IXB := CTT->CTT_CUSTO
		EndIf		
	ElseIf cAcao == '2'
		If ConPad1(,,,"CTD")
			lRet    := .T.
			VAR_IXB := CTD->CTD_ITEM
		EndIf		
	ElseIf cAcao == '3'
		If ConPad1(,,,"CTH")
			lRet    := .T.
			VAR_IXB := CTH->CTH_CLVL
		EndIf		
	EndIf	
EndIf

cFilAnt := cFilBkp

Return( lRet ) 
