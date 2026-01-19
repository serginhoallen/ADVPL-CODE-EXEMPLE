#include 'protheus.ch'
#include 'parmtype.ch'

user function MNTA7659()
Local lRet := .T.
local cFilSemFin := SuperGetMV('ZZ_FILMUL',,'') 
 
       If alltrim(xFilial("SE2")) $ cFilSemFin
 
              lRet := .F.
 
       EndIf
 
Return lRet