#include "rwmake.ch"    

User Function LAN022() 

SetPrvt("_CALIAS,CONTA,")

                 
_cAlias :=Alias()
DbselectArea("SRZ")

Conta :=space(15)

IF  SUBSTR(SRZ->RZ_CC,1,3) == "X0D"        
  Conta := "4140103002"
ELSE
  Conta := "4120203002"
ENDIF

DbselectArea(_cAlias)

Return(Conta)   

