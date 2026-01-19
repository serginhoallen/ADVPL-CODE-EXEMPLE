#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} CT030BUT
Superintendentes x C.Custo
@author Mauricio de Barros
@since 10/08/2021
@version 1.0
/*/
//-------------------------------------------------------------------
User Function CT030BUT

Local aRotina := AClone(PARAMIXB) as array
AAdd( aRotina, { OemToAnsi("Superintendente x C.Custo"),"StaticCall(CT030BUT,CT030BUT)"  ,0 , 4} ) // "Responsaveis x C. Custo"

Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} CT030BUT
Superintendentes x C.Custo
@author Mauricio de Barros
@since 10/08/2021
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CT030BUT(nOperacao)

Default nOperacao := MODEL_OPERATION_UPDATE

If FWAliasInDic("PA0")
	FWExecView( "Superintendente x C.Custo", 'CT030BUT', nOperacao, , { || .T. }, , , ) 
Else
	JurMsgError( "Dicionário de dados desatualizado, tabela PA0 não econtrada!")
EndIf

Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Superintendentes x C.Custo
@author Mauricio de Barros
@since 11/08/2021
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()

Local oModel     := NIL
Local oStructCTT := FWFormStruct( 1, "CTT", {|cCampo| J245CtCpo(cCampo)})
Local oStructPA0 := FWFormStruct( 1, "PA0" )

oModel:= MPFormModel():New( "U_CT030BUT", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "CTTMASTER", NIL, oStructCTT, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:GetModel( "CTTMASTER" ):SetDescription( "Centro de Custos" ) //"Centro de Custo"
oModel:AddGrid("PA0DETAIL", "CTTMASTER", oStructPA0)
oModel:GetModel( "PA0DETAIL" ):SetDescription( "Superintendentes" ) 
oModel:SetRelation("PA0DETAIL", {{"PA0_FILIAL","xFilial('PA0')"},{"PA0_CCUSTO","CTT_CUSTO"}}, PA0->(IndexKey(1)))
oModel:GetModel( "PA0DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "PA0DETAIL" ):SetOptional( .T. )

oStructCTT:SetProperty("*", MODEL_FIELD_WHEN, {||.F.})

oModel:GetModel("PA0DETAIL"):SetUniqueLine( {"PA0_CCUSTO","PA0_SUPER" } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Responsáveis x C.Custo

@author Mauricio de Barros
@since 25/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView      := Nil
Local oModel     := FWLoadModel( "CT030BUT" )
Local oStructCTT := FWFormStruct( 2, "CTT", {|cCampo| J245CtCpo(cCampo)})
Local oStructPA0 := FWFormStruct( 2, "PA0", {|cCampo| Alltrim(cCampo) <> "PA0_CCUSTO"} )

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("CT030BUT_CTT", oStructCTT, "CTTMASTER")
oView:AddGrid("CT030BUT_PA0" , oStructPA0, "PA0DETAIL")

oView:CreateHorizontalBox("FORMFIELD", 30)
oView:CreateHorizontalBox("FORMGRID",  70)

oView:SetOwnerView("CT030BUT_CTT", "FORMFIELD")
oView:SetOwnerView("CT030BUT_PA0", "FORMGRID")

oView:EnableTitleView("CT030BUT_PA0")

oStructPA0:RemoveField('PA0_CCCUST')
oStructPA0:RemoveField('PA0_CPART')

oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} J245CtCpo(cCampo)
Função para selecionar os campos do Model e View da tabela CTT

@param cCampo campo da estrutura.

@Return .T. para campos que ope

@author Mauricio de Barros
@since 25/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J245CtCpo(cCampo)
Local lRet     := .F.
Local cNomeCpo := AllTrim(cCampo)

If cNomeCpo $ "CTT_FILIAL|CTT_CUSTO|CTT_DESC01|CTT_DESC02|CTT_DESC03|CTT_DESC04|"+;
				"CTT_DESC05|CTT_CESCRI|CTT_DESCRI|CTT_SIGLA|CTT_DPART|CTT_EMAIL|CTT_BLOQ"
	lRet := .T.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J245Exclui(cCCusto)
Função para excluir os Responsáveis do C. Custo quando o mesmo for excluido

@Param  cCCusto Código de Centro de Custo.

@Obs Função chamada pela rotina Ctba030Del() - CTBA030.PRW

@author Mauricio de Barros
@since 25/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J245Exclui(cCCusto)

Local aArea      := GetArea()
Local cPA0_Fil   := ''

If FWAliasInDic("PA0") //Proteção para o modulo SIGACTB
	cPA0_Fil := xFilial("PA0")
	PA0->(DbSetOrder(1)) //PA0_FILIAL + PA0_CCCUST + PA0_CPART

	If PA0->(dbSeek( xFilial("PA0") + cCCusto ))
		While !PA0->(Eof()) .And. (PA0->PA0_FILIAL + PA0->PA0_CCCUST == cPA0_Fil + cCCusto )
			RecLock("PA0",.F.,.T.)
			PA0->(dbDelete())
			PA0->(MsUnlock())
			PA0->(dbSkip())
		EndDo
	EndIf
EndIf

RestArea(aArea)

Return
