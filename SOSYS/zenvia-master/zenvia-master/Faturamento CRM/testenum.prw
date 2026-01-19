#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"


USER FUNCTION TESTENUM()

    PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FIN'

    cTesteCaixa := GetSxeNum("CAI","CAI010")  
    cTesteBB := GetSxeNum("BBB", "BBB010")
    cTesteitau := GetSxeNum("NNU","NNU010") 
    cTesteSant := GetSxeNum("NUM","NUM010")

    RESET ENVIRONMENT
RETURN
