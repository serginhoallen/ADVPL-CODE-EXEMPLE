#include 'totvs.ch'

/*/{Protheus.doc} MT170SC1
PE executado apos a gravação de cada item da Solicitação de Compra, no processo de Solicitação por Ponto de Pedido.
@type function
@author TOTVS RS - Bruno Silva
@since 17/03/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT170SC1()
			
	SC1->C1_SURGENT := .F.
	SC1->C1_SSCURGE := "N"	

Return