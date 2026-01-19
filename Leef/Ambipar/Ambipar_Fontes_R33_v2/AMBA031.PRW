#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

STATIC __cNature := ''

/*/-----------------------------------------------------------
{Protheus.doc} AMBA031()
Amarração Estrutural Contábil - Natureza

Uso: AMBIPAR

@sample
//AMBA031()

@author Exxemplo TI         
@since 14/01/2015
@version 1.0
-----------------------------------------------------------/*/
User Function AMBA031()    

Local   oBrowse  := Nil
Private aFolders := {} 
Private __nFolder:= 4

Aadd( aFolders, { '4', 'Natureza'   	 , NIL } )	

oBrowse := FWMBrowse():New()   
oBrowse:SetAlias("SZ2")			    // Alias da tabela utilizada
oBrowse:SetMenuDef("AMBA031")     // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription("Amarração Estrutural Contábil")
oBrowse:Activate()

Return Nil

//---------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  ACTION "AxPesqui"        OPERATION 1 ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.AMBA030" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.AMBA030" OPERATION 3 ACCESS 0 // "Incluir"
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.AMBA030" OPERATION 4 ACCESS 0 // "Alterar"
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.AMBA030" OPERATION 5 ACCESS 0 // "Excluir"

Return aRotina

//---------------------------------------------------------
Static Function ModelDef()

Local oModel 	  := Nil
Local oStruSZ2   := FWFormStruct( 1, "SZ2" )
Local cNameGrid  := ""
Local cModelGrid := ""
Local nI         := 0  

oModel := MPFormModel():New( "AMA30_SZ2",/*bPre*/,/*bPos*/, /*bCommit*/, /*bCancel*/ )

oModel:AddFields( "030_SZ2", /*cOwner*/, oStruSZ2,/*bPre*/,/*bPost*/,/*bLoad*/ )

oModel:GetModel( "030_SZ2" ):SetDescription( "Amarração Estrutural Contábil" )

For nI := 1 To Len(aFolders)
   
	SZ6->(dbGoTo(0))
	SZ6->(dbSetOrder(1))
	
	cNameGrid := "030_SZ6_4

	aFolders[ nI, 3 ]:= FWFormStruct(1,"SZ6")

	oModel:AddGrid( cNameGrid, "030_SZ2", aFolders[ nI, 3 ], { |oModel, nLine, cAction | PreVldSZ6(oModel, nLine, cAction ) }, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, &("{ |oModel| U_AMA30Grd( oModel, '"+aFolders[ nI, 1 ]+"')}")  ) 

	oModel:SetRelation( cNameGrid,{{'Z6_FILIAL','xFilial( "SZ6" )'},{'Z6_USER','Z2_USER'},{'Z6_TIPENT','"'+aFolders[ nI, 1 ]+'"'}}, SZ6->(IndexKey(1)) ) 

	oModel:GetModel( cNameGrid ):SetUniqueLine( { "Z6_FILENT", "Z6_CODENT" } ) 

	oModel:GetModel( cNameGrid ):SetDescription( aFolders[ nI, 2 ] )  

	//-- Permissão de grid sem dados (SetOptional)
	oModel:GetModel( cNameGrid ):SetOptional( .T. )  
    
Next nI
	
oModel:SetPrimaryKey( {"Z2_FILIAL", "Z2_USER" } )            

Return oModel    

/*/--------------------------------------------------------
{Protheus.doc} PreVldSZ6()  

@sample
//AMBA030()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
Static Function PreVldSZ6( oMdlGrd, nLine, cAction ) 

Local lRet := .T.

If oMdlGrd:cID == '030_SZ6_4' 	
	__nFolder := 4	
EndIf	

Return lRet 

//---------------------------------------------------------

Static Function ViewDef() 

Local oModel     := FWLoadModel("AMBA031")
Local oStruSZ2   := FWFormStruct( 2, "SZ2" )
Local nI         := 0
Local cNameGrid  := "" 
Local cViewFold  := ""
Local cAba		  := ""
Local cPosFold   := ""
Local oView      := Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField( "VIEW_SZ2" ,  oStruSZ2 , "030_SZ2" )

oView:CreateHorizontalBox( "CABEC" , 30 )	
oView:CreateHorizontalBox( "FOLDER", 70 )
      
oView:SetOwnerView( "VIEW_SZ2" , "CABEC"  )  
oView:EnableTitleView( "030_SZ2" )

oView:CreateFolder( "IDFOLDER4", "FOLDER" )	  

For nI := 1 To Len(aFolders)

	aFolders[ nI, 3 ] := FWFormStruct(2,"SZ6")	  
	aFolders[ nI, 3 ]:RemoveField( "Z6_USER" )
	
	cNameGrid := "030_SZ6_"    + Alltrim( Str( nI ) )	
	cViewFold := "VIEW_SZ6_"   + Alltrim( Str( nI ) )	
	cAba      := "ABA_SZ6"     + Alltrim( Str( nI ) )	
	cPosFold  := "POSFOLD_SZ6" + Alltrim( Str( nI ) )	

	oView:AddGrid(  cViewFold , aFolders[ nI, 3 ] , cNameGrid )
	oView:AddSheet( "IDFOLDER4", cAba, aFolders[ nI, 2 ] )    
	oView:EnableTitleView( cNameGrid )

	oView:CreateHorizontalBox( cPosFold, 100,,, "IDFOLDER4", cAba )
	oView:SetOwnerView( cViewFold, cPosFold )
	oView:AddIncrementField( cNameGrid, "Z6_ITEM" )     
Next nI

Return oView