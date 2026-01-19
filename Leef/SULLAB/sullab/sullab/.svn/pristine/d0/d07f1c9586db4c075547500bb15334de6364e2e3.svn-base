#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'

Static cTitulo := "Cadastro de Maquinas x Exames x Consumíveis"

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | SULA010    | Autor: Samuel Schneider|    | Data | 12/02/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Cadastro de Maquinas x Exames x Consumiveis				   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|  													       |||
|||-----------+------------------------------------------------------------|||
||| Retorno   |											         		   |||
|||-----------+------------------------------------------------------------|||
|||  Uso      |                                                            |||
|||-----------+------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                           |||
|||-------------+--------+-------------------------------------------------|||
||| Programador      | Data     | Motivo da Alteracao                      |||
|||-------------+--------+-------------------------------------------------|||
|||-------------+--------+-------------------------------------------------|||
|============================================================================|
|============================================================================|*/

User Function SULA010()

	Local aArea   := GetArea()
	Local oBrowse

	Private cChaveAux := ""

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("ZE3")
	oBrowse:SetDescription(cTitulo)
	oBrowse:Activate()

	RestArea(aArea)

	Return Nil

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | MenuDef  | Autor: Samuel Schneider |   | Data |12/02/19    |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Criação dos Menus									       |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/

Static Function MenuDef()

	Local aRot := {}

	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.SULA010' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.SULA010' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.SULA010' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.SULA010' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Copiar'     ACTION 'VIEWDEF.SULA010' OPERATION 9 ACCESS 0
	Return aRot

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ModelDef| Autor: Samuel Schneider |   | Data |12/02/19     |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Criação da modelo MVC   							       |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
Static Function ModelDef()

	Local oModel      := Nil
	Local oStPai      := FWFormStruct(1, 'ZE3')
	Local oStReag     := FWFormStruct(1, 'ZE4')
	Local oStCali     := FWFormStruct(1, 'ZE4')
	Local oStCont     := FWFormStruct(1, 'ZE4')
	Local oStOutr     := FWFormStruct(1, 'ZE4')
	Local bCommit     := {|oModel|A010SAVE(oModel)}
	Local bPOSCom     := {|oModel|A010ABA(oModel)}
	Local aTrigger    := {} //Gatilhos
	Local bLoadREG	  := {|oGrid|LoadItem(oGrid,1)}
	Local bLoadCAL	  := {|oGrid|LoadItem(oGrid,2)}
	Local bLoadCON	  := {|oGrid|LoadItem(oGrid,3)}


	aadd(aTrigger,{'ZE4_CONSUM','ZE4_DESCON','SB1->B1_DESC '  ,.T.,"SB1",1,'xFilial("SB1")+M->ZE4_CONSUM',Nil,'01',oStReag})
	aadd(aTrigger,{'ZE4_CONSUM','ZE4_DESCON','SB1->B1_DESC '  ,.T.,"SB1",1,'xFilial("SB1")+M->ZE4_CONSUM',Nil,'01',oStCali})
	aadd(aTrigger,{'ZE4_CONSUM','ZE4_DESCON','SB1->B1_DESC '  ,.T.,"SB1",1,'xFilial("SB1")+M->ZE4_CONSUM',Nil,'01',oStCont})
	aadd(aTrigger,{'ZE4_CONSUM','ZE4_DESCON','SB1->B1_DESC '  ,.T.,"SB1",1,'xFilial("SB1")+M->ZE4_CONSUM',Nil,'01',oStOutr})
	aadd(aTrigger,{'ZE3_CODEQP','ZE3_DESEQP','SZA->ZA_EQPDES' ,.T.,"SZA",1,'xFilial("SZA")+M->ZE3_CODEQP',Nil,'01',oStPai})
	aadd(aTrigger,{'ZE3_CODEXA','ZE3_DESEXA','ZE1->ZE1_DESC'  ,.T.,"ZE1",1,'xFilial("ZE1")+M->ZE3_CODEXA',Nil,'01',oStPai})

	U_CreateTrigger(aTrigger) //Cria os Gatilhos

	oStReag:SetProperty("ZE4_CONSUM",MODEL_FIELD_VALID,FwBuildFeature(STRUCT_FEATURE_VALID,"U_VLDGRUPOPROD(M->ZE4_CONSUM,'ZE3MASTER')"))
	oStCali:SetProperty("ZE4_CONSUM",MODEL_FIELD_VALID,FwBuildFeature(STRUCT_FEATURE_VALID,"U_VLDGRUPOPROD(M->ZE4_CONSUM,'ZE3MASTER')"))
	oStCont:SetProperty("ZE4_CONSUM",MODEL_FIELD_VALID,FwBuildFeature(STRUCT_FEATURE_VALID,"U_VLDGRUPOPROD(M->ZE4_CONSUM,'ZE3MASTER')"))
	oStOutr:SetProperty("ZE4_CONSUM",MODEL_FIELD_VALID,FwBuildFeature(STRUCT_FEATURE_VALID,"U_VLDGRUPOPROD(M->ZE4_CONSUM,'ZE3MASTER')"))

	oModel := MPFormModel():New('SULA010M',,bPOSCom,bCommit)
	oModel:AddFields('ZE3MASTER',/*cOwner*/,oStPai,,,{|x,y|LoadEnch(x,y)})

	oModel:AddGrid('ZE4DETAIL_REAGENTE'  ,'ZE3MASTER',oStReag,/*bLinePre*/,/*bLinePost*/,/*bPre - Grid Inteiro*/ ,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	oModel:AddGrid('ZE4DETAIL_CALIBRADOR','ZE3MASTER',oStCali,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	oModel:AddGrid('ZE4DETAIL_CONTROLE'  ,'ZE3MASTER',oStCont,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	oModel:AddGrid('ZE4DETAIL_OUTROS'    ,'ZE3MASTER',oStOutr,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence


	oModel:SetRelation( 'ZE4DETAIL_REAGENTE',  { { "ZE4_FILIAL", "FwXFilial('ZE4')" }, { "ZE4_CODEQP" , "ZE3_CODEQP" }, { "ZE4_CODEXA", 'ZE3_CODEXA'   },{ "ZE4_TIPO","'1'"  } } , ZE4->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'ZE4DETAIL_CALIBRADOR',{ { "ZE4_FILIAL", "FwXFilial('ZE4')" }, { "ZE4_CODEQP" , "ZE3_CODEQP" }, { "ZE4_CODEXA", 'ZE3_CODEXA'   },{ "ZE4_TIPO","'2'"  } } , ZE4->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'ZE4DETAIL_CONTROLE',  { { "ZE4_FILIAL", "FwXFilial('ZE4')" }, { "ZE4_CODEQP" , "ZE3_CODEQP" }, { "ZE4_CODEXA", 'ZE3_CODEXA'   },{ "ZE4_TIPO","'3'"  } } , ZE4->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'ZE4DETAIL_OUTROS',    { { "ZE4_FILIAL", "FwXFilial('ZE4')" }, { "ZE4_CODEQP" , "ZE3_CODEQP" }, { "ZE4_CODEXA", 'ZE3_CODEXA'   },{ "ZE4_TIPO","'4'"  } } , ZE4->( IndexKey( 1 ) ) )

	oModel:GetModel('ZE4DETAIL_REAGENTE'):SetUniqueLine({"ZE4_CONSUM"})
	oModel:GetModel('ZE4DETAIL_CALIBRADOR'):SetUniqueLine({"ZE4_CONSUM"})
	oModel:GetModel('ZE4DETAIL_CONTROLE'):SetUniqueLine({"ZE4_CONSUM"})
	oModel:GetModel('ZE4DETAIL_OUTROS'):SetUniqueLine({"ZE4_CONSUM"})

	oModel:SetPrimaryKey({'ZE3_FILIAL','ZE3_CODEQP','ZE3_CODEXA','ZE4_CONSUM'})

	oModel:SetDescription("Cadastro de Maquinas x Exames x Consumíveis")

	oModel:GetModel('ZE3MASTER'):SetDescription('Equipamentos')
	oModel:GetModel('ZE4DETAIL_REAGENTE'):SetDescription('Reagentes')
	oModel:GetModel('ZE4DETAIL_CALIBRADOR'):SetDescription('Calibrador')
	oModel:GetModel('ZE4DETAIL_CONTROLE'):SetDescription('Controle')
	oModel:GetModel('ZE4DETAIL_OUTROS'):SetDescription('Consumiveis | Outros')

	oModel:GetModel('ZE4DETAIL_REAGENTE'):SetOptional(.T.)
	oModel:GetModel('ZE4DETAIL_CALIBRADOR'):SetOptional(.T.)
	oModel:GetModel('ZE4DETAIL_CONTROLE'):SetOptional(.T.)
	oModel:GetModel('ZE4DETAIL_OUTROS'):SetOptional(.T.)

	//oModel:AddCalc( 'CALC_REAGENTE', 'ZE3MASTER'   , 'ZE4DETAIL_REAGENTE'  , "ZE4_CONSUM", 'CALC_REAGENTE'  , 'COUNT', /*bCondition*/, /*bInitValue*/,'Reagentes' /*cTitle*/, /*bFormula*/)
	//oModel:AddCalc( 'CALC_CALIBRADOR', 'ZE3MASTER'   , 'ZE4DETAIL_CALIBRADOR', "ZE4_CONSUM", 'CALC_CALIBRADOR', 'COUNT', /*bCondition*/, /*bInitValue*/,'Calibradores' /*cTitle*/, /*bFormula*/)
	//oModel:AddCalc( 'CALC_CONTROLE', 'ZE3MASTER'   , 'ZE4DETAIL_CONTROLE'  , "ZE4_CONSUM", 'CALC_CONTROLE'  , 'COUNT', /*bCondition*/, /*bInitValue*/,'Controles' /*cTitle*/, /*bFormula*/)


	Return oModel

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ViewDef  | Autor: Samuel Schneider |   | Data |12/02/19    |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Criação da visão MVC  							 	       |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
Static Function ViewDef()

	Local oView     := Nil
	Local oModel    := FWLoadModel('SULA010')
	Local oStPai    := FWFormStruct(2, 'ZE3')
	Local oStReag   := FWFormStruct(2, 'ZE4')
	Local oStCali   := FWFormStruct(2, 'ZE4')
	Local oStCont   := FWFormStruct(2, 'ZE4')
	Local oStOutr   := FWFormStruct(2, 'ZE4')
	//Local oCalRea   := FWCalcStruct( oModel:GetModel('CALC_REAGENTE'))
	//Local oCalCal   := FWCalcStruct( oModel:GetModel('CALC_CALIBRADOR'))
	//Local oCalCon   := FWCalcStruct( oModel:GetModel('CALC_CONTROLE'))
	Local aRemove 	:= { 'ZE4_CODEQP', 'ZE4_CODEXA', 'ZE4_TIPO'}
	Local nZ 		:= 1

	oStPai:RemoveField('ZE3_DALTER')
	oStPai:RemoveField('ZE3_USRALT')

	For nZ := 1 To Len( aRemove )
		oStReag:RemoveField( aRemove[nZ] )
		oStCali:RemoveField( aRemove[nZ] )
		oStCont:RemoveField( aRemove[nZ] )
		oStOutr:RemoveField( aRemove[nZ] )
	Next


	oStReag:SetProperty( 'ZE4_RENDIM' ,MVC_VIEW_TITULO,'Apresentação')
	oStCali:SetProperty( 'ZE4_RENDIM' ,MVC_VIEW_TITULO,'Apresentação')
	oStCont:SetProperty( 'ZE4_RENDIM' ,MVC_VIEW_TITULO,'Apresentação')
	oStOutr:SetProperty( 'ZE4_RENDIM' ,MVC_VIEW_TITULO,'Apresentação')

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oView:CreateHorizontalBox('CABEC',30)
	oView:CreateHorizontalBox( 'BOXFOLDER', 70)

	oView:AddField('VIEW_ZE3'      ,oStPai  ,'ZE3MASTER')
	oView:SetOwnerView('VIEW_ZE3','CABEC')


	//oView:AddField('CALC1', oCalRea,'CALC_REAGENTE')
	//oView:AddField('CALC2', oCalCal,'CALC_CALIBRADOR')
	//oView:AddField('CALC3', oCalCon,'CALC_CONTROLE')


	oView:CreateFolder( 'FOLDER', 'BOXFOLDER')

	oView:AddGrid('VIEW_REAGENTE'  ,oStReag ,'ZE4DETAIL_REAGENTE')
	oView:AddGrid('VIEW_CALIBRADOR',oStCali ,'ZE4DETAIL_CALIBRADOR')
	oView:AddGrid('VIEW_CONTROLE'  ,oStCont ,'ZE4DETAIL_CONTROLE')
	oView:AddGrid('VIEW_OUTROS'  ,oStOutr ,'ZE4DETAIL_OUTROS')


	//oView:AddOtherObject("GRAF",{|oPanel| CriaGrafico(oPanel) },,{|oPanel| oPanel:Refresh() })

	oView:addSheet("FOLDER","ABA1","Reagente")
	oView:addSheet("FOLDER","ABA2","Calibrador")
	oView:addSheet("FOLDER","ABA3","Controle")
	oView:addSheet("FOLDER","ABA4","Consumiveis | Outros")
	//oView:addSheet("FOLDER","ABA4","Resumo")

	oView:createHorizontalBox("BOX_REAGENTE"  ,100,,,"FOLDER","ABA1")
	oView:createHorizontalBox("BOX_CALIBRADOR",100,,,"FOLDER","ABA2")
	oView:createHorizontalBox("BOX_CONTROLE"  ,100,,,"FOLDER","ABA3")
	oView:createHorizontalBox("BOX_OUTROS"    ,100,,,"FOLDER","ABA4")
	//oView:createHorizontalBox("BOX_CALCS"     ,100,,,"FOLDER","ABA4")

	//oView:CreateVerticalBox( 'BOX_GRAFICO', 70, 'BOX_CALCS',,"FOLDER","ABA4")
	//oView:CreateVerticalBox( 'BOX_CALCS2' , 30, 'BOX_CALCS',,"FOLDER","ABA4")
	//oView:CreateHorizontalBox( 'BOX_CALC_REAGENTE'  , 33, 'BOX_CALCS2',,"FOLDER","ABA4")
	//oView:CreateHorizontalBox( 'BOX_CALC_CALIBRADOR', 33, 'BOX_CALCS2',,"FOLDER","ABA4")
	//oView:CreateHorizontalBox( 'BOX_CALC_CONTROLE'  , 33, 'BOX_CALCS2',,"FOLDER","ABA4")


	oView:SetOwnerView('VIEW_REAGENTE'  ,"BOX_REAGENTE")
	oView:SetOwnerView('VIEW_CALIBRADOR',"BOX_CALIBRADOR")
	oView:SetOwnerView('VIEW_CONTROLE'  ,"BOX_CONTROLE")
	oView:SetOwnerView('VIEW_OUTROS'   ,"BOX_OUTROS")

	//oView:SetOwnerView('CALC1','BOX_CALC_REAGENTE')
	//oView:SetOwnerView('CALC2','BOX_CALC_CALIBRADOR')
	//oView:SetOwnerView('CALC3','BOX_CALC_CONTROLE')
	//oView:SetOwnerView("GRAF","BOX_GRAFICO")

	oView:EnableTitleView('VIEW_ZE3'       ,'Equipamentos')
	oView:EnableTitleView('VIEW_REAGENTE'  ,'Reagente')
	oView:EnableTitleView('VIEW_CALIBRADOR','Calibrador')
	oView:EnableTitleView('VIEW_CONTROLE'  ,'Controle')
	oView:EnableTitleView('VIEW_OUTROS'  ,'Consumiveis | Outros')

	//oView:EnableTitleView("GRAF"  ,'Resumo')

	oView:AddIncrementField('VIEW_REAGENTE'  , "ZE4_ITEM")
	oView:AddIncrementField('VIEW_CALIBRADOR', "ZE4_ITEM")
	oView:AddIncrementField('VIEW_CONTROLE'  , "ZE4_ITEM")
	oView:AddIncrementField('VIEW_OUTROS'    , "ZE4_ITEM")

	oView:SetCloseOnOk({||.T.})

	Return oView

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | LoadItem| Autor | Samuel Schneider     | Data 26/02/2018    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Carrega dados para cada ABA	         					   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA010()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function LoadItem(oGrid,nAba)

	Local oRet  := Nil

	If nAba == 1

	ElseIf nAba == 2

	ElseIf nAba == 3

	EndIf

	Return oRet

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | A010SAVE | Autor | Samuel Schneider    | Data 16/02/2018    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Apos confimar cadastro	           						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_A010SAVE()                                                ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/

Static Function A010SAVE( oModel )
	Local lRet := .F.
	Local nI := 1
	Local aCampos := {}
	Local nPos := 0
	Local nTotCampos := 0
	Local oMdlCab  := oModel:GetModel("ZE3MASTER")
	Local oMdlRea  := oModel:GetModel('ZE4DETAIL_REAGENTE')
	Local oMdlCal  := oModel:GetModel('ZE4DETAIL_CALIBRADOR')
	Local oMdlCon  := oModel:GetModel('ZE4DETAIL_CONTROLE')
	Local oMdlOut  := oModel:GetModel('ZE4DETAIL_OUTROS')
	Local lNew   := .F.
	Local cItemRH := ""
	Local nSaveSx8Len := GetSx8Len()
	Local cQryDel := ""

	If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
		//GRAVA CABEÇALHO
		aCampos := oMdlCab:GetStruct():GetFields()
		nTotCampos := Len(aCampos)
		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			lNew := .T.
		Else
			lNew := .F.
			ZE3->( DbSeek( xFilial("ZE3")+oMdlCab:GetValue("ZE3_CODEQP")+oMdlCab:GetValue("ZE3_CODEXA") ) )
		EndIf

		Begin Transaction
			//REAJENTES
			ZE3->(Reclock("ZE3", lNew ))
			For nPos := 1 To nTotCampos
				ZE3->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlCab:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
			Next nPos
			ZE3->ZE3_FILIAL := xFilial("ZE3")
			ZE3->ZE3_DALTER   := DATE()
			ZE3->(MsUnlock())

			aCampos := oMdlRea:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlRea:Length()
				oMdlRea:GoLine(nI)
				If !Empty( oMdlRea:GetValue("ZE4_CONSUM") )
					If oMdlRea:IsDeleted()
						If !oMdlRea:IsInserted()

							ZE4->( DbGoTo( oMdlRea:GetDataId(nI) ) )
							Reclock("ZE4",.F.)
							ZE4->(DbDelete())
							ZE4->(MsUnlock())

							oMdlCal:GoLine(1)
							oMdlCon:GoLine(1)

						EndIf
					Else
						oMdlCal:GoLine(1)
						oMdlCon:GoLine(1)
						If oMdlRea:IsInserted() .Or. oMdlRea:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							ZE4->( DbGoTo( oMdlRea:GetDataId(nI) ) )
						EndIf

						Reclock("ZE4", lNew )
						For nPos := 1 To nTotCampos
							ZE4->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlRea:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						ZE4->ZE4_FILIAL  := xFilial("ZE4")
						ZE4->ZE4_TIPO    := "1"
						ZE4->ZE4_CODEQP  := ZE3->ZE3_CODEQP
						ZE4->ZE4_CODEXA  := ZE3->ZE3_CODEXA
						ZE4->(MsUnlock())
						lRet := .T.
					EndIf
				EndIf
			Next nI

			//CALIBRADORES
			aCampos := oMdlCal:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlCal:Length()
				oMdlCal:GoLine(nI)
				If  !Empty( oMdlCal:GetValue("ZE4_CONSUM") )
					If oMdlCal:IsDeleted()
						If !oMdlCal:IsInserted()

							ZE4->( DbGoTo( oMdlCal:GetDataId(nI) ) )
							Reclock("ZE4",.F.)
							ZE4->(DbDelete())
							ZE4->(MsUnlock())

							oMdlRea:GoLine(1)
							oMdlCon:GoLine(1)

						EndIf
					Else
						oMdlRea:GoLine(1)
						oMdlCon:GoLine(1)
						If oMdlCal:IsInserted() .Or. oMdlCal:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							ZE4->( DbGoTo( oMdlCal:GetDataId(nI) ) )
						EndIf

						Reclock("ZE4", lNew )
						For nPos := 1 To nTotCampos
							ZE4->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlCal:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						ZE4->ZE4_FILIAL  := xFilial("ZE4")
						ZE4->ZE4_TIPO    := "2"
						ZE4->ZE4_CODEQP  := ZE3->ZE3_CODEQP
						ZE4->ZE4_CODEXA  := ZE3->ZE3_CODEXA
						ZE4->(MsUnlock())
						lRet := .T.
					EndIf
				EndIf
			Next nI

			//CONTROLE
			aCampos := oMdlCon:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlCon:Length()
				oMdlCon:GoLine(nI)
				If  !Empty( oMdlCon:GetValue("ZE4_CONSUM") )
					If oMdlCon:IsDeleted()
						If !oMdlCon:IsInserted()

							ZE4->( DbGoTo( oMdlCon:GetDataId(nI) ) )
							Reclock("ZE4",.F.)
							ZE4->(DbDelete())
							ZE4->(MsUnlock())

							oMdlCal:GoLine(1)
							oMdlRea:GoLine(1)

						EndIf
					Else
						oMdlCal:GoLine(1)
						oMdlRea:GoLine(1)
						If oMdlCon:IsInserted() .Or. oMdlCon:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							ZE4->( DbGoTo( oMdlCon:GetDataId(nI) ) )
						EndIf

						Reclock("ZE4", lNew )
						For nPos := 1 To nTotCampos
							ZE4->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlCon:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						ZE4->ZE4_FILIAL  := xFilial("ZE4")
						ZE4->ZE4_TIPO    := "3"
						ZE4->ZE4_CODEQP  := ZE3->ZE3_CODEQP
						ZE4->ZE4_CODEXA  := ZE3->ZE3_CODEXA
						ZE4->(MsUnlock())
						lRet := .T.
					EndIf
				EndIf
			Next nI

			//CONSUMIVEIS|OUTROS
			aCampos := oMdlOut:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlOut:Length()
				oMdlOut:GoLine(nI)
				If  !Empty( oMdlOut:GetValue("ZE4_CONSUM") )
					If oMdlOut:IsDeleted()
						If !oMdlOut:IsInserted()

							ZE4->( DbGoTo( oMdlOut:GetDataId(nI) ) )
							Reclock("ZE4",.F.)
							ZE4->(DbDelete())
							ZE4->(MsUnlock())

							oMdlCal:GoLine(1)
							oMdlRea:GoLine(1)

						EndIf
					Else
						oMdlCal:GoLine(1)
						oMdlRea:GoLine(1)
						If oMdlOut:IsInserted() .Or. oMdlOut:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							ZE4->( DbGoTo( oMdlOut:GetDataId(nI) ) )
						EndIf

						Reclock("ZE4", lNew )
						For nPos := 1 To nTotCampos
							ZE4->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlOut:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						ZE4->ZE4_FILIAL  := xFilial("ZE4")
						ZE4->ZE4_TIPO    := "4"
						ZE4->ZE4_CODEQP  := ZE3->ZE3_CODEQP
						ZE4->ZE4_CODEXA  := ZE3->ZE3_CODEXA
						ZE4->(MsUnlock())
						lRet := .T.
					EndIf
				EndIf
			Next nI

			If lRet
				ConfirmSX8()
			Else
				RollBackSX8()
			EndIf

			If !lRet
				DisarmTransaction()
			EndIf

		End Transaction


	ElseIf oModel:GetOperation() == MODEL_OPERATION_DELETE
		If ZE3->( DbSeek( xFilial("ZE3")+oMdlCab:GetValue("ZE3_CODEQP")+oMdlCab:GetValue("ZE3_CODEXA") ) )

			cQryDel := GetNextAlias()

			BeginSQL Alias cQryDel

				SELECT ZE4.R_E_C_N_O_ ZE4RECNO
				FROM %Table:ZE4% ZE4
				WHERE ZE4_FILIAL = %xFilial:ZE4%
				AND ZE4_CODEQP = %Exp:ZE3->ZE3_CODEQP%
				AND ZE4_CODEXA = %Exp:ZE3->ZE3_CODEXA%
				AND ZE4.%NotDel%
			EndSQL

			Begin Transaction

				While (cQryDel)->(!EOF())

					ZE4->( DbGoTo( (cQryDel)->ZE3RECNO ) )

					Reclock("ZE4", .F.)
					ZE4->( DbDelete() )
					ZE4->( MsUnlock() )

					(cQryDel)->(DbSkip())
				End

				(cQryDel)->( DbCloseArea() )

				Reclock("ZE3",.F.)
				ZE3->( DbDelete() )
				ZE3->( MsUnlock() )
				lRet := .t.
			End Transaction
		EndIf

	EndIf



	Return(lRet)


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | LoadEnch | Autor | Samuel Schneider| Data 26/02/2018        ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Carga dos dados do cabeçalho pela função padrão de load    ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA010()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function LoadEnch(x,y)
	Local aDados :=  FormLoadField(x,y)
	Return aDados

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | CriaGrafico | Autor | Samuel Schneider| Data 27/02/2018     ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Cria Grafico com os totais							       ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA010()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function CriaGrafico(oPanel, lReDraw)

	Local oModel   := FWModelActive()
	Local oMdlRea  := oModel:GetModel('ZE4DETAIL_REAGENTE')
	Local oMdlCal  := oModel:GetModel('ZE4DETAIL_CALIBRADOR')
	Local oMdlCon  := oModel:GetModel('ZE4DETAIL_CONTROLE')
	Local nI
	Local aTotal       := {}
	Local cDisc
	Local nPos
	Local aModels := {{oMdlRea,'REAGENTES'},{oMdlCal,'CALIBRADORES'},{oMdlCon,'CONTROLES'}}

	Default lReDraw := .F.

	FWSaveRows()
	For a := 1 To Len(aModels)
		cDisc  := ""
		nTotal := 0
		For nI := 1 To aModels[a,1]:Length()
			aModels[a,1]:GoLine(nI)
			If !aModels[a,1]:IsDeleted() .and. !Empty(aModels[a,1]:GetValue("ZE4_CONSUM"))

				cDisc:= aModels[a,2]
				nTotal++

			EndIf
		Next nI


		If nTotal > 0
			aAdd(aTotal, {cDisc, nTotal} )
		EndIf

	Next a

	If !lReDraw
		oGrafBar := FWChartFactory():New()
		oGrafBar := oGrafBar:GetInstance( BARCHART )
		oGrafBar:Init( oPanel, .F., .F. )
		oGrafBar:SetMaxY( 5 )
		oGrafBar:SetTitle( "Total de Consumíveis", CONTROL_ALIGN_CENTER )
		oGrafBar:SetLegend( CONTROL_ALIGN_RIGHT )
	Else
		oGrafBar:Reset()
	EndIf

	For nI:=1 to Len(aTotal)
		oGrafBar:addSerie( aTotal[nI][1],aTotal[nI][2] )
	Next nI

	oGrafBar:build()

	FWRestRows()

	Return
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | GraRefresh | Autor | Samuel Schneider| Data 27/02/2018      ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Refresh Funcao CriaGrafico								   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA010()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function GraRefresh()
	CriaGrafico( oGrafBar:oOwner, .T. )
	Return NIL

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | A010ABA | Autor | Samuel Schneider| Data 27/02/2018         ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Valida linha das Abas									   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA010()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function A010ABA()

	Local oModel	 := FWModelActive()
	Local nOperation := oModel:GetOperation()
	Local oView		 := FWViewActive()
	Local oMdlCab    := oModel:GetModel("ZE3MASTER")
	Local oGridReag  := oModel:GetModel("ZE4DETAIL_REAGENTE")
	Local oGridCali  := oModel:GetModel("ZE4DETAIL_CALIBRADOR")
	Local oGridCont  := oModel:GetModel("ZE4DETAIL_CONTROLE")
	Local oGridOutr  := oModel:GetModel("ZE4DETAIL_OUTROS")
	Local aGridReag  := {}
	Local aGridCali  := {}
	Local aGridCont  := {}
	Local aGridOutr  := {}
	Local aItens     := {}
	Local aModels    := {{oGridReag,"REAGENTE"},{oGridCali,"CALIBRADOR"},{oGridCont,"CONTROLE"},{oGridOutr,"OUTROS"}}
	Local aErros     := {}
	Local cMsg       := "Itens Duplicados"+CRLF
	Local lRet       := .T.

	FWSaveRows()

	If ( nOperation == MODEL_OPERATION_UPDATE  .OR.  nOperation == MODEL_OPERATION_INSERT )
		For a := 1 To Len(aModels)
			For nX:=1 TO aModels[a,1]:Length()
				aModels[a,1]:GoLine(nX)  //vai para linha
				If !aModels[a,1]:IsDeleted() .and. !Empty( aModels[a,1]:GetValue("ZE4_CONSUM") )
					Aadd(aItens,{aModels[a,1]:GetValue("ZE4_CONSUM"),aModels[a,2]})
				EndIf
			Next nX

			If aScan(aItens,{|x| x[2]     == "REAGENTE"}) > 0
				aGridReag := aItens
			ElseIf aScan(aItens,{|x| x[2] == "CALIBRADOR"}) > 0
				aGridCali := aItens
			ElseIf aScan(aItens,{|x| x[2] == "CONTROLE"}) > 0
				aGridCont := aItens
			ElseIf aScan(aItens,{|x| x[2] == "OUTROS"}) > 0
				aGridOutr := aItens
			EndIf

			aItens := {}
		Next a

		//Comparo o REAGENTE   com o CALIBRADOR/CONTROLE/OUTROS
		For a := 1 To Len(aGridReag)
			If aScan(aGridCali,{|x| x[1] == aGridReag[a,1] }) > 0

				nPos := aScan(aGridCali,{|x| x[1] == aGridReag[a,1] })
				aadd(aErros,{aGridCali[nPos,1],aGridCali[nPos,2]})

			ElseIf aScan(aGridCont,{|x| x[1] == aGridReag[a,1] }) > 0

				nPos := aScan(aGridCont,{|x| x[1] == aGridReag[a,1] })
				aadd(aErros,{aGridCont[nPos,1],aGridCont[nPos,2]})

			ElseIf aScan(aGridOutr,{|x| x[1] == aGridReag[a,1] }) > 0

				nPos := aScan(aGridOutr,{|x| x[1] == aGridReag[a,1] })
				aadd(aErros,{aGridOutr[nPos,1],aGridOutr[nPos,2]})

			EndIf

		Next a
		//Comparo o CALIBRADOR com o REAGENTE/CONTROLE/OUTROS
		For a := 1 To Len(aGridCali)
			If aScan(aGridReag,{|x| x[1] == aGridCali[a,1] }) > 0

				_nPos := aScan(aGridReag,{|x| x[1] == aGridCali[a,1] })
				aadd(aErros,{aGridReag[nPos,1],aGridReag[nPos,2]})

			ElseIf aScan(aGridCont,{|x| x[1] == aGridCali[a,1] }) > 0

				nPos := aScan(aGridCont,{|x| x[1] == aGridCali[a,1] })
				aadd(aErros,{aGridCont[nPos,1],aGridCont[nPos,2]})

			ElseIf aScan(aGridOutr,{|x| x[1] == aGridCali[a,1] }) > 0

				nPos := aScan(aGridOutr,{|x| x[1] == aGridCali[a,1] })
				aadd(aErros,{aGridOutr[nPos,1],aGridOutr[nPos,2]})

			EndIf

		Next a
		//Comparo o CONTROLE   com o CALIBRADOR/REAGENTE/OUTROS
		For a := 1 To Len(aGridCont)
			If aScan(aGridCali,{|x| x[1] == aGridCont[a,1] }) > 0

				nPos := aScan(aGridCali,{|x| x[1] == aGridCont[a,1] })
				aadd(aErros,{aGridCali[nPos,1],aGridCali[nPos,2]})

			ElseIf aScan(aGridReag,{|x| x[1] == aGridCont[a,1] }) > 0

				nPos := aScan(aGridReag,{|x| x[1] == aGridCont[a,1] })
				aadd(aErros,{aGridReag[nPos,1],aGridReag[nPos,2]})

			ElseIf aScan(aGridOutr,{|x| x[1] == aGridCont[a,1] }) > 0

				nPos := aScan(aGridOutr,{|x| x[1] == aGridCont[a,1] })
				aadd(aErros,{aGridOutr[nPos,1],aGridOutr[nPos,2]})

			EndIf

		Next a

		//Comparo o OUTROS   com o CALIBRADOR / REAGENTE /CONTROLE
		For a := 1 To Len(aGridOutr)
			If aScan(aGridCali,{|x| x[1] == aGridOutr[a,1] }) > 0

				nPos := aScan(aGridCali,{|x| x[1] == aGridOutr[a,1] })
				aadd(aErros,{aGridCali[nPos,1],aGridCali[nPos,2]})

			ElseIf aScan(aGridReag,{|x| x[1] == aGridOutr[a,1] }) > 0

				nPos := aScan(aGridReag,{|x| x[1] == aGridOutr[a,1] })
				aadd(aErros,{aGridReag[nPos,1],aGridReag[nPos,2]})

			ElseIf aScan(aGridCont,{|x| x[1] == aGridOutr[a,1] }) > 0

				nPos := aScan(aGridCont,{|x| x[1] == aGridOutr[a,1] })
				aadd(aErros,{aGridCont[nPos,1],aGridCont[nPos,2]})

			EndIf

		Next a

		If len(aErros) > 0
			ASort(aErros, , , {|x,y|x > y})
			aEval(aErros,{|bErro| cMsg += "CODIGO: "+bErro[1]+" ABA: "+bErro[2]+CRLF})
			Help( , ,"SULA010", ,cMsg,1,0,,,,,,{ "Remova um dos itens duplicados" })
			//SFCMsgErro(cMsg,"SULA010")
			lRet := .F.
		EndIf
	Endif

	If	nOperation == MODEL_OPERATION_INSERT
		If  ZE3->( DbSeek( xFilial("ZE3")+oMdlCab:GetValue("ZE3_CODEQP")+oMdlCab:GetValue("ZE3_CODEXA")))
			//SFCMsgErro("Registro de maquina e exame ja foi utilizado"+CRLF+"Utilize a rotina de Alteração","SULA010")
			Help( , ,"SULA010", ,"Maquina e exame informados ja cadastrados",1,0,,,,,,{ "Utilize a rotina de Alteração" })
			lRet := .F.
		EndIf
	EndIf

	FWRestRows()


	Return lRet

	/*/{Protheus.doc} zCopyZZ2
	Função para cópia dos dados em MVC
	@type function
	@author Atilio
	@since 29/04/2017
	@version 1.0
	/*/

User Function zCopyZZ2()
	Local aArea        := GetArea()
	Local cTitulo      := "Cópia"
	Local cPrograma    := "zCopMVC"
	Local nOperation   := MODEL_OPERATION_INSERT
	Local nLin         := 0
	Local nCol         := 0
	Local nTamanGrid   := 0

	//Caso precise testar em algum lugar
	__lCopia     := .T.

	//Carrega o modelo de dados
	oModel := FWLoadModel(cPrograma)
	oModel:SetOperation(nOperation) // Inclusão
	oModel:Activate(.T.) // Ativa o modelo com os dados posicionados

	//Pegando o campo de chave
	cCodCd := GetSXENum("ZZ2", "ZZ2_CODCD")
	ConfirmSX8()

	//Setando os campos do cabeçalho
	oModel:SetValue("ZZ2MASTER", "ZZ2_CODCD",  cCodCd)
	oModel:SetValue("ZZ2MASTER", "ZZ2_DESC",   "COP - "+Alltrim(ZZ2->ZZ2_DESC))

	//Pegando os dados do filho
	oModelGrid := oModel:GetModel("ZZ3DETAIL")
	oStruct    := oModelGrid:GetStruct()
	aCampos    := oStruct:GetFields()

	//Se não for P12, pega do aCols, senão pega do aDataModel
	nTamanGrid := Iif(GetVersao(.F.) < "12", Len(oModelGrid:aCols), Len(oModelGrid:aDataModel))

	//Zerando os campos da grid
	For nLin := 1 To nTamanGrid

		//Setando a linha atual
		oModelGrid:SetLine(nLin)

		//Percorrendo as colunas
		For nCol := 1 To Len(aCampos)

			//Se for a coluna desejada, irá zerar
			If Alltrim(aCampos[nCol][3]) == "ZZ3_DESC"
				oModel:SetValue("ZZ3DETAIL", aCampos[nCol][3], "Linha "+cValToChar(nLin))
			EndIf
		Next nCol
	Next nLin
	oModelGrid:SetLine(1)

	//Executando a visualização dos dados para manipulação
	nRet     := FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,/*bOk*/ , /*nPercReducao*/, /*aEnableButtons*/, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/, oModel )
	__lCopia := .F.
	oModel:DeActivate()

	//Se a cópia for confirmada
	If nRet == 0
		MsgInfo("Cópia confirmada!", "Atenção")
	EndIf

	RestArea(aArea)
	Return oModel