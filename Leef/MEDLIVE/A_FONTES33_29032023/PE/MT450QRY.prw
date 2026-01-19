#include "protheus.ch"

/*/{Protheus.doc} MT450QRY
Ponto de entrada para manipular a Query de liberações dos Pedidos de Venda.
@type function
@version 
@author Carlos Galimberti
@since 09/11/2020
@return return_type, return_description
/*/
User Function MT450QRY
	if SuperGetMV("MV_SPARK",.F.)  // avaliar relevancia

		u_pe_MT450QRY() // Job de liberação de estoques.
	endif
Return ParamIXB[1]
