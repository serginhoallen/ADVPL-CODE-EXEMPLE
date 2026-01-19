#include"protheus.ch"

User Function xValIe(cIE)
Local lRet := .F.
Local _i   := 0
Local nTotal := 0

if Alltrim(cIE) == 'ISENTO' .or. Alltrim(cIE) == 'ISENTA'
	Return .T.
endif

For _i := 1 to Len(cIE)
	nTotal += Val(Substr(cIE,_i,1))
Next _i                            

If nTotal<>0
	lRet:=.T.
Else
	MsgStop(OemToAnsi("Não é permitido o preenchimento da Incrição Estadual com zeros."),OemToAnsi("Inscrição Estadual"))	
EndIf	

Return(lRet)