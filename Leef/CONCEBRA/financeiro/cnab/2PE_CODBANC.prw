#Include "Protheus.ch"
#Include "rwmake.ch"

User Function CODBANC()

cZERO:= "00000000000000000"
cCODBANC:= (cZERO)+SUBSTR(SE2->E2_CODBAR,1,3) //(cZERO)+SUBSTR(SA2->A2_BANCO,1,3)

Return(cCODBANC)