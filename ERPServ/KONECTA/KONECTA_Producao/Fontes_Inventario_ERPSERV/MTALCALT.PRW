/*
 *******************************************************************************
 Fonte       : MTALCALT.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 01/11/2024
 Descrição   : Ponto de Entrada utilizado para alteração da tabela 
               SCR (Documentos com alçada) após operação de inclusão.
               

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MTALCALT
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 01/11/2024
/*/
user function MTALCALT()
   local aArea     as array
   local aAreaSC7  as array
   local aAreaSCR  as array
   local cKeySC7   as character
   local cC7Justif as character

   aArea     := fwGetArea()
   aAreaSC7  := SC7->(fwGetArea())
   aAreaSCR  := SCR->(fwGetArea())
   cKeySC7   := fwXFilial("SC7") + padr(allTrim(SCR->CR_NUM), tamSX3("C7_NUM")[1])

   dbSelectArea("SC7")
   SC7->(dbSetOrder(1))
   if (SC7->(msSeek(cKeySC7)))
      cC7Justif := SC7->C7_XJUSTIF  // recupera do primeiro item do pedido de compra a justificativa
   endIf

   // grava na SCR
   SCR->(recLock("SCR", .f.))
      SCR->CR_XJUSTIF := cC7Justif
   SCR->(msUnlock())

   fwRestArea(aAreaSCR)
   fwRestArea(aAreaSC7)
   fwRestArea(aArea)
return


