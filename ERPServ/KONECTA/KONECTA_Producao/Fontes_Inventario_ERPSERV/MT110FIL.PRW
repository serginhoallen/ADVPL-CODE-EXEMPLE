/*
 **********************************************************************************
 Fonte       : MT110FIL.prw
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 26/12/2024
 Descrição   : Ponto de Entrada para filtro inicial da Solicitacao Compra MATA110
               Caso o usuário logado for um aprovar, vai filtrar o campo C1_XUSRAPR
               senão filtra as solicitações de quem digitou. Caso o usuário for
               do depto Compras então não realizará filtro.
 **********************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT110FIL
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 26/12/2024
@return character, filtro do usuario
/*/
user function MT110FIL()
   local cFilter    as character
   local cESUsrApSo as character
   local cESUsrComp as character

   cESUsrApSo := getMV("ES_USRAPSO", .f., "")
   cESUsrComp := getMV("ES_USRCOMP", .f., "")
   cFilter    := ""

   if (!(__cUserID $ cESUsrComp))
      cFilter := "C1_XSOL == '" + __cUserID + "' "
   
      if (__cUserID $ cESUsrApSo)
         cFilter := "C1_XUSRAPR == '" + __cUserID + "' "
      endIf
   endIf
return (cFilter)
