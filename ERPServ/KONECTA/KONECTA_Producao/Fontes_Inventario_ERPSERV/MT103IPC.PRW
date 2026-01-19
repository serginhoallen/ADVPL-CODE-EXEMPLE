/*
 *****************************************************************************************
 Fonte       : MT103IPC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 23/10/2024
 Descricao   : Desenvolvimento inicial.
               Atualiza campos customizados no Documento de Entrada - após a carga de 
               dados do pedido de compras.
  *****************************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT103IPC
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 23/10/2024
/*/
user function MT103IPC()
   local nPosIsoco as numeric
   local nItem     as numeric

   nItem     := paramIXB[1]
   nPosIsoco := aScan(aHeader, {|x| allTrim(x[2]) == "D1_XISOCO"})

   aCols[nItem, nPosIsoco] := SC7->C7_XISOCO   
return
