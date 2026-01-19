#include 'protheus.ch'


/*/{Protheus.doc} GCTPEDCPO
O Ponto de Entrada GCTPEDCPO é localizado na função A410Altera(), 
responsável pela alteração de pedidos de venda. Seu objetivo é 
destravar os campos do pedido de venda que o usuário necessite editar.
@type function
@author Bruno Silva - TRS
@since 12/08/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function GCTPEDCPO()
	Local aRet

//	Insere no array 'aRet' os campos que podem ser alterados no Pedido de Vendas gerado a partir dos contratos do módulo GCT.
	aRet := { { } , {"C6_QTDLIB"} }
	Aadd(aRet[1],"C5_MENNOTA")
	Aadd(aRet[1],"C5_MENPAD")

Return (aRet)
