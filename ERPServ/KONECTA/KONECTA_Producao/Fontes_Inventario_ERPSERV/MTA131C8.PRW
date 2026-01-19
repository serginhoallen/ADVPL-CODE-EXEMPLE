/*
 *****************************************************************************************
 Fonte       : MTA131C8.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 22/10/2024
 Descricao   : Desenvolvimento inicial.
               Acrescentar informações na geração da cotação.
  *****************************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MTA131C8
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 22/10/2024
/*/
user function MTA131C8()
   local oModel as object

   oModel := paramIXB[1]

   oModel:loadValue("C8_XISOCO", SC1->C1_XISOCO)
return

