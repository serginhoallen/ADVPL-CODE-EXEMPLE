/*
 ****************************************************************************
 Fonte       : EJOB0001
 Tipo        : Função
 Criado Por  : William Campana
 Criado Em   : 30/11/2024
 Descrição   : Job para integração da Ordem de Produção para sistema Syneco
 Obs         : Agendamento no Schedule
 ****************************************************************************
*/

#include "totvs.ch"
#include "topConn.ch"
#include "tbiConn.ch"


/*/{Protheus.doc} EJOB0001
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
user function EJOB0001()
   private _cAlias as character
   private _cHost  as character
   private _cPath  as character

   if (select("SX2") == 0)
      prepare environment empresa "01" filial "01"
   endIf

   U_EPCP0001()
  
return
