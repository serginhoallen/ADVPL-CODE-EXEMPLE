#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function DVTRESURA()  

Local aArea := GetArea()  

If SRA->RA_DESCVT == 'S'

	FGERAVERBA('485',FBUSCAPD('241') * 0.06,,,,,,,,,.T.)
	
EndIf

RestArea(aArea)
Return