/*
 *****************************************************************************************
 Fonte       : MT110ROT.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 21/12/2024
 Descricao   : Adicionar novas opções no aRotina (MATA110)
               
 *****************************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MT110ROT
Chamada principal da funcao
@type function
@version  1.0
@author william.campana
@since 21/12/2024
s/*/
user function MT110ROT()
   aadd(aRotina, {"Informar Usuário Aprovador", "U_ECOM0004()", 0, 3, 0, nil})
return

