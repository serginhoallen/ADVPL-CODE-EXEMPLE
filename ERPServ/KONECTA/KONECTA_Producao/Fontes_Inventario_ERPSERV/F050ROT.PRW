/*
 ****************************************************************************
 Programa....: F050ROT.PRW
 Tipo........: Ponto de Entrada
 Alterado Por: William Campana 
 Alterado Em.: 30/12/2024
 Descrição...: Adição de novas opções no menu Contas a Pagar (FINA050)
 ****************************************************************************
*/


#include "totvs.ch"


/*/{Protheus.doc} F050ROT
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 30/12/2024
@return array, array contendo novos itens do menu
/*/
user function F050ROT()
   local aReturn as array

   aReturn := paramIXB

   aadd(aReturn, {"Anexos - Docto de Entrada", "U_F050ROTA", 0, 8,, .f.})
return (aReturn)


/*/{Protheus.doc} F050ROTA
Rotina para abertura do banco de conhecimento vinculado no documento de entrada
@type function
@version  1.0
@author william.campana
@since 30/12/2024
/*/
user function F050ROTA()
   local nRecno as numeric

   nRecno := -1

   dbSelectArea("SF1")
   SF1->(dbSetOrder(2))
   if (SF1->(msSeek(fwXFilial("SF1") + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_NUM)))
      nRecno := SF1->(recno())
   endIf

   mpDocument("SF1", nRecno, 2)  // (2):somente para visualizar
return
