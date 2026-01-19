#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/-----------------------------------------------------------
{Protheus.doc} AMBA035()
Amarração Município Prestação

Uso: AMBIPAR

@sample
//AMBA035()

@author Experfite         
@since 17/02/2014
@version 1.0
-----------------------------------------------------------/*/
User Function AMBA035()    

Local   oBrowse  := Nil

oBrowse := FWMBrowse():New()   
oBrowse:SetAlias("SZ7")			    // Alias da tabela utilizada
oBrowse:SetMenuDef("AMBA035")     // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription("Amarração Município Prestação")
oBrowse:Activate()

Return Nil

//---------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  ACTION "AxPesqui"        OPERATION 1 ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.AMBA035" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.AMBA035" OPERATION 3 ACCESS 0 // "Incluir"
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.AMBA035" OPERATION 4 ACCESS 0 // "Alterar"
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.AMBA035" OPERATION 5 ACCESS 0 // "Excluir"

Return aRotina

//---------------------------------------------------------
Static Function ModelDef()

Local oModel 	  := Nil
Local oStruSZ7   := FWFormStruct( 1, "SZ7" )
Local oStruSZ8   := FWFormStruct( 1, "SZ8" )
Local cNameGrid  := "035_SZ8"

oModel := MPFormModel():New( "AMA35_SZ7",/*bPre*/,/*bPos*/, /*bCommit*/, /*bCancel*/ )

oModel:AddFields( "035_SZ7", /*cOwner*/, oStruSZ7,/*bPre*/,/*bPost*/,/*bLoad*/ )

oModel:GetModel( "035_SZ7" ):SetDescription( "Amarração Município Prestação" )

SZ8->(dbGoTo(0))
SZ8->(dbSetOrder(1))

oModel:AddGrid( cNameGrid, "035_SZ7", oStruSZ8, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, { |oModel| U_AMA35Grd( oModel ) } ) 

oModel:SetRelation( cNameGrid,{{'Z8_FILIAL','xFilial( "SZ8" )'},{'Z8_ESTPRES','Z7_ESTPRES'},{'Z8_MUNPRES','Z7_MUNPRES'}}, SZ8->(IndexKey(1)) ) 

oModel:GetModel( cNameGrid ):SetUniqueLine( { "Z8_CODPRO" } ) 

oModel:SetPrimaryKey( {"Z7_FILIAL", "Z7_ESTPRES", "Z7_MUNPRES" } )            

Return oModel    

//---------------------------------------------------------

Static Function ViewDef() 

Local oModel     := FWLoadModel("AMBA035")
Local oStruSZ7   := FWFormStruct( 2, "SZ7" )
Local oStruSZ8   := FWFormStruct( 2, "SZ8" )
Local cNameGrid  := "035_SZ8" 
Local cViewFold  := "VIEW_SZ8"
Local oView      := Nil

oStruSZ8:RemoveField( "Z8_ESTPRES" )     
oStruSZ8:RemoveField( "Z8_MUNPRES" )     

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField( "VIEW_SZ7" ,  oStruSZ7 , "035_SZ7" )
oView:EnableTitleView( "035_SZ7" )

oView:CreateHorizontalBox( "CABEC" , 30 )	
oView:CreateHorizontalBox( "GRID"  , 70 )
      
oView:AddGrid( cViewFold, oStruSZ8, cNameGrid )
oView:AddIncrementField( cNameGrid, "Z8_ITEM" )

oView:SetOwnerView( "VIEW_SZ7" , "CABEC"  )  
oView:SetOwnerView( "VIEW_SZ8" , "GRID"   )  

Return oView

/*/--------------------------------------------------------
{Protheus.doc} AMA35Vld()  

@sample
//AMBA035()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA35Vld(cCampo)

Local aGetArea  := GetArea()
Local lRet    	 := .T. 
Local cFilEnt   := ''
Local cFilBkp   := ''
Local	oModel    := FwModelActive()
Local lMunPres  := SuperGetMv('ES_MUNPRES',,.F.)
Local nPos      := 0   
Local nCntFor   := 0
Default cCampo  := Alltrim( Readvar() )  

If 'Z7_ESTPRES' $ cCampo .Or. 'Z7_MUNPRES' $ cCampo
	If 'Z7_ESTPRES' $ cCampo
		lRet := ExistCpo('SX5','12'+M->Z7_ESTPRES) 
		If lRet .And. !Empty(M->Z7_MUNPRES)
			lRet := ExistChav('SZ7',M->Z7_ESTPRES+M->Z7_MUNPRES) 
		EndIf			
	ElseIf 'Z7_MUNPRES' $ cCampo
		If !Empty(M->Z7_ESTPRES)
			lRet := ExistChav('SZ7',M->Z7_ESTPRES+M->Z7_MUNPRES) 
		EndIf			
	EndIf
	If lRet .And. !Empty(M->Z7_ESTPRES) .And. !Empty(M->Z7_MUNPRES)
		CC2->(dbSetOrder(1))
		If CC2->(dbSeek(xFilial('CC2')+M->Z7_ESTPRES+M->Z7_MUNPRES))
			M->Z7_DESMUN := Padr(CC2->CC2_MUN,TamSX3('Z7_DESMUN')[1])
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	EndIf										

ElseIf 'Z8_CODPRO' $ cCampo
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial('SB1')+M->Z8_CODPRO))
		oModel:GetModel('035_SZ8'):SetValue( 'Z8_DESPRO', SB1->B1_DESC )
	Else
		Help('',1,'REGNOIS')
		lRet := .F.
	EndIf           
	
ElseIf 'Z8_CODISS' $ cCampo
	lRet := ExistCpo("SX5","60"+M->Z8_CODISS)

ElseIf 'C5_MUNPRES' $ cCampo
	If lMunPres .And. !Empty(M->C5_MUNPRES)    
		nPos := GDFieldPos('C6_PRODUTO') 
		If Ascan(aCols, { | e | !Empty(e[nPos]) } ) > 0
			If MsgYesNo('Ao trocar o município de prestação, todos os itens do pedido serão perdidos. Confirma?')
				aCols := {} 
				n := 1
				Aadd(aCols,Array(Len(aHeader)+1)) 
				SX3->(dbSetOrder(2))
				For nCntFor := 1 To Len(aHeader)
					If SX3->(dbSeek(aHeader[nCntFor,2]))
						aCols[Len(aCols),nCntFor] := CriaVar(aHeader[nCntFor,2])
					EndIf						
				Next
				aCols[Len(aCols),Len(aHeader)+1] := .F.
				GDFieldPut( 'C6_ITEM', StrZero(1,Len(SC6->C6_ITEM)), 1)
				oGetDad:oBrowse:Refresh()
			Else
				lRet  := .F.				
			EndIf
		EndIf							  
	EndIf

ElseIf 'C6_PRODUTO' $ cCampo
	If lMunPres .And. !Empty(M->C5_MUNPRES)
		If Empty(M->C6_PRODUTO)
			GDFieldPut('C6_CODISS',Space(Len(SC6->C6_CODISS)))
		Else			
			SZ8->(dbSetOrder(2))
			If SZ8->(dbSeek(xFilial('SZ8')+M->C6_PRODUTO+M->C5_ESTPRES+M->C5_MUNPRES))
				GDFieldPut('C6_CODISS',SZ8->Z8_CODISS)
			Else
				MsgAlert('Produto inválido para utilização neste município de prestação','ATENÇÃO')
				lRet := .F.
			EndIf
		EndIf
	EndIf					

EndIf

Return( lRet ) 

//---------------------------------------------------------
/*{Protheus.doc} AMA35Grd() 

Carrega a GetDados.

@sample               	
//AMBA035()

@author Experfite          
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/ 
User Function AMA35Grd( oModel )

Local aRet	  := {}
Local cTmp	  := GetNextAlias()
Local cQuery  := ""     

cQuery += " SELECT * FROM " + RetSqlName( "SZ8" )
cQuery += " WHERE Z8_FILIAL  = '" + xFilial("SZ8")  + "'"
cQuery += "   AND Z8_ESTPRES = '" + SZ7->Z7_ESTPRES + "' "
cQuery += "   AND Z8_MUNPRES = '" + SZ7->Z7_MUNPRES + "' "
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery += " ORDER BY Z8_ITEM "

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

aRet := FWLoadByAlias( oModel, cTmp ) 
	
(cTmp)->( dbCloseArea() )

Return( aRet )

//---------------------------------------------------------
/*{Protheus.doc} AMA35Prd() 

Consulta padrao dos produtos amarrados ao municipio

@sample               	
//AMBA035()

@author Experfite          
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/ 
User Function AMA35Prd()

Local lRet    := .F.
Local cTmp	  := GetNextAlias()
Local cQuery  := ''     
Local aArea   := {}
Local aItens  := {}    
Local lMunPres:= SuperGetMv('ES_MUNPRES',,.F.)

//-- Variaveis do Pick-list
Local aCabec  := {}
Local aTitulo := {}
Local cTitulo := ''
Local nRet    := 0
Local lCancel := .T.   

If Empty(M->C5_MUNPRES) .Or. !lMunPres
	If ConPad1(,,,"SB1")
		lRet    := .T.
		VAR_IXB := SB1->B1_COD
	EndIf
Else 
	aArea  := GetArea()
	cQuery := " SELECT Z8_CODPRO, Z8_CODISS, B1_DESC, B1_ALIQISS, SZ8.R_E_C_N_O_ SZ8RECNO FROM " 
	cQuery += RetSqlName( "SZ8" )+" SZ8, "
	cQuery += RetSqlName( "SB1" )+" SB1  "
	cQuery += "  WHERE SZ8.Z8_FILIAL  = '" + xFilial("SZ8")+ "' "
	cQuery += "    AND SZ8.Z8_ESTPRES = '" + M->C5_ESTPRES + "' "
	cQuery += "    AND SZ8.Z8_MUNPRES = '" + M->C5_MUNPRES + "' "
	cQuery += "    AND SZ8.D_E_L_E_T_ = ' '"
	cQuery += "    AND SB1.B1_FILIAL  = '" + xFilial("SB1")+ "' "
	cQuery += "    AND SB1.B1_COD     = Z8_CODPRO"
	cQuery += "    AND SB1.D_E_L_E_T_ = ' '"
	cQuery += "  ORDER BY Z8_ITEM "
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
	While (cTmp)->(!Eof())
		Aadd(aItens,{ (cTmp)->Z8_CODPRO, (cTmp)->B1_DESC, (cTmp)->B1_ALIQISS, (cTmp)->Z8_CODISS, (cTmp)->SZ8RECNO } ) 
		(cTmp)->(dbSkip())
	EndDo
	(cTmp)->( dbCloseArea() )
	RestArea(aArea)
	If Len(aItens) == 0
		MsgAlert('Não existe amarração de produto para este município de prestação','ATENÇÃO')
	Else    
		Aadd( aTitulo, RetTitle('Z8_CODPRO')  )
		Aadd( aTitulo, RetTitle('Z8_DESPRO')  )
		Aadd( aTitulo, RetTitle('B1_ALIQISS') )
		Aadd( aTitulo, RetTitle('Z8_CODISS')  )
		
		cTitulo:= 'Produtos Disponíveis para o Município'
		aCabec := aClone(aTitulo)
		nRet   := TmsF3Array( aTitulo, aItens, cTitulo, lCancel, /*aNewButton*/ , aCabec )
	
		If !Empty(nRet)
			SZ8->(dbGoTo(aItens[nRet,Len(aTitulo)+1])) 
			VAR_IXB := SZ8->Z8_CODPRO
			lRet    := .T.
		EndIf
	EndIf
EndIf			   

Return lRet
