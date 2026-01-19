/*
 *****************************************************************************************
 Fonte       : MT120FIM.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 31/10/2024
 Descricao   : Desenvolvimento inicial - Gravar a justificativa no Documento Alçada (SCR)
               Ponto de entrada executado no final da função A120PEDIDO (final da gravação
               do pedido de compra) 
  *****************************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT120FIM
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 31/10/2024
/*/
user function MT120FIM()
   local aArea      as array
   local aAreaSCR   as array
   local nOperation as numeric
   local nConfirm   as numeric
   local cC7Num     as character
   local cKey       as character

   aArea      := fwGetArea()
   aAreaSCR   := SCR->(fwGetArea())
   nOperation := paramIXB[1]
   nConfirm   := paramIXB[3]
   cC7Num     := paramIXB[2]
   cKey       := SC7->C7_FILIAL + "PC" + SC7->C7_NUM

   if ((nOperation == 3 .or. nOperation == 4) .and. (nConfirm == 1))
      dbSelectArea("SCR")
      SCR->(dbSetOrder(1))
      SCR->(msSeek(cKey))

      while (!SCR->(eof()) .and. SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM == cKey)
         if (SCR->CR_XJUSTIF # SC7->C7_XJUSTIF)
            recLock("SCR", .f.)
               SCR->CR_XJUSTIF := SC7->C7_XJUSTIF
            SCR->(msUnlock())
         endIf            

         SCR->(dbSkip())
      endDo
   endIf

   fwRestArea(aAreaSCR)
   fwRestArea(aArea)
return
