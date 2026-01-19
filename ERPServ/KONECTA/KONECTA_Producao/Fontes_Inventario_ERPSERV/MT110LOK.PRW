/*
 *******************************************************************************
 Fonte       : MT110LOK.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 01/11/2024
 Descrição   : Responsável pela validação de cada linha da GetDados da 
               Solicitação de Compras.
               Utilizado para replicar o campo Justificativa e Isoco do 
               primeiro item para os próximos itens inseridos.

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT110LOK
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 01/11/2024
@return logical, .t., .f.
/*/
user function MT110LOK()
   local lReturn    as logical
   local nPosJustif as numeric
   local nPosIsoco  as numeric

   lReturn    := .t.
   nPosJustif := aScan(aHeader, {|x| alltrim(x[2]) == "C1_XJUSTIF"})
   nPosIsoco  := aScan(aHeader, {|x| alltrim(x[2]) == "C1_XISOCO"})

   if (n > 1)
      aCols[n][nPosJustif] := aCols[1][nPosJustif]
      aCols[n][nPosIsoco]  := aCols[1][nPosIsoco]
   endIf

return (lReturn)
