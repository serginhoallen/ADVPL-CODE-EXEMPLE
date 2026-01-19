#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MA461ROT()   
Local aRetorno := {}
Local lTD461 := Findfunction("U_RDSC461") // Resultado: .T.
if lTD461
	AAdd( aRetorno, { "Desconto NF", "eval({||U_RDSC461(ThisMark(),ThisInv())})", 2, 0 } )
endif
Return( aRetorno ) 
