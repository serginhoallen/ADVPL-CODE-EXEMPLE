#Include 'Protheus.ch'
#include "FwMVCDef.ch"   

User Function SULA018M()
    
    Local aParam 	:= PARAMIXB
	Local xRet   	:= .T.
	Local nOper  	:= 0
	Local cProspota := ""
	Local cRevisao  := ""

	If aParam <> NIL    
	
		oObj     := aParam[1]
	    cIdPonto := aParam[2]
	    cIdModel := aParam[3]  
	    nOper    := oObj:GetOperation()
	    lIsGrid := (Len(aParam) > 3) 
    
        If cIdPonto == "FORMPRE"
            MsgInfo('tese')
        EndIf
    
    EndIf

Return xRet