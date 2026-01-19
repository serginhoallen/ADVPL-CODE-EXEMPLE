#include "rwmake.ch"

User Function DV_MOTCANC()
	
	// Preenche vonovo campo motivo cancelamento(A1_DMOTENC) cfe DMS
	
	lRet:=""
	do case
	case Alltrim(M->A1_CODCANC)=="01"
		lRet:=""
	case Alltrim(M->A1_CODCANC)=="02"
		lRet:="006"
	case Alltrim(M->A1_CODCANC)=="03"
		lRet:="005"
	case Alltrim(M->A1_CODCANC)=="04"
		lRet:="009"
	case Alltrim(M->A1_CODCANC)=="05"
		lRet:="001"
	case Alltrim(M->A1_CODCANC)=="06"
		lRet:="010"
	case Alltrim(M->A1_CODCANC)=="07"
		lRet:="002"
	case Alltrim(M->A1_CODCANC)=="08"
		lRet:="003"
	case Alltrim(M->A1_CODCANC)=="09"
		lRet:="004"
	case Alltrim(M->A1_CODCANC)=="10"
		lRet:="007"
	case Alltrim(M->A1_CODCANC)=="11"
		lRet:="008"		
	endcase
	
return(lRet)