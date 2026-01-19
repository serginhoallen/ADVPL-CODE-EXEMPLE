#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

User Function GPM040EX()

Local aArea     := GetArea()  
Local cMesAno__ := ""
Local cUpd__	:= ""

cMesAno__ := MesAno(SRG->RG_DATADEM)
cMesAno__ := Substr(cMesAno__,5,2) + Substr(cMesAno__,1,4)

cUpd__ := "UPDATE " + RETSQLNAME("RHK") + " SET RHK_PERFIM = '' WHERE RHK_PERFIM = '" + cMesAno__ + "' "
cUpd__ += "AND RHK_MAT = '" + SRG->RG_MAT + "' AND RHK_FILIAL = '" + SRG->RG_FILIAL + "' AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__ := "UPDATE " + RETSQLNAME("RHL") + " SET RHL_PERFIM = '' WHERE RHL_PERFIM = '" + cMesAno__ + "' "
cUpd__ += "AND RHL_MAT = '" + SRG->RG_MAT + "' AND RHL_FILIAL = '" + SRG->RG_FILIAL + "' AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__) 

If SRG->RG_TIPORES $ "10/11/12/04/05/06"
	dbSelectArea("SRA")
	RecLock("SRA",.F.)
		SRA->RA_TPCONTR  := "1"
		If SRA->RA_CATEG <> "07"
			SRA->RA_CATEG	 := "01"
		EndIf
	SRA->( MsUnLock() )
EndIf

RestArea(aArea)
Return


User Function GPM040GR()

Local aArea := GetArea() 

Local cMesAno__ := ""
Local cUpd__	:= ""

cMesAno__ := MesAno(RG_DATADEM)
cMesAno__ := Substr(cMesAno__,5,2) + Substr(cMesAno__,1,4)

cUpd__ := "UPDATE " + RETSQLNAME("RHK") + " SET RHK_PERFIM = '" + cMesAno__ + "' WHERE RHK_MAT = '" +  SRA->RA_MAT + "' AND RHK_FILIAL = '" +  SRA->RA_FILIAL + "' AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)  

cUpd__ := "UPDATE " + RETSQLNAME("RHL") + " SET RHL_PERFIM = '" + cMesAno__ + "' WHERE RHL_MAT = '" +  SRA->RA_MAT + "' AND RHL_FILIAL = '" +  SRA->RA_FILIAL + "' AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

If cTipRes $ "10/11/12/04/05/06"

	dbSelectArea("SRA")
	RecLock("SRA",.F.)
		SRA->RA_TPCONTR  := "2"
		If SRA->RA_CATEG <> "07"
			SRA->RA_CATEG	 := "01"
		EndIf
	SRA->( MsUnLock() )    
	
EndIf

If !Empty(RG_XTPDESL)
	dbSelectArea("SRA")
	RecLock("SRA",.F.)
		SRA->RA_XTPDESL  := RG_XTPDESL
	SRA->( MsUnLock() )   
EndIF
RestArea(aArea)
Return    