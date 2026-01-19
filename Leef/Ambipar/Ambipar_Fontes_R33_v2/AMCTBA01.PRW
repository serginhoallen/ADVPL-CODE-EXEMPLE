#INCLUDE 'TOTVS.CH'

/*/{Protheus.doc} AMCTBA01
IMPORTACAO DE CONTA DE PARA. DE PARA

@author		Eurai Rapelli
@since 		2021.08.16

@obs		Atualização 2021.08.16. Eurai Rapelli - #72047 - SPED TXT
/*/
User Function AMCTBA01()
Local oBrowse		:= Nil
Local aBKRotina		:= {}

Private cCRLF		:= CRLF



If Type('aRotina') <> 'U'
	aBKRotina		:= aRotina
Endif	
aRotina := MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('ZZC')
oBrowse:SetDescription('CONTA DE PARA')

oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetUseCursor(.F.)
oBrowse:DisableLocate(.F.)
oBrowse:DisableConfig()
oBrowse:DisableDetails()
oBrowse:Activate()

aRotina	:= aBKRotina

Return( Nil )

/*/{Protheus.doc} MenuDef
Monta MENU/aRotina

@author		Eurai Rapelli
@since 		2021.08.16
/*/
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { 'Visualizar'			, 'VIEWDEF.AMCTBA01', 0, 2, 0, NIL } )
aAdd( aRotina, { 'Incluir' 				, 'VIEWDEF.AMCTBA01', 0, 3, 0, NIL } )
aAdd( aRotina, { 'Alterar' 				, 'VIEWDEF.AMCTBA01', 0, 4, 0, NIL } )
aAdd( aRotina, { 'Excluir' 				, 'VIEWDEF.AMCTBA01', 0, 5, 0, NIL } )
aAdd( aRotina, { 'Excluir Tudo' 		, 'StaticCall(AMCTBA01,DeleteAll)', 0, 5, 0, NIL } )
aAdd( aRotina, { 'Importar DE PARA'		, 'U_AMCTBA02()'	, 0, 3, 0, NIL } )
aAdd( aRotina, { 'Importar Lançamentos'	, 'U_AMCTBA03()'	, 0, 3, 0, NIL } )
aAdd( aRotina, { 'Importar Saldo Inicial', 'U_AMCTBA04()'	, 0, 3, 0, NIL } )
aAdd( aRotina, { 'Imprimir' 			, 'VIEWDEF.AMCTBA01', 0, 8, 0, NIL } )
aAdd( aRotina, { 'Copiar' 				, 'VIEWDEF.AMCTBA01', 0, 9, 0, NIL } )

Return( aRotina )

/*/{Protheus.doc} ModelDef
Monta o modelo para a view

@author		Eurai Rapelli
@since 		2021.08.16
/*/
Static Function ModelDef()
Local oModel		:= Nil
Local oStructZZC	:= FWFormStruct(1, 'ZZC')     

oModel     := MPFormModel():New('MODELO')

oModel:AddFields('MODEL_ZZC', NIL, oStructZZC)
oModel:SetPrimaryKey({ 'ZZC_FILIAL', 'ZZC_ID' })

Return( oModel ) 

/*/{Protheus.doc} ViewDef
Visualização do Modelo

@author		Eurai Rapelli
@since 		2021.08.16
/*/
Static Function ViewDef()
Local oModel	:= ModelDef()
Local oView		:= FWFormView():New()
Local oStructZZC:= FWFormStruct(2, 'ZZC')

oView:SetModel(oModel)

oView:AddField( 'VIEW_ZZC' , oStructZZC, 'MODEL_ZZC' )

oView:CreateHorizontalBox( 'MASTER' , 100 )

oView:SetOwnerView( 'VIEW_ZZC' , 'MASTER' )
oView:EnableTitleView('VIEW_ZZC' , 'Dados' ) 


Return( oView )


/*/{Protheus.doc} DeleteAll
Deleta tudo

@type		function
@author		Eurai Rapelli
@since 		2021.08.23
/*/
Static Function DeleteAll()
Local cQuery	:= ''
Local nRet		:= 00

If !MsgYesNo( 'Deseja continuar com deleção de todos os registros', 'AMCTBA01/DeleteAll' )
	Return( Nil )
Endif



cQuery := cCRLF + "UPDATE "
cQuery += cCRLF + RetSqlName('ZZC')
cQuery += cCRLF + "		Set D_E_L_E_T_ = '*' "
cQuery += cCRLF + "		, R_E_C_D_E_L_ = R_E_C_N_O_ "
cQuery += cCRLF + "	WHERE "
cQuery += cCRLF + "	    ZZC_FILIAL = '"+ xFilial('ZZC') +"' "

If nRet := TCSQLExec( cQuery ) != 0
	MsgInfo( 'Erro atualização. <TCSQLError()> ' + TCSQLError(), 'AMCTBA01/DeleteAll' )
	Return( Nil )
Endif
TCRefresh( RetSQLName('ZZC') )

Return( Nil )


