#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A240WMSO
Permite passagem de Endereço para execução de serviço WMS
na rotina MATA240

@type function
@author Rafael Scheibler
@since 17/09/2019
@version P12.1.17

@return array, Endereço (SB5->B5_ENDREQ)
/*/

user function A240WMSO()

Local _aArea 	:= GETAREA()

Local cCodPro 	:= ParamIXB[1]
Local nQuant 	:= ParamIXB[2]
Local cNumSeq 	:= ParamIXB[3]

Local aRet		:= {}


DBSelectARea("SB1")
DBSetOrder(1)
DBSeek(xFilial("SB1")+cCodPro)

DBSelectArea("SB5")
DBSetOrder(1)
DBSeek(xFilial("SB5")+SB1->B1_COD)

IF SB5->B5_SERVREQ == M->D3_SERVIC

	aadd(aRet,SB5->B5_ENDREQ)

ENDIF

RestArea(_aArea)

return aRet