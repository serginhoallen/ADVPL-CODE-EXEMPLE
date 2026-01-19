/*
 **********************************************************************************
 Fonte       : EPCP0003.PRW
 Tipo        : Função
 Criado por  : william.campana 
 Criado em   : 06/12/2024
 Descrição   : Função para atualização da OP para integração
 **********************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} EPCP0004
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 06/12/2024
@param cNumOP, character, numero da ordem produção
/*/
user function EPCP0004(cNumOP as character)
   local aArea    as array
   local aAreaSC2 as array

   aArea    := fwGetArea()
   aAreaSC2 := SC2->(fwGetArea())

   if (fwAlertYesNo("Deseja Integrar a O.P. selecionada?"))
      dbSelectArea("SC2")

      SC2->(dbSetOrder(1))
      if (SC2->(msSeek(fwXFilial("SC2") + cNumOP)))
         if (SC2->C2_XSTAINT # "S")
            SC2->(recLock("SC2"), .f.)
               SC2->C2_XSTAINT := ""
               SC2->C2_MSEXP   := ""
            SC2->(msUnlock())
         else
            fwAlertWarning("O.P. seleciona JÁ INTEGRADA com sistema Syenco.")
         endIf
      else
         fwAlertWarning("O.P. selecionada NÃO ENCONTRADA OU está EXCLUÍDA.")
      endIf
   endIf

   fwRestArea(aAreaSC2)
   fwRestArea(aArea)
return
