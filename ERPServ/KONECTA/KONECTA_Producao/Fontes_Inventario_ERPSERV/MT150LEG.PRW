/*
 *****************************************************************************************
 Fonte       : MT150LEG.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 29/10/2024
 Descricao   : Atualização Cotação. Adiciona legenda e regra de cores
               Utilizado para criação da variavel __cFPgto
               
  *****************************************************************************************
*/

#include "totvs.ch"

/*/{Protheus.doc} MT150LEG
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 29/10/2024
@return array, array contendo novas legendas
/*/
user function MT150LEG()
   local aReturn as array

   aReturn := {}

   _setNamedPrvt("__cFPgto", space(tamSX3("C8_XFPGTO")[1]),  "MATA150")   

return (aReturn)
