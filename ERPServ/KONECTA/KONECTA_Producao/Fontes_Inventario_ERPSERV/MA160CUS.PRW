/*
 *****************************************************************************************
 Fonte       : ECOM0004.PRW
 Tipo        : Programa
 Criado por  : William Campana
 Criado em   : 26/12/2024
 Descricao   : Substitui o cálculo do custo de entrada
 *****************************************************************************************
*/

#include "totvs.ch"

/*/{Protheus.doc} MA160CUS
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 26/12/2024
@return numeric, valor 
/*/
user function MA160CUS()
   local nReturn as numeric

   nReturn := SC8->C8_TOTAL

return (nReturn)
