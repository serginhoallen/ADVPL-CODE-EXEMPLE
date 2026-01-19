#include "Protheus.ch"

User Function M410LIOK()
Local lOk := .T.
Local nPosProd := AScan(aHeader,{|x| AllTrim(x[2]) == "C6_LOCAL" })
Local cArmPV := SuperGetMV("MV_LFPVARM")
if valtype(cArmPV)="U"
   Alert("Problemas com o parametro MV_LFPVARM")
   Return(.f.)
endif 
If !(AllTrim(aCols[N][nPosProd])$cArmPV)
   // <> "30" .AND.   AllTrim(aCols[N][nPosProd]) <> "99" .and. AllTrim(aCols[N][nPosProd]) <> "00" 
   Alert("Armazem diferente de " + alltrim(cArmPV)) 
   lOk := .F.
EndIf
Return (lOk)