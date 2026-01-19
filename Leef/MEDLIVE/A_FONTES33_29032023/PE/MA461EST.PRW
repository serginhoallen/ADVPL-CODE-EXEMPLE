#include "protheus.ch"
/*/{Protheus.doc} MA461EST
P.E. para validar se podera proceder com o estorno do pedido liberado
@type function
@version 
@author Carlos Galimberti
@since 06/10/2020
@return return_type, return_description
/*/
User Function MA461EST()
	if SuperGetMV("MV_SPARK",.F.)

		lRet := u_pe_ma461est(.F.)

	endif

Return lRet
