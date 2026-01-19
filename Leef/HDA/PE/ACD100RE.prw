#include 'totvs.ch'

/*/{Protheus.doc} ACD100RE
Ponto de Entrada na função ACDA100Re - Rotina de impressão das ordens de separação.
O ponto de entrada permite substituir a impressão padrão por um relatório personalizado desenvolvido pelo cliente.
@type function
@author Bruno Silva
@since 06/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function ACD100RE()
Local _cFuncao := "FB601ACD"
//alert("ACD100RE")
Return _cFuncao