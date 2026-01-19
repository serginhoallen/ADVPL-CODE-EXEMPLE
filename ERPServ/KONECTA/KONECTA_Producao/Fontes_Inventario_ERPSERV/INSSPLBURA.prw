#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function INSSPLBURA()  

Local aArea := GetArea()  

If SRA->RA_CATFUNC == 'P'

	FDELPD("770")
	
EndIf

RestArea(aArea)
Return