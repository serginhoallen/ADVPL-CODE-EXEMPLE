#Include "Protheus.ch"

User Function PEUNM006()
	Local aArea 	:= GetArea()
	Local cUM		:= PARAMIXB[1]
	Local cSegUM	:= PARAMIXB[2]
	Local cUMxml	:= PARAMIXB[3]
	Local cRet		:= ""
	
	If SubStr(cUMxml,1,2) == cUM
		cRet := "1"
	Elseif SubStr(cUMxml,1,2) == cSegUM
		cRet := "2"
	EndIf
	
	RestArea(aArea)
Return cRet