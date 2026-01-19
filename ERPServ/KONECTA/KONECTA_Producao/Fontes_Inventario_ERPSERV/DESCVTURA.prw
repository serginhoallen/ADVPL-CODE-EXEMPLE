#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function DESCVTURA()  

Local aArea := GetArea()  

If SRA->RA_DESCVT == "S"   

	IF	SRA->RA_CATFUNC == 'M'
		FGERAVERBA('485',FBUSCAPD('101') * 0.06)
	Else
		FGERAVERBA('485',FBUSCAPD('104') * 0.06)
	EndIf
	
EndIf

RestArea(aArea)
Return