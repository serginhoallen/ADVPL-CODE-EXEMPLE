#Include 'Protheus.ch'
#include 'totvs.ch'

User Function MT450FIM
    Local cPedido := paramixb[1]
    Local xRet := .T.
    Conout("CHAMOU O PE MT450FIM para o Pedido de Venda " + cPedido )
    memowrit('MT450fim'+FWTimeStamp(1)+'.TXT',"CHAMOU O PE MT450FIM para o Pedido de Venda " + cPedido )
    If !empty(cPedido )
        U_envPed(cPedido)
    endif
return xRet
