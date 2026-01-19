#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

STATIC __cCCusto  := ''
STATIC __cItemCta := ''
STATIC __cNature 	:= ''

/*/-----------------------------------------------------------
{Protheus.doc} AMBA030()
Amarração Estrutural Contábil

Uso: AMBIPAR

@sample
//AMBA030()

@author Experfite         
@since 17/02/2014
@version 1.0
-----------------------------------------------------------/*/
User Function AMBA030()    

Local   oBrowse  := Nil
Private aFolders := {} 
Private __nFolder:= 0

Aadd( aFolders, { '1', 'Centro de Custo', NIL } )	
Aadd( aFolders, { '2', 'Item Contábil'  , NIL } )	
Aadd( aFolders, { '3', 'Classe Valor'   , NIL } )

oBrowse := FWMBrowse():New()   
oBrowse:SetAlias("SZ2")			    // Alias da tabela utilizada
oBrowse:SetMenuDef("AMBA030")     // Nome do fonte onde esta a função MenuDef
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
	
	cNameGrid := "030_SZ6_"+ Alltrim(Str(nI))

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

If oMdlGrd:cID == '030_SZ6_1'
	__nFolder := 1
ElseIf oMdlGrd:cID == '030_SZ6_2' 	
	__nFolder := 2
ElseIf oMdlGrd:cID == '030_SZ6_3' 	
	__nFolder := 3
EndIf	

Return lRet 

//---------------------------------------------------------

Static Function ViewDef() 

Local oModel     := FWLoadModel("AMBA030")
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

oView:CreateFolder( "IDFOLDER1", "FOLDER" )	  

For nI := 1 To Len(aFolders)

	aFolders[ nI, 3 ] := FWFormStruct(2,"SZ6")	  
	aFolders[ nI, 3 ]:RemoveField( "Z6_USER" )
	
	cNameGrid := "030_SZ6_"    + Alltrim( Str( nI ) )	
	cViewFold := "VIEW_SZ6_"   + Alltrim( Str( nI ) )	
	cAba      := "ABA_SZ6"     + Alltrim( Str( nI ) )	
	cPosFold  := "POSFOLD_SZ6" + Alltrim( Str( nI ) )	

	oView:AddGrid(  cViewFold , aFolders[ nI, 3 ] , cNameGrid )
	oView:AddSheet( "IDFOLDER1", cAba, aFolders[ nI, 2 ] )    
	oView:EnableTitleView( cNameGrid )

	oView:CreateHorizontalBox( cPosFold, 100,,, "IDFOLDER1", cAba )
	oView:SetOwnerView( cViewFold, cPosFold )
	oView:AddIncrementField( cNameGrid, "Z6_ITEM" )     
Next nI

Return oView

/*/--------------------------------------------------------
{Protheus.doc} AMA30Vld()  

@sample
//AMBA030()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA30Vld(cCampo)

Local aGetArea  := GetArea()
Local lRet    	 := .T. 
Local cFilEnt   := ''
Local cFilBkp   := ''
Local	oModel    := FwModelActive()
Default cCampo  := Alltrim( Readvar() )

If ISINCALLSTACK("U_AMBA031")
	__nFolder := 4	
EndIf  

If 'Z2_USER' $ cCampo
	If ExistChav('SZ2',M->Z2_USER)
		PswOrder(1) 
		If PswSeek(M->Z2_USER) 
			aUsrInf := PswRet()
			M->Z2_CDUSER := aUsrInf[1,2]
			M->Z2_NOUSER := aUsrInf[1,4]
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf		
ElseIf 'Z6_FILENT' $ cCampo
	SM0->(dbSetOrder(1))
	If SM0->(dbSeek(cEmpAnt+M->Z6_FILENT))
		If ISINCALLSTACK("U_AMBA031")
			oModel:GetModel('030_SZ6_1'):SetValue( 'Z6_NOMFIL', AllTrim(SM0->M0_NOME)+" "+AllTrim(SM0->M0_FILIAL) )
		Else
			oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):SetValue( 'Z6_NOMFIL', AllTrim(SM0->M0_NOME)+" "+AllTrim(SM0->M0_FILIAL) )
		EndIf
	Else
		Help('',1,'REGNOIS')
		lRet := .F.
	EndIf								
ElseIf 'Z6_CODENT' $ cCampo
	If ISINCALLSTACK("U_AMBA031")
		cFilEnt := oModel:GetModel('030_SZ6_1'):GetValue( 'Z6_FILENT' )
	Else
		cFilEnt := oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):GetValue( 'Z6_FILENT' )
	EndIf
	cFilBkp := cFilAnt
	cFilAnt := cFilEnt
	If __nFolder == 1
		CTT->(dbSetOrder(1))
		If CTT->(dbSeek(xFilial('CTT')+M->Z6_CODENT))
			oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):SetValue( 'Z6_DESENT', CTT->CTT_DESC01 )
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	ElseIf __nFolder == 2
		CTD->(dbSetOrder(1))
		If CTD->(dbSeek(xFilial('CTD')+M->Z6_CODENT))
			oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):SetValue( 'Z6_DESENT', CTD->CTD_DESC01 )
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	ElseIf __nFolder == 3
		CTH->(dbSetOrder(1))
		If CTH->(dbSeek(xFilial('CTH')+M->Z6_CODENT))
			oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):SetValue( 'Z6_DESENT', CTH->CTH_DESC01 )
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	ElseIf __nFolder == 4
		SED->(dbSetOrder(1))
		If SED->(dbSeek(xFilial('SED')+M->Z6_CODENT))
			oModel:GetModel('030_SZ6_1'):SetValue( 'Z6_DESENT', SED->ED_DESCRIC )
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf	
	EndIf
	cFilAnt := cFilBkp		
EndIf

Return( lRet ) 

//---------------------------------------------------------
/*{Protheus.doc} AMA30Grd() 

Carrega a GetDados.

@sample               	
//AMBA030()

@author Experfite          
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/ 
User Function AMA30Grd( oModel, cTipEnt )

Local aRet	  := {}
Local cTmp	  := GetNextAlias()
Local cQuery  := ""     

cQuery += " SELECT * FROM " + RetSqlName( "SZ6" )
cQuery += " WHERE Z6_FILIAL = '" + xFilial("SZ6") + "'"
cQuery += "   AND Z6_USER   = '" + SZ2->Z2_USER   + "' "
cQuery += "   AND Z6_TIPENT = '" + cTipEnt        + "' "
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery += " ORDER BY Z6_ITEM "

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

aRet := FWLoadByAlias( oModel, cTmp ) 
	
(cTmp)->( dbCloseArea() )

Return( aRet )

/*/--------------------------------------------------------
{Protheus.doc} AMA30Ent()  

@sample
//AMBA030()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA30Ent()       

Local lRet    := .F.
Local cFilEnt := ''
Local cFilBkp := ''
Local	oModel  := FwModelActive()

If ISINCALLSTACK("U_AMBA031")
	__nFolder := 4
	cFilEnt := oModel:GetModel('030_SZ6_1'):GetValue( 'Z6_FILENT' )
else
	cFilEnt := oModel:GetModel('030_SZ6_'+Str(__nFolder,1)):GetValue( 'Z6_FILENT' )
EndIf

cFilBkp := cFilAnt
cFilAnt := cFilEnt

If __nFolder == 1
	If ConPad1(,,,"CTT")
		lRet    := .T.
		VAR_IXB := CTT->CTT_CUSTO
	EndIf		
ElseIf __nFolder == 2
	If ConPad1(,,,"CTD")
		lRet    := .T.
		VAR_IXB := CTD->CTD_ITEM
	EndIf		
ElseIf __nFolder == 3
	If ConPad1(,,,"CTH")
		lRet    := .T.
		VAR_IXB := CTH->CTH_CLVL
	EndIf
ElseIf __nFolder == 4
	If ConPad1(,,,"SED")
		lRet    := .T.
		VAR_IXB := SED->ED_CODIGO
	EndIf					
EndIf	

cFilAnt := cFilBkp

Return( lRet ) 

/*/--------------------------------------------------------
{Protheus.doc} AMA30Ini()  

@sample
//AMBA030()

@author Experfite         
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/
User Function AMA30Ini(cCampo)

Local xRet    := ''   
Local cFilBkp := ''
Local cFilEnt := ''
Local cTipEnt := ''

If 'Z2_USER' $ cCampo
	PswOrder(1) 
	If PswSeek(SZ2->Z2_USER) 
		xRet := PswRet()[1,4]
	EndIf
ElseIf 'Z6_CODENT' $ cCampo
	cTipEnt := SZ6->Z6_TIPENT
	cFilEnt := SZ6->Z6_FILENT
	cFilBkp := cFilAnt
	cFilAnt := cFilEnt
	If cTipEnt == '1'
		xRet := Posicione('CTT',1,xFilial('CTT')+SZ6->Z6_CODENT,"CTT_DESC01")
	ElseIf cTipEnt == '2'
		xRet := Posicione('CTD',1,xFilial('CTD')+SZ6->Z6_CODENT,"CTD_DESC01")
	ElseIf cTipEnt == '3'
		xRet := Posicione('CTH',1,xFilial('CTH')+SZ6->Z6_CODENT,"CTH_DESC01")
	ElseIf cTipEnt == '4'
		xRet := Posicione('SED',1,xFilial('SED')+SZ6->Z6_CODENT,"ED_DESCRIC")	
	EndIf
	cFilAnt := cFilBkp
EndIf

Return xRet

//---------------------------------------------------------
/*{Protheus.doc} AMA30Usr() 

Retona os Centros de Custo, Item Contabil e Classe Valor relacionados ao usuario logado

@sample               	
//AMBA030()

@author Experfite          
@since 17/02/2014
@version 1.0   
//---------------------------------------------------------
/*/ 
User Function AMA30Usr( cTipEnt, cCodEnt, nLinha )

Local   aArea   := GetArea()
Local   cTmp	 := GetNextAlias()
Local   cQuery  := "" 
Local   cUserID := RetCodUsr()
Local   aItens  := {}
Local   lValid  := .F. 
Local   lRet    := .T.
Local   lChkUsr := SuperGetMv('ES_USERCC',.F.,.F.) 
Local   lUsrCRes:= .T.

//-- Variaveis do Pick-list
Local   aCabec  := {}
Local   aTitulo := {}
Local   cTitulo := ''
Local   nRet    := 0
Local   lCancel := .T.   

Default cCodEnt := '' 
Default nLinha	:= 0 // incluido para ser chamado pelo PE geral do pedido de compras, que percorre o acols

If ISINCALLSTACK('a103Devol') //Verifica os itens que podem ser devolvidos do documento selecionado. 
	Return(.T.)
EndIf


If Empty(cCodEnt)
	If cTipEnt == '1' //-- Centro de Custo
		__cCCusto  := ''
	ElseIf cTipEnt == '2' //-- Item Contabil
		__cItemCta := ''
	ElseIf cTipEnt == '4' //-- Natureza
		__cNature := ''	
	EndIf				
EndIf

If !Empty(cCodEnt) .Or. Len(cCodEnt) > 1
	lValid := .T.
EndIf

SZ2->(dbSetOrder(1))
If SZ2->(dbSeek(xFilial('SZ2')+cUserID))
	If SZ2->Z2_USRSEM == '1' //-- Sim, sem restrição
		lUsrCRes := .F.
	EndIf		 
EndIf	

                             
If lChkUsr 
	If cTipEnt <> '1' .And. AllTrim(FunName()) $ 'MNTA080|MNTA084' .And. Type('M->T9_CCUSTO') == 'C'
	  	__cCCusto := M->T9_CCUSTO
	EndIf
	If (cTipEnt <> '1' .And. cTipEnt <> '4') .And. Empty(__cCCusto) 
		MsgAlert('Informe o Centro de Custo!')
		lRet := .F.
	Else	
		If lUsrCRes	 
			cQuery += " SELECT * FROM "  + RetSqlName( "SZ6" )
			cQuery += " WHERE Z6_FILIAL  = '" + xFilial("SZ6") + "'"
			cQuery += "   AND Z6_USER    = '" + cUserID        + "'"
			cQuery += "   AND Z6_TIPENT  = '" + cTipEnt        + "'"
			cQuery += "   AND Z6_FILENT  = '" + cFilAnt        + "'"
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			If cTipEnt == '2'
				cQuery += "AND EXISTS ( SELECT 1 FROM " + RetSqlName( "SZA" )      +" SZA"
				cQuery += "              WHERE SZA.ZA_FILIAL  = '"+xFilial("SZA" ) +" '"
				cQuery += "                AND SZA.ZA_FILENT  = '"+cFilAnt         +" '"
				cQuery += "                AND SZA.ZA_CC      = '"+__cCCusto       +" '"
				cQuery += "                AND SZA.ZA_ITEMCTA = Z6_CODENT "
				cQuery += "                AND SZA.D_E_L_E_T_ = ' ' )"
			ElseIf cTipEnt == '3' //-- Classe de Valor
				cQuery += "AND EXISTS ( SELECT 1 FROM " + RetSqlName( "SZB" )      +" SZB"
				cQuery += "              WHERE SZB.ZB_FILIAL  = '"+xFilial("SZB" ) +" '"
				cQuery += "                AND SZB.ZB_FILENT  = '"+cFilAnt         +" '"
				cQuery += "                AND SZB.ZB_CC      = '"+__cCCusto       +" '"
				cQuery += "                AND SZB.ZB_ITEMCTA = '"+__cItemCta      +" '"
				cQuery += "                AND SZB.ZB_CLVL    = Z6_CODENT "              
				cQuery += "                AND SZB.D_E_L_E_T_ = ' ' )"
			ElseIf cTipEnt == '4' //-- Classe de Valor
				cQuery += "AND EXISTS ( SELECT 1 FROM " + RetSqlName( "SED" )      +" SED"
				cQuery += "              WHERE SED.ED_CODIGO  = Z6_CODENT "              
				cQuery += "                AND SED.D_E_L_E_T_ = ' ' )" 
			EndIf	
			cQuery += " ORDER BY Z6_CODENT "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		ElseIf cTipEnt == '1' //-- Centro de Custo
			cQuery += " SELECT Z9_CC      Z6_CODENT FROM "  + RetSqlName( "SZ9" )
			cQuery += "  WHERE Z9_FILIAL  = '" + xFilial("SZ9") + "'"
			cQuery += "    AND Z9_FILENT  = '" + cFilAnt        + "'"
			cQuery += "    AND D_E_L_E_T_ = ' '"
			cQuery += "  ORDER BY Z6_CODENT "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		ElseIf cTipEnt == '2' //-- Item Contabil 
			cQuery += " SELECT ZA_ITEMCTA Z6_CODENT FROM "  + RetSqlName( "SZA" )
			cQuery += "  WHERE ZA_FILIAL  = '" + xFilial("SZA") + "'"
			cQuery += "    AND ZA_FILENT  = '" + cFilAnt        + "'"
			cQuery += "    AND ZA_CC      = '" + __cCCusto      + "'"
			cQuery += "    AND D_E_L_E_T_ = ' '"
			cQuery += "  ORDER BY Z6_CODENT "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		ElseIf cTipEnt == '3' //-- Classe de Valor
			cQuery += " SELECT ZB_CLVL    Z6_CODENT FROM "  + RetSqlName( "SZB" )
			cQuery += "  WHERE ZB_FILIAL  = '" + xFilial("SZA") + "'"
			cQuery += "    AND ZB_FILENT  = '" + cFilAnt        + "'"
			cQuery += "    AND ZB_CC      = '" + __cCCusto      + "'"
			cQuery += "    AND ZB_ITEMCTA = '" + __cItemCta     + "'"
			cQuery += "    AND D_E_L_E_T_ = ' '"
			cQuery += "  ORDER BY Z6_CODENT "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		ElseIf cTipEnt == '4' //-- Natureza
			cQuery += " SELECT ED_CODIGO    Z6_CODENT FROM "  	+ RetSqlName( "SED" )
			cQuery += "  WHERE D_E_L_E_T_ = ' '"
			cQuery += "  ORDER BY Z6_CODENT "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		EndIf
		While (cTmp)->(!Eof())    
			If cTipEnt == '1' 
				cDesEnt := Posicione('CTT',1,xFilial('CTT')+(cTmp)->Z6_CODENT,'CTT_DESC01')
			ElseIf cTipEnt == '2'
				cDesEnt := Posicione('CTD',1,xFilial('CTD')+(cTmp)->Z6_CODENT,'CTD_DESC01')
			ElseIf cTipEnt == '3'
				cDesEnt := Posicione('CTH',1,xFilial('CTH')+(cTmp)->Z6_CODENT,'CTH_DESC01')
			ElseIf cTipEnt == '4'
				cDesEnt := Posicione('SED',1,xFilial('SED')+(cTmp)->Z6_CODENT,'ED_DESCRIC') 	 
			EndIf
			Aadd(aItens,{ (cTmp)->Z6_CODENT, cDesEnt } ) 
			(cTmp)->(dbSkip())
		EndDo
		(cTmp)->( dbCloseArea() )
		RestArea(aArea)
	EndIf
EndIf	

If lRet 
	If lValid
		If lChkUsr 
			nPos := Ascan( aItens, { | e | AllTrim(e[1]) == AllTrim(cCodEnt) } )
			If nPos == 0 
				If cTipEnt == '1'
					cTitulo := 'Centro de custo'
				ElseIf cTipEnt == '2'
					cTitulo := 'Item contábil'
				ElseIf cTipEnt == '3'
					cTitulo := 'Classe de valor'
				ElseIf cTipEnt == '4'
					cTitulo := 'Natureza'	
				EndIf															
			//	MsgAlert(cTitulo+' inválido para este usuário!'+If(nLinha>0," Linha -> "+alltrim(Str(nLinha)),""))
				If cTipEnt == '2' //-- Item Contabil
					MsgAlert(cTitulo+'  não pertence ao centro de custo informado '+If(nLinha>0," Linha -> "+alltrim(Str(nLinha)),""))
				ElseIf cTipEnt == '3' //-- Classe de valor'
					MsgAlert(cTitulo+'  não pertence ao item contabil informado '+If(nLinha>0," Linha -> "+alltrim(Str(nLinha)),""))
				Else
					MsgAlert(cTitulo+' inválido para este usuário!'+If(nLinha>0," Linha -> "+alltrim(Str(nLinha)),""))
				EndIf	
				lRet := .F.
			ElseIf cTipEnt == '1' //-- Centro de Custo
				__cCCusto := cCodEnt
			ElseIf cTipEnt == '2' //-- Item Contabil
				__cItemCta:= cCodEnt
			ElseIf cTipEnt == '4' //-- Natureza
				__cNature:= cCodEnt
			EndIf						
		EndIf
	Else
		If lChkUsr  
			If Len(aItens) == 0
				MsgAlert('Não existe Amarração Estrutural Contábil para este usuário nesta filial!'+If(nLinha>0," Linha -> "+Str(nLinha),""))
				lRet := .F.
			Else    
				Aadd( aTitulo, RetTitle('Z6_CODENT') )
				Aadd( aTitulo, RetTitle('Z6_DESENT') )
				
				If cTipEnt == '1'
					cTitulo := 'Centros de Custo'
				ElseIf cTipEnt == '2'				
					cTitulo := 'Itens Contábeis'
				ElseIf cTipEnt == '3'				
					cTitulo := 'Classes de Valor'
				ElseIf cTipEnt == '4'				
					cTitulo := 'Natureza'	
				EndIf				
		
				aCabec := aClone(aTitulo)
				nRet   := TmsF3Array( aTitulo, aItens, cTitulo, lCancel, /*aNewButton*/ , aCabec )
			
				If Empty(nRet)
					lRet:= .F.
				Else
					VAR_IXB := aItens[nRet,1] 
				EndIf
			EndIf
		Else		
			If cTipEnt == '1'			
				If ConPad1(,,,"CTT")
					VAR_IXB := CTT->CTT_CUSTO
				Else
					lRet := .F.	
				EndIf		
			ElseIf cTipEnt == '2'
				If ConPad1(,,,"CTD")
					VAR_IXB := CTD->CTD_ITEM
				Else
					lRet := .F.				
				EndIf		
			ElseIf cTipEnt == '3'
				If ConPad1(,,,"CTH")
					VAR_IXB := CTH->CTH_CLVL
				Else
					lRet := .F.				
				EndIf
			ElseIf cTipEnt == '4'
				If ConPad1(,,,"SDE")
					VAR_IXB := SDE->DE_CODIGO
				Else
					lRet := .F.				
				EndIf	
			EndIf
		EndIf
		If lRet
			If cTipEnt == '1' //-- Centro de Custo
				__cCCusto := VAR_IXB
			ElseIf cTipEnt == '2' //-- Item Contabil
				__cItemCta:= VAR_IXB
			ElseIf cTipEnt == '4' //-- Natureza
				__cNature:= VAR_IXB	
			EndIf
		EndIf															
	EndIf		
EndIf
		
Return lRet
