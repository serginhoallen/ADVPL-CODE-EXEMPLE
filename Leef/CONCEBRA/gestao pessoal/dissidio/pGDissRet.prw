#include 'protheus.ch'
#include 'parmtype.ch

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO6     ºAutor  ³Valéria Neves      º Data ³  08/03/21   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function pGDissRet ()

Processa( {|| U_pGCalcRet() }, "Aguarde...", "Calculando dissidio de 03/20 a 10/20...",.F.)

Return

User Function pGCalcRet()
Local cRHH  := GetNextAlias()
Local cAnoMes := "" 
Local _aInss := {}
Local nBsINSS := 0
Local cFilMat := ""

	BeginSql Alias cRHH
		%NoParser%
	 	SELECT  *
		FROM %Table:RHH% RHH
		WHERE RHH.%notDel%  AND
		             RHH.RHH_MESANO = '202011' 
		ORDER BY RHH_DATA, RHH_FILIAL, RHH_MAT
	EndSql 	
	// MemoWrit("c:\totvs\poncald.sql", GetLastQuery()[2])  


(cRHH)->(dbgotop())
ProcRegua((cRHH)->(RecCount()))
(cRHH)->(dbgotop())

cAnoMes := (cRHH)->RHH_DATA
cFilMat := RHH_FILIAL + RHH_MAT
Car_inss(@_aInss, cAnoMes)

While !(cRHH)->(EOF()) 
   IncProc((cRHH)->(RHH_FILIAL + RHH_MAT))

	If cAnoMes <> (cRHH)->RHH_DATA
		_aInss := {}
		AnoMes := (cRHH)->RHH_DATA
		Car_inss(@_aInss, cAnoMes)
	EndIf

	If cFilMat <> RHH_FILIAL + RHH_MAT
		// Calc. INSS e Base INSS 
		
		cFilMat := RHH_FILIAL + RHH_MAT
	EndIf
 	// 1 - RHH_FILIAL+RHH_MAT+RHH_MESANO+RHH_DATA+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL+RHH_SEMANA+RHH_SEQ+RHH_ROTEIR
	cProcInd :=  (cRHH)->(RHH_FILIAL+RHH_MAT+RHH_MESANO+RHH_DATA+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL+RHH_SEMANA+RHH_SEQ+RHH_ROTEIR)
	lRHH := RHH->(dbSeek(cProcInd))

	// Grava ou altera o registro
	RHH->(ReclLock("RHH", !lRHH))
		RHH->RHH_FILIAL := (cRHH)->RHH_FILIAL
		RHH->RHH_MAT    := (cRHH)->RHH_MAT   
		RHH->RHH_CC     := (cRHH)->RHH_CC    
		RHH->RHH_VB     := (cRHH)->RHH_VB    
		RHH->RHH_VLORI  := (cRHH)->RHH_VL     
		RHH->RHH_VL     := (cRHH)->RHH_CALC   
		RHH->RHH_DATA   := (cRHH)->RHH_DATA  
		RHH->RHH_VERBA  := (cRHH)->RHH_VERBA 
		RHH->RHH_CALC   := (cRHH)->RHH_CALC  
		
		If !(RHH->RHH_VERBA) .or. RHH->RHH_VB = '000'
			RHH->RHH_CALC   := RHH->RHH_VLORI * 1.035
		EndIf
		RHH->RHH_VALOR  := RHH->RHH_CALC  - RHH->RHH_VL
		RHH->RHH_INDICE := (cRHH)->RHH_INDICE
		
		If !Empty(RHH->RHH_INDICE )
			RHH->RHH_INDICE := 3.5
		EndIf
		RHH->RHH_VLRAUM := (cRHH)->RHH_VLRAUM
		RHH->RHH_TPOAUM := "003"
		RHH->RHH_COMPL_ := (cRHH)->RHH_COMPL_
		RHH->RHH_SEMANA := (cRHH)->RHH_SEMANA
		RHH->RHH_INTEGR := "N"
		RHH->RHH_MESANO := "202103"
		RHH->RHH_TIPO1  := (cRHH)->RHH_TIPO1  
		RHH->RHH_TIPO2  := (cRHH)->RHH_TIPO2  
		RHH->RHH_HORAS  := (cRHH)->RHH_HORAS  
		RHH->RHH_PARC   := (cRHH)->RHH_PARC   
		RHH->RHH_SEQ    := (cRHH)->RHH_SEQ    
		RHH->RHH_QTDSEM := (cRHH)->RHH_QTDSEM 
		RHH->RHH_DTPGT  := (cRHH)->RHH_DTPGT  
		RHH->RHH_ITEM   := (cRHH)->RHH_ITEM   
		RHH->RHH_CLVL   := (cRHH)->RHH_CLVL   
		RHH->RHH_IDCMPL := (cRHH)->RHH_IDCMPL 
		RHH->RHH_GRRA   := (cRHH)->RHH_GRRA   
		RHH->RHH_RRA    := (cRHH)->RHH_RRA    
		RHH->RHH_PROCES := (cRHH)->RHH_PROCES 
		RHH->RHH_ROTEIR := (cRHH)->RHH_ROTEIR 
		RHH->RHH_DTACOR := ctod("31/03/21")
		RHH->RHH_SINDIC := (cRHH)->RHH_SINDIC 
		RHH->RHH_DEFTA  := (cRHH)->RHH_DEFTA  
		RHH->RHH_DSC    := (cRHH)->RHH_DSC    
		RHH->RHH_VALINF := (cRHH)->RHH_VALINF 
		RHH->RHH_TIPO3  := (cRHH)->RHH_TIPO3  
	RHH->(MsUnlock())

   (cRHH)->(dbSkip())
EndDo
(cRHH)->(dbCloseArea()) 

Return

