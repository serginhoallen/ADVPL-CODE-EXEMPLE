#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ	GTESX701	บAutor	ณDario Jr		บ Data ณ	24/07/20	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	GRUPO TOLOTTI-ESTOQUE-DICIONARIO DE GATILHOS-01				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES DIVERSAS PARA O DICIONมRIO DE GATILHOS				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGAEST											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ	01 - CADASTRO PRODUTO - CAMPO B1_ZCODFAM					บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	GTESX701(cRotina,xVar01)
//	Variแveis locais para acessar o modelo ativo (MVC)
Local lRet		:=	.T.
Local oModel    :=	FWModelActive()
Local cDesc		:=	""
DO CASE
	CASE	cRotina = "CODIGO PRODUTO"
		Do Case
			Case	xVar01 = "B1_COD"
				//////////////////////////////////////////////////////////////////////////////////////
				////////////////	01 - CODIGO DO PRODUTO - CAMPO B1_COD		//////////////////////
				//////////////////////////////////////////////////////////////////////////////////////
				//	FUNวรO QUE EFETUA UM GATILHO A PARTIR DO CAMPO B1_ZCODFAM,						//
				//	PARA O CAMPO B1_COD.															//
				//																					//
				//	01 - EFETUA CHAMADA DA FUNวรO U_ProdFam(_cGrupo, _cFam)							//
				//		QUE RETORNA O PRำXIMO NฺMERO DE CำDIGO DE PRODUTO DE MESMO GRUPO E FAMอLIA	//
				//////////////////////////////////////////////////////////////////////////////////////
				Private cCdGrupo	:=	oModel:GetValue('SB1MASTER','B1_GRUPO')
				Private cCdFami		:=	oModel:GetValue('SB1MASTER','B1_ZCODFAM')
				cDesc		:=	U_ProdFam(cCdGrupo, cCdFami)
				oModel:SetValue('SB1MASTER','B1_COD',cDesc)
				Return(.T.)
		EndCase
EndCase

RETURN()		