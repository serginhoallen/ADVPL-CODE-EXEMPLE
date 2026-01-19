/*
 *****************************************************************************************
 Fonte       : MT161CPO.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 22/10/2024
 Descricao   : Desenvolvimento inicial.
               Permite incluir campos customizados nas grids de "Produtos" e 
               "Item da Proposta"
  *****************************************************************************************
*/

#include "totvs.ch"

/*/{Protheus.doc} MT161CPO
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 22/10/2024
/*/
user function MT161CPO()
   local aReturn   as array
   local aArea     as array
   local aAreaSC8  as array
   local aProposta as array
   local aItems    as array
   local aNewField as array
   local nX        as numeric
   local nY        as numeric
   local nZ        as numeric
   local cKey      as character

   aReturn   = {}
   aArea     := fwGetArea()
   aAreaSC8  := SC8->(fwGetArea())
   aProposta := paramIXB[1]
   aItems    := paramIXB[2]
   aNewField := {"C8_XISOCO"}   // caso desejar campos diferentes entre itens e proposta, separar o array
   nX        := 0
   nY        := 0
   nZ        := 0
   cKey      := ""

   // adicionar campo na proposta
   for nX := 1 to len(aProposta)
      for nY := 1 to len(aProposta[nX])
         for nZ := 1 to len(aProposta[nX][nY][2])
            cKey := ""
            
            if (len(aProposta[nX][nY][1]) > 0)  // se tem array com a proposta
               cKey += SC8->C8_FILIAL + SC8->C8_NUM
               cKey += aProposta[nX][nY][1][1] + aProposta[nX][nY][1][2] + aProposta[nX][nY][2][nZ][2] + aProposta[nX][nY][2][nZ][12]

               aadd(aProposta[nX][nY][2][nZ], posicione("SC8", 1, cKey, "C8_XISOCO"))
            else
               aadd(aProposta[nX][nY][2][nZ], 0)
            endIf
         next nZ      
      next nY
   next nX

   // adicionar campo no produto
   for nX := 1 to len(aItems)
      cKey := ""
      cKey += SC8->C8_FILIAL + SC8->C8_NUM
      cKey += aItems[nX][10] + aItems[nX][11] + aItems[nX][12] + aItems[nX][13]

      aadd(aItems[nX], posicione("SC8", 1, cKey, "C8_XISOCO"))
   next nX

   aadd(aReturn, aProposta)
   aadd(aReturn, aNewField)
   aadd(aReturn, aItems)
   aadd(aReturn, aNewField)

   fwRestArea(aAreaSC8)
   fwRestArea(aArea)

return (aReturn)
