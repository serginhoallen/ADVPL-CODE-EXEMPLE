#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function AJSALHURA()  

Local aArea := GetArea()  

If SRA->RA_CATFUNC == 'H'

	SALMES := (SRA->RA_SALARIO * SRA->RA_HRSMES)
	
EndIf

RestArea(aArea)
Return