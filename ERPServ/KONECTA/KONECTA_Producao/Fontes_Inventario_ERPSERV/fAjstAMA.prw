#include "rwmake.ch"     
#include "topconn.ch"

User Function fAjstAMA()

Local aParametros   := {}
Local aRet          := {}
Local cLoad         := "Periodo Amamentacao"
Private dDtaD       := ""
Private dDtaA       := ""   
Private aAfast__	:= {}
Private aSpk__		:= {}
Private lFez__ 		:= .F.

If FWAlertYesNo("Confirma a execucao do Abono do periodo de amamentacao ?", "Periodo Amamentacao !")
	
	aAdd(aParametros, {1,"Data De: "     	,Space(10),"","","","",40,.T.} )
	aAdd(aParametros, {1,"Data Ate: "    	,Space(10),"","","","",40,.T.} )

	If ParamBox(aParametros,"Periodo Amamentacao",@aRet,,,,,,, cLoad, .T./*lCanSave*/, .T. /*lUserSave*/)

		dDtaD         := DtoS(cToD(MV_PAR01))
		dDtaA         := DtoS(cToD(MV_PAR02))

		If Len(dDtaD) <> 8 .Or. Len(dDtaA) <> 8
			FWAlertWarning("Datas Invalidas !", "Aviso !")
			Return
		EndIf

		fCargSR8()

		//Apos a conclusao da rotina padrao sera realizado o ajuste do Periodo Amamentacao
		fProcAjst_()

		If lFez__
			Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
		Else
			Alert("Nao existe dados a ajustar !")
			Return
		EndIf	
	EndIf

EndIf
Return

Static Function fCargSR8()

Local cQuery := ""

	cQuery := ""
	cQuery := "	SELECT * FROM SRA" + cEmpAnt + "0 SRA, SR8" + cEmpAnt + "0 SR8 "		
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  AND SR8.D_E_L_E_T_ <> '*' "
	cQuery += " AND SRA.RA_FILIAL = SR8.R8_FILIAL "
	cQuery += " AND SRA.RA_MAT = SR8.R8_MAT "  
	cQuery += " AND SRA.RA_DEMISSA = '' "   	
	cQuery += "	AND SRA.RA_CATFUNC <> 'A' " 
	cQuery += " AND ((SR8.R8_XDTAMI >= '" + dDtaD + "' AND SR8.R8_XDTAMF <= '" + dDtaA + "') "
	cQuery += " OR (SR8.R8_XDTAMI <= '" + dDtaD + "' AND SR8.R8_XDTAMF >= '" + dDtaA + "') "
	cQuery += " OR (SR8.R8_XDTAMI <= '" + dDtaD + "' AND (SR8.R8_XDTAMF >= '" + dDtaD + "' AND SR8.R8_XDTAMF <= '" + dDtaA + "')) "
	cQuery += " OR (SR8.R8_XDTAMF >= '" + dDtaA + "' AND (SR8.R8_XDTAMI >= '" + dDtaD + "' AND SR8.R8_XDTAMI <= '" + dDtaA + "')) ) "
	cQuery += " ORDER BY SRA.RA_FILIAL,SRA.RA_MAT "
	cQuery := CHANGEQUERY(cQuery)                  
		                                   
	If Select("VRB_2") > 0
		dbSelectArea("VRB_2")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQuery NEW ALIAS "VRB_2" 
		                                                                   
	DBSelectArea("VRB_2") 
	dbGoTop()          
	While !VRB_2->(EOF()) 
	   
		aADd(aAfast__,{VRB_2->RA_FILIAL,;
					   VRB_2->RA_MAT,;
					   StoD(VRB_2->R8_XDTAMI),;
					   StoD(VRB_2->R8_XDTAMF)})	
													
		VRB_2->(dbSkip()) 
	EndDo
				
	If Select("VRB_2") > 0 
		dbSelectArea("VRB_2")
	    dbCloseArea()
	EndIf 


Return

Static Function fProcAjst_()

Local cDel__ := ""  
Local nPos__ := 0 		
Local xxx	 := 0      
Local nQtd__ := 0 	

	cDel__ := ""
	cDel__ += "SELECT * FROM " + RETSQLNAME("SPC") + " A, " + RETSQLNAME("SRA") + " B "
	cDel__ += "WHERE 1 = 1 " 
	cDel__ += "and A.PC_PD = '523' "
	cDel__ += "AND A.PC_DATA >= '" + dDtaD + "' "
	cDel__ += "AND A.PC_DATA <= '" + dDtaA + "' "
	cDel__ += "AND A.PC_ABONO = '' "
	cDel__ += "AND B.RA_DEMISSA = '' "
	cDel__ += "AND B.RA_FILIAL = A.PC_FILIAL "
	cDel__ += "AND B.RA_MAT = A.PC_MAT "
	cDel__ += "AND A.D_E_L_E_T_ <> '*' "
	cDel__ += "AND B.D_E_L_E_T_ <> '*' "
	cDel__ := CHANGEQUERY(cDel__)                  
									
	If Select("ARQTFF") > 0
		dbSelectArea("ARQTFF")
		dbCloseArea()
	EndIf

	TCQUERY cDel__ NEW ALIAS "ARQTFF" 
																		
	DBSelectArea("ARQTFF") 
	dbGoTop()          
	While !ARQTFF->(EOF()) 
		
		nQtd__ := 0 
		nQtd__ := ARQTFF->PC_QUANTC

		If nQtd__ > 1
			nQtd__ := 1
		EndIf

    	nPos__ := 0 		     
		If (nPos__ := ASCAN(aAfast__,{|x| x[1] + x[2]  == ARQTFF->RA_FILIAL + ARQTFF->RA_MAT })) > 0  	
			
			If StoD(ARQTFF->PC_DATA) >= aAfast__[nPos__,3] .And. StoD(ARQTFF->PC_DATA) <= aAfast__[nPos__,4]

				aADd(aSpk__,{ARQTFF->PC_FILIAL,;
							ARQTFF->PC_MAT,;
							ARQTFF->PC_DATA,;
							"032",;
							nQtd__,;
							ARQTFF->PC_PD,;
							ARQTFF->PC_CC})

			EndIf

		EndIf

		ARQTFF->(dbSkip())
	EndDo

	If Select("ARQTFF") > 0 
		dbSelectArea("ARQTFF")
		dbCloseArea()
	EndIf 


If Len(aSpk__) > 0 

	lFez__ := .T.
	
	DBSELECTAREA("SPK")
	DBSETORDER(2)
	DBGOTOP()
	FOR xxx := 1 TO LEN(aSpk__)
		IF !(SPK->(DBSEEK(aSpk__[xxx,1] + aSpk__[xxx,2] + ALLTRIM(aSpk__[xxx,3]) + aSpk__[xxx,6] )) )
			SPK->(RECLOCK("SPK",.T.))
		Else
			SPK->(RECLOCK("SPK",.F.))
		ENDIF
			
			SPK->PK_FILIAL	:= aSpk__[xxx,1]
			SPK->PK_MAT		:= aSpk__[xxx,2]
			SPK->PK_DATA	:= StoD(aSpk__[xxx,3])
			SPK->PK_CODABO	:= aSpk__[xxx,4]
			SPK->PK_HRSABO	:= aSpk__[xxx,5]
			SPK->PK_CODEVE	:= aSpk__[xxx,6]
			SPK->PK_CC		:= aSpk__[xxx,7]
			SPK->PK_FLAG	:= "I"	
    
		SPK->(MSUNLOCK()) 
			
		cUpd_ := "UPDATE " + RETSQLNAME("SPC") + " SET PC_ABONO = '" + AllTrim(aSpk__[xxx,4]) + "' , PC_QTABONO = " +  AllTrim(Str(aSpk__[xxx,5])) 
		cUpd_ += " WHERE PC_ABONO = ' ' AND PC_FILIAL = '" +  AllTrim(aSpk__[xxx,1])  + "' AND PC_MAT  = '" + AllTrim(aSpk__[xxx,2]) + "' AND PC_DATA 	= '" + allTrim(aSpk__[xxx,3]) + "' AND PC_PD = '" + AllTrim(aSpk__[xxx,6]) + "' AND D_E_L_E_T_ = ' ' "
		TCSQLEXEC(cUpd_)
		
	NEXT

EndIf
	
Return
