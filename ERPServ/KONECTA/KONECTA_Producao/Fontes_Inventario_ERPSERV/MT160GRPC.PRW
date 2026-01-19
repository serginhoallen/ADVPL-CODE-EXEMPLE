/*
 *******************************************************************************
 Fonte       : MT160GRPC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 01/11/2024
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

   if (fieldPos("C7_XJUSTIF") > 0, SC7->C7_XJUSTIF := SC1->C1_XJUSTIF, nil)

   fwRestArea(aArea)
return
