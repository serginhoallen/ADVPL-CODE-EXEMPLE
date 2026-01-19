#Include	"Protheus.ch"
#Include	"FWMVCDef.ch"
#Include	"TopConn.ch"
#Include	"rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ	STCGCD01	บAutor	ณDario Jr		บ Data ณ	18/12/14	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-CONTABILIDADE GERENCIAL-CADASTROS-01				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES DIVERSAS DE CADASTROS DO MำDULO CONTABILIDADE 		บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGACTB											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ	01 - MENU:													บฑฑ
ฑฑบ			ณ	ATUALIZAวีES -> PERSONALIZAวีES -> REGRAS ARQUIVO TXT		บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER	FUNCTION	STCGCD01()
Local	oBrowse	:=	Nil
Private	aRotina	:=	MenuDef()

oBrowse	:=	FWMBrowse():New()
oBrowse:SetAlias("SZR")							//	Seleciona o Alias que estamos trabalhando.
oBrowse:SetDescription("REGRAS ARQ. TXT")		//	Descri็ใo
//	Defini็ใo da Legenda
oBrowse:AddLegend("ZR_STATUS = '1'","GREEN"	,"Regra Ativa")
oBrowse:AddLegend("ZR_STATUS = '2'","RED"	,"Regra Inativa")
// Remove os bot๕es de navega็ใo na edi็ใo ou visualiza็ใo do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()

RETURN
//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author Dario Borges
@since 17/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static	Function	MenuDef()
Local	aRotina		:=	{}

ADD	OPTION	aRotina	TITLE	"Pesquisar"		ACTION	'AxPesqui'				OPERATION	1	ACCESS	0	//	"Pesquisar"
ADD	OPTION	aRotina	TITLE	"Visualizar"	ACTION	'VIEWDEF.ST_CG_CD_01'	OPERATION	2	ACCESS	0	//	"Visualizar"
ADD	OPTION	aRotina	TITLE	"Incluir"		ACTION	'VIEWDEF.ST_CG_CD_01'	OPERATION	3	ACCESS	0	//	"Incluir"
ADD	OPTION	aRotina	TITLE	"Alterar"		ACTION	'VIEWDEF.ST_CG_CD_01'	OPERATION	4	ACCESS	0	//	"Alterar"
ADD	OPTION	aRotina	TITLE	"Excluir"		ACTION	'VIEWDEF.ST_CG_CD_01'	OPERATION	5	ACCESS	0	//	"Excluir" 

Return	aRotina
//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Defini็ใo do interface
@author Dario Borges
@since 17/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static	Function	ViewDef()
Local	oView
Local	oModel	:=	ModelDef()
Local	oStr1	:=	Nil
Local	oStr2	:=	FWFormStruct(2,'SZR')

oView	:=	FWFormView():New()
oView:SetModel(oModel)
oView:SetUseCursor(.T.)
oView:AddField('FORM1',oStr2,'FIELD1') 
oView:CreateHorizontalBox('BOXFORM1',100)
oView:SetOwnerView('FORM1','BOXFORM1')

Return	oView
//////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Defini็ใo do modelo de Dados
@author Dario Borges
@since 17/12/2014
@version 1.0
*/
//-------------------------------------------------------------------
Static	Function	ModelDef()
Local	oModel
Local	oStr1	:=	FWFormStruct(1,'SZR') 
Local	oStr2	:=	Nil
Local	oStr3	:=	Nil

 
Local oStr4:= Nil
 
Local oStr5:= Nil
oModel	:=	MPFormModel():New('ModelName')
oStr1:SetProperty('ZR_CODIGO',MODEL_FIELD_KEY,.T.)
oStr1:SetProperty('ZR_ITEM',MODEL_FIELD_KEY,.T.)
oModel:addFields('FIELD1',,oStr1)
oModel:SetPrimaryKey({'ZR_FILIAL','ZR_CODIGO','ZR_ITEM'})
oModel:getModel('FIELD1'):SetDescription('ARQSZR')

Return	oModel
//////////////////////////////////////////////////////////////////////////////