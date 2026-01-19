#Include 'Protheus.ch'
#include 'totvs.ch'

User Function MT450END
    Conout("CHAMOU O PE MT450END para o Pedido de Venda "+SC9->C9_PEDIDO )
    memowrit('MT450END'+FWTimeStamp(1)+'.TXT',"CHAMOU O PE MT450END "+SC9->C9_PEDIDO  )
    U_envPed()
Return 
