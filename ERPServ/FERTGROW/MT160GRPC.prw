/*
 *******************************************************************************
 Fonte       : MT160GRPC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : Sérgio Simoes
 Criado em   : 30/12/2025
 Descrição   : Ponto de entrada disponibilizado para gravação de valores e 
               campos específicos do Pedido de Compra (SC7) vindos da Cotação.
               
 Tipo        : 
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"

user function MT160GRPC()
   local aArea     as array
   local aVencedor as array
   local aSC8      as array

   aArea           := fwGetArea()
   aVencedor       := paramIXB[1]
   aSC8            := paramIXB[2]

   if (fieldPos("C7_XPRIORI ") > 0, SC7->C7_XPRIORI  := SC1->C1_XPRIORI, nil)

   fwRestArea(aArea)
return
