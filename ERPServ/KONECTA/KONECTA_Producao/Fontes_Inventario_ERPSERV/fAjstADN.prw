#include "rwmake.ch"     
#include "topconn.ch"

User Function fAjstADN()

Local aParametros   := {}
Local aRet          := {}
Local cLoad         := "Compl Adic Not"
Private dDtaD       := ""
Private dDtaA       := ""   

//Chamando a rotina padrao
PONM010()


If FWAlertYesNo("Confirma a execucao do Complemento do Adic Not ?", "Adicional Noturno !")
	
	aAdd(aParametros, {1,"Data De: "     	,Space(10),"","","","",40,.T.} )
	aAdd(aParametros, {1,"Data Ate: "    	,Space(10),"","","","",40,.T.} )

	If ParamBox(aParametros,"Compl Adic Not",@aRet,,,,,,, cLoad, .T./*lCanSave*/, .T. /*lUserSave*/)

		dDtaD         := DtoS(cToD(MV_PAR01))
		dDtaA         := DtoS(cToD(MV_PAR02))

		If Len(dDtaD) <> 8 .Or. Len(dDtaA) <> 8
			FWAlertWarning("Datas Invalidas !", "Aviso !")
			Return
		EndIf
		//Apos a conclusao da rotina padrao sera realizado o ajuste do Adicional Noturno
		fProcAjst_()
	EndIf

EndIf
Return

Static Function fProcAjst_()

Local cQuery_ 	 := ""  
Local cEve__	 := ""
Local cEve1__	 := ""
Local aNewSpc_	 := {}
Local xnx		 := 0 
Local nQtd__	 := 0 
Local cDel__	 := ""
Local c1Del_	 := ""
Local dDtaIni_	 := CtoD("//")
Local dDtaFim_	 := CtoD("//")


	cDel__ := ""
	cDel__ += "SELECT * FROM SPC020 A, SRA020 B "
	cDel__ += "WHERE " 
	cDel__ += "A.PC_PDI = '116' "
	cDel__ += "AND A.PC_DATA >= '" + dDtaD + "' "
	cDel__ += "AND A.PC_DATA <= '" + dDtaA + "' "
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
		
		c1Del_	 := ""
		c1Del_	 := "DELETE SPC020 "
		c1Del_	 += "WHERE PC_FILIAL = '" + ARQTFF->PC_FILIAL + "' "
		c1Del_	 += "AND PC_MAT = '" + ARQTFF->PC_MAT + "' "
		c1Del_ 	 += "AND PC_DATA = '" + ARQTFF->PC_DATA + "' "
		c1Del_	 += "AND PC_PDI = '116' "
		TcsqlExec(c1Del_)   

		ARQTFF->(dbSkip())
	EndDo

	If Select("ARQTFF") > 0 
		dbSelectArea("ARQTFF")
		dbCloseArea()
	EndIf 

cEve__  := GETADVFVAL("SP9","P9_CODIGO",XFILIAL("SP9") + "010A",2)
cEve1__ := GETADVFVAL("SP9","P9_CODIGO",XFILIAL("SP9") + "014A",2)

if !Empty(AllTrim(cEve__)) .And. !Empty(AllTrim(cEve1__))

	cQuery_ := ""
	cQuery_ := "SELECT * FROM " + RETSQLNAME("SPC") + " SPC, " + RETSQLNAME("SPK") + " SPK, " + RETSQLNAME("SR6") + " SR6 " 
	cQuery_ += " WHERE 1=1 "
	cQuery_ += " AND SPC.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SPK.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SR6.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SPC.PC_DATA >= '" + dDtaD + "' "
	cQuery_ += " AND SPC.PC_DATA <= '" + dDtaA + "' "
	cQuery_ += " AND SPC.PC_FILIAL = SPK.PK_FILIAL "
	cQuery_ += " AND SPC.PC_MAT = SPK.PK_MAT "
	cQuery_ += " AND SPC.PC_PD = SPK.PK_CODEVE "
	cQuery_ += " AND SPC.PC_DATA = SPK.PK_DATA "
	cQuery_ += " AND SPC.PC_TURNO = SR6.R6_TURNO "
	cQuery_ += " AND SR6.R6_XTRNN = 'S' "
	cQuery_ += " AND SPC.PC_QUANTC = SPC.PC_QTABONO "
	cQuery_ += " AND SPC.PC_PD IN  ('" + AllTrim(cEve__) + "','" + AllTrim(cEve1__) + "') "
	cQuery_ += " AND SPC.PC_ABONO IN ('004','018','019','020','021','024','025','026','027','028','029','030','033','034','035','036') "  
	cQuery_ += " ORDER BY SPC.PC_FILIAL, SPC.PC_MAT, SPC.PC_DATA "
	cQuery_ := CHANGEQUERY(cQuery_)                  
									
	If Select("ARQTRB") > 0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
																		
	DBSelectArea("ARQTRB") 
	dbGoTop()          
	While !ARQTRB->(EOF()) 

		nQtd__	 	:= 0 
		dDtaIni_	:= CtoD("//")
		dDtaFim_	:= CtoD("//")


		If ARQTRB->PC_PD == AllTrim(cEve__)
			nQtd__	 := ARQTRB->R6_XQTDNOT
		EndIf

		If ARQTRB->PC_PD == AllTrim(cEve1__)

			If ARQTRB->PK_HORINI <> 0 .And. ARQTRB->PK_HORFIM  <> 0 

				If ARQTRB->PK_HORINI >= 22 .And. ARQTRB->PK_HORINI < 23.59
					If ARQTRB->PK_HORFIM > 22 .And. ARQTRB->PK_HORFIM < 23.59
						//nQtd__	 := SubHoras(ARQTRB->PK_HORFIM,ARQTRB->PK_HORINI)	
						dDtaIni_	:= StoD(ARQTRB->PC_DATA)
						dDtaFim_	:= StoD(ARQTRB->PC_DATA)

					EndIf
				EndIf

				If ARQTRB->PK_HORINI >= 22 .And. ARQTRB->PK_HORINI < 23.59
					If ARQTRB->PK_HORFIM < 22 
						//nQtd__	 := SubHoras(24.00,ARQTRB->PK_HORINI)	
						//nQtd__	 := SomaHoras(nQtd__,ARQTRB->PK_HORFIM)

						dDtaIni_	:= StoD(ARQTRB->PC_DATA)
						dDtaFim_	:= StoD(ARQTRB->PC_DATA)+1

					EndIf
				EndIf

				If ARQTRB->PK_HORINI < 22
					If ARQTRB->PK_HORFIM < 22 
						//nQtd__	 := SubHoras(ARQTRB->PK_HORFIM,ARQTRB->PK_HORINI)

						dDtaIni_	:= StoD(ARQTRB->PC_DATA)
						dDtaFim_	:= StoD(ARQTRB->PC_DATA)
					EndIf
				EndIf

				//CALCULANDO INTERVALO ABONADO COM O REDUTOR DA HORA NOTURNA
				nQtd__		:= fCalHoras(StoD(ARQTRB->PC_DATA),ARQTRB->PK_HORINI, StoD(ARQTRB->PC_DATA)+1,ARQTRB->PK_HORFIM, Nil, Nil, .T., StoD(ARQTRB->PC_DATA),Nil,	22, 	5, 52.5)
			
			EndIf	
			
		EndIf

			aADd(aNewSpc_,{ARQTRB->PC_FILIAL,;
						ARQTRB->PC_MAT,;
						ARQTRB->PC_CC,;
						ARQTRB->PC_TURNO,;
						ARQTRB->PC_SEMANA,;
						StoD(ARQTRB->PC_DATA),;
						ARQTRB->R6_XNOTINI,;
						ARQTRB->R6_XNOTFIM,;
						nQtd__,;
						ARQTRB->PK_HORINI,;
						ARQTRB->PK_HORFIM})
	ARQTRB->(dbSkip())
	EndDo

	If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf 

EndIf

If Len(aNewSpc_) > 0 

	dbSelectArea("SPC")
	dbSetorder(2)
	dbGoTop()

	For xnx := 1 To Len(aNewSpc_)

		If !(SPC->(dbSeek(aNewSpc_[xnx,1] + aNewSpc_[xnx,2] + DtoS(aNewSpc_[xnx,6]) + "116" )))
			SPC->(RecLock("SPC",.T.))
		Else
			SPC->(RecLock("SPC",.F.))
		EndIf

			SPC->PC_FILIAL		:= aNewSpc_[xnx,1]
			SPC->PC_MAT			:= aNewSpc_[xnx,2]
			SPC->PC_DATA		:= aNewSpc_[xnx,6]
			SPC->PC_PD			:= "216"
			SPC->PC_PDI			:= "116"
			SPC->PC_QUANTC		:= aNewSpc_[xnx,9]
			SPC->PC_QUANTI		:= aNewSpc_[xnx,9]
			SPC->PC_CC			:= aNewSpc_[xnx,3]
			SPC->PC_TURNO		:= aNewSpc_[xnx,4]
			SPC->PC_SEMANA		:= aNewSpc_[xnx,5]
			SPC->PC_USUARIO		:= "FAJSTADN"

			SPC->(MsUnLock()) 

	Next

EndIf
	
Return
