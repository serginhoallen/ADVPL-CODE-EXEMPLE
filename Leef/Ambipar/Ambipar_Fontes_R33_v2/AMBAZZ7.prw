#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

User Function AMBAZZ7()
	Local   oBrowse  := Nil
	
	oBrowse := FWMBrowse():New()   
	oBrowse:SetAlias("ZZ7")			    // Alias da tabela utilizada
	oBrowse:SetMenuDef("AMBAZZ7")     // Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription("Cadastro de Grupos CT")
	oBrowse:Activate()

Return

Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  ACTION "PesqBrw"         OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.AMBAZZ7" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.AMBAZZ7" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.AMBAZZ7" OPERATION 4 ACCESS 0

Return aRotina

Static Function ModelDef()
	Local 	oStructZZ7 := FWFormStruct(1,"ZZ7")
	Local 	oStructZZA := FWFormStruct(1,"ZZA")
	
	Private oModel     := Nil

	//-----------------------------------------
	//Monta o modelo do formulário
	//-----------------------------------------
	oModel:= MpFormModel():New("CADZZ7", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/, /*Cancel*/)
	oModel:AddFields("FORM_ZZ7", /*cOwner*/, oStructZZ7 , /*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
	oModel:GetModel( "FORM_ZZ7" ):SetDescription( "Grupo Controladoria" )
	
	ZZA->(dbGoTo(0))
	ZZA->(dbSetOrder(1))
	oModel:AddGrid("GRID_ZZA", "FORM_ZZ7"/*cOwner*/, oStructZZA , /*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/, { |oModel| U_AMZZ7Grd( oModel ) } /*bLoad*/)
	oModel:SetRelation("GRID_ZZA",{{"ZZA_FILIAL","ZZ7_FILIAL"},{"ZZA_GRUPO","ZZ7_COD"}},ZZA->(IndexKey(1)))
	//oModel:GetModel("GRID_ZZA"):SetUseOldGrid()
	//oModel:GetModel("GRID_ZZA"):SetUniqueLine({"ZZA_GRUPO"})
	
	oModel:SetPrimaryKey( {"ZZA_FILIAL", "ZZA_GRUPO"} ) 

Return(oModel)

Static Function ViewDef()

	Local oModel     	:= 	FwLoadModel("AMBAZZ7") 
	Local oStructZZ7	:= 	FWFormStruct(2,"ZZ7")
	Local oStructZZA	:=	FWFormStruct(2,"ZZA")
	Local oView

	oStructZZA:RemoveField( "ZZA_GRUPO" ) 

	//--------------------------------------------------------------
	//Montagem do View normal se Container
	//--------------------------------------------------------------
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	oView:AddField( "VIEW_ZZ7" , oStructZZ7, "FORM_ZZ7")
	oView:EnableTitleView( "FORM_ZZ7" ) 

	oView:CreateHorizontalBox( "CABEC" , 20 )	
	oView:CreateHorizontalBox( "GRID"  , 80 )
	        
	oView:AddGrid(  "VIEW_ZZA" , oStructZZA, "GRID_ZZA" )

	oView:SetOwnerView( "VIEW_ZZ7" , "CABEC"  )  
	oView:SetOwnerView( "VIEW_ZZA" , "GRID"   )  

Return(oView)

User Function AMZZ7Grd( oModel )

	Local aRet	  := {}
	Local cTmp	  := GetNextAlias()
	Local cQuery  := ""     
	
	cQuery += " SELECT * FROM " + RetSqlName( "ZZA" )
	cQuery += " WHERE ZZA_FILIAL  = '" + xFilial("ZZA")  + "'"
	cQuery += "   AND ZZA_GRUPO = '" + ZZ7->ZZ7_COD + "' "
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
	
	aRet := FWLoadByAlias( oModel, cTmp ) 
		
	(cTmp)->( dbCloseArea() )

Return( aRet )
