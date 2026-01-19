#INCLUDE "Protheus.CH"

User Function FIRSTNFSE

	Local aArea := GetArea()
	if cEmpAnt$'01|05'  
		aadd(aRotina, { "Gerar Boleto Online Santander ", "U_PreSnt", 0, 4})   //   Rotina posiciona na SE1 "U_SntOnlx(.T.)"
		Aadd(aRotina, { "Imprimir Boleto (Santader Cob.On.Xml) ", "U_LFBOLPV",   0 , 4, 0, NIL } )
	endif
	RestArea( aArea )
Return( aRotina )

