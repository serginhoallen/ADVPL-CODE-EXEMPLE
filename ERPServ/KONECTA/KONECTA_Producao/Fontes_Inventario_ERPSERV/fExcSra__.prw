#Include "rwmake.ch"
#Include "protheus.ch"
#Include "topconn.ch"


User Function fExcSra__()

Local aRegs1	:= {}
Private cPerg1  := Substr("33CICUYT"+Space(10),1,10)
Private lFez__  := .F.	
Private aDds__  := {}
Private cPer__	:= ""
Private cFilx_	:= ""
Private cMatx_	:= ""
Private cCpfx_	:= ""
Private cPisx_	:= ""
Private cNomx_	:= ""
Private cDtAdm_	:= ""
Private lCnt__	:= .F.

aAdd(aRegs1,{cPerg1,"01","CPF:           ","","","mv_ch1","C",011,0,0,"G","NaoVazio","mv_par01","          ","","","","","           " ,"","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs1)

If MsgYesNo("Confirma a exclusão do CPF informado ?")	

	If MsgYesNo("Esta rotina não poderá ser desfeita. Continua ?")	

		MsAguarde({|lEnd| fExc1133_(@lEnd)},"Carregando...","Carregando informacoes  ...",.T.)
		
		If lCnt__
			MsAguarde({|lEnd| fVrfTbls_(@lEnd)},"Verificando...","Verificando Existencia de Calculos  ...",.T.)
		EndIf

		If lCnt__
			MsAguarde({|lEnd| fXVerMes__(@lEnd)},"Verificando...","Verificando competencia da Admissao  ...",.T.)
		EndIf

		If lCnt__
			MsAguarde({|lEnd| fXExcReg_(@lEnd)},"Processando...","Executando o procedimento de exclusao  ...",.T.)

			MsAguarde({|lEnd| fXExcTaf_(@lEnd)},"Processando...","Executando o procedimento de exclusao TAF  ...",.T.)
		EndIf
		
	EndIf

	If lFez__
		Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
	Else
		Alert("Nao existe dados a ajustar !")
		Return
	EndIf	
EndIf     

Return

//CARREGANDO OS CPF A AJUSTAR
Static Function fExc1133_(lEnd)

Local cQuery 	 	:= ""
Local cCpf__		:= ""

Pergunte(cPerg1)
cCpf__  := StrZero(Val(AllTrim(Mv_par01)),11)

If Empty(cCpf__)
	FWAlertWarning("Preenchimento do CPF obrigatorio !", "Erro !")
	Return
EndIf

	cQuery := ""
	cQuery := "	Select RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOME, RA_ADMISSA FROM " + RETSQLNAME("SRA") + " SRA "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*' "
	cQuery += "	AND SRA.RA_DEMISSA = '' "
	cQuery += "	AND SRA.RA_CIC = '" + cCpf__ + "' "
	cQuery += "	AND SRA.RA_CATFUNC <> 'A' "
	cQuery += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRANEW"
	
	DbSelectArea("SRANEW")      
	While SRANew->(!Eof())	

		lFez__ 	:= .T.	
		lCnt__	:= .T.
		cFilx_	:= SRANew->RA_FILIAL
 		cMatx_	:= SRANew->RA_MAT
 		cCpfx_	:= SRANew->RA_CIC
		cPisx_	:= SRANew->RA_PIS
 		cNomx_	:= SRANew->RA_NOME
		cDtAdm_	:= StoD(Substr(SRANew->RA_ADMISSA,1,6) + "01")
			
	    SRANew->(DbSkip())
	EndDO  
   
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF

Return     

Static Function fVrfTbls_(lEnd)

Local lCalc__	:= .F.
Local cQry__	:= ""


	cQry__ := ""
	cQry__ := "	Select * FROM " + RETSQLNAME("SRD") + " SRD "
	cQry__ += "	WHERE SRD.D_E_L_E_T_ <> '*' "
	cQry__ += "	AND SRD.RD_FILIAL = '" + cFilx_ + "' "
	cQry__ += "	AND SRD.RD_MAT = '" + cMatx_ + "' "
	cQry__ := CHANGEQUERY(cQry__) 
	           
	If Select("SRDXNX") > 0
	   SRDXNX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry__ New Alias "SRDXNX"
	
	DbSelectArea("SRDXNX")      
	While SRDXNX->(!Eof())	
		lCalc__	:= .T.
	    SRDXNX->(DbSkip())
	EndDO  
   
	If Select("SRDXNX") > 0
	   SRDXNX->(DbCloseArea())
	EndIF

If lCalc__
	FWAlertWarning("Existe calculo na Ficha Financeira, portanto a rotina não sera executada !", "Erro !")
	lCnt__	:= .F.
	Return
EndIf


	cQry__ := ""
	cQry__ := "	Select * FROM " + RETSQLNAME("SRC") + " SRC "
	cQry__ += "	WHERE SRC.D_E_L_E_T_ <> '*' "
	cQry__ += "	AND SRC.RC_FILIAL = '" + cFilx_ + "' "
	cQry__ += "	AND SRC.RC_MAT = '" + cMatx_ + "' "
	cQry__ := CHANGEQUERY(cQry__) 
	           
	If Select("SRCXNX") > 0
	   SRCXNX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry__ New Alias "SRCXNX"
	
	DbSelectArea("SRCXNX")      
	While SRCXNX->(!Eof())	
		lCalc__	:= .T.
	    SRCXNX->(DbSkip())
	EndDO  
   
	If Select("SRCXNX") > 0
	   SRCXNX->(DbCloseArea())
	EndIF

If lCalc__
	FWAlertWarning("Existe calculo na competenia aberta, portanto a rotina não sera executada !", "Erro !")
	lCnt__	:= .F.
	Return
EndIf


	cQry__ := ""
	cQry__ := "	Select * FROM " + RETSQLNAME("RGB") + " RGB "
	cQry__ += "	WHERE RGB.D_E_L_E_T_ <> '*' "
	cQry__ += "	AND RGB.RGB_FILIAL = '" + cFilx_ + "' "
	cQry__ += "	AND RGB.RGB_MAT = '" + cMatx_ + "' "
	cQry__ := CHANGEQUERY(cQry__) 
	           
	If Select("RCGBXNX") > 0
	   RCGBXNX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry__ New Alias "RCGBXNX"
	
	DbSelectArea("RCGBXNX")      
	While RCGBXNX->(!Eof())	
		lCalc__	:= .T.
	    RCGBXNX->(DbSkip())
	EndDO  
   
	If Select("RCGBXNX") > 0
	   RCGBXNX->(DbCloseArea())
	EndIF

If lCalc__
	FWAlertWarning("Existe lancamentos na competenia aberta, portanto a rotina não sera executada !", "Erro !")
	lCnt__	:= .F.
	Return
EndIf

Return

Static Function fXVerMes__(lEnd)
	
	cQuery := "Select RCH_PER FROM " + RETSQLNAME("RCH") + " RCH "
	cQuery += " WHERE RCH.D_E_L_E_T_ <> '*' " 
	cQuery += " AND RCH.RCH_ROTEIR = 'FOL' " 
	cQuery += " AND RCH.RCH_PROCES = '00001' "
	cQuery += " AND RCH.RCH_DTFECH = '' "
	cQuery += " AND RCH.RCH_PERSEL = '1' "
	cQuery += " AND RCH.RCH_STATUS = '0' "
	cQuery += " AND RCH.RCH_NUMPAG = '01' "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("RCHNEW") > 0
	   RCHNEW->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "RCHNEW"
	
	DbSelectArea("RCHNEW")      
	While !RCHNEW->(Eof())	         
			cPer__	:= StoD(Substr(RCHNEW->RCH_PER,1,6) + "01") 
	    RCHNEW->(DbSkip())
	EndDO  
   
	If Select("RCHNEW") > 0
	   RCHNEW->(DbCloseArea())
	EndIF 

	If cDtAdm_ < cPer__ .Or. Empty(cPer__)

		lCnt__	:= .F.

		If Empty(cPer__)
			FWAlertWarning("Competencia da Folha nao definida, portanto a rotina não sera executada !", "Erro !")
			Return
		Else
			FWAlertWarning("Admissao realizada em competencia anterior a atual, portanto a rotina não sera executada !", "Erro !")
			Return
		EndIf
	EndIf
Return

Static Function fXExcReg_(lEnd)

Local cUpd__	:= ""

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SRA") + " SRA "
cUpd__	+= "SET RA_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RA_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RA_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SRB") + " SRB "
cUpd__	+= "SET RB_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RB_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RB_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SRF") + " SRF "
cUpd__	+= "SET RF_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RF_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RF_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SM7") + " SM7 "
cUpd__	+= "SET M7_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND M7_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND M7_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SR0") + " SR0 "
cUpd__	+= "SET R0_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND R0_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND R0_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SRQ") + " SRQ "
cUpd__	+= "SET RQ_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RQ_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RQ_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RHK") + " RHK "
cUpd__	+= "SET RHK_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RHK_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RHK_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RHL") + " RHL "
cUpd__	+= "SET RHL_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RHL_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RHL_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RHO") + " RHO "
cUpd__	+= "SET RHO_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RHO_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RHO_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RHP") + " RHP "
cUpd__	+= "SET RHP_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RHP_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RHP_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RGB") + " RGB "
cUpd__	+= "SET RGB_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RGB_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RGB_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RG1") + " RG1 "
cUpd__	+= "SET RG1_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RG1_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND RG1_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("RD0") + " RD0 "
cUpd__	+= "SET RD0_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND RD0_CIC = '" + cCpfx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SPB") + " SPB "
cUpd__	+= "SET PB_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND PB_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND PB_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SP8") + " SP8 "
cUpd__	+= "SET P8_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND P8_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND P8_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SPC") + " SPC "
cUpd__	+= "SET PC_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND PC_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND PC_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SPI") + " SPI "
cUpd__	+= "SET PI_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND PI_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND PI_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SPK") + " SPK "
cUpd__	+= "SET PK_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND PK_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND PK_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("SPF") + " SPF "
cUpd__	+= "SET PF_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND PF_FILIAL = '" + cFilx_ + "' "
cUpd__	+= "AND PF_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

cUpd__	:= ""
cUpd__	:= "UPDATE " + RETSQLNAME("TM0") + " TM0 "
cUpd__	+= "SET TM0_FILIAL = 'EX', D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE 1 = 1 "
cUpd__	+= "AND TM0_FILFUN = '" + cFilx_ + "' "
cUpd__	+= "AND TM0_MAT = '" + cMatx_ + "' "
cUpd__	+= "AND D_E_L_E_T_ <> '*' "
TcSqlExec(cUpd__)

Return

Static Function fXExcTaf_(lEnd)

Local cQry 			:= ""
Local lgerS3000_	:= .F.
Local cVrs__		:= ""
Local cPutil__		:= ""
Local _NumArqu 		:= GetMv("MV_XIDEXTAF")
Local _Proximo 		:= STRZERO(_NumArqu+1,6)

cQry := ""
cQry := "SELECT * FROM " + RETSQLNAME("C9V") + " C9V "
cQry += "WHERE 1 = 1 "
cQry += "AND C9V_CPF = '" + cCpfx_ + "' "
cQry := CHANGEQUERY(cQry) 
	           
	If Select("RC9VNEW") > 0
	   RC9VNEW->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry New Alias "RC9VNEW"
	
	DbSelectArea("RC9VNEW")      
	While !RC9VNEW->(Eof())	   

		If RC9VNEW->C9V_PROTUL <> '' .And.  RC9VNEW->C9V_STATUS = '4'  .And. RC9VNEW->C9V_ATIVO = '1' 
			lgerS3000_	:= .T.
			cVrs__		:= RC9VNEW->C9V_VERSAO
			cPutil__	:= RC9VNEW->C9V_PROTUL
			PutMv( "MV_XIDEXTAF", _Proximo )
		EndIf
			
	    RC9VNEW->(DbSkip())
	EndDO  
   
	If Select("RC9VNEW") > 0
	   RC9VNEW->(DbCloseArea())
	EndIF 

	If lgerS3000_
		dbSelectArea("CMJ")
		dbSetOrder(1) //FILIAL + ID + VERSAO
		dbGoTop()
		If !CMJ->(dbSeek(cFilx_ + _Proximo + cVrs__))

			CMJ->(RecLock("CMJ",.T.))
				CMJ->CMJ_FILIAL		:= cFilx_
				CMJ->CMJ_ID			:= _Proximo
				CMJ->CMJ_VERSAO		:= cVrs__
				CMJ->CMJ_TPEVEN		:= "000023"
				CMJ->CMJ_NRRECI		:= cPutil__
				CMJ->CMJ_EVENTO		:= "I"
				CMJ->CMJ_ATIVO		:= "1"
				CMJ->CMJ_CPF		:= cCpfx_
				CMJ->CMJ_NIS		:= cPisx_
			CMJ->(MsUnLock())
			
		EndIf	

	EndIf

	cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("C9V") + " C9V "
	cUpd__	+= "SET C9V_FILIAL = 'EX' "
	cUpd__	+= "WHERE 1 = 1 "
	cUpd__	+= "AND C9V_CPF = '" + cCpfx_ + "' "
	TcSqlExec(cUpd__)

Return

Static FUNCTION AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()

_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF
	
NEXT

RETURN
