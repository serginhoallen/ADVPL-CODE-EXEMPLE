#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} LMBRNVWF
    Reenviar workflow de pedido de compras para nível pendente
@type function
@version  1.0
@author leonardo.magalhaes
@since 25/10/2022
/*/
User Function LMBRNVWF()
	ExecBlock("WFW120P", .F., .F., xFilial("SC7") + SC7->C7_NUM)
Return Nil
