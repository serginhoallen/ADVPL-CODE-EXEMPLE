/*
 *****************************************************************************************
 Fonte       : MT120ISC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 22/10/2024
 Descricao   : Desenvolvimento inicial.
               Manipulação do aCols do Pedido de Compra
  *****************************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MT120ISC
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 22/10/2024
/*/
user function MT120ISC()
   local nPosIsoco  as numeric
   local nPosJustif as numeric

   nPosIsoco            := aScan(aHeader, {|x| allTrim(x[2]) == "C7_XISOCO"})
   nPosJustif           := aScan(aHeader, {|x| allTrim(x[2]) == "C7_XJUSTIF"})

   aCols[n, nPosIsoco]  := SC1->C1_XISOCO
   aCols[n, nPosJustif] := SC1->C1_XJUSTIF
return
