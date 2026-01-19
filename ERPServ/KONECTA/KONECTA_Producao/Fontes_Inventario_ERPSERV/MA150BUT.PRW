/*
 *******************************************************************************
 Fonte       : MA150BUT.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 29/10/2024
 Descrição   : Inclusão de novos botões no toolBar (MATA150).

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MA150BUT
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 29/10/2024
@return array, array contendo novas opções
/*/
user function MA150BUT()
   local aReturn as array

   aReturn  := {}
   __cFPgto := space(tamSX3("C8_XFPGTO")[1])

   aadd(aReturn, {"Dados Adicionais", {|| U_ECOM0002()}, "Dados Adicionais"})

return (aReturn)
