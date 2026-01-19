USER FUNCTION MNTA4104
   reclock("STJ",.f.)
   STJ->TJ_ULTALT:=DTOS(DATE())+TIME()
   msunlock()
RETURN .T.
