#include 'totvs.ch'

/*/{Protheus.doc} ACDVCB8
LOCALIZAÇÃO: FUNCTION - GravaCB8() - Responsável pela expedição atualizada dos dados da ordem de separação.
EM QUE PONTO: No início da condição, permite validar e manipular os itens da separação.
@type function
@author Bruno Silva
@since 30/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function ACDVCB8()

	Local nQtde    := Paramixb[1]
	Local cArm     := Paramixb[2]
	Local cEnd     := Paramixb[3]
	Local cProd    := Paramixb[4]
	Local cLote    := Paramixb[5]
	Local cSLote   := Paramixb[6]
	Local cLoteNew := Paramixb[7]
	Local cSLoteNew:= Paramixb[8]
	Local cNumSer  := Paramixb[9]
	Local cCodCB0  := Paramixb[10]
	Local lRet     := .T.
/*
	dbSelectArea("SB8") 
	SB8->(dbSetOrder(2))
	If SB8->(dbSeek(xFilial("SB8") + cSLote + cLote)) .And.  SB8->B8_EMPENHO == 0		
		RecLock("SB8",.F.)
		SB8->B8_EMPENHO := 0		
		MsUnlock()
	EndIf	
*/	
Return lRet