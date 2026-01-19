/*
 *******************************************************************************
 Fonte       : MT100CLA.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 29/10/2024
 Descrição   : Ponto de entrada na classificação da Pré-Nota Entrada.

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/


#include "totvs.ch"


/*/{Protheus.doc} MT100CLA
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 29/10/2024
@return array, array contendo novas opções
/*/
user function MT100CLA()
   if (type("__nPosFPgt") == "U")
      _setNamedPrvt("__nPosFPgt", 3,  "MATA103")
   endIf
return
