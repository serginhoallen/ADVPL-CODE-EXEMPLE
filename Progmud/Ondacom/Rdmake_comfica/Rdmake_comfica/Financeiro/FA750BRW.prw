#INCLUDE "TOTVS.CH"
/*/{Protheus.doc} FA750BRW
Criar botões no aRotina contas a pagar
@type     function
@author      Henrique Martins
@since       2025.04.01
/*/
User Function FA750BRW()
Local aBot    := {} as array
aAdd( aBot,    { "Alteração Em Lote *"    ,  "U_CFFINA01('SE2')"    , 0 , 6})
Return(aBot)
