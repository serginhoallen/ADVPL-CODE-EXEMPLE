#include "rwmake.ch"     
#include "topconn.ch"

//ROTINA PARA CALCULO NA RESCISAO
User Function fCBhAutR()

Local nPosit_ 	:= 0
Local nNegat_ 	:= 0
Private nSldP 	:= 0 
Private nSldD 	:= 0 
Private nSldT	:= 0 
Private nValx 	:= 0 
Private cTpSld	:= ""
Private lSeg_ 	:= .F.
Private aSld__	:= {}

	nSldP := 0 
	nSldD := 0 
	nSldT := 0 
	fProc0()

	nSldP := 0 
	nSldD := 0 
	nSldT := 0 
	fSZHvrf()
	
	nPosBh__ := 0 
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == SRA->RA_FILIAL + SRA->RA_MAT })) > 0  
		nPosit_ := aSld__[nPosBh__,3]
		nNegat_ := aSld__[nPosBh__,4]

		nPosit_  := fConvHr(nPosit_,'D')
		nNegat_  := fConvHr(nNegat_,'D')
	EndIf

	If (nSldP + nPosit_) > (nSldD + nNegat_)
		cTpSld:= "1"
		nSldT := Round(((nSldP + nPosit_) - (nSldD + nNegat_)),2)
	EndIf

	If  (nSldD + nNegat_) > (nSldP + nPosit_)
		cTpSld:= "2"
		nSldT := Round(((nSldD + nNegat_) - (nSldP + nPosit_) ),2)
	EndIf


	If nSldT > 0 
	
		nValx := Round((SRA->RA_SALARIO/SRA->RA_HRSMES),2)
		nValx := Round((nSldT * nValx),2)
		
		If cTpSld == "1" //SALDO POSITIVO

			If SRA->RA_SINDICA $ "01/02/03"
				//50%
				FGeraVerba("556",Round((nValx*1.5),2),nSldT,,,,,,,,.T.)  
			Elseif SRA->RA_SINDICA $ "10/11"
				//75%
				FGeraVerba("557",Round((nValx*1.75),2),nSldT,,,,,,,,.T.)  
			EndIf

		Else
			//VERBA DO DESCONTO 554
			FGeraVerba("554",Round(nValx,2),nSldT,,,,,,,,.T.)  
		EndIf
		
	EndIf

Return

Static Function fSZHvrf()

Local cQrySZH := ""

nSldP 	:= 0 

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_FILIAL = '" + SRA->RA_FILIAL + "' "
cQrySZH += " AND SZH.ZH_MAT = '" + SRA->RA_MAT + "' "
cQrySZH += " AND SZH.ZH_QUANTP > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_STATUS = '1' "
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

		nSldP 	+= ARQTSZH->ZH_QUANTP
						
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

nSldD	:= 0 

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_FILIAL = '" + SRA->RA_FILIAL + "' "
cQrySZH += " AND SZH.ZH_MAT = '" + SRA->RA_MAT + "' "
cQrySZH += " AND SZH.ZH_QUANTN > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_STATUS = '1' "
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

		nSldD	+= ARQTSZH->ZH_QUANTN
						
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

Return

Static Function fProc0()

Local cQuery_ 	:= ""
lOCAL nPosBh__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM " + RETSQLNAME("SPI") +" SPI, "  + RETSQLNAME("SP9") + " SP9"
cQuery_ += " WHERE 1=1 "
cQuery_ += " AND SPI.PI_FILIAL = '" + SRA->RA_FILIAL + "' "
cQuery_ += " AND SPI.PI_MAT = '" + SRA->RA_MAT + "' "
cQuery_ += " AND SPI.PI_DATA >= '20221216' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_DTBAIX = ' ' "
cQuery_ += " AND SPI.PI_TIPBX = ' ' "
cQuery_ += " AND SPI.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SP9.D_E_L_E_T_ <> '*' "
cQuery_ += " order BY PI_FILIAL, PI_MAT, P9_TIPOCOD "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRBX") > 0
	dbSelectArea("ARQTRBX")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRBX" 
                                                                     
DBSelectArea("ARQTRBX") 
dbGoTop()          
While !ARQTRBX->(EOF()) 

		nSldP := 0
		nSldD := 0 
		nSldT := 0 

		nPosBh__ := 0 	     
		If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == ARQTRBX->PI_FILIAL + ARQTRBX->PI_MAT })) > 0  

				If ARQTRBX->P9_TIPOCOD == "1"
					nSldP := aSld__[nPosBh__,3]
					nSldP :=  SomaHoras(nSldP,ARQTRBX->PI_QUANT)
					aSld__[nPosBh__,3] := nSldP
				EndIf

				If ARQTRBX->P9_TIPOCOD == "2"
					nSldD := aSld__[nPosBh__,4]
					nSldD :=  SomaHoras(nSldD,ARQTRBX->PI_QUANT)
					aSld__[nPosBh__,4] := nSldD
				EndIf
		
		else

			If ARQTRBX->P9_TIPOCOD == "1"
				nSldP :=  ARQTRBX->PI_QUANT
			EndIf

			If ARQTRBX->P9_TIPOCOD == "2"
				nSldD :=  ARQTRBX->PI_QUANT
			EndIf

			aADd(aSld__,{ARQTRBX->PI_FILIAL, ARQTRBX->PI_MAT, nSldP, nSldD })
		EndIf

ARQTRBX->(dbSkip())
EndDo

If Select("ARQTRBX") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRBX")
    dbCloseArea()
EndIf 

Return
