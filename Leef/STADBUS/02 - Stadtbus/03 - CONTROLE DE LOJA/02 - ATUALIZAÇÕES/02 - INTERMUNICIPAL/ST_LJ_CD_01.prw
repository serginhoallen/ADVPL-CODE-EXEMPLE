#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

USER FUNCTION	STLJCD01()

Local	oBrowse	:= Nil
Private	aRotina	:= MenuDef()

oBrowse	:=	FWMBrowse():New()
oBrowse:SetAlias("SZ3")							//Seleciona o Alias que estamos trabalhando.
oBrowse:SetDescription("CADASTRO DE LINHAS")	// "Descrição"
//	Definição da Legenda
oBrowse:AddLegend("Z3_STATUS = '1'","GREEN"	,"Linha Ativa"	)
oBrowse:AddLegend("Z3_STATUS = '2'","RED"	,"Linha Inativa"	)
// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()


RETURN
//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@type Function
@author Dario Borges
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina       := {}

ADD OPTION aRotina TITLE "Pesquisar"	ACTION 'AxPesqui'       	 	OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE "Visualizar"	ACTION 'VIEWDEF.ST_LJ_CD_01' 	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE "Incluir"		ACTION 'VIEWDEF.ST_LJ_CD_01' 	OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE "Alterar"		ACTION 'VIEWDEF.ST_LJ_CD_01' 	OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE "Excluir"		ACTION 'VIEWDEF.ST_LJ_CD_01' 	OPERATION 5  ACCESS 0 //"Excluir" 

Return aRotina
//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Dario Borges

@since 17/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef()

/*
Local oView
Local oModel := ModelDef()
Local oStr1:= FWFormStruct(2, 'SZ3')
Local oStr2:= FWFormStruct(2, 'SZN')
Local oStr3:= FWFormStruct(2, 'SZO')
Local oStr4:= FWFormStruct(2, 'SZP')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('FORM1' , oStr1,'FIELD1' )
oView:AddGrid('FORM3' , oStr2,'GRID1')
oView:AddGrid('FORM5' , oStr3,'GRID2')
oView:AddGrid('FORM7' , oStr4,'GRID3')    
oView:CreateHorizontalBox( 'BOXFORM1', 24)
oView:CreateHorizontalBox( 'BOXFORM3', 24)
oView:CreateHorizontalBox( 'BOXFORM5', 25)
oView:CreateHorizontalBox( 'BOXFORM7', 27)
oView:SetOwnerView('FORM7','BOXFORM7')
oView:SetOwnerView('FORM5','BOXFORM5')
oView:SetOwnerView('FORM3','BOXFORM3')
oView:SetOwnerView('FORM1','BOXFORM1')
*/
 
Local oStr1:= Nil
Local oStr2:= Nil
Local oStr3:= Nil
Local oStr4:= FWFormStruct(2, 'SZ3')
Local oStr5:= Nil
Local oStr6:= Nil
Local oStr7:= Nil
Local oStr8:= FWFormStruct(2, 'SZO')
Local oStr9:= FWFormStruct(2, 'SZN')
Local oStr10:= FWFormStruct(2, 'SZQ')
Local oStr11:= FWFormStruct(2, 'SZP')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('FORM1' , oStr4,'FIELD1' )
oView:AddGrid('FORM5' , oStr8,'GRID2')
oView:AddGrid('FORM7' , oStr9,'GRID1')
oView:AddGrid('FORM9' , oStr10,'GRID4')
oView:AddGrid('FORM11' , oStr11,'GRID3')    
oView:CreateHorizontalBox( 'BOXFORM1', 32)
oView:CreateHorizontalBox( 'BOX3', 34)
oView:CreateHorizontalBox( 'BOX4', 34)
oView:CreateVerticalBox( 'BOXFORM5', 50, 'BOX3')
oView:CreateVerticalBox( 'BOXFORM7', 50, 'BOX3')
oView:SetOwnerView('FORM7','BOXFORM7')
oView:CreateVerticalBox( 'BOXFORM11', 50, 'BOX4')
oView:SetOwnerView('FORM11','BOXFORM11')
oView:CreateVerticalBox( 'BOXFORM9', 50, 'BOX4')
oView:SetOwnerView('FORM9','BOXFORM9')
oView:SetOwnerView('FORM5','BOXFORM5')
oView:SetOwnerView('FORM1','BOXFORM1')
oView:EnableTitleView('FORM9' , 'Escalas da Linha' ) 
oView:EnableTitleView('FORM11' , 'Horários da Linha' ) 
oView:EnableTitleView('FORM5' , 'Rotas da Linha' ) 
oView:EnableTitleView('FORM7' , 'Seções da Linha' ) 
oView:EnableTitleView('FORM1' , 'Linha' )
oView:SetUseCursor(.T.) 

Return oView

//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Dario Borges

@since 17/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SZ3')
Local oStr2:= FWFormStruct(1,'SZN')
Local oStr3:= FWFormStruct(1,'SZO')
Local oStr4:= FWFormStruct(1,'SZP')
Local oStr5:= FWFormStruct(1,'SZQ')

oModel := MPFormModel():New('ModelName')
oModel:SetDescription('Model_SZ3')
oStr1:RemoveField( 'Z3_HORARIO' )
oModel:addFields('FIELD1',,oStr1)
oModel:SetPrimaryKey({ 'Z3_FILIAL', 'Z3_COD', 'Z3_SENTIDO' })
oModel:addGrid('GRID1','FIELD1',oStr2,;
							{|oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue|;
							linePreGrid(oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue)})
oModel:addGrid('GRID2','FIELD1',oStr3,;
							{|oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue|;
							linePreGrid(oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue)})
oModel:addGrid('GRID3','FIELD1',oStr4,;
							{|oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue|;
							linePreGrid(oGridModel,nLine,cAction,cIDField,xValue,xCurrentValue)})
oModel:addGrid('GRID4','FIELD1',oStr5)
oModel:SetRelation('GRID4', { { 'ZQ_FILIAL', 'Z3_FILIAL' } }, SZQ->(IndexKey(1)) )
oModel:SetRelation('GRID3', { { 'ZP_FILIAL', 'Z3_FILIAL' }, { 'ZP_LINHA', 'Z3_COD' }, { 'ZP_SENTIDO', 'Z3_SENTIDO' } }, SZP->(IndexKey(1)) )
oModel:SetRelation('GRID2', { { 'ZO_FILIAL', 'Z3_FILIAL' }, { 'ZO_LINHA', 'Z3_COD' }, { 'ZO_SENTIDO', 'Z3_SENTIDO' } }, SZO->(IndexKey(1)) )
oModel:SetRelation('GRID1', { { 'ZN_FILIAL', 'Z3_FILIAL' }, { 'ZN_LINHA', 'Z3_COD' }, { 'ZN_SENTIDO', 'Z3_SENTIDO' } }, SZN->(IndexKey(1)) )
oModel:getModel('FIELD1'):SetDescription('Field1_SZ3')
oModel:getModel('GRID2'):SetDescription('Grid_Rotas')
oModel:getModel('GRID1'):SetDescription('Grid_Seções')
oModel:getModel('GRID3'):SetDescription('Grid_Horarios')
oModel:getModel('GRID4'):SetDescription('Grid_Escalas')
oModel:getModel('GRID1'):SetOptional(.T.)
oModel:getModel('GRID2'):SetOptional(.T.)
oModel:getModel('GRID3'):SetOptional(.T.)
oModel:getModel('GRID4'):SetOptional(.T.)

Return oModel

//////////////////////////////////////////////////////////////////////////////
Static Function linePreGrid(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)
Local	lRet	:=	.T.   

Do Case
	Case	oGridModel:cDescription	=	"Grid_Seções"
		If	M->Z3_QTDSEC	=	0	.Or.	Empty(M->Z3_QTDSEC)
		lRet	:=	.F.
		Else
		//	Preenche campos no aCols da GRID1 (Seções da Linha)
		aCols[N,aScan(aHeader,{|x| x[2]='ZN_LINHA'})]	:=	M->Z3_COD		//	Código da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZN_DESCLIN'})]	:=	M->Z3_DESCRI	//	Descrição da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZN_SENTIDO'})]	:=	M->Z3_SENTIDO	//	Identificação do Sentido da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZN_SEQUENC'})]	:=	StrZero(N,3)	//	Sequencial do cadastro
		EndIf
	Case	oGridModel:cDescription	=	"Grid_Rotas"
		//	Preenche campos no aCols da GRID1 (Seções da Linha)
		aCols[N,aScan(aHeader,{|x| x[2]='ZO_LINHA'})]	:=	M->Z3_COD		//	Código da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZO_DESCLIN'})]	:=	M->Z3_DESCRI	//	Descrição da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZO_SENTIDO'})]	:=	M->Z3_SENTIDO	//	Identificação do Sentido da Linha
	Case	oGridModel:cDescription	=	"Grid_Horarios"
		//	Preenche campos no aCols da GRID1 (Seções da Linha)
		aCols[N,aScan(aHeader,{|x| x[2]='ZP_LINHA'})]	:=	M->Z3_COD		//	Código da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZP_DESCLIN'})]	:=	M->Z3_DESCRI	//	Descrição da Linha
		aCols[N,aScan(aHeader,{|x| x[2]='ZP_SENTIDO'})]	:=	M->Z3_SENTIDO	//	Identificação do Sentido da Linha
End	Case
Return	lRet
