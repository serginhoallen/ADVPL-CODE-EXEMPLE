
#include "rwmake.ch" 
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UESTG001  ºAutor  ³Felipe de Castro    º Data ³  27/03/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Formula de numeracao de lotes dos produtos PI E PA         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Uranet                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function uestg001()

Local aAreaAtu := GetArea()

	cQuery :=" SELECT * "
	cQuery +=" FROM "+RetSQLName( "SB1" )+" "
	cQuery +=" WHERE B1_GRUPO='"+ALLTRIM(M->B1_GRUPO)+"' AND D_E_L_E_T_<>'*' "
	cQuery +=" ORDER BY B1_COD desc "
	
	cQuery := ChangeQuery( cQuery )
	TCQUERY cQuery NEW ALIAS "TMP1"      
	
	dbSelectArea("TMP1")
	dbgotop()
	
	if ALLTRIM(TMP1->B1_GRUPO)=ALLTRIM(M->B1_GRUPO)
		_num:=val(substr(TMP1->B1_COD,5,4))
		_num++
		_lastnum:=ALLTRIM(TMP1->B1_GRUPO)+ALLTRIM(strzero(_num,4,0))
	else
		_lastnum:=ALLTRIM(M->B1_GRUPO)+"0001"
	endif
	dbclosearea("TMP1")     

RestArea(aAreaAtu)

Return(_lastnum)
