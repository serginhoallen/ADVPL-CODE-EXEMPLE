#include "rwmake.ch"     
#include "topconn.ch"

User Function fClBhAut()

Private nSldP 	:= 0 
Private nSldD 	:= 0 
Private nSldT	:= 0 
Private nValx 	:= 0 
Private cTpSld	:= ""
Private lSeg_ 	:= .F.
Private cxComp_ := (Substr(cPeriodo,5,2) + Substr(cPeriodo,1,4))

dbSelectArea("RCC")
If	dbSeek(xFilial("RCC") + "U777") 
		While !EOF() .And. RCC->RCC_CODIGO == 'U777' 
			IF Substr(RCC->RCC_CONTEU,23,6) == cxComp_
				If AllTrim(Substr(RCC->RCC_CONTEU,29,1)) == "S"
					lSeg_ := .T.
				EndIf
			Endif
			Dbskip()
		EndDo
Endif

If lSeg_

	nSldP := 0 
	nSldD := 0 

	fSZHvrf()

	If nSldP > nSldD
		cTpSld:= "1"
		nSldT := Round((nSldP - nSldD),2)
	EndIf

	If  nSldD > nSldP
		cTpSld:= "2"
		nSldT := Round((nSldD - nSldP),2)
	EndIf


	If nSldT > 0 
	
		nValx := Round((SRA->RA_SALARIO/SRA->RA_HRSMES),2)
		nValx := Round((nSldT * nValx),2)
		
		If cTpSld == "1" //SALDO POSITIVO

			//If SRA->RA_SINDICA $ "01/02/03"
				//50%
				//ALTERADO DIA 30/07/2024
				FGeraVerba("556",Round((nValx*1.5),2),nSldT,,,,,,,,.T.)  
			//Elseif SRA->RA_SINDICA $ "10/11"
				//75%
			//	FGeraVerba("557",Round((nValx*1.75),2),nSldT,,,,,,,,.T.)  
			//EndIf

		Else
			//VERBA DO DESCONTO 554
			FGeraVerba("554",Round(nValx,2),nSldT,,,,,,,,.T.)  
		EndIf
		
	EndIf

EndIf

Return

Static Function fSZHvrf()

Local cQrySZH := ""

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_FILIAL = '" + SRA->RA_FILIAL + "' "
cQrySZH += " AND SZH.ZH_MAT = '" + SRA->RA_MAT + "' "
cQrySZH += " AND SZH.ZH_QUANTP > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_COMPPG = '" + cxComp_ + "' "
cQrySZH += " AND SZH.ZH_STATUS = '2' "
cQrySZH += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT "
cQrySZH := CHANGEQUERY(cQrySZH)                  
                                   
If Select("ARQTSZH") > 0
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf

TCQUERY cQrySZH NEW ALIAS "ARQTSZH" 
                                                                     
DBSelectArea("ARQTSZH") 
dbGoTop()          
While !ARQTSZH->(EOF()) 

		nSldP 	:= ARQTSZH->ZH_QUANTP
						
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_FILIAL = '" + SRA->RA_FILIAL + "' "
cQrySZH += " AND SZH.ZH_MAT = '" + SRA->RA_MAT + "' "
cQrySZH += " AND SZH.ZH_QUANTN > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_COMPPG = '" + cxComp_ + "' "
cQrySZH += " AND SZH.ZH_STATUS = '2' "
cQrySZH += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT "
cQrySZH := CHANGEQUERY(cQrySZH)                  
                                   
If Select("ARQTSZH") > 0
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf

TCQUERY cQrySZH NEW ALIAS "ARQTSZH" 
                                                                     
DBSelectArea("ARQTSZH") 
dbGoTop()          
While !ARQTSZH->(EOF()) 

		nSldD	:= ARQTSZH->ZH_QUANTN
						
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

Return
