#Include "Protheus.ch"
#Include "rwmake.ch"

User Function CODBAR()

cCODBAR:= SUBSTR(SE2->E2_CODBAR,1,9)+;
SUBSTR(SE2->E2_CODBAR,11,20)+;
SUBSTR(SE2->E2_CODBAR,22,31)+;
SUBSTR(SE2->E2_CODBAR,33,47)



Return(cCODBAR)