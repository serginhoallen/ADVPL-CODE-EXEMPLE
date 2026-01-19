/*
 *******************************************************************************
 Fonte       : MTCOLSE2.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 04/11/2024
 Descrição   : Ponto de entrada para manipular dados do aCols do títulos a pagar.
               
 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MTCOLSE2
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 04/11/2024
/*/
user function MTCOLSE2()

   local aReturn as array 
   local nOption as numeric 
   local nX      as numeric

   aReturn  := paramIXB[1]
   nOption  := paramIXB[2]  //0-Tela de visualização / 1-Inclusão ou Classificação
   nX       := 0

   if (nOption == 1)
      for nX := 1 to len(aReturn)
         aReturn[nX][__nPosFPgt] := SC7->C7_XFPGTO
      next nX
   endIf
return (aReturn)
