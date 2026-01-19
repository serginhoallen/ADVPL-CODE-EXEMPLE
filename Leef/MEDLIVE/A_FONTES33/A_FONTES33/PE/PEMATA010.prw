#include 'protheus.ch'
#include 'parmtype.ch'
#Include "FWMVCDef.ch"
#include 'topconn.ch'

/*/{Protheus.doc} PEMATA010
//Ponto de entrada genérico Cadastr de Produtos MATA010 
@author Marcelo Alberto Lauschner
@since 21/06/2018
@version 1.0
@return xRet, Valor conforme o critério de Ponto interceptado
@Reference http://tdn.totvs.com/display/public/PROT/ADV0041_PE_MVC_MATA010_P12
@type User Function
/*/

User Function ITEM()

	Local aParam		:= PARAMIXB
	Local xRet			:= .T.
	Local oObj			:= ""
	Local cIdPonto		:= ""
	Local cIdModel		:= ""
	Local cMsg			:= ""
	Local _nCusto		:= 0
	Local _nMargem		:= 0
	Local _aAreaSM0		:= {}
	Local _aFiliais		:= {}
	Local _aArea		:= GetArea()
	Local _nPos			:= 0
	Local _nPos1		:= 0
	Local _nPos2		:= 0
	Local _i
	Local nOper			:= 0

	If aParam <> NIL
		oObj		:= aParam[1]
		cIdPonto	:= aParam[2]
		cIdModel	:= aParam[3]
		nOper 		:= oObj:GetOperation()

		If cIdPonto == "FORMPOS"
			
		ElseIf cIdPonto == "MODELCOMMITNTTS"
			
			// Efetua chamada de pontos de entrada antigos do Mata010 
			If Type("INCLUI") <> "L"
				Private	INCLUI	:= nOper == MODEL_OPERATION_INSERT
			Endif
			If Type("ALTERA") <> "L"
				Private	ALTERA	:= nOper == MODEL_OPERATION_UPDATE
			Endif

			If nOper == MODEL_OPERATION_INSERT
				ExecBlock("MT010INC",.F.,.F.)
			Endif

			If nOper == MODEL_OPERATION_UPDATE
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+M->B1_COD)
				ExecBlock("MT010ALT",.F.,.F.)
			Endif

		EndIf
	Endif

	RestArea(_aArea)

Return(xRet)


