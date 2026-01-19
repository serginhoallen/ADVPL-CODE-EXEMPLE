/*
 ****************************************************************************
 Fonte       : EPCP0002.PRW
 Tipo        : Função
 Criado Por  : William Campana
 Criado Em   : 01/12/2024
 Descrição   : Rotina para gravar log de integração Syneco
  ****************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} EPCP0002
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@param oJSonLog, object, objeto jSon contendo dados para gravacao do log
/*/
user function EPCP0002(oJSonLog as jSonObject)
   local cZZ1ID as character

   if (empty(oJSonLog:getJSonObject("id")))
      begin transaction
         cZZ1ID := getSXENum("ZZ1", "ZZ1_ID")
         confirmSX8()
      end transaction
   endIf

   dbSelectArea("ZZ1")
   ZZ1->(recLock("ZZ1", .t.))
      ZZ1->ZZ1_FILIAL := oJSonLog:getJSonObject("company")
      ZZ1->ZZ1_ID     := cZZ1ID
      ZZ1->ZZ1_NUMOP  := oJSonLog:getJSonObject("numOP")
      ZZ1->ZZ1_DTLOG  := oJSonLog:getJSonObject("dateLog")
      ZZ1->ZZ1_PROGRA := oJSonLog:getJSonObject("program")
      ZZ1->ZZ1_DESCRI := oJSonLog:getJSonObject("description")
      ZZ1->ZZ1_MESSAG := oJSonLog:getJSonObject("message")
      ZZ1->ZZ1_JSON   := oJSonLog:getJSonObject("json")
      ZZ1->ZZ1_STATUS := oJSonLog:getJSonObject("status")
      ZZ1->ZZ1_TYPE   := oJSonLog:getJSonObject("type")
   ZZ1->(msUnlock())
return
