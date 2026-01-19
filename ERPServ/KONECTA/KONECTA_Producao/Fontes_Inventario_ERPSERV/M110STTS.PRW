/*
 *****************************************************************************************
 Fonte       : M110STTS.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 21/12/2024
 Descricao   : Inclusão de interface após gravar a solicitação (MATA110)
               
 *****************************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} M110STTS
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 21/12/2024
/*/
user function M110STTS()
   local cC1Num     as character
   local nOperation as numeric
   local aArea      as array
   local aAreaSC1   as array

   cC1Num     := paramIXB[1]
   nOperation := paramIXB[2]
   aArea      := fwGetArea()
   aAreaSC1   := SC1->(fwGetArea())

   U_ECOM0004(fwXFilial("SC1"), cC1Num, nOperation)

   fwRestArea(aAreaSC1)
   fwRestArea(aArea)
return
