#include "rwmake.ch"     
#include "topconn.ch"

User Function fGerSP3(aParam)

Local xnx			:= 0 
Private cDscEmp_	:= ""
Private cPathArq 	:= ""
Private cMsg 		:= ""
Private cTxt__		:= ""
Private _lJob 		:= .f.
Private _cEmp 		:= ""
Private _cFil 		:= ""

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]
EndIf

If _lJob
	//SETANDO O AMBIENTE GPE NA EMPRESA PASSADA NO PARAMETRO DO SCHEDULE
	RpcSetEnv(_cEmp, _cFil,, 'PON' ) 
EndIf

If _cEmp == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf

For xnx := 1 To 1

	//cPathArq := "\SYSTEM\" + cDscEmp_ + "_feriados_"
	cPathArq := "C:\TEMP\" + cDscEmp_ + "_feriados_"
	cPathArq := cPathArq + "_" + DTOS(date()) + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"

	fErase(cPathArq)
	nHandle	:= FCREATE(cPathArq)
	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "|Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		ConOut(cMsg) 
		Return
	EndIF

	//"Selecionando Feriados ..."	
	_fFilSp3()

FClose(nHandle)
Next

cMsg := "Arquivo gerado com sucesso !"
ConOut(cMsg) 

Return

*--------------------------*
//FILTRANDO FUNCIONARIOS  //                                                                              
*--------------------------*                                        
Static Function _fFilSp3()

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT * FROM " + RETSQLNAME("SP3") + " A "
	cQry_ += " WHERE 1=1 " 
	//cQry_ += " AND A.P3_DATA >= '20240101' AND  A.P3_DATA <= '20241231' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " ORDER BY  P3_FILIAL, P3_DATA "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			cTxt__ := ""
			cTxt__ := "1£" 
			cTxt__ += XFUNC->P3_FILIAL  + "£"
			cTxt__ += XFUNC->P3_DATA  	+ "£"
			cTxt__ += XFUNC->P3_DESC	+ "£"
			cTxt__ += XFUNC->P3_TPEXT + "£"
			cTxt__ += XFUNC->P3_TPEXTN + "£"
			cTxt__ += XFUNC->P3_FIXO + "£"
			cTxt__ += XFUNC->P3_MESDIA + "£"
			
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

			
		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return    


