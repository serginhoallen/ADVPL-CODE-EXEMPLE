#Include "TOTVS.ch"
#Include "FWMVCDEF.ch"
#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

Function u_CUSTOMERVENDOR()
	Local aArea         := GetArea()
	Local aParam         := PARAMIXB
	Local xRet           := .T.
	Local oObj           := ""
	Local cIdPonto       := ""
	Local cIdModel       := ""
	Local cEstCli :=''
	local  cMunSc := ''
	//Local lIsGrid        := .F.
	Local oModel         := FWModelActive()
	local oField

	If aParam <> NIL
		oObj     := aParam[1]
		cIdPonto := aParam[2]
		cIdModel := aParam[3]
		// lIsGrid  := (Len(aParam ) > 3)
	Else
		RestArea(aArea)
		Return xRet
	EndIf
	If cIdPonto == "FORMPOS" //Tudo OK
	    
		oField := oObj:GetModel("SA2MASTER")
		cEstCli:= oField:GetValue("SA2MASTER","A2_EST")
		cMunSc := oField:GetValue("SA2MASTER","A2_MUNSC")
// 		cEstCli := M->A2_EST
		xRet := .T.
		if cEstCli="SC" .and. empty(cMunSc)
			cMunSc:=U_LFSCDIME()
			if len(alltrim(cMunSc)) >0
			  	lok:= oModel:SetValue("SA2MASTER","A2_MUNSC",cMunSc)
				if ! lok //  empty(M->A2_MUNSC)
					Alert("Problem ao atribuir o valor no campo A2_MUNSC")
					xRet := .F.
				endif
			else
				xRet := .F.
			endif
		endif
	EndIf
Return(xRet)
