#Include "rwmake.ch"
#Include "topconn.ch"
#INCLUDE "Protheus.ch"

User Function RlGsFer2(aParam)

//ROTINA ESPECIFICAMENTE PARA SER GERADA EM JOB

Local cCabec 	 := ""
Local cTxT_		 := ""
Local cArqRdz	 := ""
Local ntn		 := 0
Private cArq_	 := "\system\integracao\retorno\"
Private lFez__ 	 := .F.
Private ccxEmp	 := ""
Private cxEmp	 := "" 
Private cDesc__	 := "" 
Private nDiasP_	 := 0
Private aUtlFer_ := {}
Private aFer__	 := {}
Private dDUltFI	 := ""
Private dDUltFF	 := ""
Private cFil__   := ""
Private cMat__   := ""
Private cNom__   := ""
Private cCc__    := ""
Private cDCc__   := ""
Private cCdF__   := ""
Private cDFun__  :=	""
Private dDtaAdm  := ""
Private dDtaBas  := ""
Private dDtaBsF  := ""
Private nDias_1  := 0
Private nDias_2  := 0
Private nDias_3  := 0
Private dDtLmt   := ""

If aParam == Nil
	Return
Else
	cEmp__ := aParam[1]
EndIf

If cEmp__ == "01"
	cArqRdz := "uranet_ferialista_" + DtoS(date()) + ".txt"
	RpcSetEnv("01", "01",, 'GPE' )  

ElseIf cEmp__ == "03"
	cArqRdz := "comdata_ferialista_" + DtoS(date()) + ".txt"
	RpcSetEnv("03", "01",, 'GPE' )  

else
	cArqRdz := "konecta_ferialista_" + DtoS(date()) + ".txt"
	RpcSetEnv("02", "01",, 'GPE' )  
EndIf

nDiasP_	 := GetMv("MV_XRHDFER") 

//complementando caminho + nome do arquivo
cArq_ := (cArq_ + cArqRdz)

fErase(cArq_)
nHandle  := MSFCREATE(cArq_)

If FERROR() # 0 .Or. nHandle < 0
	Conout("Erro ao criar o arquivo")
	FClose(nHandle)
	Return Nil
EndIf    

cCabec := "EMPRESA"+ "£"
cCabec += "FILIAL"+ "£"
cCabec += "MATRICULA"+ "£"
cCabec += "NOME"+ "£"
cCabec += "COD CC"+ "£"
cCabec += "DESC CC"+ "£"
cCabec += "COD FUNCAO"+ "£"
cCabec += "DESC FUNCAO"+ "£"
cCabec += "DTA ADMISSAO"+ "£"
cCabec += "DATA BASE INICIAL"+ "£"
cCabec += "DATA BASE FINAL"+ "£"
cCabec += "DIAS DE FERIAS VENCIDAS"+ "£"
cCabec += "DIAS DE FERIAS PROPORCIONAL"+ "£"
cCabec += "DIAS DE FERIAS ANTECIPADAS"+ "£"
cCabec += "DATA LIMITE PARA GOZO"+ "£"
cCabec += "DATA FERIAS INICIAL"+ "£"
cCabec += "DATA FERIAS FINAL"+ "£"
cCabec += DtoS(date())+ "£"
cCabec += StrTran(Time(),":","")

fWrite(nHandle,cCabec + CHR(13)+CHR(10))

    
ccxEmp	 := ""
cxEmp	 := "" 

ccxEmp   := cEmpAnt + "0" 
If cEmpAnt == "01"
	cxEmp 	 := "URANET"
Else
	cxEmp 	 := "KONECTA"
EndIf

Set Century On    // TRANSFORMA O ANO DA DATA PARA 4 DIGITOS 

	*-------------------------------------*
	*    CARREGANDO PERIODO ABERTO        *
	*-------------------------------------*

	cQuery := ""
	cQuery := "	SELECT * FROM SRA" + cEmpAnt + "0 SRA, SRJ020 SRJ, SR6020 SR6, CTT" + cEmpAnt +"0 CTT, SRF" + cEmpAnt + "0 SRF "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  AND SRJ.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*' AND SR6.D_E_L_E_T_ <> '*' AND SRF.D_E_L_E_T_ <> '*' "
	cQuery += "	AND SRA.RA_DEMISSA = '' "
	cQuery += "	AND SRA.RA_FILIAL = CTT.CTT_FILIAL "	
	cQuery += "	AND SRA.RA_CC = CTT.CTT_CUSTO "	
	cQuery += "	AND SRA.RA_CODFUNC = SRJ.RJ_FUNCAO "	
	cQuery += "	AND SRA.RA_TNOTRAB = SR6.R6_TURNO "
	cQuery += " AND SRA.RA_FILIAL = SRF.RF_FILIAL "
	cQuery += " AND SRA.RA_MAT = SRF.RF_MAT "  
	cQuery += " AND SRF.RF_STATUS IN ('','1') "
	cQuery += " AND SRA.RA_CC <> '6500030040' "
	cQuery += " ORDER BY SRA.RA_FILIAL,SRA.RA_MAT, SRF.RF_DATABAS "
	cQuery := CHANGEQUERY(cQuery)                  
		                                   
	If Select("VRB_3") > 0
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQuery NEW ALIAS "VRB_3" 
		                                                                   
	DBSelectArea("VRB_3") 
	dbGoTop()          
		While !VRB_3->(EOF()) 		
		
		lFez__ 		:= .T.
		dDUltFI	    := ""
		dDUltFF		:= ""

		cFil__ 	:= VRB_3->RA_FILIAL
		cMat__ 	:= VRB_3->RA_MAT
		cNom__ 	:= VRB_3->RA_NOMECMP
		cCc__ 	:= VRB_3->RA_CC
		cDCc__ 	:= VRB_3->CTT_DESC01
		cCdF__ 	:= VRB_3->RA_CODFUNC
		cDFun__	:= VRB_3->RJ_DESC
		dDtaAdm := DtoC(StoD(VRB_3->RA_ADMISSA))
		dDtaBas := DtoC(StoD(VRB_3->RF_DATABAS))
		dDtaBsF := DtoC(StoD(VRB_3->RF_DATAFIM)) 
		nDias_1 := Alltrim(Str(VRB_3->RF_DFERVAT))
		nDias_2 := Alltrim(Str(VRB_3->RF_DFERAAT))
		nDias_3 := Alltrim(Str(VRB_3->RF_DFERANT))
		dDtLmt  := DtoC(StoD(VRB_3->RF_DATAFIM)+nDiasP_)	
		
		nPos := 0
		If ( nPos := Ascan(aFer__,{ |x| x[2] + X[3] == (cFil__ + cMat__)  } ) ) = 0

			fUltFer()

			aADd(aFer__,{cxEmp,;
						 cFil__,;
						 cMat__,; 
						 cNom__,;
						 cCc__,;
						 cDCc__,;
						 cCdF__,;
						 cDFun__,;
						 dDtaAdm,;
						 dDtaBas,;
						 dDtaBsF,;														  														  		
						 nDias_1,;
						 nDias_2,;
						 nDias_3,;
						 dDtLmt,;
						 DtoC(StoD(dDUltFI)),;
						 DtoC(StoD(dDUltFF)) })
		EndIf
		
		VRB_3->(dbSkip()) 
	EndDo
				
	If Select("VRB_3") > 0 
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf   

If Len(aFer__) > 0 

	For ntn := 1 to Len(aFer__)

			cTxT_ := aFer__[ntn,01] + "£"
			cTxT_ += aFer__[ntn,02] + "£"
			cTxT_ += aFer__[ntn,03] + "£"
			cTxT_ += aFer__[ntn,04] + "£"
			cTxT_ += aFer__[ntn,05] + "£"
			cTxT_ += aFer__[ntn,06] + "£"
			cTxT_ += aFer__[ntn,07] + "£"
			cTxT_ += aFer__[ntn,08] + "£"
			cTxT_ += aFer__[ntn,09] + "£"
			cTxT_ += aFer__[ntn,10] + "£"
			cTxT_ += aFer__[ntn,11] + "£"													  														  		
			cTxT_ += aFer__[ntn,12] + "£"
			cTxT_ += aFer__[ntn,13] + "£"
			cTxT_ += aFer__[ntn,14] + "£"
			cTxT_ += aFer__[ntn,15] + "£"
			cTxT_ += aFer__[ntn,16] + "£"
			cTxT_ += aFer__[ntn,17]
			fWrite(nHandle,cTxT_ + CHR(13)+CHR(10))
	Next

EndIf
		     
If lFez__	
	ConOut("Arquivo Gerado no Diretorio ") 
Else
	ConOut("Nao existe informacao !")
EndIf

Set Century Off
	
FClose(nHandle)	
Return     

Static Function fUltFer()

Local cQuery := ""

	cQuery := ""
	cQuery := "	SELECT MAX(RH_DATAINI) DTA_INI, RH_FILIAL, RH_MAT, RH_DATAINI, RH_DATAFIM FROM SRA" + cEmpAnt + "0 SRA, SRH" + cEmpAnt + "0 SRH "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  AND SRH.D_E_L_E_T_ <> '*' "
	cQuery += "	AND SRA.RA_DEMISSA = '' "
	cQuery += " AND SRA.RA_FILIAL = SRH.RH_FILIAL "
	cQuery += " AND SRA.RA_MAT = SRH.RH_MAT "  
	cQuery += " AND SRA.RA_FILIAL = '" + cFil__ + "' "
	cQuery += " AND SRA.RA_MAT = '" + cMat__ + "' "
	cQuery += " GROUP BY RH_FILIAL, RH_MAT, RH_DATAINI, RH_DATAFIM "
	cQuery += " ORDER BY RH_FILIAL, RH_MAT, RH_DATAINI DESC "
	cQuery := CHANGEQUERY(cQuery)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQuery NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 		
		
		lFez__ := .T.

			dDUltFI := VRB_1->RH_DATAINI
			dDUltFF := VRB_1->RH_DATAFIM
			Exit

		VRB_1->(dbSkip()) 

	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf   

Return

