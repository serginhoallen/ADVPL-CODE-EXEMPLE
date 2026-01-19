/*
 *******************************************************************************
 Fonte       : GTL2TGRT.PRW
 Tipo        : Função
 Criado por  : william.campana (ERPServ)
 Criado em   : 28/08/2024
 Chamado     : #35430
 Descrição   : Desenvolvimento inicial. 
               Função que será disparada no gatilho LR_PRODUTO para atualização
               do local do estoque e do armazem na tabela SLR.

 Alterado por: 
 Alterado em : 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} GTL2TGRT
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 28/08/2024
@param cLRProdut, character, código do produto que retornará para o gatilho
@return character, codigo do produto passado como parâmetro
/*/
user function GTL2TGRT(cLRProdut as character)
   local cLRLocal    as character
   local cLREnder    as character
   local nPosLRLocal as numeric
   local nPosLREnder as numeric
   local lTrocaLoc   as logical

   lTrocaLoc   := getMV("LJ7041ATIV", .f., .f.)
   nPosLRLocal := aScan(aHeaderDet, {|x| upper(trim(x[2])) == "LR_LOCAL"})
   nPosLREnder := aScan(aHeaderDet, {|x| upper(trim(x[2])) == "LR_LOCALIZ"})
   cLRLocal    := aColsDet[n][nPosLRLocal]

   if (lTrocaLoc)
      cLRLocal := allTrim(getMV("LJ7041LOCA", .f., cLRLocal))
      cLREnder := allTrim(getMV("LJ7041ENDE", .f., "LOJA INTERNA"))

      if (len(aColsDet) >= n)
         aColsDet[n][nPosLRLocal] := cLRLocal 
         aColsDet[n][nPosLREnder] := cLREnder 
      endIf
   endIf
return (cLRProdut)
