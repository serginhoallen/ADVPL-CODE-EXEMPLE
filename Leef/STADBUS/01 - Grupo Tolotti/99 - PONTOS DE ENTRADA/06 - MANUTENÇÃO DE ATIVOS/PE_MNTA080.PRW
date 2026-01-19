USER FUNCTION MNTA080
   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local cOper
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.    
      If cIdPonto == 'MODELCOMMITNTTS'
         reclock("ST9",.f.)
         ST9->T9_ULTALT:=DTOS(DATE())+TIME()
         msunlock()
      EndIf
   EndIf
Return xRet
