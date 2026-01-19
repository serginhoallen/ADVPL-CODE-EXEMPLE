#include "protheus.ch"
/*/{Protheus.doc} MT460EST
Ponto de entrada acionado na rotina MATA410->MASC6AVAL na opção alteração de alteração.
@type function
@version 
@author Carlos Galimberti
@since 08/10/2020
@return logical, true = exclui o item da SC9
/*/
User Function MT460EST()
	Local lRet as logical
	if SuperGetMV("MV_SPARK",.F.)

		lRet := u_pe_MA461EST(.f.)  //integração SPK WMS
	endif
Return lRet
