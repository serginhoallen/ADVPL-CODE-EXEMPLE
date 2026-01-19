//Bibliotecas
#Include "Protheus.ch"

User FUNCTION FA60FIL
PRIVATE _FIL := ""

If AllTrim(cFilAnt) <> '0601'
	If !Empty(M->CPORT060) 
		_FIL := "E1_PORTADO == '"+M->CPORT060+"'"  
	EndIf
EndIf 

RETURN (_FIL)

