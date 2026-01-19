/*
 *****************************************************************************************
 Fonte       : MT120ISC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 22/10/2024
 Descricao   : Desenvolvimento inicial.
               Manipulação do aCols do Pedido de Compra

 Tipo        : Alteração
 Data        : 23/01/2025
 Alterado por: William Campana
 Descrição   : Adição da gravação do campo C7_XTPRIOR               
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
   
   local nPosXPriori as numeric

   //nPosXPriori           := aScan(aHeader, {|x| allTrim(x[2]) == "C7_XPRIORI"})

   //aCols[n, nPosXPriori] := SC1->C1_XPRIORI

      nPosXPriori     := aScan(aHeader, {|x| allTrim(x[2]) == "C7_XPRIORI"})
      aCols[n, nPosXPriori] := SC1->C1_XPRIORI
  //SC1->C1_XPRIORI := SC7->C7_XPRIORI
  
return
