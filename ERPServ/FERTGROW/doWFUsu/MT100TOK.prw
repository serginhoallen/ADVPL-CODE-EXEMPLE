#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT100TOK
(Ponto de entrada gravação do documento de entrada)
@author ERPSERV
@since 02/2025
@version 1.0
@return
@example

@see (links_or_references)
/*/
user function MT100TOK()

	Local lRet := .T.
	Local aArea := GetArea()

	doWFUsu()

	RestArea(aArea)

return lRet
