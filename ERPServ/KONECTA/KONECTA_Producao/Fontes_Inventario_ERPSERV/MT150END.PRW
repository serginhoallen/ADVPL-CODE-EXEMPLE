/*
 *******************************************************************************
 Fonte       : MT150END.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 29/10/2024
 Descrição   : Complementa a atualização manual das cotações de compra.
               Desenvolvido para gravar a forma de pagamento na cotação.

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"

/*/{Protheus.doc} MT150END
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 29/10/2024
/*/
user function MT150END()
   local aArea    as array
   local aAreaSC8 as array
   local cC8Key   as character
   local nOption  as numeric

   aArea    := fwGetArea()
   aAreaSC8 := SC8->(fwGetArea())
   cC8Key   := SC8->C8_FILIAL + SC8->C8_NUM + SC8->C8_FORNECE + SC8->C8_LOJA
   nOption  := paramIXB[1]

   if ((nOption # 5) .and. (!empty(__cFPgto)))  //5=exclusao
      SC8->(dbSetOrder(1))
      SC8->(msSeek(cC8Key))

      while ((!SC8->(eof())) .and. (SC8->C8_FILIAL + SC8->C8_NUM + SC8->C8_FORNECE + SC8->C8_LOJA == cC8Key))
         if (SC8->C8_XFPGTO # __cFPgto)
            recLock("SC8", .f.)
               SC8->C8_XFPGTO := __cFPgto
            SC8->(msUnlock())
         endIf

         SC8->(dbSkip())
      endDo
   endIf

   __cFPgto := space(tamSX3("C8_XFPGTO")[1])

   fwRestArea(aAreaSC8)
   fwRestArea(aArea)
return
