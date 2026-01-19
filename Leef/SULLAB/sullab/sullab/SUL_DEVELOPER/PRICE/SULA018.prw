#Include 'Totvs.ch'
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA018  | Autor | Samuel Schneider    | Data 26/04/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Equipamentos.			       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA018()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA018()

	Local aArea		:= GetArea()

	Private oBrowse
	Private aRotina   := MenuDef()
	Private cCadastro := "Cadastro de Equipamentos"
	Private cTitle    := "Cadastro"
	Private cChaveAux := ""

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SZF")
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
	|| Sintaxe   | U_SULA018()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA018' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA018' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA018' OPERATION MODEL_OPERATION_UPDATE ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA018' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

	Return aRotina

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 18/02/2019   ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Criação do Modelo MVC                                      ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA018()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function ModelDef()

	Local oModel		:= Nil
	Local aTrigger  	:= {}
	Local bPre      	:= {|oModel|A018PRE(oModel)}
	Local bPos      	:= {|oModel|A018POS(oModel)}
	Local bCommit       := {|oModel|A018SAVE(oModel)}
	Local cCpoSZFCab	:= "ZF_NUMERO|ZF_DESCRIC|ZF_SITUACA||ZF_FILIAL"
	Local bAvCpoCab		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSZFCab}
	Local cCpoNovo   	:= "ZG_MODALID|ZG_CURVA|ZG_VALOR|ZG_VLRFINA|ZG_NUMERO|ZG_FILIAL"
	Local bNovo 		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoNovo}
	Local cCpoSemi   	:= "ZG_MODALID|ZG_CURVA|ZG_NUMSERI|ZG_ANOFABR|ZG_VALOR|ZG_VLRFINA|ZG_FILIAL"
	Local bSemi 		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSemi}
	Local oStructCAB 	:= FWFormStruct(1,"SZF",bAvCpoCab)
	Local oStructNovo 	:= FWFormStruct(1,"SZG",bNovo)
	Local oStructSemi 	:= FWFormStruct(1,"SZG",bSemi)

	aadd(aTrigger,{'ZF_NUMERO','ZF_DESCRIC','SZA->ZA_EQPDES',.T.,"SZA",3,'xFilial("SZA")+M->ZF_NUMERO',Nil,'01',oStructCAB})
	U_CreateTrigger(aTrigger) //Cria os Gatilhos

	aadd(aTrigger,{'ZG_MODALID','ZG_VALOR','U_PrecStd(u_getCodProdEqp(FwFldGet("ZF_NUMERO")))',.F.,"",,'',' M->ZG_MODALID == "4" ','01',oStructNovo})
	U_CreateTrigger(aTrigger) //Cria os Gatilhos

	aadd(aTrigger,{'ZG_MODALID','ZG_VALOR','U_PrecStd(u_getCodProdEqp(FwFldGet("ZF_NUMERO")))',.F.,"",,'','M->ZG_MODALID == "4" ','01',oStructSemi})
	U_CreateTrigger(aTrigger) //Cria os Gatilhos

	oModel := MPFormModel():New("SULA018M",/*bPreValidacao*/,/*bPosValid*/,bCommit/*bCommit*/,/*bCancel*/)
	oModel:SetDescription(cTitle)

	oModel:AddFields("SZFMASTER",/*cOwner*/,oStructCAB,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
	oModel:AddGrid('SZGDETAIL_NOVO'    ,'SZFMASTER',oStructNovo,/*bLinePre*/,/*bLinePost*/,/*bPre - Grid Inteiro*/ ,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
	oModel:AddGrid('SZGDETAIL_SEMINOVO','SZFMASTER',oStructSemi,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence

	oModel:SetRelation( 'SZGDETAIL_NOVO'    ,{ { "ZG_FILIAL", "FwXFilial('SZG')" }, { "ZG_NUMERO" , "ZF_NUMERO" },{ "ZG_TIPO","'1'"  } } , SZG->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'SZGDETAIL_SEMINOVO',{ { "ZG_FILIAL", "FwXFilial('SZG')" }, { "ZG_NUMERO" , "ZF_NUMERO" },{ "ZG_TIPO","'2'"  } } , SZG->( IndexKey( 1 ) ) )


	oModel:GetModel('SZGDETAIL_NOVO'):SetUniqueLine({"ZG_MODALID","ZG_CURVA"})
	oModel:GetModel('SZGDETAIL_SEMINOVO'):SetUniqueLine({"ZG_MODALID","ZG_CURVA","ZG_NUMSERI"})

	oModel:SetPrimaryKey({'ZF_FILIAL','ZF_NUMERO'})

	oModel:GetModel('SZFMASTER'):SetDescription('Equipamentos')
	oModel:GetModel('SZGDETAIL_NOVO'):SetDescription('Equipamento Novo')
	oModel:GetModel('SZGDETAIL_SEMINOVO'):SetDescription('Equipamento SemiNovo')

	oModel:GetModel('SZGDETAIL_NOVO'):SetOptional(.T.)
	oModel:GetModel('SZGDETAIL_SEMINOVO'):SetOptional(.T.)

	oModel:SetDescription('Cadastro de Equipamentos')
	oModel:GetModel('SZFMASTER'):SetDescription(cTitle)

	Return oModel

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | ViewDef  | Autor | Samuel Schneider      | Data 18/02/2019  ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Criacao da visao MVC                                       ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA018()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView 		:= Nil
	Local oModel		:= ModelDef()
	Local cCpoSZFCab	:= "ZF_NUMERO|ZF_DESCRIC|ZF_SITUACA||ZF_FILIAL"
	Local bAvCpoCab		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSZFCab}
	Local cCpoNovo   	:= "ZG_MODALID|ZG_CURVA|ZG_VALOR|ZG_VLRFINA|ZG_NUMERO|ZG_FILIAL"
	Local bNovo 		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoNovo}
	Local cCpoSemi   	:= "ZG_MODALID|ZG_CURVA|ZG_NUMSERI|ZG_ANOFABR|ZG_VALOR|ZG_VLRFINA|ZG_FILIAL"
	Local bSemi 		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSemi}
	Local oStructCAB 	:= FWFormStruct(2,"SZF",bAvCpoCab)
	Local oStructNovo 	:= FWFormStruct(2,"SZG",bNovo)
	Local oStructSemi 	:= FWFormStruct(2,"SZG",bSemi)

	oStructNovo:RemoveField('ZG_NUMERO')
	oStructSemi:RemoveField('ZG_NUMERO')

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oView:CreateHorizontalBox('CABEC',30)
	oView:CreateHorizontalBox( 'BOXFOLDER', 70)

	oView:AddField('VIEW_SZF',oStructCAB,'SZFMASTER')
	oView:SetOwnerView('VIEW_SZF','CABEC')

	oView:CreateFolder( 'FOLDER', 'BOXFOLDER')

	oView:AddGrid('VIEW_NOVO'    ,oStructNovo  ,'SZGDETAIL_NOVO')
	oView:AddGrid('VIEW_SEMINOVO',oStructSemi  ,'SZGDETAIL_SEMINOVO')

	oView:addSheet("FOLDER","ABA1","Novo")
	oView:addSheet("FOLDER","ABA2","Semi-Novo")

	oView:createHorizontalBox("BOX_NOVO"  ,100,,,"FOLDER","ABA1")
	oView:createHorizontalBox("BOX_SEMINOVO",100,,,"FOLDER","ABA2")

	oView:SetOwnerView('VIEW_NOVO'  ,"BOX_NOVO")
	oView:SetOwnerView('VIEW_SEMINOVO',"BOX_SEMINOVO")

	oView:EnableTitleView('VIEW_SZF'     ,'Equipamentos')
	oView:EnableTitleView('VIEW_NOVO'    ,'Novo')
	oView:EnableTitleView('VIEW_SEMINOVO','Semi-Novo')

	oView:SetCloseOnOk({||.T.})

	Return oView

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | A018PRE  | Autor | Samuel Schneider    | Data /02/2018      ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Antes abrir model cadastro	       						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA018()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function A018PRE()



	Return

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | A018SAVE | Autor | Samuel Schneider    | Data 16/02/2018    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Apos confimar cadastro	           						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_A018SAVE()                                                ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/

Static Function A018SAVE( oModel )
	Local lRet := .F.
	Local nI := 1
	Local aCampos := {}
	Local nPos := 0
	Local nTotCampos := 0
	Local oMdlCab   := oModel:GetModel("SZFMASTER")
	Local oMdlNovo  := oModel:GetModel('SZGDETAIL_NOVO')
	Local oMdlSemi  := oModel:GetModel('SZGDETAIL_SEMINOVO')
	Local lNew   := .F.
	Local cItemRH := ""
	Local nSaveSx8Len := GetSx8Len()
	Local cQryDel := ""

	If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE

		aCampos := oMdlCab:GetStruct():GetFields()
		nTotCampos := Len(aCampos)
		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			lNew := .T.
		Else
			lNew := .F.
			SZF->( DbSeek( xFilial("SZF")+oMdlCab:GetValue("ZF_NUMERO") ) )
		EndIf

		Begin Transaction
			//GRAVA CABEÇALHO
			SZF->(Reclock("SZF", lNew ))
			For nPos := 1 To nTotCampos
				SZF->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlCab:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
			Next nPos
			SZF->ZF_FILIAL := xFilial("SZF")
			//SZF->ZF_DALTER   := DATE()
			SZF->(MsUnlock())

			//GRID EQUIPAMENTO NOVO
			aCampos := oMdlNovo:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlNovo:Length()
				oMdlNovo:GoLine(nI)
				If !Empty( oMdlNovo:GetValue("ZG_MODALID"));
						.AND. !Empty(oMdlNovo:GetValue("ZG_CURVA"));
						.AND. !Empty(oMdlNovo:GetValue("ZG_VALOR") )
					If oMdlNovo:IsDeleted()
						If !oMdlNovo:IsInserted()

							SZG->( DbGoTo( oMdlNovo:GetDataId(nI) ) )
							Reclock("SZG",.F.)
							SZG->(DbDelete())
							SZG->(MsUnlock())

							oMdlSemi:GoLine(1)

						EndIf
					Else
						oMdlSemi:GoLine(1)
						If oMdlNovo:IsInserted() .Or. oMdlNovo:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							SZG->( DbGoTo( oMdlNovo:GetDataId(nI) ) )
						EndIf

						Reclock("SZG", lNew )
						For nPos := 1 To nTotCampos
							SZG->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlNovo:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						SZG->ZG_FILIAL  := xFilial("SZG")
						SZG->ZG_TIPO    := "1"
						SZG->ZG_NUMERO  := SZF->ZF_NUMERO
						SZG->(MsUnlock())
						lRet := .T.
					EndIf
				EndIf
			Next nI

			//GRID EQUIPAMENTO SEMI-NOVO
			aCampos := oMdlSemi:GetStruct():GetFields()
			nTotCampos := Len(aCampos)
			For nI := 1 To oMdlSemi:Length()
				oMdlSemi:GoLine(nI)
				If !Empty( oMdlSemi:GetValue("ZG_MODALID"));
						.AND. !Empty(oMdlSemi:GetValue("ZG_CURVA"));
						.AND. !Empty(oMdlSemi:GetValue("ZG_NUMSERI") )
					If oMdlSemi:IsDeleted()
						If !oMdlSemi:IsInserted()

							SZG->( DbGoTo( oMdlSemi:GetDataId(nI) ) )
							Reclock("SZG",.F.)
							SZG->(DbDelete())
							SZG->(MsUnlock())

							oMdlNovo:GoLine(1)

						EndIf
					Else
						oMdlNovo:GoLine(1)
						If oMdlSemi:IsInserted() .Or. oMdlSemi:GetDataId(nI) == 0
							lNew := .T.
						Else
							lNew := .F.
							SZG->( DbGoTo( oMdlSemi:GetDataId(nI) ) )
						EndIf

						Reclock("SZG", lNew )
						For nPos := 1 To nTotCampos
							SZG->( FieldPut( FieldPos( aCampos[nPos,MODEL_FIELD_IDFIELD] ), oMdlSemi:GetValue(aCampos[nPos,MODEL_FIELD_IDFIELD]) ) )
						Next nPos
						SZG->ZG_FILIAL  := xFilial("SZG")
						SZG->ZG_TIPO    := "2"
						SZG->ZG_NUMERO  := SZF->ZF_NUMERO
						SZG->(MsUnlock())
					EndIf
					lRet := .T.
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
		If SZF->( DbSeek( xFilial("SZF")+oMdlCab:GetValue("ZF_NUMERO")) )

			cQryDel := GetNextAlias()

			BeginSQL Alias cQryDel

				SELECT SZG.R_E_C_N_O_ SZGRECNO
				FROM %Table:SZG% SZG
				WHERE ZG_FILIAL = %xFilial:SZG%
				AND ZG_NUMERO = %Exp:SZF->ZF_NUMERO%
				AND SZG.%NotDel%
			EndSQL

			Begin Transaction

				While (cQryDel)->(!EOF())

					SZG->( DbGoTo( (cQryDel)->SZGRECNO ) )

					Reclock("SZG", .F.)
					SZG->( DbDelete() )
					SZG->( MsUnlock() )

					(cQryDel)->(DbSkip())
				End

				(cQryDel)->( DbCloseArea() )

				Reclock("SZF",.F.)
				SZF->( DbDelete() )
				SZF->( MsUnlock() )

			End Transaction
		EndIf

	EndIf



	Return(lRet)

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | A018POS  | Autor | Samuel Schneider    | Data /02/2018      ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Apos confimar cadastro	           						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA018()                                                 ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/

Static Function A018POS( oModel )
	Local lRet       := .T.
	Local oModelSZF  := oModel:GetModel('SZFMASTER')
	Local oModelGrid := oModel:GetModel("SZFCONTDET")
	Local nOpc       := oModel:GetOperation()
	Local cChave     := oModelSZF:GetValue('ZF_NUMERO')+oModelSZF:GetValue('ZF_ESTADO')

	FWSaveRows()

	If nOpc == MODEL_OPERATION_DELETE
		dbSelectArea('ZE2')
		dbSetOrder(1)
		If (ZE2->(dbSeek(xFilial('ZE2')+cChave)))
			Help( , ,"SULA018", ,"Registro já vinculado ao cadastro de Maquinas x Exames x Consumiveis.",1,0,,,,,,{ "Ação não permitida" })
			lRet := .F.
		EndIf
	ElseIf nOpc == MODEL_OPERATION_INSERT
		dbSelectArea("SZF")
		dbSetOrder(1)
		If (SZF->(dbSeek(xFilial('SZF')+cChave)))
			Help( , ,"SULA018", ,"Registro já cadastrado",1,0,,,,,,{ "Ação não permitida" })
			lRet := .F.
		EndIf
	EndIf

	FWRestRows()

	Return(lRet)

