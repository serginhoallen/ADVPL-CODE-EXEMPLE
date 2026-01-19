#Include "Protheus.ch"
#Include "rwmake.ch"

User Function CODBARRA()

cZERO:= "00000000000000000"
cCODBANCBOL:= (cZERO)+SUBSTR(SE2->E2_CODBAR,1,3) 

Return(cCODBANCBOL)