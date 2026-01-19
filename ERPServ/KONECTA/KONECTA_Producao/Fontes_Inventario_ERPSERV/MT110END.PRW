/*
 *******************************************************************************
 Fonte       : MT110END.PRW
 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 28/11/2024
 Descrição   : Validação do usuário apó execução de ações em botões da 
               Solicitação de Compra. Gravar a data da ação ocorrida.
 Ticket      : #36951
 *******************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MT110END
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 28/11/2024
/*/
user function MT110END()
   local cNumSolic as character
   local nOption   as numeric
   local aArea     as array
   local aAreaSC1  as array

   aArea     := fwGetArea()
   aAreaSC1  := SC1->(fwGetArea())

   cNumSolic := paramIXB[1]
   nOption   := paramIXB[2]

   SC1->(recLock("SC1", .f.))
      SC1->C1_XDTAPRO := date()
   SC1->(msUnlock())

   fwRestArea(aAreaSC1)
   fwRestArea(aArea)
return
