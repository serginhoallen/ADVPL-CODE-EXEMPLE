#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A410EXC

Valida se há Numeros de série associados.

@type function
@author Rafael Scheibler
@since 22/09/2021
@version P12.1.25

@return null
/*/

User Function A410EXC()

Local lRet := .t.

    DBSelectArea("ZZS")
    DBSetOrder(2) //ZZS_FILIAL+ZZS_PEDIDO
    IF DbSeek(xFilial("ZZS")+M->C5_NUM)
        lRet := .f.
        MsgAlert("Remova todos os números de série dos itens do Pedido de Vendas", "AVISO - BLOQUEIO DE EXCLUSÃO")
    ENDIF

Return lRet
