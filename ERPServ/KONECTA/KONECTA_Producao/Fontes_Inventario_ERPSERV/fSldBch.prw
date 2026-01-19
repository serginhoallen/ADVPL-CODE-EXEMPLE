#include "rwmake.ch"     
#include "topconn.ch"

User Function fSldBch(cFix, cMax, cComx, nSldP, nSldD, nSldT, cTpbsc, cTpSld)

Local cQuery_ := ""

nSldP := 0
nSldD := 0 
nSldT := 0 

cQuery_ := ""
cQuery_ := "SELECT ZI_FILIAL, ZI_MAT, ZI_COMP, SUM(ZI_QUANT) TOTHRSP FROM " + RETSQLNAME("SZI") +" SZI, "  + RETSQLNAME("SP9") + " SP9"
cQuery_ += " WHERE 1=1 "
cQuery_ += " AND SZI.ZI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SZI.ZI_FILIAL = '" + cFix + "' "
cQuery_ += " AND SZI.ZI_MAT = '" + cMax + "' "
If cTpbsc == "1"
	cQuery_ += " AND SZI.ZI_COMP = '" + cComx + "' "
Else
	cQuery_ += " AND SZI.ZI_COMPPG = '" + cComx + "' "
EndIf
cQuery_ += " AND SP9.P9_TIPOCOD = '1' " //TOTALIZANDO HORAS POSITIVAS
cQuery_ += " AND SZI.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SP9.D_E_L_E_T_ <> '*' "
cQuery_ += " GROUP BY ZI_FILIAL, ZI_MAT, ZI_COMP "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 
		nSldP := ARQTRB->TOTHRSP
ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

cQuery_ := ""
cQuery_ := "SELECT ZI_FILIAL, ZI_MAT, ZI_COMP, SUM(ZI_QUANT) TOTHRSP FROM " + RETSQLNAME("SZI") +" SZI, "  + RETSQLNAME("SP9") + " SP9"
cQuery_ += " WHERE 1=1 "
cQuery_ += " AND SZI.ZI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SZI.ZI_FILIAL = '" + cFix + "' "
cQuery_ += " AND SZI.ZI_MAT = '" + cMax + "' "
If cTpbsc == "1"
	cQuery_ += " AND SZI.ZI_COMP = '" + cComx + "' "
Else
	cQuery_ += " AND SZI.ZI_COMPPG = '" + cComx + "' "
EndIf
cQuery_ += " AND SP9.P9_TIPOCOD = '2' " //TOTALIZANDO HORAS NEGATIVAS
cQuery_ += " AND SZI.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SP9.D_E_L_E_T_ <> '*' "
cQuery_ += " GROUP BY ZI_FILIAL, ZI_MAT, ZI_COMP "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQB") > 0
	dbSelectArea("ARQB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQB" 
                                                                     
DBSelectArea("ARQB") 
dbGoTop()          
While !ARQB->(EOF()) 
		nSldD := ARQB->TOTHRSP
ARQB->(dbSkip())
EndDo

If Select("ARQB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQB")
    dbCloseArea()
EndIf 

If nSldP > nSldD
	cTpSld:= "1"
	nSldT := Round((nSldP - nSldD),2)
EndIf

If  nSldD > nSldP
	cTpSld:= "2"
	nSldT := Round((nSldD - nSldP),2)
EndIf

Return(nSldP, nSldD, nSldT, cTpSld)
