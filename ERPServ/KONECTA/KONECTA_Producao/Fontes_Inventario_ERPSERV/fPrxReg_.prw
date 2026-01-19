#INCLUDE "rwmake.ch"
#include "topconn.ch"

User Function fPrxReg_(cTpReg_)

Local aArea := GetArea()
Local cQry := ""
pRIVATE nPrxReg_ := "0000000001"

cQry := " SELECT * FROM " + RETSQLNAME("SZU")
cQry += " WHERE ZU_FILIAL = '" + cFilAnt + "' "
cQry += " AND ZU_MAT = '" + M->RA_MAT + "' "
cQry += " AND ZU_TPANOTA = '" + cTpReg_ + "' "   
cQry += " AND D_E_L_E_T_ <> '*' "
cQry := CHANGEQUERY(cQry)     


If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTRB"
                                                                    
DBSelectArea("ARQTRB") 
dbGoTop()           
While !ARQTRB->(EOF())  
	nPrxReg_ := StrZero((Val(ARQTRB->ZU_NRANOTA) + 1),10)
ARQTRB->(dbSkip()) 
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf   

RestArea(aArea)
Return(nPrxReg_)